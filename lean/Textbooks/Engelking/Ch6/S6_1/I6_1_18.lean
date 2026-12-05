import Engelking.Glossary.Ch6
import Engelking.Ch3.S3_1.I3_1_5
import Engelking.Ch3.S3_1.I3_1_9
import Engelking.Ch6.S6_1.I6_1_8
open Set Topology
namespace Engelking

universe u v

/-- Auxiliary form of 6.1.18 for a compact Hausdorff space `K`. A downward directed family of
closed connected subsets of `K` has a connected intersection. This follows the book's argument:
a separation of the intersection by two disjoint open sets is pushed down to a finite stage
(3.1.5) and then contradicts the connectedness of that stage. -/
private theorem isPreconnected_iInter_of_directed_closed {K : Type u} [TopologicalSpace K]
    {S : Type v} [Nonempty S] (hK : Engelking.IsCompactSpace K) (F : S → Set K)
    (hF : ∀ s, IsClosed (F s)) (hFc : ∀ s, IsPreconnected (F s))
    (hdir : ∀ s₁ s₂ : S, ∃ s₃ : S, F s₃ ⊆ F s₁ ∩ F s₂) :
    IsPreconnected (⋂ s, F s) := by
  classical
  obtain ⟨hT2, hCS⟩ := Engelking.isCompactSpace_iff.1 hK
  have := hT2
  have := hCS
  -- A finite subfamily is dominated by a single member of the family.
  have hfin : ∀ T : Finset S, ∃ s : S, F s ⊆ ⋂ t ∈ T, F t := by
    intro T
    induction T using Finset.induction_on with
    | empty => exact ⟨Classical.arbitrary S, by simp⟩
    | @insert a T ha ih =>
      obtain ⟨s, hs⟩ := ih
      obtain ⟨s', hs'⟩ := hdir a s
      refine ⟨s', fun x hx => ?_⟩
      rw [Finset.set_biInter_insert]
      obtain ⟨h1, h2⟩ := hs' hx
      exact ⟨h1, hs h2⟩
  intro U V hU hV hsub hUne hVne
  obtain ⟨a, haC, haU⟩ := hUne
  obtain ⟨b, hbC, hbV⟩ := hVne
  by_contra hne
  -- The book's closed sets `X₁`, `X₂`: the parts of the intersection on either side.
  have hA_closed : IsClosed ((⋂ s, F s) ∩ Vᶜ) :=
    (isClosed_iInter hF).inter hV.isClosed_compl
  have hB_closed : IsClosed ((⋂ s, F s) ∩ Uᶜ) :=
    (isClosed_iInter hF).inter hU.isClosed_compl
  have hAB : Disjoint ((⋂ s, F s) ∩ Vᶜ) ((⋂ s, F s) ∩ Uᶜ) := by
    rw [Set.disjoint_left]
    rintro x ⟨hxC, hxV⟩ ⟨_, hxU⟩
    rcases hsub hxC with h | h
    · exact hxU h
    · exact hxV h
  -- Disjoint closed sets in a normal space are separated by disjoint open sets (3.1.9).
  obtain ⟨U₁, U₂, hU₁, hU₂, hA₁, hB₂, hd⟩ := normal_separation hA_closed hB_closed hAB
  have hcov : (⋂ s, F s) ⊆ U₁ ∪ U₂ := by
    intro x hx
    by_cases hxU : x ∈ U
    · exact Or.inl (hA₁ ⟨hx, fun hxV => hne ⟨x, hx, hxU, hxV⟩⟩)
    · have hxV : x ∈ V := (hsub hx).resolve_left hxU
      exact Or.inr (hB₂ ⟨hx, hxU⟩)
  -- By compactness (3.1.5) finitely many members already lie inside `U₁ ∪ U₂`.
  obtain ⟨T, hT⟩ := exists_finset_iInter_subset_of_compactSpace (hU₁.union hU₂) hK F hF hcov
  obtain ⟨s, hs⟩ := hfin T
  have hFsub : F s ⊆ U₁ ∪ U₂ := hs.trans hT
  have haA : a ∈ (⋂ s, F s) ∩ Vᶜ := ⟨haC, fun haV => hne ⟨a, haC, haU, haV⟩⟩
  have hbB : b ∈ (⋂ s, F s) ∩ Uᶜ := ⟨hbC, fun hbU => hne ⟨b, hbC, hbU, hbV⟩⟩
  have haF : a ∈ F s := (Set.mem_iInter.1 haC) s
  have hbF : b ∈ F s := (Set.mem_iInter.1 hbC) s
  -- The connected set `F s` meets both `U₁` and `U₂` but lies in their union: contradiction.
  obtain ⟨x, hxF, hx1, hx2⟩ :=
    hFc s U₁ U₂ hU₁ hU₂ hFsub ⟨a, haF, hA₁ haA⟩ ⟨b, hbF, hB₂ hbB⟩
  exact Set.disjoint_left.1 hd hx1 hx2

/-- Engelking 6.1.18. Let `(C s)_{s ∈ S}` be a family of continua, each a subspace of the space `X`.
If the family is directed by inclusion reversed, i.e. any two members contain a third one, then the
intersection of the family is a continuum. The index set is assumed nonempty, as the book's proof
fixes some `s₀ ∈ S`. -/
theorem isContinuum_iInter_of_directed_superset {X : Type u} [TopologicalSpace X]
    {S : Type v} [Nonempty S] (C : S → Set X)
    (hC : ∀ s : S, IsContinuum ↥(C s))
    (hdir : ∀ s₁ s₂ : S, ∃ s₃ : S, C s₃ ⊆ C s₁ ∩ C s₂) :
    IsContinuum ↥(⋂ s : S, C s) := by
  -- Reduction to compact `X`: fix `s₀` and replace each `C s` by some `C (σ s) ⊆ C s₀ ∩ C s`.
  have s₀ : S := Classical.arbitrary S
  choose σ hσ using fun s : S => hdir s₀ s
  have hT2 : T2Space ↥(C s₀) := (isContinuum_iff.1 (hC s₀)).1
  have hCS : CompactSpace ↥(C s₀) := (isContinuum_iff.1 (hC s₀)).2.1
  have hK : Engelking.IsCompactSpace ↥(C s₀) := Engelking.isCompactSpace_iff.2 ⟨hT2, hCS⟩
  -- The members of the reduced family, viewed as closed subsets of the compact space `C s₀`.
  have himg : ∀ s : S, (Subtype.val : C s₀ → X) '' ((Subtype.val : C s₀ → X) ⁻¹' C (σ s))
      = C (σ s) := by
    intro s
    rw [Subtype.image_preimage_coe]
    exact inter_eq_right.2 (fun x hx => (hσ s hx).1)
  have hFcl : ∀ s : S, IsClosed ((Subtype.val : C s₀ → X) ⁻¹' C (σ s)) := by
    intro s
    have hcpt : IsCompact (C (σ s)) :=
      isCompact_iff_compactSpace.2 (isContinuum_iff.1 (hC (σ s))).2.1
    have : IsCompact ((Subtype.val : C s₀ → X) ⁻¹' C (σ s)) := by
      rw [Topology.IsEmbedding.subtypeVal.isCompact_iff, himg s]
      exact hcpt
    exact this.isClosed
  have hFc : ∀ s : S, IsPreconnected ((Subtype.val : C s₀ → X) ⁻¹' C (σ s)) := by
    intro s
    have hpre : IsPreconnected (C (σ s)) :=
      isPreconnected_iff_preconnectedSpace.2 (isContinuum_iff.1 (hC (σ s))).2.2
    exact Topology.IsInducing.subtypeVal.isPreconnected_image.1 (by rw [himg s]; exact hpre)
  have hdirF : ∀ s₁ s₂ : S, ∃ s₃ : S,
      (Subtype.val : C s₀ → X) ⁻¹' C (σ s₃) ⊆
        ((Subtype.val : C s₀ → X) ⁻¹' C (σ s₁)) ∩ ((Subtype.val : C s₀ → X) ⁻¹' C (σ s₂)) := by
    intro s₁ s₂
    obtain ⟨s₃, h₃⟩ := hdir (σ s₁) (σ s₂)
    refine ⟨s₃, fun x hx => ?_⟩
    have hx' : (x : X) ∈ C s₃ := (hσ s₃ hx).2
    have := h₃ hx'
    exact ⟨this.1, this.2⟩
  -- The connectedness of the intersection in `C s₀`.
  have hD : IsPreconnected (⋂ s, (Subtype.val : C s₀ → X) ⁻¹' C (σ s)) :=
    isPreconnected_iInter_of_directed_closed (F := fun s => (Subtype.val : C s₀ → X) ⁻¹' C (σ s))
      hK (fun s => hFcl s) (fun s => hFc s) hdirF
  -- The intersections of the two families agree.
  have hInter : (⋂ s, C (σ s)) = ⋂ s, C s := by
    apply Set.Subset.antisymm
    · intro x hx
      exact mem_iInter.2 fun s => ((hσ s) (mem_iInter.1 hx s)).2
    · intro x hx
      exact mem_iInter.2 fun s => mem_iInter.1 hx (σ s)
  have hsetD : (⋂ s, (Subtype.val : C s₀ → X) ⁻¹' C (σ s))
      = (Subtype.val : C s₀ → X) ⁻¹' (⋂ s, C s) := by
    rw [← Set.preimage_iInter, hInter]
  have himage : (Subtype.val : C s₀ → X) '' (⋂ s, (Subtype.val : C s₀ → X) ⁻¹' C (σ s))
      = ⋂ s, C s := by
    rw [hsetD, Subtype.image_preimage_coe]
    exact inter_eq_right.2 (Set.iInter_subset C s₀)
  -- Transport preconnectedness and compactness back to `X`.
  have hpre : IsPreconnected (⋂ s, C s) := by
    rw [← himage]
    exact hD.image _ continuous_subtype_val.continuousOn
  have hcpt : IsCompact (⋂ s, C s) := by
    have := ((isClosed_iInter hFcl).isCompact).image (continuous_subtype_val)
    rw [himage] at this
    exact this
  -- Hausdorffness is inherited from `C s₀` through the embedding of `⋂ s, C s`.
  have hsub : (⋂ s, C s) ⊆ C s₀ := Set.iInter_subset C s₀
  have hemb : Topology.IsEmbedding (Set.inclusion hsub) :=
    (Topology.IsEmbedding.of_comp_iff Topology.IsEmbedding.subtypeVal).1
      Topology.IsEmbedding.subtypeVal
  have : T2Space ↥(⋂ s, C s) := hemb.t2Space
  exact isContinuum_iff.2
    ⟨inferInstance, isCompact_iff_compactSpace.1 hcpt, isPreconnected_iff_preconnectedSpace.1 hpre⟩

end Engelking
