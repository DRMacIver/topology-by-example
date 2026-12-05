import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_5
open Set Topology
namespace Engelking

universe u v

/-- Auxiliary (the direction of Engelking 8.3.9 that is needed here): completeness in the sense of closed
families with the finite intersection property and arbitrarily small members gives Mathlib's `CompleteSpace`. -/
private theorem completeSpace_of_isCompleteUniform {Y : Type v} {V : Set (Set (Y × Y))} [UniformSpace Y]
    (hV : IsUniformity V) (hUe : uniformity Y = hV.filterBasis.filter)
    (hTop : ∀ F : Set Y, IsUniformClosed V F ↔ IsClosed F) (h : IsCompleteUniform V) :
    CompleteSpace Y := by
  have hmemU : ∀ W ∈ V, W ∈ uniformity Y := fun W hW => by
    rw [hUe]; exact (hV.mem_filter_iff).2 ⟨W, hW, subset_rfl⟩
  unfold IsCompleteUniform at h
  constructor
  intro f hf
  obtain ⟨hne, hcau⟩ := cauchy_iff.1 hf
  have := hne
  obtain ⟨𝓕, h𝓕⟩ : ∃ 𝓕 : Set (Set Y), ∀ F, F ∈ 𝓕 ↔ ∃ A ∈ f, F = closure A :=
    ⟨{F | ∃ A ∈ f, F = closure A}, fun F => Iff.rfl⟩
  have hcl : ∀ F ∈ 𝓕, IsUniformClosed V F := by
    intro F hF
    obtain ⟨A, -, rfl⟩ := (h𝓕 F).1 hF
    exact (hTop _).2 isClosed_closure
  have hfip : FiniteIntersectionPropertySet 𝓕 := by
    unfold FiniteIntersectionPropertySet FiniteIntersectionProperty
    have hex : ∀ i : 𝓕, ∃ A, A ∈ f ∧ (i : Set Y) = closure A := fun i => by
      obtain ⟨A, hA, hi⟩ := (h𝓕 _).1 i.2
      exact ⟨A, hA, hi⟩
    choose g hgf hgi using hex
    refine ⟨⟨⟨closure univ, (h𝓕 _).2 ⟨univ, Filter.univ_mem, rfl⟩⟩⟩, fun T _ => ?_⟩
    have hB : (⋂ i ∈ T, g i) ∈ f := (Filter.biInter_finset_mem T).2 fun i _ => hgf i
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hB
    refine ⟨x, ?_⟩
    simp only [Set.mem_iInter₂] at hx ⊢
    intro i hi
    rw [hgi i]
    exact subset_closure (hx i hi)
  have harb : ContainsArbitrarilySmallSets V 𝓕 := by
    intro W hW
    obtain ⟨E, ⟨hEu, hEc⟩, hEW⟩ := uniformity_hasBasis_closed.mem_iff.1 (hmemU W hW)
    obtain ⟨t, ht, htE⟩ := hcau E hEu
    refine ⟨closure t, (h𝓕 _).2 ⟨t, ht, rfl⟩, ?_⟩
    show closure t ×ˢ closure t ⊆ W
    calc closure t ×ˢ closure t = closure (t ×ˢ t) := closure_prod_eq.symm
      _ ⊆ E := closure_minimal htE hEc
      _ ⊆ W := hEW
  obtain ⟨x, hx⟩ := h 𝓕 hcl hfip harb
  refine ⟨x, le_nhds_of_cauchy_adhp hf (clusterPt_iff_forall_mem_closure.2 fun A hA => ?_)⟩
  exact Set.mem_sInter.1 hx (closure A) ((h𝓕 _).2 ⟨A, hA, rfl⟩)

/-- Auxiliary: the bridge `isUniformlyContinuous_iff` of S8_1, for domain and codomain in arbitrary universes. -/
private theorem isUniformlyContinuous_iff_of_univ {X : Type*} {Y : Type*} {U : Set (Set (X × X))}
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

/-- Engelking 8.3.10. Let `(X, 𝒰)` be a uniform space, `(Y, 𝒱)` a complete uniform space, and `A` a subset of `X`
that is dense in the topology induced by `𝒰`. Then every uniformly continuous map `f` of the subspace `(A, 𝒰_A)`
into `(Y, 𝒱)` extends to a uniformly continuous map `F` of `(X, 𝒰)` into `(Y, 𝒱)`. -/
theorem exists_isUniformlyContinuous_extension_of_isUniformDense {X : Type u} {Y : Type v}
    (U : Set (Set (X × X))) (V : Set (Set (Y × Y))) (hU : IsUniformity U) (hV : IsUniformity V)
    (hY : IsCompleteUniform V) (A : Set X) (hA : IsUniformDense U A) (f : A → Y)
    (hf : IsUniformlyContinuous (subspaceUniformity U A) V f) :
    ∃ F : X → Y, IsUniformlyContinuous U V F ∧ ∀ a : A, F a = f a := by
  let SX : UniformSpace X := hU.uniformSpace
  let SY : UniformSpace Y := hV.uniformSpace
  have hcs : CompleteSpace Y :=
    completeSpace_of_isCompleteUniform hV hV.uniformity_eq (fun F => isUniformClosed_iff_isClosed hV) hY
  have : T0Space Y := @T1Space.t0Space Y _ (topOfUniformity_t1 V hV)
  have hdense : Dense A := (isUniformDense_iff_dense hU).1 hA
  have hfU : UniformContinuous f := by
    have h1 : @UniformContinuous A Y (isUniformity_subspaceUniformity hU A).uniformSpace SY f :=
      (isUniformlyContinuous_iff_of_univ (isUniformity_subspaceUniformity hU A) hV).1 hf
    have hUA := uniformity_subspaceUniformity_eq hU A
    unfold UniformContinuous at h1 ⊢
    rw [hUA]
    exact h1
  refine ⟨hdense.extend f, (isUniformlyContinuous_iff_of_univ hU hV).2 (hdense.uniformContinuous_extend hfU),
    fun a => hdense.extend_of_ind hfU a⟩

end Engelking
