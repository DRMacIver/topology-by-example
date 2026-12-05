import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_6.I2_6_9
import Engelking.Ch2.S2_6.I2_6_10
open Set Topology
namespace Engelking

universe u

-- Inverse of `∇`: restrict a continuous map on the sum to each summand.
private def nablaInvC {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] {Y : Type u}
    [TopologicalSpace Y] (g : C(Σ s, X s, Y)) : ∀ s, C(X s, Y) :=
  fun s => g.comp ⟨Sigma.mk s, continuous_sigmaMk⟩

-- Restricting to a summand is continuous in the compact-open topology (precomposition).
private theorem nablaInvC_continuous {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] : Continuous (nablaInvC (S := S) (X := X) (Y := Y)) :=
  continuous_pi fun s => ContinuousMap.continuous_precomp ⟨Sigma.mk s, continuous_sigmaMk⟩

private theorem nablaInvC_nablaMap {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] (f : ∀ s, C(X s, Y)) : nablaInvC (nablaMap f) = f :=
  funext fun _ => ContinuousMap.ext fun _ => rfl

private theorem nablaMap_nablaInvC {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] (g : C(Σ s, X s, Y)) : nablaMap (nablaInvC g) = g :=
  ContinuousMap.ext fun p => by
    obtain ⟨s, x⟩ := p
    rfl

private theorem nablaMap_injective {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] :
    Function.Injective (nablaMap (S := S) (X := X) (Y := Y)) :=
  fun _ _ h => funext fun s => ContinuousMap.ext fun x =>
    congrArg (fun k : C(Σ s, X s, Y) => k ⟨s, x⟩) h

-- A map `∇ f` lies in `M(K, U)` iff each summand's restriction lies in `M(K_s, U)`, for the
-- finitely many summands `s ∈ t` that cover `K`.
private theorem mapsTo_nablaMap_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] {K : Set (Σ s, X s)} {U : Set Y} {t : Finset S}
    (ht : K ⊆ ⋃ s ∈ t, Sigma.fst ⁻¹' ({s} : Set S)) (f : ∀ s, C(X s, Y)) :
    MapsTo (nablaMap f) K U ↔ ∀ s ∈ t, ∀ x ∈ Sigma.mk s ⁻¹' K, f s x ∈ U := by
  constructor
  · intro h s _ x hx
    exact h (show (⟨s, x⟩ : Σ s, X s) ∈ K from hx)
  · intro h p hp
    obtain ⟨a, x⟩ := p
    obtain ⟨s, hs, hps⟩ := Set.mem_iUnion₂.1 (ht hp)
    have has : a = s := hps
    subst has
    exact h _ hs x hp

-- Continuity of `∇` for the compact-open topology: the preimage of each subbasic set `M(K, U)`
-- is a finite intersection of open sets, because a compact `K` meets finitely many summands.
private theorem nablaMap_continuous {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] : Continuous (nablaMap (S := S) (X := X) (Y := Y)) := by
  refine ContinuousMap.continuous_compactOpen.2 fun K hK U hU => ?_
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun s : S => Sigma.fst ⁻¹' ({s} : Set S))
    (fun s => isOpen_sigma_fst_preimage _) (fun p _ => Set.mem_iUnion.2 ⟨p.1, rfl⟩)
  have hKs : ∀ s, IsCompact (Sigma.mk s ⁻¹' K) := fun s =>
    (Topology.IsClosedEmbedding.sigmaMk (i := s)).isCompact_preimage hK
  have hset : {f : ∀ s, C(X s, Y) | MapsTo (nablaMap f) K U} =
      ⋂ s ∈ t, (fun f : ∀ s, C(X s, Y) => f s) ⁻¹'
        {g : C(X s, Y) | MapsTo g (Sigma.mk s ⁻¹' K) U} := by
    ext f
    simp only [Set.mem_ofPred_eq, Set.mem_iInter, Set.mem_preimage]
    exact mapsTo_nablaMap_iff (U := U) ht f
  rw [hset]
  exact isOpen_biInter_finset fun s _ =>
    (continuous_apply s).isOpen_preimage _ (ContinuousMap.isOpen_setOfPred_mapsTo (hKs s) hU)

/-- Engelking 3.4.4. For a family of non-empty spaces `X s` and a space `Y`, the combination map
`∇ : ∏_s Y^{X_s} → Y^{⊕_s X_s}` is a homeomorphism, where all function spaces carry the
compact-open topology and the product and sum carry their usual topologies. -/
theorem nablaMap_isHomeomorphism {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hX : ∀ s, Nonempty (X s)) {Y : Type u} [TopologicalSpace Y] :
    IsHomeomorphism (nablaMap (S := S) (X := X) (Y := Y)) := by
  have _unused := hX
  clear _unused
  unfold IsHomeomorphism
  exact ⟨nablaMap_continuous, ⟨nablaMap_injective, fun g => ⟨nablaInvC g, nablaMap_nablaInvC g⟩⟩,
    nablaInvC, nablaInvC_nablaMap, nablaInvC_continuous⟩

end Engelking
