import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_13
import Engelking.Ch3.S3_3.I3_3_27
import Engelking.Ch3.S3_4.I3_4_1
import Engelking.Ch3.S3_4.I3_4_3
import Engelking.Ch3.S3_4.I3_4_17
import Engelking.Ch3.S3_4.I3_4_18
import Engelking.Ch3.S3_4.I3_4_19
open Set Topology
namespace Engelking

universe u v

/-- Helper: the closure of an evenly continuous family is evenly continuous (the argument of 3.4.17,
stated with the target space in its own universe `v`). -/
private theorem isEvenlyContinuous_closure_aux (X : Type u) (Y : Type v) [TopologicalSpace X]
    [TopologicalSpace Y] (hY : IsRegularSpace Y) (F : Set (X → Y))
    (hF : IsEvenlyContinuous F) : IsEvenlyContinuous (closure F) := by
  have : RegularSpace Y := (isRegularSpace_iff.1 hY).2
  intro x0 y0 V hV
  obtain ⟨t, ht, htc, htV⟩ := exists_mem_nhds_isClosed_subset (hV.1.mem_nhds hV.2)
  have ht' : IsNbhd y0 (interior t) := ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 ht⟩
  obtain ⟨U, W, hU, hW, hcond⟩ := hF x0 y0 (interior t) ht'
  have hS : IsClosed ({g : X → Y | g x0 ∉ W} ∪ ⋂ u ∈ U, (fun g : X → Y => g u) ⁻¹' t) := by
    refine IsClosed.union ?_ ?_
    · have hc : IsClosed ((fun g : X → Y => g x0) ⁻¹' Wᶜ) :=
        hW.1.isClosed_compl.preimage (continuous_apply x0)
      exact hc
    · exact isClosed_biInter fun u _ => htc.preimage (continuous_apply u)
  have hFS : F ⊆ {g : X → Y | g x0 ∉ W} ∪ ⋂ u ∈ U, (fun g : X → Y => g u) ⁻¹' t := by
    intro f hf
    by_cases h : f x0 ∈ W
    · right
      simp only [mem_iInter, mem_preimage]
      intro u hu
      exact interior_subset (hcond f hf h u hu)
    · left
      exact h
  refine ⟨U, W, hU, hW, fun f hf hfx u hu => ?_⟩
  rcases closure_minimal hFS hS hf with h | h
  · exact absurd hfx h
  · have hu' : f u ∈ t := mem_iInter₂.1 h u hu
    exact htV hu'

/-- Helper: the forward implication of 3.4.20. An evenly continuous family whose pointwise images
have compact closures is compact in the compact-open topology (for closed `F`). -/
private theorem isCompact_of_evenlyContinuous_of_compact_closure (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] (hY : IsRegularSpace Y) (F : Set C(X, Y))
    (hF : IsClosed F)
    (hE : IsEvenlyContinuous ((fun f : C(X, Y) => (f : X → Y)) '' F))
    (hK : ∀ x : X, IsCompact (closure ((fun f : C(X, Y) => f x) '' F))) :
    IsCompact F := by
  set A : Set (X → Y) := (fun f : C(X, Y) => (f : X → Y)) '' F with hA
  have hcl : closure A ⊆
      Set.pi Set.univ (fun x : X => closure ((fun f : C(X, Y) => f x) '' F)) := by
    refine closure_minimal ?_ (isClosed_set_pi fun x _ => isClosed_closure)
    rintro _ ⟨f, hf, rfl⟩ x _
    exact subset_closure ⟨f, hf, rfl⟩
  have hPc : IsCompact (closure A) :=
    (isCompact_univ_pi hK).of_isClosed_subset isClosed_closure hcl
  have hEc : IsEvenlyContinuous (closure A) := isEvenlyContinuous_closure_aux X Y hY A hE
  set G : Set C(X, Y) := {f | (f : X → Y) ∈ closure A} with hG
  have hGcoe : (fun f : C(X, Y) => (f : X → Y)) '' G = closure A := by
    ext g
    constructor
    · rintro ⟨f, hf, rfl⟩
      exact hf
    · intro hg
      exact ⟨⟨g, hEc.continuous hg⟩, hg, rfl⟩
  let _inst : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  have hGpw : IsCompact G := by
    have hind : Topology.IsInducing (fun f : C(X, Y) => (f : X → Y)) := ⟨rfl⟩
    exact (hind.isCompact_iff).2 (by rw [hGcoe]; exact hPc)
  have hGE : IsEvenlyContinuous ((fun f : C(X, Y) => (f : X → Y)) '' G) := by
    rw [hGcoe]
    exact hEc
  have hΩ := evaluationMap_restrict_continuous_of_isEvenlyContinuous X Y G hGE
  have hΦ : Continuous (Function.uncurry fun (z : ↥G) (x : X) => (z : C(X, Y)) x) := hΩ
  have hΛ : @Continuous ↥G C(X, Y) _ ContinuousMap.compactOpen
      (fun z : ↥G => (z : C(X, Y))) :=
    ContinuousMap.continuous_of_continuous_uncurry (fun z : ↥G => (z : C(X, Y))) hΦ
  have _cpt : CompactSpace ↥G := isCompact_iff_compactSpace.1 hGpw
  have hImg : (fun z : ↥G => (z : C(X, Y))) '' Set.univ = G := by
    ext f
    constructor
    · rintro ⟨z, -, rfl⟩
      exact z.2
    · intro hf
      exact ⟨⟨f, hf⟩, Set.mem_univ _, rfl⟩
  have hGco : @IsCompact C(X, Y) ContinuousMap.compactOpen G := by
    rw [← hImg]
    exact @IsCompact.image ↥G C(X, Y) _ ContinuousMap.compactOpen Set.univ _ isCompact_univ hΛ
  have hFG : F ⊆ G := fun f hf => subset_closure ⟨f, hf, rfl⟩
  exact @IsCompact.of_isClosed_subset C(X, Y) ContinuousMap.compactOpen G F hGco hF hFG

/-- Helper (as in 3.4.3): inside an open set `O`, a point `x` of an open set `U` with compact closure
has a compact neighbourhood. -/
private theorem exists_compact_nhd_inside_20 {X : Type u} [TopologicalSpace X] {x : X} {U O : Set X}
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

/-- Helper: a continuous map `W → C(Z, Y)` with `Z` locally compact (Engelking's sense) gives a
jointly continuous uncurried map `W × Z → Y` (the admissibility argument of 3.4.3, in general
universes). -/
private theorem continuous_uncurry_of_isLocallyCompactSpace_20 {Z : Type u} {Y : Type v}
    [TopologicalSpace Z] [TopologicalSpace Y] (hZ : IsLocallyCompactSpace Z)
    {W : Type*} [TopologicalSpace W] (G : W → C(Z, Y)) (hG : Continuous G) :
    Continuous (fun p : W × Z => G p.1 p.2) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨w₀, z₀⟩
  refine tendsto_nhds.2 fun O hO hmem => ?_
  obtain ⟨U, ⟨hUo, hz₀U⟩, hK⟩ := hZ z₀
  obtain ⟨C, hCc, hCO, hz₀C⟩ :=
    exists_compact_nhd_inside_20 hUo hz₀U ((G w₀).continuous.isOpen_preimage O hO) hmem hK
  have hM : IsOpen {f : C(Z, Y) | Set.MapsTo f C O} :=
    ContinuousMap.isOpen_setOfPred_mapsTo hCc hO
  have hGM : G w₀ ∈ {f : C(Z, Y) | Set.MapsTo f C O} := fun z hz => hCO hz
  have h1 : {w | G w ∈ {f : C(Z, Y) | Set.MapsTo f C O}} ∈ 𝓝 w₀ :=
    hG.continuousAt.eventually_mem (hM.mem_nhds hGM)
  have h2 : {w | G w ∈ {f : C(Z, Y) | Set.MapsTo f C O}} ×ˢ interior C ∈ 𝓝 (w₀, z₀) := by
    rw [nhds_prod_eq]
    exact Filter.prod_mem_prod h1 (isOpen_interior.mem_nhds hz₀C)
  filter_upwards [h2] with p hp
  exact hp.1 (interior_subset hp.2)

/-- Helper: the closure of a compact set in a regular space is compact (no `T₀` needed). -/
private theorem isCompact_closure_of_regular_20 {Y : Type v} [TopologicalSpace Y] [RegularSpace Y]
    {K : Set Y} (hK : IsCompact K) : IsCompact (closure K) := by
  refine isCompact_of_finite_subcover fun U hUo hKU => ?_
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo (subset_closure.trans hKU)
  have hW : (⋃ i ∈ t, U i) ∈ 𝓝ˢ K := (isOpen_biUnion fun i _ => hUo i).mem_nhdsSet.2 ht
  obtain ⟨V, -, hKV, hVW⟩ := hK.exists_isOpen_closure_subset hW
  exact ⟨t, (closure_mono hKV).trans hVW⟩

/-- Helper: a compact family in the compact-open topology of `C(X, Y)`, `Y` regular, is evenly
continuous. The k-space quotient `g : Z → X` makes `x ↦ (f ↦ f x)` continuous from `X` into
`C(F, Y)`; a compact tube argument then gives the uniform neighbourhoods. -/
private theorem evenlyContinuous_image_of_isCompact_20 (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] [RegularSpace Y] (hX : IsKSpace X)
    (F : Set C(X, Y)) (hc : IsCompact F) :
    IsEvenlyContinuous ((fun f : C(X, Y) => (f : X → Y)) '' F) := by
  obtain ⟨_, Z, tZ, g, hZlc, hgq⟩ := hX
  obtain ⟨hgc, hgQ⟩ := isQuotientMapping_iff.1 hgq
  have : CompactSpace ↥F := isCompact_iff_compactSpace.1 hc
  have hG : Continuous (fun f : ↥F => ((f : C(X, Y)).comp ⟨g, hgc⟩ : C(Z, Y))) :=
    (ContinuousMap.continuous_precomp (⟨g, hgc⟩ : C(Z, X))).comp continuous_subtype_val
  have hJ := continuous_uncurry_of_isLocallyCompactSpace_20 hZlc _ hG
  let eF : X → C(↥F, Y) := fun x =>
    ⟨fun f => (f : C(X, Y)) x, (continuous_eval_const x).comp continuous_subtype_val⟩
  have hF' : Continuous eF := by
    refine hgQ.continuous_iff.2 ?_
    show Continuous (fun z => eF (g z))
    refine ContinuousMap.continuous_of_continuous_uncurry _ ?_
    exact hJ.comp continuous_swap
  intro x0 y0 V hV
  obtain ⟨hVo, hyV⟩ := hV
  obtain ⟨t, htn, htc, htV⟩ := exists_mem_nhds_isClosed_subset (hVo.mem_nhds hyV)
  have hSc : IsCompact {f : ↥F | (f : C(X, Y)) x0 ∈ t} :=
    (htc.preimage ((continuous_eval_const x0).comp continuous_subtype_val)).isCompact
  have hMo : IsOpen {h : C(↥F, Y) | Set.MapsTo h {f : ↥F | (f : C(X, Y)) x0 ∈ t} V} :=
    ContinuousMap.isOpen_setOfPred_mapsTo hSc hVo
  refine ⟨eF ⁻¹' {h : C(↥F, Y) | Set.MapsTo h {f : ↥F | (f : C(X, Y)) x0 ∈ t} V},
    interior t, ⟨hF'.isOpen_preimage _ hMo, ?_⟩,
    ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 htn⟩, ?_⟩
  · exact fun f hf => htV hf
  · rintro _ ⟨g', hg', rfl⟩ hW u hu
    have h0 : (g' : C(X, Y)) x0 ∈ t := interior_subset hW
    exact hu (show (⟨g', hg'⟩ : ↥F) ∈ {f : ↥F | (f : C(X, Y)) x0 ∈ t} from h0)

/-- Engelking 3.4.20 (The Ascoli theorem). Let `X` be a k-space and `Y` a regular space, and let
`F` be a closed subset of `Y^X = C(X, Y)` with the compact-open topology. Then `F` is compact if and
only if `F` is evenly continuous as a family of maps `X → Y`, and for every `x ∈ X` the set of values
`{f x : f ∈ F}` has compact closure in `Y`. -/
theorem isCompact_iff_evenlyContinuous_and_compact_closure_image
    (X : Type u) (Y : Type v) [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsKSpace X) (hY : IsRegularSpace Y)
    (F : Set C(X, Y)) (hF : IsClosed F) :
    IsCompact F ↔
      IsEvenlyContinuous ((fun f : C(X, Y) => (f : X → Y)) '' F) ∧
        ∀ x : X, IsCompact (closure ((fun f : C(X, Y) => f x) '' F)) := by
  constructor
  · intro hc
    have : RegularSpace Y := (isRegularSpace_iff.1 hY).2
    exact ⟨evenlyContinuous_image_of_isCompact_20 X Y hX F hc,
      fun x => isCompact_closure_of_regular_20 (hc.image (continuous_eval_const x))⟩
  · rintro ⟨hE, hK⟩
    exact isCompact_of_evenlyContinuous_of_compact_closure X Y hY F hF hE hK

end Engelking
