import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_5.I2_5_5
import Engelking.Ch2.S2_5.I2_5_9

open Set Topology

namespace Engelking

universe u v w t

/-- Engelking 2.5.10. If every map `f σ'` in a mapping of inverse systems is a homeomorphism,
then the limit mapping induced by that mapping is also a homeomorphism. -/
theorem isHomeomorphism_limitMap_of_forall_isHomeomorphism
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}
    (F : InverseSystem.Mapping S T) (hF : ∀ σ' : Idx', IsHomeomorphism (F.f σ')) :
    IsHomeomorphism F.limitMap := by
  -- Each `f σ'` is a bijection, so Lemmas 2.5.9 apply to the limit mapping.
  have hinj : ∀ σ' : Idx', Function.Injective (F.f σ') := fun σ' => (hF σ').2.1.1
  have hsurj : ∀ σ' : Idx', Function.Surjective (F.f σ') := fun σ' => (hF σ').2.1.2
  have hbij : Function.Bijective F.limitMap :=
    ⟨injective_limitMap_of_forall_injective_f F hinj,
      surjective_limitMap_of_forall_bijective_f F hinj hsurj⟩
  -- The limit mapping is an open map.
  have hopen : ∀ W : Set S.Limit, IsOpen W → IsOpen (F.limitMap '' W) := by
    rcases isEmpty_or_nonempty Idx with hIdx | hIdx
    · -- Empty index set: both limits are subsingletons, hence discrete.
      have : IsEmpty Idx' := ⟨fun σ' => isEmptyElim (F.phi σ')⟩
      have : Subsingleton T.Limit := ⟨fun x y => Subtype.ext (funext fun σ' => isEmptyElim σ')⟩
      exact fun _ _ => isOpen_discrete _
    · -- Nonempty index set: the preimages of open sets under projections form a base (2.5.5).
      have hcof : ∀ σ : Idx, ∃ τ ∈ Set.range F.phi, σ ≤ τ := fun σ => by
        obtain ⟨σ', h⟩ := F.phi_cofinal σ
        exact ⟨F.phi σ', ⟨σ', rfl⟩, h⟩
      have hbase := isBase_iff_forall_isNbhd.1
        (isBase_limit_preimage_projections_of_cofinal S (Set.range F.phi) hcof)
      -- Images of basic sets are open: `f (π_{φ τ}⁻¹ U) = π'_τ⁻¹ (f_τ U)`, and `f_τ U` is open.
      have key : ∀ (τ : Idx') (U : Set (X (F.phi τ))), IsOpen U →
          IsOpen (F.limitMap '' (S.limProj (F.phi τ) ⁻¹' U)) := by
        intro τ U hU
        have himg : F.limitMap '' (S.limProj (F.phi τ) ⁻¹' U) =
            T.limProj τ ⁻¹' (F.f τ '' U) := by
          ext y
          constructor
          · rintro ⟨x, hx, rfl⟩
            exact ⟨x.1 (F.phi τ), hx, rfl⟩
          · rintro ⟨u, hu, hfu⟩
            obtain ⟨x, rfl⟩ := hbij.2 y
            have h1 : F.f τ (x.1 (F.phi τ)) = F.f τ u := hfu.symm
            have h2 : x.1 (F.phi τ) = u := hinj τ h1
            refine ⟨x, ?_, rfl⟩
            show x.1 (F.phi τ) ∈ U
            rw [h2]
            exact hu
        have hFU : IsOpen (F.f τ '' U) := by
          obtain ⟨_, _, g, hl, hg⟩ := hF τ
          have hgi : F.f τ '' U = g ⁻¹' U := by
            ext y
            constructor
            · rintro ⟨u, hu, rfl⟩
              show g (F.f τ u) ∈ U
              rw [hl u]
              exact hu
            · intro hy
              obtain ⟨x, rfl⟩ := hsurj τ y
              have hy' : g (F.f τ x) ∈ U := hy
              rw [hl x] at hy'
              exact ⟨x, hy', rfl⟩
          rw [hgi]
          exact hg.isOpen_preimage U hU
        rw [himg]
        exact (T.continuous_limProj τ).isOpen_preimage _ hFU
      intro W hW
      rw [isOpen_iff_forall_mem_open]
      rintro _ ⟨x, hxW, rfl⟩
      obtain ⟨B, ⟨σ, ⟨τ, rfl⟩, U, hU, rfl⟩, hxB, hBW⟩ := hbase.2 x W ⟨hW, hxW⟩
      exact ⟨F.limitMap '' (S.limProj (F.phi τ) ⁻¹' U), Set.image_mono hBW,
        key τ U hU, ⟨x, hxB, rfl⟩⟩
  -- The inverse of the bijection is continuous, since the limit mapping is open.
  set e : S.Limit ≃ T.Limit := Equiv.ofBijective F.limitMap hbij with he
  have hgc : Continuous e.symm := by
    rw [continuous_def]
    intro U hU
    have hpre : e.symm ⁻¹' U = F.limitMap '' U := by
      ext y
      constructor
      · intro hy
        exact ⟨e.symm y, hy, e.apply_symm_apply y⟩
      · rintro ⟨x, hx, rfl⟩
        show e.symm (e x) ∈ U
        rw [e.symm_apply_apply]
        exact hx
    rw [hpre]
    exact hopen U hU
  exact ⟨F.continuous_limitMap, hbij, e.symm, fun x => e.symm_apply_apply x, hgc⟩

end Engelking
