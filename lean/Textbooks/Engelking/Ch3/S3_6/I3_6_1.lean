import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.1 (first part). Every continuous map of a Tychonoff space `X` into a compact space `Z`
extends to a continuous map of the Čech–Stone compactification `βX` into `Z`. The extension `F` satisfies
`F ∘ c = f`, where `c` is the embedding of `X` into `βX`. -/
theorem exists_continuous_extension_betaCompactification {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {Z : Type u} [TopologicalSpace Z] (hZ : IsCompactSpace Z)
    (f : X → Z) (hf : Continuous f) :
    ∃ F : (betaCompactification X hX).Y → Z,
      Continuous F ∧ ∀ x : X, F ((betaCompactification X hX).c x) = f x := by
  -- The maximality of `βX` (its universal property), in the form given by Mathlib's Stone–Čech extension.
  obtain ⟨hT2, hcpt⟩ := isCompactSpace_iff.1 hZ
  have : T2Space Z := hT2
  have : CompactSpace Z := hcpt
  refine ⟨stoneCechExtend hf, continuous_stoneCechExtend hf, fun x => ?_⟩
  exact congrFun (stoneCechExtend_extends hf) x

/-- Engelking 3.6.1 (second part). If every continuous map of a Tychonoff space `X` into a compact space is
continuously extendable over a compactification `αX` of `X`, then `αX` is equivalent to the Čech–Stone
compactification `βX`. -/
theorem compactificationEquiv_betaCompactification_of_forall_extendable {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (α : Compactification X)
    (h : ∀ (Z : Type u) [TopologicalSpace Z], IsCompactSpace Z →
      ∀ f : X → Z, Continuous f → ∃ F : α.Y → Z, Continuous F ∧ ∀ x : X, F (α.c x) = f x) :
    CompactificationEquiv α (betaCompactification X hX) := by
  -- Extend the embedding `β : X → βX` over `α X`, and the embedding `α.c` over `βX` (maximality of `βX`).
  obtain ⟨F, hF, hFc⟩ := h (StoneCech X) (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩)
    stoneCechUnit continuous_stoneCechUnit
  have hαc : Continuous α.c := α.isEmbedding.continuous
  have hG : Continuous (stoneCechExtend hαc) := continuous_stoneCechExtend hαc
  have hGc : ∀ x : X, stoneCechExtend hαc (stoneCechUnit x) = α.c x :=
    fun x => congrFun (stoneCechExtend_extends hαc) x
  -- The composite `G ∘ F` fixes the dense set `α.c(X)`, hence is the identity.
  have hGF : (stoneCechExtend hαc) ∘ F = id := by
    apply Continuous.ext_on α.dense (hG.comp hF) continuous_id
    rintro _ ⟨x, rfl⟩
    show stoneCechExtend hαc (F (α.c x)) = α.c x
    rw [hFc x, hGc x]
  -- The composite `F ∘ G` fixes the points `stoneCechUnit x`, hence is the identity on `βX`.
  have hFG : F ∘ (stoneCechExtend hαc) = id :=
    stoneCech_hom_ext (hF.comp hG) continuous_id (funext fun x => by
      show F (stoneCechExtend hαc (stoneCechUnit x)) = stoneCechUnit x
      rw [hGc x, hFc x])
  let e : α.Y ≃ₜ StoneCech X :=
    { toEquiv := ⟨F, stoneCechExtend hαc, fun y => congrFun hGF y, fun z => congrFun hFG z⟩
      continuous_toFun := hF
      continuous_invFun := hG }
  exact ⟨e, fun x => hFc x⟩

end Engelking
