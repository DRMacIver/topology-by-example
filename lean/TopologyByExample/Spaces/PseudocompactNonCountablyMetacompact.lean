/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.NormalCountablyMetacompact

/-!
# A zero-dimensional pseudocompact space that is not countably metacompact

Embed Rudin's Dowker space `Z` (which is zero-dimensional, normal, and not countably
paracompact, hence not countably metacompact) into the Cantor cube `K = Clopen(Z) → Bool`,
and take the subspace
`(K × [0, ω₁)) ∪ (Z × {ω₁}) ⊆ K × (ω₁ + 1)`.

* As a subspace of the zero-dimensional Hausdorff space `K × (ω₁ + 1)`, the space is
  zero-dimensional and Hausdorff (hence completely regular).
* The dense subspace `K × [0, ω₁)` is the product of a compact space and the countably
  compact space `ω₁`, hence countably compact; therefore every continuous real-valued
  function is bounded, so the space is pseudocompact.
* The slice `Z × {ω₁}` embeds `Z` as a closed subspace; because countable metacompactness is
  closed-hereditary and `Z` is not countably metacompact, the space is not countably
  metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.PseudocompactNonCountablyMetacompact

/-- Rudin's Dowker space. -/
abbrev Z := RudinDowker.Space

/-- Clopen subsets of Rudin's Dowker space. -/
abbrev Clopen := {U : Set Z // IsClopen U}

/-- The Cantor cube indexing clopen subsets of `Z`. -/
abbrev Cube := Clopen → Bool

/-- Evaluation map embedding `Z` into `Cube`. -/
def emb (z : Z) (U : Clopen) : Bool := by
  classical
  exact decide (z ∈ U.val)

private theorem continuous_emb : Continuous emb := by
  classical
  rw [continuous_pi_iff]
  intro U
  rw [continuous_discrete_rng]
  intro b
  cases b with
  | true =>
    convert U.property.2 using 1
    ext z; simp [emb]
  | false =>
    convert U.property.1.isOpen_compl using 1
    ext z; simp [emb]

private theorem isEmbedding_emb : IsEmbedding emb := by
  classical
  have hbasis : IsTopologicalBasis {U : Set Z | IsClopen U} :=
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp inferInstance
  refine IsEmbedding.mk (isInducing_iff_nhds.mpr fun z ↦ le_antisymm ?_ ?_) ?_
  · exact continuous_emb.continuousAt.tendsto.le_comap
  · intro s hs
    obtain ⟨U, hUcl, hzU, hUs⟩ := hbasis.mem_nhds_iff.mp hs
    refine Filter.mem_comap.mpr ⟨(fun p : Cube ↦ p ⟨U, hUcl⟩) ⁻¹' {true}, ?_, ?_⟩
    · have hopen : IsOpen ((fun p : Cube ↦ p ⟨U, hUcl⟩) ⁻¹' {true}) :=
        (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (⟨U, hUcl⟩ : Clopen))
      exact hopen.mem_nhds (by simp [emb, hzU])
    · intro x hx
      exact hUs (by simpa [emb] using hx)
  · intro x y hxy
    by_contra hne
    obtain ⟨U, hUo, hxU, hyU⟩ := t1Space_iff_exists_open.mp inferInstance hne
    obtain ⟨V, hVcl, hxV, hVU⟩ := hbasis.exists_subset_of_mem_open hxU hUo
    have hval : emb x ⟨V, hVcl⟩ = emb y ⟨V, hVcl⟩ := congrFun hxy ⟨V, hVcl⟩
    have hx' : emb x ⟨V, hVcl⟩ = true := by simp [emb, hxV]
    have hy' : emb y ⟨V, hVcl⟩ = false := by
      simp only [emb, decide_eq_false_iff_not]
      exact fun hyV ↦ hyU (hVU hyV)
    exact Bool.noConfusion (hx'.symm.trans (hval.trans hy'))

/-- The compact zero-dimensional ambient product `Cube × (ω₁ + 1)`. -/
abbrev Ambient := Cube × OnePoint OmegaOne

/-- The carrier `(Cube × [0, ω₁)) ∪ (emb(Z) × {ω₁})`. -/
def carrier : Set Ambient :=
  {p : Ambient | p.2 ≠ ∞ ∨ p.1 ∈ range emb}

/-- The zero-dimensional pseudocompact non-countably-metacompact space. -/
abbrev Space := carrier

/-- `OnePoint OmegaOne` is zero-dimensional. -/
private theorem zeroDimensionalSpace_onePointOmegaOne :
    ZeroDimensionalSpace (OnePoint OmegaOne) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hxU hUo ↦ ?_
  cases x using OnePoint.rec with
  | coe α =>
    obtain ⟨V, hVcl, hαV, hVU⟩ :=
      (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
        OmegaOne.instZeroDimensionalSpace).exists_subset_of_mem_open hxU
        (hUo.preimage OnePoint.continuous_coe)
    let W : Set OmegaOne := V ∩ Iic α
    have hWopen : IsOpen W := hVcl.isOpen.inter (OmegaOne.isOpen_Iic α)
    have hWcomp : IsCompact W :=
      (OmegaOne.isCompact_Iic α).of_isClosed_subset (hVcl.isClosed.inter isClosed_Iic)
        inter_subset_right
    refine ⟨((↑) : OmegaOne → OnePoint OmegaOne) '' W,
      ⟨(hWcomp.image OnePoint.continuous_coe).isClosed,
        OnePoint.isOpenEmbedding_coe.isOpenMap _ hWopen⟩, ⟨α, ⟨hαV, mem_Iic.mpr le_rfl⟩, rfl⟩, ?_⟩
    rintro _ ⟨β, ⟨hβV, _⟩, rfl⟩
    exact hVU hβV
  | infty =>
    have hKcomp : IsCompact (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' U)ᶜ :=
      (OnePoint.isOpen_iff_of_mem hxU).mp hUo |>.2
    have hcov : (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' U)ᶜ ⊆
        ⋃ α : OmegaOne, Iic α := fun α _ ↦ mem_iUnion.mpr ⟨α, mem_Iic.mpr le_rfl⟩
    obtain ⟨s, hs⟩ := hKcomp.elim_finite_subcover (fun α : OmegaOne ↦ Iic α)
      OmegaOne.isOpen_Iic hcov
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable s.countable_toSet
    have hIicClopen : IsClopen (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic β) :=
      ⟨((OmegaOne.isCompact_Iic β).image OnePoint.continuous_coe).isClosed,
        OnePoint.isOpenEmbedding_coe.isOpenMap _ (OmegaOne.isOpen_Iic β)⟩
    refine ⟨(((↑) : OmegaOne → OnePoint OmegaOne) '' Iic β)ᶜ, hIicClopen.compl, ?_, ?_⟩
    · rintro ⟨α, _, h⟩; exact OnePoint.coe_ne_infty α h
    · intro y hy
      cases y using OnePoint.rec with
      | infty => exact hxU
      | coe γ =>
        by_contra hγU
        obtain ⟨α, hαs, hγα⟩ := mem_iUnion₂.mp (hs hγU)
        exact hy ⟨γ, hγα.trans (hβ hαs), rfl⟩

/-- `Space` is zero-dimensional. -/
instance instZeroDimensionalSpace : ZeroDimensionalSpace Space := by
  have : ZeroDimensionalSpace (OnePoint OmegaOne) := zeroDimensionalSpace_onePointOmegaOne
  have : ZeroDimensionalSpace Cube := inferInstance
  have hbase : IsTopologicalBasis {U : Set Ambient | IsClopen U} := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun ⟨f, α⟩ U hU hUo ↦ ?_
    obtain ⟨W₁, W₂, hW₁o, hW₂o, hfW₁, hαW₂, hsub⟩ := isOpen_prod_iff.mp hUo f α hU
    obtain ⟨V₁, hV₁cl, hfV₁, hV₁W₁⟩ :=
      (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
        (inferInstance : ZeroDimensionalSpace Cube)).exists_subset_of_mem_open hfW₁ hW₁o
    obtain ⟨V₂, hV₂cl, hαV₂, hV₂W₂⟩ :=
      (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
        zeroDimensionalSpace_onePointOmegaOne).exists_subset_of_mem_open hαW₂ hW₂o
    exact ⟨V₁ ×ˢ V₂, hV₁cl.prod hV₂cl, ⟨hfV₁, hαV₂⟩,
      (prod_mono hV₁W₁ hV₂W₂).trans hsub⟩
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hxU hUo ↦ ?_
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
  obtain ⟨V, hVcl, hxV, hVW⟩ := hbase.exists_subset_of_mem_open hxU hWo
  exact ⟨Subtype.val ⁻¹' V, hVcl.preimage continuous_subtypeVal, hxV, preimage_mono hVW⟩

/-- `Space` is Hausdorff. -/
instance instT2Space : T2Space Space := inferInstance

/-- `Space` is nonempty. -/
instance instNonempty : Nonempty Space :=
  ⟨⟨(fun _ ↦ false, ((⊥ : OmegaOne) : OnePoint OmegaOne)),
    Or.inl (OnePoint.coe_ne_infty (⊥ : OmegaOne))⟩⟩

/-- Every continuous real-valued function on `Cube × ω₁` is bounded. -/
private theorem isBounded_image_prod_omegaOne (g : C(Cube × OmegaOne, ℝ)) :
    BddAbove (range g) ∧ BddBelow (range g) := by
  constructor
  · by_contra hnb
    have hgt : ∀ n : ℕ, ∃ p : Cube × OmegaOne, (n : ℝ) < g p := fun n ↦ by
      by_contra hle
      push Not at hle
      exact hnb ⟨n, by rintro _ ⟨p, rfl⟩; exact hle p⟩
    choose u hu using hgt
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range fun n ↦ (u n).2)
    have hcomp : IsCompact (g '' ((univ : Set Cube) ×ˢ Iic β)) :=
      (isCompact_univ.prod (OmegaOne.isCompact_Iic β)).image g.continuous
    obtain ⟨M, hM⟩ := hcomp.bddAbove
    obtain ⟨n, hn⟩ := exists_nat_gt M
    have hmem : u n ∈ (univ : Set Cube) ×ˢ Iic β := ⟨trivial, hβ ⟨n, rfl⟩⟩
    have hle : g (u n) ≤ M := hM ⟨u n, hmem, rfl⟩
    linarith [hu n]
  · by_contra hnb
    have hlt : ∀ n : ℕ, ∃ p : Cube × OmegaOne, g p < -(n : ℝ) := fun n ↦ by
      by_contra hge
      push Not at hge
      exact hnb ⟨-(n : ℝ), by rintro _ ⟨p, rfl⟩; exact hge p⟩
    choose u hu using hlt
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range fun n ↦ (u n).2)
    have hcomp : IsCompact (g '' ((univ : Set Cube) ×ˢ Iic β)) :=
      (isCompact_univ.prod (OmegaOne.isCompact_Iic β)).image g.continuous
    obtain ⟨m, hm⟩ := hcomp.bddBelow
    obtain ⟨n, hn⟩ := exists_nat_gt (-m)
    have hmem : u n ∈ (univ : Set Cube) ×ˢ Iic β := ⟨trivial, hβ ⟨n, rfl⟩⟩
    have hge : m ≤ g (u n) := hm ⟨u n, hmem, rfl⟩
    linarith [hu n]

/-- `Space` is pseudocompact because `Cube × ω₁` embeds as a dense countably compact subspace. -/
theorem pseudocompactSpace : PseudocompactSpace Space := by
  let ι : Cube × OmegaOne → Space :=
    fun p ↦ ⟨(p.1, (p.2 : OnePoint OmegaOne)), Or.inl (OnePoint.coe_ne_infty p.2)⟩
  have hι : Continuous ι :=
    (continuous_fst.prodMk (OnePoint.continuous_coe.comp continuous_snd)).subtype_mk _
  have hdense : Dense (range ι) := by
    rw [dense_iff_inter_open]
    rintro U hUo ⟨⟨⟨f, α⟩, hmem⟩, hxU⟩
    cases α using OnePoint.rec with
    | infty =>
      obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hUo
      obtain ⟨W₁, W₂, hW₁, hW₂, hfW₁, htW₂, hsub⟩ := isOpen_prod_iff.mp hVo f ∞ hxU
      have hd : Dense (range ((↑) : OmegaOne → OnePoint OmegaOne)) :=
        OnePoint.denseRange_coe
      obtain ⟨_, hβW₂, β, rfl⟩ := dense_iff_inter_open.mp hd W₂ hW₂ ⟨∞, htW₂⟩
      exact ⟨ι (f, β), hsub ⟨hfW₁, hβW₂⟩, mem_range_self _⟩
    | coe β =>
      exact ⟨ι (f, β), hxU, mem_range_self _⟩
  refine ⟨fun g ↦ ?_⟩
  obtain ⟨⟨M, hM⟩, ⟨m, hm⟩⟩ := isBounded_image_prod_omegaOne (g.comp ⟨ι, hι⟩)
  refine ⟨⟨M, ?_⟩, ⟨m, ?_⟩⟩
  · rintro _ ⟨x, rfl⟩
    have hcl : g x ∈ closure (g '' range ι) :=
      image_closure_subset_closure_image g.continuous
        ⟨x, by rw [hdense.closure_eq]; exact mem_univ x, rfl⟩
    have hsub : closure (g '' range ι) ⊆ Iic M :=
      closure_minimal (by rintro _ ⟨_, ⟨p, rfl⟩, rfl⟩; exact hM ⟨p, rfl⟩) isClosed_Iic
    exact hsub hcl
  · rintro _ ⟨x, rfl⟩
    have hcl : g x ∈ closure (g '' range ι) :=
      image_closure_subset_closure_image g.continuous
        ⟨x, by rw [hdense.closure_eq]; exact mem_univ x, rfl⟩
    have hsub : closure (g '' range ι) ⊆ Ici m :=
      closure_minimal (by rintro _ ⟨_, ⟨p, rfl⟩, rfl⟩; exact hm ⟨p, rfl⟩) isClosed_Ici
    exact hsub hcl

/-- `Space` is not countably metacompact, because Rudin's Dowker space embeds as a closed
subspace. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Space := by
  intro hcm
  let topSlice : Z → Space := fun z ↦ ⟨(emb z, ∞), Or.inr ⟨z, rfl⟩⟩
  have hcl : IsClosedEmbedding topSlice := by
    have hemb : IsEmbedding topSlice := by
      have h1 : IsEmbedding (fun z : Z ↦ (emb z, (∞ : OnePoint OmegaOne))) :=
        IsEmbedding.of_comp (g := Prod.fst) (isEmbedding_emb.continuous.prodMk continuous_const)
          continuous_fst isEmbedding_emb
      exact IsEmbedding.subtypeVal.of_comp_iff.mp h1
    refine ⟨hemb, ?_⟩
    have heq : range topSlice = {p : Space | p.val.2 = ∞} := by
      ext ⟨⟨f, α⟩, hmem⟩
      constructor
      · rintro ⟨z, hz⟩
        exact (congrArg (fun p : Space ↦ p.val.2) hz).symm
      · intro hα
        change α = ∞ at hα
        rcases hmem with hne | ⟨z, hz⟩
        · exact (hne hα).elim
        · exact ⟨z, Subtype.ext (Prod.ext hz hα.symm)⟩
    rw [heq]
    exact isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const
  have hZcm : CountablyMetacompactSpace Z := by
    refine ⟨fun U hUcnt hUo hUcov ↦ ?_⟩
    have hopen_exists : ∀ u ∈ U, ∃ W : Set Space, IsOpen W ∧ topSlice ⁻¹' W = u := fun u hu ↦
      isOpen_induced_iff.mp (hcl.isInducing.isOpen_iff.mp (hUo u hu))
    choose W hWo hWpre using hopen_exists
    let V' : Set (Set Space) := insert (range topSlice)ᶜ (range fun u : U ↦ W u.val u.property)
    have hV'cnt : V'.Countable := by
      have : Countable U := hUcnt.to_subtype
      exact (countable_range _).insert _
    have hV'o : ∀ v ∈ V', IsOpen v := by
      rintro v (rfl | ⟨u, rfl⟩)
      · exact hcl.isClosed_range.isOpen_compl
      · exact hWo u.val u.property
    have hV'cov : ⋃₀ V' = univ := by
      refine eq_univ_of_forall fun p ↦ ?_
      by_cases hp : p ∈ range topSlice
      · obtain ⟨z, rfl⟩ := hp
        obtain ⟨u, huU, hzu⟩ := mem_sUnion.mp (hUcov ▸ mem_univ z)
        refine mem_sUnion.mpr ⟨W u huU, Or.inr ⟨⟨u, huU⟩, rfl⟩, ?_⟩
        rw [← mem_preimage, hWpre u huU]
        exact hzu
      · exact mem_sUnion.mpr ⟨(range topSlice)ᶜ, Or.inl rfl, hp⟩
    obtain ⟨R, hRo, hRcov, hRpf, hRref⟩ := hcm.pointFinite_refinement V' hV'cnt hV'o hV'cov
    refine ⟨(fun r ↦ topSlice ⁻¹' r) '' {r ∈ R | (topSlice ⁻¹' r).Nonempty}, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨r, ⟨hrR, _⟩, rfl⟩
      exact (hRo r hrR).preimage hcl.continuous
    · refine eq_univ_of_forall fun z ↦ ?_
      obtain ⟨r, hrR, hzr⟩ := mem_sUnion.mp (hRcov ▸ mem_univ (topSlice z))
      exact mem_sUnion.mpr ⟨topSlice ⁻¹' r, ⟨r, ⟨hrR, z, hzr⟩, rfl⟩, hzr⟩
    · intro z
      refine Set.Finite.of_finite_image (f := Subtype.val) ?_ Subtype.val_injective.injOn
      refine ((hRpf (topSlice z)).image (fun r : R ↦ topSlice ⁻¹' r.val)).subset ?_
      rintro _ ⟨⟨u, ⟨r, ⟨hrR, _⟩, rfl⟩⟩, hzu, rfl⟩
      exact ⟨⟨r, hrR⟩, hzu, rfl⟩
    · rintro _ ⟨r, ⟨hrR, z, hzr⟩, rfl⟩
      obtain ⟨v, hvV', hrv⟩ := hRref r hrR
      rcases hvV' with rfl | ⟨u, rfl⟩
      · exact (hrv hzr (mem_range_self z)).elim
      · refine ⟨u.val, u.property, ?_⟩
        rw [← hWpre u.val u.property]
        exact preimage_mono hrv
  have : CountablyParacompactSpace Z := countablyParacompactSpace_of_normal_countablyMetacompact
  exact RudinDowker.not_countablyParacompactSpace this

end TopologyByExample.PseudocompactNonCountablyMetacompact
