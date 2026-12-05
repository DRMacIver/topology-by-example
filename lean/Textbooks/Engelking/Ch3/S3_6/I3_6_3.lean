import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_6.I3_6_1
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.3. Every continuous map of a Tychonoff space into the closed unit interval extends to a
continuous map on the Čech–Stone compactification `βX`. -/
theorem betaCompactification_extends_continuous_unitInterval (X : Type u) [TopologicalSpace X]
    (hX : IsTychonoff X) (f : X → unitInterval) (hf : Continuous f) :
    ∃ F : (betaCompactification X hX).Y → unitInterval,
      Continuous F ∧ ∀ x : X, F ((betaCompactification X hX).c x) = f x := by
  -- The universal property of `βX` (Stone–Čech extension), with target the compact space `I`.
  -- (Theorem 3.6.1 is stated for targets in the universe `u`, so it is not applied directly here.)
  refine ⟨stoneCechExtend hf, continuous_stoneCechExtend hf, fun x => ?_⟩
  exact congrFun (stoneCechExtend_extends hf) x

/-- A compact Hausdorff target can be embedded in a cube of functions `C(Z, I)`. Hence a map from `X`
into such a `Z` is extended over `K` once every `I`-valued map is, by extending each coordinate. -/
private theorem extend_to_compact_target {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (hK : ∀ f : X → unitInterval, Continuous f →
      ∃ F : K.Y → unitInterval, Continuous F ∧ ∀ x : X, F (K.c x) = f x)
    {Z : Type u} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
    (f : X → Z) (hf : Continuous f) :
    ∃ F : K.Y → Z, Continuous F ∧ ∀ x : X, F (K.c x) = f x := by
  have : T35Space Z := inferInstance
  -- The evaluation embedding of `Z` into the cube `C(Z, I) → I`.
  let e : Z → (C(Z, unitInterval) → unitInterval) := fun z g => g z
  have he_cont : Continuous e := continuous_pi fun g => g.continuous
  have he_inj : Function.Injective e := by
    intro z w hzw
    by_contra hne
    obtain ⟨g, hg, hgne⟩ := separatesPoints_continuous_of_t35Space_Icc hne
    exact hgne (congrFun hzw ⟨g, hg⟩)
  have he_emb : IsClosedEmbedding e := he_cont.isClosedEmbedding he_inj
  -- Extend every coordinate `g ∘ f` over `K`.
  choose G hGc hGs using fun g : C(Z, unitInterval) =>
    hK (fun x => g (f x)) (g.continuous.comp hf)
  let H : K.Y → (C(Z, unitInterval) → unitInterval) := fun y g => G g y
  have hH : Continuous H := continuous_pi fun g => hGc g
  have hHc : ∀ x, H (K.c x) = e (f x) := fun x => funext fun g => hGs g x
  -- The extension lands in `e(Z)`: the preimage of this closed set contains the dense set `K.c(X)`.
  have hrange : ∀ y, H y ∈ Set.range e := by
    have hS : IsClosed (H ⁻¹' Set.range e) := he_emb.isClosed_range.preimage hH
    have hsub : Set.range K.c ⊆ H ⁻¹' Set.range e := by
      rintro _ ⟨x, rfl⟩
      exact ⟨f x, (hHc x).symm⟩
    have hcl : closure (Set.range K.c) ⊆ H ⁻¹' Set.range e := closure_minimal hsub hS
    rw [K.dense.closure_range] at hcl
    intro y
    exact hcl (Set.mem_univ y)
  let F : K.Y → Z := fun y => Classical.choose (hrange y)
  have hF : ∀ y, e (F y) = H y := fun y => Classical.choose_spec (hrange y)
  have hFcont : Continuous F := by
    rw [he_emb.isEmbedding.isInducing.continuous_iff]
    rw [show e ∘ F = H from funext hF]
    exact hH
  refine ⟨F, hFcont, fun x => ?_⟩
  apply he_inj
  exact (hF (K.c x)).trans (hHc x)

/-- Engelking 3.6.3. If every continuous map of a Tychonoff space into the closed unit interval extends
continuously over a compactification `K`, then `K` is equivalent to the Čech–Stone compactification `βX`. -/
theorem compactificationEquiv_beta_of_unitInterval_extension (X : Type u) [TopologicalSpace X]
    (hX : IsTychonoff X) (K : Compactification X)
    (hK : ∀ f : X → unitInterval, Continuous f →
      ∃ F : K.Y → unitInterval, Continuous F ∧ ∀ x : X, F (K.c x) = f x) :
    CompactificationEquiv K (betaCompactification X hX) := by
  -- Extend the Stone–Čech embedding `X → βX` over `K`, and `K.c` over `βX` (its universal property).
  obtain ⟨F, hF, hFc⟩ := extend_to_compact_target K hK (Z := StoneCech X) stoneCechUnit
    continuous_stoneCechUnit
  have hαc : Continuous K.c := K.isEmbedding.continuous
  have hG : Continuous (stoneCechExtend hαc) := continuous_stoneCechExtend hαc
  have hGc : ∀ x : X, stoneCechExtend hαc (stoneCechUnit x) = K.c x :=
    fun x => congrFun (stoneCechExtend_extends hαc) x
  -- The composite `G ∘ F` fixes the dense set `K.c(X)`, hence is the identity.
  have hGF : (stoneCechExtend hαc) ∘ F = id := by
    apply Continuous.ext_on K.dense (hG.comp hF) continuous_id
    rintro _ ⟨x, rfl⟩
    show stoneCechExtend hαc (F (K.c x)) = K.c x
    rw [hFc x, hGc x]
  -- The composite `F ∘ G` fixes the points `stoneCechUnit x`, hence is the identity on `βX`.
  have hFG : F ∘ (stoneCechExtend hαc) = id :=
    stoneCech_hom_ext (hF.comp hG) continuous_id (funext fun x => by
      show F (stoneCechExtend hαc (stoneCechUnit x)) = stoneCechUnit x
      rw [hGc x, hFc x])
  let e : K.Y ≃ₜ StoneCech X :=
    { toEquiv := ⟨F, stoneCechExtend hαc, fun y => congrFun hGF y, fun z => congrFun hFG z⟩
      continuous_toFun := hF
      continuous_invFun := hG }
  exact ⟨e, fun x => hFc x⟩

end Engelking
