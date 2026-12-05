import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_3.I8_3_17
import Engelking.Ch8.S8_4.I8_4_8
import Engelking.Ch8.S8_4.I8_4_10
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.12. For a Tychonoff space `X` and a proximity `δ` on `X` that induces the topology of `X`,
there is a compactification `K` of `X` whose induced proximity `proxOfCompactification K` is `δ`. -/
theorem exists_compactification_proxOfCompactification_eq {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (δ : Set X → Set X → Prop) (hδ : IsProximityOnSpace X δ) :
    ∃ K : Compactification X, proxOfCompactification K = δ := by
  obtain ⟨hp, hind⟩ := hδ
  -- The uniformity `𝒰` induced by `δ` (8.4.8) is totally bounded and induces the topology of `X`.
  set U : Set (Set (X × X)) := proximityUniformity δ with hUdef
  have hU : IsUniformity U := proximityUniformity_isUniformity hp
  have hTB : IsTotallyBoundedUniform U := proximityUniformity_isTotallyBounded hp
  have hIB : InducedBy U (inferInstance : TopologicalSpace X) := fun G =>
    (hind G).symm.trans (proximityUniformity_inducedBy_proxTopology hp G)
  have htop : topOfUniformity U hU = (inferInstance : TopologicalSpace X) :=
    TopologicalSpace.ext_iff.2 fun G => (isOpen_topOfUniformity_iff hU).trans (hIB G).symm
  -- The Mathlib uniform space `(X, 𝒰)`, with its topology replaced by the given one.
  have hEq : (inferInstance : TopologicalSpace X) = hU.uniformSpace.toTopologicalSpace := htop.symm
  let Ux : UniformSpace X := hU.uniformSpace.replaceTopology hEq
  have hUX : @uniformity X Ux = hU.filterBasis.filter := hU.uniformity_eq
  have hTBX : TotallyBounded (univ : Set X) := (isTotallyBoundedUniform_iff hU).1 hTB
  have : T1Space X := hX.1
  -- The completion `X̃` of `(X, 𝒰)` is a compactification of `X` (Mathlib completion, totally bounded).
  let _ : UniformSpace X := Ux
  have hemb : IsEmbedding ((↑) : X → UniformSpace.Completion X) :=
    (UniformSpace.Completion.isUniformEmbedding_coe X).isEmbedding
  have hcpt : CompactSpace (UniformSpace.Completion X) := by
    rw [← isCompact_univ_iff]
    have h1 : TotallyBounded ((↑) '' (univ : Set X) : Set (UniformSpace.Completion X)) :=
      hTBX.image (UniformSpace.Completion.uniformContinuous_coe X)
    have h2 := h1.closure
    rw [Set.image_univ, UniformSpace.Completion.denseRange_coe.closure_range] at h2
    exact h2.isCompact_of_isClosed isClosed_univ
  let K : Compactification X :=
    { Y := UniformSpace.Completion X
      c := (↑)
      isEmbedding := hemb
      dense := UniformSpace.Completion.denseRange_coe }
  refine ⟨K, ?_⟩
  -- The uniformity of the completion pulls back to the uniformity `𝒰` of `X`.
  have hcomap : Filter.comap (fun q : X × X => (((↑) : X → UniformSpace.Completion X) q.1,
      ((↑) : X → UniformSpace.Completion X) q.2)) (uniformity (UniformSpace.Completion X)) = @uniformity X Ux :=
    (UniformSpace.Completion.isUniformInducing_coe X).comap_uniformity
  -- Step 1: `A δ B` iff every entourage of `𝒰` meets `A × B` (8.4.8).
  have hSdelta : ∀ A B : Set X, δ A B ↔ ∀ t ∈ @uniformity X Ux, (t ∩ (A ×ˢ B)).Nonempty := by
    intro A B
    have h0 : proxOfUniformity U A B = δ A B :=
      congrFun (congrFun (proxOfUniformity_proximityUniformity hp) A) B
    rw [← h0]
    unfold proxOfUniformity
    constructor
    · intro h t ht
      rw [hUX, hU.mem_filter_iff] at ht
      obtain ⟨V, hV, hVt⟩ := ht
      obtain ⟨p, hp1, hp2⟩ := h V hV
      exact ⟨p, hVt hp1, hp2⟩
    · intro h V hV
      have hVmem : V ∈ @uniformity X Ux := by
        rw [hUX]
        exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
      obtain ⟨p, hp1, hp2⟩ := h V hVmem
      exact ⟨p, hp1, hp2⟩
  funext A B
  apply propext
  show (closure (((↑) : X → UniformSpace.Completion X) '' A) ∩
    closure (((↑) : X → UniformSpace.Completion X) '' B)).Nonempty ↔ δ A B
  rw [hSdelta A B]
  constructor
  · rintro ⟨y, hyA, hyB⟩ t ht
    rw [← hcomap] at ht
    obtain ⟨s, hs, hst⟩ := Filter.mem_comap.1 ht
    obtain ⟨W, hW, hWsymm, hWs⟩ := comp_symm_mem_uniformity_sets hs
    have : SetRel.IsSymm W := hWsymm
    obtain ⟨p, hpW, hpA⟩ := UniformSpace.mem_closure_iff_ball.1 hyA hW
    obtain ⟨a, ha, rfl⟩ := hpA
    obtain ⟨q, hqW, hqB⟩ := UniformSpace.mem_closure_iff_ball.1 hyB hW
    obtain ⟨b, hb, rfl⟩ := hqB
    have h1 : (((↑) : X → UniformSpace.Completion X) a, y) ∈ W := SetRel.mem_ball.1 hpW
    have h2 : (y, ((↑) : X → UniformSpace.Completion X) b) ∈ W := SetRel.symm W (SetRel.mem_ball.1 hqW)
    have hmem := hWs (SetRel.prodMk_mem_comp h1 h2)
    exact ⟨(a, b), hst hmem, Set.mk_mem_prod ha hb⟩
  · intro h
    by_contra hne
    have hd : Disjoint (closure (((↑) : X → UniformSpace.Completion X) '' A))
        (closure (((↑) : X → UniformSpace.Completion X) '' B)) :=
      Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hne)
    obtain ⟨V, hV, hdisj⟩ := Disjoint.exists_uniform_thickening isClosed_closure.isCompact isClosed_closure hd
    have ht : (fun q : X × X => (((↑) : X → UniformSpace.Completion X) q.1,
        ((↑) : X → UniformSpace.Completion X) q.2)) ⁻¹' V ∈ @uniformity X Ux := by
      rw [← hcomap]
      exact Filter.preimage_mem_comap hV
    obtain ⟨⟨a, b⟩, hab, hAB⟩ := h _ ht
    exact Set.disjoint_left.1 hdisj
      (mem_iUnion₂.2 ⟨((↑) : X → UniformSpace.Completion X) a, subset_closure ⟨a, hAB.1, rfl⟩,
        SetRel.mem_ball.2 (refl_mem_uniformity hV)⟩)
      (mem_iUnion₂.2 ⟨((↑) : X → UniformSpace.Completion X) b, subset_closure ⟨b, hAB.2, rfl⟩,
        SetRel.mem_ball.2 hab⟩)

end Engelking
