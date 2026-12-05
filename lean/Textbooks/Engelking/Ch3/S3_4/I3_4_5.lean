import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_6.I2_6_9
import Engelking.Ch2.S2_6.I2_6_10
open Set Topology
namespace Engelking

universe u v w

-- Continuity of the diagonal map for the compact-open topology: the proof follows the
-- compact-by-compact argument for the pairing map, with finitely many coordinates at a time.
private theorem continuous_diagonal_compactOpen {X : Type u} [TopologicalSpace X] [T2Space X]
    {S : Type v} {Y : S → Type w} [∀ s, TopologicalSpace (Y s)] :
    Continuous (fun f : ∀ s, C(X, Y s) => ContinuousMap.pi f) := by
  refine continuous_iff_continuousAt.2 fun f ↦
    ContinuousMap.tendsto_nhds_compactOpen.2 fun K hK U hU H ↦ ?_
  refine hK.induction_on (Filter.Eventually.of_forall fun _ => mapsTo_empty _ _)
    (fun _ _ hst he ↦ he.mono fun _ hp ↦ hp.mono_left hst)
    (fun _ _ hs ht ↦ (hs.and ht).mono fun _ ↦ mapsTo_union.2) fun x hx ↦ ?_
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  have : T2Space K := inferInstance
  have : LocallyCompactSpace K := inferInstance
  obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.mp hU (ContinuousMap.pi f x) (H hx)
  have hV : (I : Set S).pi u ∈ 𝓝 (ContinuousMap.pi f x) :=
    (isOpen_set_pi I.finite_toSet fun a ha => (hu a ha).1).mem_nhds fun a ha => (hu a ha).2
  obtain ⟨L, hL, hLc, hLI⟩ :=
    exists_mem_nhdsWithin_isCompact_mapsTo (ContinuousMap.pi f).continuous hx hV
  refine ⟨L, hL, ?_⟩
  have hev : ∀ᶠ g : ∀ s, C(X, Y s) in 𝓝 f, ∀ s ∈ I, MapsTo (g s) L (u s) := by
    refine (Filter.eventually_all_finset I).2 fun s hs => ?_
    have hfs : MapsTo (f s) L (u s) := fun y hy => hLI hy s hs
    exact ((continuous_apply s).tendsto f).eventually
      (ContinuousMap.eventually_mapsTo hLc (hu s hs).1 hfs)
  filter_upwards [hev] with g hg y hy
  exact hIU (Set.mem_pi.2 fun s hs => hg s hs hy)

-- The diagonal map as a homeomorphism for the compact-open topologies.
private def diagonalHomeo {X : Type u} [TopologicalSpace X] [T2Space X]
    {S : Type v} {Y : S → Type w} [∀ s, TopologicalSpace (Y s)] :
    (∀ s, C(X, Y s)) ≃ₜ C(X, ∀ s, Y s) where
  toEquiv :=
    { toFun := fun f => ContinuousMap.pi f
      invFun := fun g s => (ContinuousMap.eval s).comp g
      left_inv := fun f => by
        funext s
        exact ContinuousMap.ext fun x => rfl
      right_inv := fun g => by
        exact ContinuousMap.ext fun x => funext fun s => rfl }
  continuous_toFun := continuous_diagonal_compactOpen
  continuous_invFun := continuous_pi fun s =>
    ContinuousMap.continuous_postcomp (ContinuousMap.eval s)

/-- Engelking 3.4.5. For a space `X` and a family `(Y_s)_{s ∈ S}` of spaces, the diagonal map
`Δ`, which sends a family `(f_s)` of continuous maps `X → Y_s` to the map `x ↦ (f_s x)_s`, is a
homeomorphism from `∏_s Y_s^X` onto `(∏_s Y_s)^X`, where every function space carries the
compact-open topology (the default instance on `C(·, ·)`). Here `Δ` is Mathlib's `ContinuousMap.pi`. -/
theorem isHomeomorphism_diagonal_compactOpen {X : Type u} [TopologicalSpace X] [T2Space X]
    {S : Type v} {Y : S → Type w} [∀ s, TopologicalSpace (Y s)] :
    IsHomeomorphism (fun f : ∀ s, C(X, Y s) => ContinuousMap.pi f) := by
  exact isHomeomorphism_iff.2 diagonalHomeo.isHomeomorph

end Engelking
