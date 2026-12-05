import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_6.I2_6_11
import Engelking.Ch3.S3_4.I3_4_1
import Engelking.Ch3.S3_4.I3_4_2
open Set Topology
namespace Engelking

universe u

/-- Helper: if `x` lies in an open set `U` whose closure is a compact space (Engelking's sense) and
`O` is an open neighbourhood of `x`, then there is a compact set `C ⊆ O` with `x` in its interior.
The point is that the compact closure, being Hausdorff, supplies a compact neighbourhood of `x`
inside the open set `U ∩ O`. -/
private theorem exists_compact_nhd_inside {X : Type u} [TopologicalSpace X] {x : X} {U O : Set X}
    (hU : IsOpen U) (hxU : x ∈ U) (hO : IsOpen O) (hxO : x ∈ O)
    (hK : Engelking.IsCompactSpace (closure U)) :
    ∃ C : Set X, IsCompact C ∧ C ⊆ O ∧ x ∈ interior C := by
  rw [Engelking.isCompactSpace_iff] at hK
  obtain ⟨_, _⟩ := hK
  let x' : closure U := ⟨x, subset_closure hxU⟩
  have hSopen : IsOpen (Subtype.val ⁻¹' (U ∩ O) : Set (closure U)) :=
    continuous_subtype_val.isOpen_preimage _ (hU.inter hO)
  have hx'S : x' ∈ (Subtype.val ⁻¹' (U ∩ O) : Set (closure U)) := ⟨hxU, hxO⟩
  obtain ⟨s, hsnhd, hsS, hsc⟩ := local_compact_nhds (hSopen.mem_nhds hx'S)
  obtain ⟨V, hVs, hVo, hx'V⟩ := mem_nhds_iff.1 hsnhd
  obtain ⟨G, hG, rfl⟩ := isOpen_induced_iff.1 hVo
  refine ⟨Subtype.val '' s, hsc.image continuous_subtype_val, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact (hsS hp).2
  · rw [mem_interior]
    refine ⟨G ∩ U, ?_, hG.inter hU, ⟨hx'V, hxU⟩⟩
    rintro y ⟨hyG, hyU⟩
    exact ⟨⟨y, subset_closure hyU⟩,
      hVs (show (⟨y, subset_closure hyU⟩ : closure U) ∈ Subtype.val ⁻¹' G from hyG), rfl⟩

/-- Engelking 3.4.3. If `X` is locally compact, then for every space `Y` the compact-open topology
on `Y^X = C(X, Y)` is acceptable, i.e. both proper and admissible in the book's sense. -/
theorem isAcceptableTopology_compactOpen_of_isLocallyCompactSpace
    (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (hX : IsLocallyCompactSpace X) :
    IsAcceptableTopology (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) := by
  refine ⟨isProperTopology_compactOpen X Y, ?_⟩
  -- Admissibility, as in the book's argument via evaluation: a point `(z₀, x₀)` and an open `W`
  -- containing `g z₀ x₀` are handled by a compact neighbourhood `C` of `x₀` mapped into `W`.
  intro Z _ g hg
  rw [continuous_iff_continuousAt]
  rintro ⟨z₀, x₀⟩
  refine tendsto_nhds.2 fun W hW hmem => ?_
  obtain ⟨U, ⟨hUo, hx₀U⟩, hK⟩ := hX x₀
  obtain ⟨C, hCc, hCO, hx₀C⟩ :=
    exists_compact_nhd_inside hUo hx₀U ((g z₀).continuous.isOpen_preimage W hW) hmem hK
  have hM : IsOpen {f : C(X, Y) | Set.MapsTo f C W} :=
    ContinuousMap.isOpen_setOfPred_mapsTo hCc hW
  have hgM : g z₀ ∈ {f : C(X, Y) | Set.MapsTo f C W} := fun x hx => hCO hx
  have h1 : {z | g z ∈ {f : C(X, Y) | Set.MapsTo f C W}} ∈ 𝓝 z₀ :=
    hg.continuousAt.eventually_mem (hM.mem_nhds hgM)
  have h2 : {z | g z ∈ {f : C(X, Y) | Set.MapsTo f C W}} ×ˢ interior C ∈ 𝓝 (z₀, x₀) := by
    rw [nhds_prod_eq]
    exact Filter.prod_mem_prod h1 (isOpen_interior.mem_nhds hx₀C)
  filter_upwards [h2] with p hp
  exact hp.1 (interior_subset hp.2)

end Engelking
