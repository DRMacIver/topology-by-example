import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_5.I2_5_13
import Engelking.Ch2.S2_5.I2_5_14
import Engelking.Ch3.S3_7.I3_7_9
open Set Topology
namespace Engelking

universe u v w t

/-- Engelking 3.7.12. Let `F` be a mapping of an inverse system `S` to an inverse system `T`. If every
component map `f σ'` of `F` is perfect, then the limit mapping `lim F` is perfect. -/
theorem isPerfectMapping_limitMap_of_forall_isPerfectMapping
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}
    (F : InverseSystem.Mapping S T) (hF : ∀ σ' : Idx', IsPerfectMapping (F.f σ')) :
    IsPerfectMapping F.limitMap := by
  -- The limit is embedded (with closed range) in the product of the spaces `X (φ σ')`, and the
  -- limit mapping is the product of the `f σ'` restricted along these embeddings.
  obtain ⟨h, hE, hEq, hClos⟩ := exists_isEmbedding_limitMap_eq_prod_isClosed_range S T F
  have hT2 : ∀ σ' : Idx', T2Space (X (F.phi σ')) := fun σ' => (hF σ').t2Space
  have hcl : IsClosedEmbedding h := ⟨hE, hClos hT2⟩
  -- the product of the component maps is proper
  let pm : (∀ σ' : Idx', X (F.phi σ')) → (∀ σ' : Idx', Y σ') := fun z σ' => F.f σ' (z σ')
  have hpm : IsProperMap pm :=
    IsProperMap.pi_map fun σ' => (isPerfectMapping_iff_isProperMap.mp (hF σ')).2
  have hT2S : T2Space S.Limit := by
    have : ∀ σ' : Idx', T2Space (X (F.phi σ')) := hT2
    exact hE.t2Space
  have hg : ∀ x : S.Limit, (F.limitMap x).1 = pm (h x) := hEq
  -- closed mapping
  have hclosed : IsClosedMap F.limitMap := by
    intro A hA
    have h1 : IsClosed (pm '' (h '' A)) := hpm.isClosedMap _ (hcl.isClosedMap A hA)
    have h2 : F.limitMap '' A = Subtype.val ⁻¹' (pm '' (h '' A)) := by
      ext y
      constructor
      · rintro ⟨x, hx, rfl⟩
        show (F.limitMap x).1 ∈ pm '' (h '' A)
        exact ⟨h x, ⟨x, hx, rfl⟩, (hg x).symm⟩
      · intro hy
        obtain ⟨_, ⟨x, hx, rfl⟩, hxy⟩ := (show y.1 ∈ pm '' (h '' A) from hy)
        exact ⟨x, hx, Subtype.ext ((hg x).trans hxy)⟩
    rw [h2]
    exact h1.preimage continuous_subtype_val
  -- compact fibres
  have hfib : ∀ y : T.Limit, IsCompact (F.limitMap ⁻¹' {y}) := by
    intro y
    have hK : IsCompact (pm ⁻¹' {y.1}) := hpm.isCompact_preimage isCompact_singleton
    have hpre : F.limitMap ⁻¹' {y} = h ⁻¹' (pm ⁻¹' {y.1}) := by
      ext x
      constructor
      · intro hx
        have hx' : (F.limitMap x).1 = y.1 := congrArg Subtype.val hx
        show pm (h x) = y.1
        exact (hg x).symm.trans hx'
      · intro hx
        apply Subtype.ext
        exact (hg x).trans hx
    rw [hpre]
    exact hcl.isCompact_preimage hK
  have hproper : IsProperMap F.limitMap :=
    isProperMap_iff_isClosedMap_and_compact_fibers.mpr ⟨F.continuous_limitMap, hclosed, hfib⟩
  exact isPerfectMapping_iff_isProperMap.mpr ⟨hT2S, hproper⟩

end Engelking
