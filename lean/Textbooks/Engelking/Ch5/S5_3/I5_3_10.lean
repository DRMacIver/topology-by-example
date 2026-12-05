import Engelking.Glossary.Ch5
import Engelking.Ch1.S1_5.I1_5_18
import Engelking.Ch5.S5_1.I5_1_11
import Engelking.Ch5.S5_2.I5_2_6
import Engelking.Ch5.S5_3.I5_3_9
open Set Topology
namespace Engelking

universe u

/-! ### Auxiliary notions: meeting, chains and classes of a family of sets -/

section Aux

variable {X : Type u}

/-- Two members of a family `𝒜` that meet. -/
private abbrev meetRel (𝒜 : Set (Set X)) (E F : Set X) : Prop :=
  E ∈ 𝒜 ∧ F ∈ 𝒜 ∧ (E ∩ F).Nonempty

/-- The class of `G` in `𝒜`: the members reachable from `G` by a chain of meeting steps. -/
private abbrev compOf (𝒜 : Set (Set X)) (G : Set X) : Set (Set X) :=
  {E | E ∈ 𝒜 ∧ Relation.ReflTransGen (meetRel 𝒜) G E}

private lemma meetRel_symm {𝒜 : Set (Set X)} {E F : Set X} (h : meetRel 𝒜 E F) :
    meetRel 𝒜 F E :=
  ⟨h.2.1, h.1, by rw [Set.inter_comm]; exact h.2.2⟩

private lemma rtg_symm {𝒜 : Set (Set X)} {E F : Set X}
    (h : Relation.ReflTransGen (meetRel 𝒜) E F) : Relation.ReflTransGen (meetRel 𝒜) F E := by
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | tail _ hbc ih => exact Relation.ReflTransGen.head (meetRel_symm hbc) ih

private lemma compOf_eq_of_rtg {𝒜 : Set (Set X)} {G E : Set X}
    (h : Relation.ReflTransGen (meetRel 𝒜) G E) : compOf 𝒜 E = compOf 𝒜 G := by
  ext F
  exact ⟨fun hF => ⟨hF.1, h.trans hF.2⟩, fun hF => ⟨hF.1, (rtg_symm h).trans hF.2⟩⟩

private lemma compOf_mem_self {𝒜 : Set (Set X)} {G : Set X} (hG : G ∈ 𝒜) : G ∈ compOf 𝒜 G :=
  ⟨hG, Relation.ReflTransGen.refl⟩

private lemma compOf_eq_of_inter {𝒜 : Set (Set X)} {G H : Set X} {x : X}
    (hx1 : x ∈ ⋃₀ compOf 𝒜 G) (hx2 : x ∈ ⋃₀ compOf 𝒜 H) : compOf 𝒜 G = compOf 𝒜 H := by
  obtain ⟨E, hE, hxE⟩ := hx1
  obtain ⟨F, hF, hxF⟩ := hx2
  have hEF : meetRel 𝒜 E F := ⟨hE.1, hF.1, ⟨x, hxE, hxF⟩⟩
  exact (compOf_eq_of_rtg (hE.2.tail hEF)).symm.trans (compOf_eq_of_rtg hF.2)

private lemma rtg_restrict {𝒜 : Set (Set X)} {G A B : Set X} (hA : A ∈ compOf 𝒜 G)
    (h : Relation.ReflTransGen (meetRel 𝒜) A B) :
    Relation.ReflTransGen (meetRel (compOf 𝒜 G)) A B := by
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | @tail b c hab hbc ih =>
    have hb : b ∈ compOf 𝒜 G := ⟨hbc.1, hA.2.trans hab⟩
    have hc : c ∈ compOf 𝒜 G := ⟨hbc.2.1, hA.2.trans (hab.tail hbc)⟩
    exact Relation.ReflTransGen.tail ih ⟨hb, hc, hbc.2.2⟩

private lemma isChainFromTo_of_rtg {𝒟 : Set (Set X)} {A B : Set X} (hA : A ∈ 𝒟)
    (h : Relation.ReflTransGen (meetRel 𝒟) A B) : IsChainFromTo 𝒟 A B := by
  induction h with
  | refl => exact isChainFromTo_self hA
  | @tail b c _ hbc ih =>
    obtain ⟨l, hmem, hhead, hlast, hch⟩ := ih
    refine ⟨l ++ [c], ?_, ?_, ?_, ?_⟩
    · intro D hD
      rcases List.mem_append.1 hD with hD | hD
      · exact hmem D hD
      · rw [List.mem_singleton.1 hD]
        exact hbc.2.1
    · cases l with
      | nil => simp at hhead
      | cons x xs => simpa using hhead
    · simp
    · rw [List.isChain_append]
      refine ⟨hch, List.isChain_singleton _, ?_⟩
      intro x hx y hy
      rw [hlast] at hx
      obtain rfl : b = x := by simpa using hx
      obtain rfl : c = y := by simpa using hy
      exact hbc.2.2

private lemma isConnectedFamily_compOf {𝒜 : Set (Set X)} {G : Set X} :
    IsConnectedFamily (compOf 𝒜 G) := by
  unfold IsConnectedFamily
  intro A hA B hB
  exact isChainFromTo_of_rtg hA (rtg_restrict hA ((rtg_symm hA.2).trans hB.2))

private lemma isStarCountableSet_mono {𝒜 𝒟 : Set (Set X)} (h : IsStarCountableSet 𝒜)
    (hsub : 𝒟 ⊆ 𝒜) : IsStarCountableSet 𝒟 := by
  unfold IsStarCountableSet IsStarCountable at h ⊢
  intro D0
  have hinj : Function.Injective (fun E : ↥𝒟 => (⟨E.1, hsub E.2⟩ : ↥𝒜)) :=
    fun a b hab => Subtype.ext (congrArg (fun z : ↥𝒜 => z.1) hab)
  exact Set.Countable.mono (fun E hE => hE) ((h ⟨D0.1, hsub D0.2⟩).preimage hinj)

private lemma countable_compOf {𝒜 : Set (Set X)} (hstar : IsStarCountableSet 𝒜) (G : Set X) :
    (compOf 𝒜 G).Countable :=
  countable_of_isConnectedFamily_of_isStarCountableSet _ isConnectedFamily_compOf
    (isStarCountableSet_mono hstar fun _ hE => hE.1)

private lemma isStarCountableSet_range {S : Type u} {B : S → Set X} (h : IsStarCountable B) :
    IsStarCountableSet (range B) := by
  unfold IsStarCountableSet IsStarCountable
  unfold IsStarCountable at h
  intro D0
  obtain ⟨t0, ht0⟩ := D0.2
  refine Set.Countable.mono ?_ (((h t0)).image (fun t => (⟨B t, t, rfl⟩ : ↥(range B))))
  intro E hE
  obtain ⟨t, ht⟩ := E.2
  refine ⟨t, ?_, Subtype.ext ht⟩
  show (B t ∩ B t0).Nonempty
  rw [ht, ht0]
  exact hE

private lemma sUnion_eq_iUnion_sub {𝒟 : Set (Set X)} : ⋃₀ 𝒟 = ⋃ E : ↥𝒟, E.1 := by
  ext x
  constructor
  · rintro ⟨E, hE, hx⟩
    exact Set.mem_iUnion.2 ⟨⟨E, hE⟩, hx⟩
  · intro hx
    obtain ⟨E, hx⟩ := Set.mem_iUnion.1 hx
    exact ⟨E.1, E.2, hx⟩

private lemma compl_sUnion_compOf {𝒜 : Set (Set X)} (hcov : ⋃₀ 𝒜 = univ) (G : Set X) :
    (⋃₀ compOf 𝒜 G)ᶜ = ⋃₀ (𝒜 \ compOf 𝒜 G) := by
  ext x
  constructor
  · intro hx
    have hx' : x ∈ ⋃₀ 𝒜 := by rw [hcov]; exact Set.mem_univ x
    obtain ⟨E, hE, hxE⟩ := hx'
    exact ⟨E, ⟨hE, fun hEc => hx ⟨E, hEc, hxE⟩⟩, hxE⟩
  · rintro ⟨E, ⟨hE, hEc⟩, hxE⟩ hx
    obtain ⟨F, hF, hxF⟩ := hx
    have heq := compOf_eq_of_inter (G := E) (H := G) (x := x) ⟨E, compOf_mem_self hE, hxE⟩
      ⟨F, hF, hxF⟩
    have hEmem := compOf_mem_self hE
    rw [heq] at hEmem
    exact hEc hEmem

private lemma isOpen_sUnion_compOf {X : Type u} [TopologicalSpace X] {𝒜 : Set (Set X)}
    (hopen : ∀ E ∈ 𝒜, IsOpen E) (G : Set X) : IsOpen (⋃₀ compOf 𝒜 G) :=
  isOpen_sUnion fun _ hE => hopen _ hE.1

private lemma isClosed_sUnion_locallyFinite {X : Type u} [TopologicalSpace X] {S : Type u}
    {F : S → Set X} (hlf : LocallyFiniteFamily F) (hcl : ∀ s, IsClosed (F s))
    (𝒟 : Set (Set X)) (h𝒟 : 𝒟 ⊆ range F) : IsClosed (⋃₀ 𝒟) := by
  have hlf' : LocallyFiniteFamily (fun E : ↥𝒟 => E.1) := by
    intro x
    obtain ⟨U, hU, hfin⟩ := hlf x
    refine ⟨U, hU, Set.Finite.of_finite_image ?_ (fun a _ b _ hab => Subtype.ext hab)⟩
    refine (hfin.image F).subset ?_
    rintro _ ⟨E, hE, rfl⟩
    obtain ⟨s, hs⟩ := h𝒟 E.2
    exact ⟨s, show (U ∩ F s).Nonempty by rw [hs]; exact hE, hs⟩
  have hcl' : ∀ E : ↥𝒟, IsClosed E.1 := fun E => by
    obtain ⟨s, hs⟩ := h𝒟 E.2
    rw [← hs]
    exact hcl s
  rw [sUnion_eq_iUnion_sub]
  exact (locallyFiniteFamily_iff.1 hlf').isClosed_iUnion hcl'

end Aux

/-! ### Statements of the four implications -/

section Statements

variable (X : Type u) [TopologicalSpace X]

/-- The first refinement condition (closed, locally finite, star-finite). -/
private abbrev PropP1 : Prop :=
  ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
    ∃ (T : Type u) (B : T → Set X), IsClosedCover B ∧ IsRefinement B A ∧
      LocallyFiniteFamily B ∧ IsStarFinite B

/-- The second refinement condition (closed, locally finite, star-countable). -/
private abbrev PropP2 : Prop :=
  ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
    ∃ (T : Type u) (B : T → Set X), IsClosedCover B ∧ IsRefinement B A ∧
      LocallyFiniteFamily B ∧ IsStarCountable B

/-- The third refinement condition (open, star-countable). -/
private abbrev PropP3 : Prop :=
  ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
    ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ IsStarCountable B

end Statements

/-! ### Star-finite refinements, from closed to open -/

section Main

variable {X : Type u} [TopologicalSpace X]

/-- A star-finite open cover of a space in which every open cover is refined by one is locally
finite; the space is then paracompact (5.1.11). -/
private lemma isParacompact_of_sp (hX : IsRegularSpace X) (h : IsStronglyParacompact X) :
    IsParacompact X := by
  have h3 : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsCover B ∧ IsRefinement B A ∧ LocallyFiniteFamily B := by
    intro S A hA
    obtain ⟨T, B, hBo, hBr, hBs⟩ := h.2 S A hA
    exact ⟨T, B, hBo.1, hBr, IsStarFinite.locallyFiniteFamily_of_isOpenCover hBo hBs⟩
  have hiff := (tfae_paracompact_iff_openSigmaLocallyFinite_iff_locallyFinite_iff_closedLocallyFinite
    hX).out 3 1
  exact hiff.mp h3

private lemma isNormalSpace_of_isParacompact (h : IsParacompact X) : IsNormalSpace X := by
  obtain ⟨h2, hp⟩ := isParacompact_iff.1 h
  have : T2Space X := h2
  have : ParacompactSpace X := hp
  exact isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩

private lemma P1_of_SP (hX : IsRegularSpace X) (h : IsStronglyParacompact X) : PropP1 X := by
  intro S A hA
  have hN : IsNormalSpace X := isNormalSpace_of_isParacompact (isParacompact_of_sp hX h)
  obtain ⟨T, B, hBo, hBr, hBs⟩ := h.2 S A hA
  obtain ⟨V, hVo, hVcl⟩ :=
    exists_isOpenCover_closure_subset_of_pointFinite hN B hBo hBs.pointFinite
  have hLFB : LocallyFiniteFamily B := IsStarFinite.locallyFiniteFamily_of_isOpenCover hBo hBs
  refine ⟨T, fun t => closure (V t), ⟨?_, fun t => isClosed_closure⟩, ?_, ?_, ?_⟩
  · refine Set.eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ t, V t := by rw [hVo.1]; exact Set.mem_univ x
    obtain ⟨t, hxt⟩ := Set.mem_iUnion.1 hx
    exact Set.mem_iUnion.2 ⟨t, subset_closure hxt⟩
  · intro t
    obtain ⟨s, hs⟩ := hBr t
    exact ⟨s, (hVcl t).trans hs⟩
  · intro x
    obtain ⟨U, hU, hfin⟩ := hLFB x
    refine ⟨U, hU, hfin.subset fun t ht => ?_⟩
    obtain ⟨y, hy1, hy2⟩ := ht
    exact ⟨y, hy1, hVcl t hy2⟩
  · unfold IsStarFinite
    intro t0
    refine (hBs t0).subset fun t ht => ?_
    obtain ⟨y, hy1, hy2⟩ := ht
    exact ⟨y, hVcl t hy1, hVcl t0 hy2⟩

private lemma P2_of_P1 (h : PropP1 X) : PropP2 X := by
  intro S A hA
  obtain ⟨T, B, hBc, hBr, hBl, hBs⟩ := h S A hA
  refine ⟨T, B, hBc, hBr, hBl, ?_⟩
  unfold IsStarCountable
  exact fun s0 => (hBs s0).countable

end Main

/-! ### From star-countable closed refinements to star-countable open refinements (iii to iv) -/

section IIIToIV

variable {X : Type u} [TopologicalSpace X]

/-- Engelking's book argument: the components of a closed, locally finite, star-countable
refinement are clopen; each component gets one open piece inside a member of the cover. -/
private lemma iii_to_iv {S T : Type u} (U : S → Set X) (hU : IsOpenCover U)
    (F : T → Set X) (hF : IsClosedCover F) (hR : IsRefinement F U)
    (hlf : LocallyFiniteFamily F) (hstar : IsStarCountable F) :
    ∃ (T' : Type u) (B : T' → Set X), IsOpenCover B ∧ IsRefinement B U ∧ IsStarCountable B := by
  have hcov : ⋃₀ range F = univ := by rw [Set.sUnion_range]; exact hF.1
  have hst : IsStarCountableSet (range F) := isStarCountableSet_range hstar
  have hR' : ∀ t, ∃ s, F t ⊆ U s := hR
  choose σ hσ using hR'
  let tG : ↥(range F) → T := fun G => Classical.choose G.2
  have htG : ∀ G : ↥(range F), F (tG G) = G.1 := fun G => Classical.choose_spec G.2
  have hopen : ∀ G : Set X, IsOpen (⋃₀ compOf (range F) G) := by
    intro G
    refine isClosed_compl_iff.1 ?_
    rw [compl_sUnion_compOf hcov G]
    exact isClosed_sUnion_locallyFinite hlf (fun s => hF.2 s) _ (fun E hE => hE.1)
  refine ⟨↥(range F), fun G => (⋃₀ compOf (range F) G.1) ∩ U (σ (tG G)), ⟨?_, ?_⟩, ?_, ?_⟩
  · refine Set.eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ t, F t := by rw [hF.1]; exact Set.mem_univ x
    obtain ⟨t, hxt⟩ := Set.mem_iUnion.1 hx
    have hG : F t ∈ range F := ⟨t, rfl⟩
    have hxG : x ∈ F (tG ⟨F t, hG⟩) := by rw [htG]; exact hxt
    exact Set.mem_iUnion.2 ⟨⟨F t, hG⟩, ⟨⟨F t, compOf_mem_self hG, hxt⟩, hσ _ hxG⟩⟩
  · intro G
    exact (hopen G.1).inter (hU.2 _)
  · exact fun G => ⟨σ (tG G), fun x hx => hx.2⟩
  · unfold IsStarCountable
    intro G0
    refine Set.Countable.mono ?_ ((countable_compOf hst G0.1).preimage Subtype.val_injective)
    intro G hG
    obtain ⟨x, hx1, hx2⟩ := hG
    have hx1' : x ∈ ⋃₀ compOf (range F) G.1 := hx1.1
    have hx2' : x ∈ ⋃₀ compOf (range F) G0.1 := hx2.1
    have heq : compOf (range F) G.1 = compOf (range F) G0.1 :=
      compOf_eq_of_inter hx1' hx2'
    show G.1 ∈ compOf (range F) G0.1
    rw [← heq]
    exact compOf_mem_self G.2

end IIIToIV

private lemma P3_of_P2 {X : Type u} [TopologicalSpace X] (h : PropP2 X) : PropP3 X := by
  intro S A hA
  obtain ⟨T, B, hBc, hBr, hBl, hBs⟩ := h S A hA
  exact iii_to_iv A hA B hBc hBr hBl hBs

/-! ### From open star-countable refinements back to strong paracompactness (iv to i) -/

section IVToI

variable {X : Type u} [TopologicalSpace X]

/-- Given a countable family `ℱ` of open sets whose union `C` is clopen, and `X` countably
paracompact and normal, the union `C` has an open star-finite refinement by sets each lying in some
member of `ℱ`. -/
private lemma exists_starFinite_refinement_of_clopen (hN : IsNormalSpace X)
    (hcp : IsCountablyParacompact X) (ℱ : Set (Set X)) (hℱc : ℱ.Countable)
    (hℱo : ∀ E ∈ ℱ, IsOpen E) (hO : IsOpen (⋃₀ ℱ)) (hC : IsClosed (⋃₀ ℱ)) :
    ∃ (T : Type u) (B : T → Set X), (∀ t, IsOpen (B t)) ∧ (⋃ t, B t) = ⋃₀ ℱ ∧
      (∀ t, ∃ E ∈ ℱ, B t ⊆ E) ∧ IsStarFinite B := by
  have : Countable ↥ℱ := hℱc.to_subtype
  let A : Option ↥ℱ → Set X := fun o => o.elim (⋃₀ ℱ)ᶜ (fun E => E.1)
  have hAcov : IsOpenCover A := by
    refine ⟨Set.eq_univ_of_forall fun x => ?_, fun o => ?_⟩
    · by_cases hx : x ∈ ⋃₀ ℱ
      · obtain ⟨E, hE, hxE⟩ := hx
        exact Set.mem_iUnion.2 ⟨some ⟨E, hE⟩, hxE⟩
      · exact Set.mem_iUnion.2 ⟨none, hx⟩
    · cases o with
      | none => exact isOpen_compl_iff.2 hC
      | some E => exact hℱo E.1 E.2
  have hcpiff := (countablyParacompact_tfae_of_isNormalSpace hN).out 1 2
  obtain ⟨T, B, hBo, hBr, hBs⟩ := hcpiff.mp hcp (Option ↥ℱ) inferInstance A hAcov
  refine ⟨{t : T // (B t ∩ ⋃₀ ℱ).Nonempty}, fun t => B t.1 ∩ ⋃₀ ℱ,
    fun t => (hBo.2 t.1).inter hO, ?_, ?_, ?_⟩
  · ext x
    constructor
    · intro hx'
      obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hx'
      exact ht.2
    · intro hx
      have hx' : x ∈ ⋃ t, B t := by rw [hBo.1]; exact Set.mem_univ x
      obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hx'
      exact Set.mem_iUnion.2 ⟨⟨t, ⟨x, ht, hx⟩⟩, ⟨ht, hx⟩⟩
  · intro t
    obtain ⟨s, hs⟩ := hBr t.1
    cases s with
    | none =>
      exfalso
      obtain ⟨x, hx1, hx2⟩ := t.2
      have hx3 : x ∈ (⋃₀ ℱ)ᶜ := hs hx1
      exact hx3 hx2
    | some E => exact ⟨E.1, E.2, fun x hx => hs hx.1⟩
  · unfold IsStarFinite
    intro t0
    have hfin : ((Subtype.val : {t : T // (B t ∩ ⋃₀ ℱ).Nonempty} → T) ⁻¹'
        {s : T | (B s ∩ B t0.1).Nonempty}).Finite :=
      Set.Finite.preimage (fun a _ b _ hab => Subtype.ext hab) (hBs t0.1)
    refine hfin.subset ?_
    intro t ht
    obtain ⟨x, hx1, hx2⟩ := ht
    exact ⟨x, hx1.1, hx2.1⟩

end IVToI

/-! ### Assembling the equivalences -/

section Final

variable {X : Type u} [TopologicalSpace X]

private lemma isClosed_sUnion_compOf {𝒜 : Set (Set X)} (hopen : ∀ E ∈ 𝒜, IsOpen E)
    (hcov : ⋃₀ 𝒜 = univ) (G : Set X) : IsClosed (⋃₀ compOf 𝒜 G) :=
  isOpen_compl_iff.1 (by
    rw [compl_sUnion_compOf hcov G]
    exact isOpen_sUnion fun _ hE => hopen _ hE.1)

/-- Open star-countable refinements give σ-locally finite open refinements, hence paracompactness
(via 5.1.11). The members of a component are separated by an injective enumeration `g`. -/
private lemma isParacompact_of_iv (hX : IsRegularSpace X)
    (hiv : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ IsStarCountable B) :
    IsParacompact X := by
  classical
  have key : ∀ K : Set (Set X), ∃ g : Set X → ℕ, K.Countable → Set.InjOn g K := by
    intro K
    by_cases hK : K.Countable
    · have : Countable K := hK.to_subtype
      obtain ⟨f, hf⟩ := Countable.exists_injective_nat K
      refine ⟨fun x => if h : x ∈ K then f ⟨x, h⟩ else 0, fun _ => ?_⟩
      intro x hx y hy hxy
      have hx' : (if h : x ∈ K then f ⟨x, h⟩ else 0) = f ⟨x, hx⟩ := by simp [hx]
      have hy' : (if h : y ∈ K then f ⟨y, h⟩ else 0) = f ⟨y, hy⟩ := by simp [hy]
      exact congrArg Subtype.val (hf (hx'.symm.trans (hxy.trans hy')))
    · exact ⟨fun _ => 0, fun h => absurd h hK⟩
  choose g hg using key
  have hσ : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧
        IsSigmaLocallyFiniteFamily B := by
    intro S A hA
    obtain ⟨T, V, hVo, hVr, hVs⟩ := hiv S A hA
    have hstar : IsStarCountableSet (range V) := isStarCountableSet_range hVs
    have hcov : ⋃₀ range V = univ := by rw [Set.sUnion_range]; exact hVo.1
    let n : ↥(range V) → ℕ := fun E => g (compOf (range V) E.1) E.1
    have hcovB : (⋃ E : ↥(range V), E.1) = univ := by
      rw [← sUnion_eq_iUnion_sub]
      exact hcov
    refine ⟨↥(range V), fun E => E.1, ⟨hcovB, ?_⟩, ?_, ?_⟩
    · intro E
      obtain ⟨t, ht⟩ := E.2
      show IsOpen E.1
      rw [← ht]
      exact hVo.2 t
    · intro E
      obtain ⟨t, ht⟩ := E.2
      obtain ⟨s, hs⟩ := hVr t
      refine ⟨s, ?_⟩
      show E.1 ⊆ A s
      rw [← ht]
      exact hs
    · unfold IsSigmaLocallyFiniteFamily
      refine ⟨fun k => {E | n E = k}, fun k => ?_, fun E => ⟨n E, rfl⟩⟩
      intro x
      have hxU : x ∈ ⋃₀ range V := by
        rw [hcov]
        exact Set.mem_univ x
      obtain ⟨W, ⟨t0, rfl⟩, hxW⟩ := hxU
      refine ⟨V t0, ⟨hVo.2 t0, hxW⟩, Set.Subsingleton.finite ?_⟩
      intro s1 hs1 s2 hs2
      have h1 : (V t0 ∩ s1.1.1).Nonempty := hs1
      have h2 : (V t0 ∩ s2.1.1).Nonempty := hs2
      have hE1 : s1.1.1 ∈ compOf (range V) (V t0) :=
        ⟨s1.1.2, Relation.ReflTransGen.single ⟨⟨t0, rfl⟩, s1.1.2, h1⟩⟩
      have hE2 : s2.1.1 ∈ compOf (range V) (V t0) :=
        ⟨s2.1.2, Relation.ReflTransGen.single ⟨⟨t0, rfl⟩, s2.1.2, h2⟩⟩
      have hc1 : compOf (range V) s1.1.1 = compOf (range V) (V t0) :=
        compOf_eq_of_rtg (Relation.ReflTransGen.single ⟨⟨t0, rfl⟩, s1.1.2, h1⟩)
      have hc2 : compOf (range V) s2.1.1 = compOf (range V) (V t0) :=
        compOf_eq_of_rtg (Relation.ReflTransGen.single ⟨⟨t0, rfl⟩, s2.1.2, h2⟩)
      have hn1 : g (compOf (range V) s1.1.1) s1.1.1 = k := s1.2
      have hn2 : g (compOf (range V) s2.1.1) s2.1.1 = k := s2.2
      rw [hc1] at hn1
      rw [hc2] at hn2
      have hKc : (compOf (range V) (V t0)).Countable := countable_compOf hstar (V t0)
      have heq : s1.1.1 = s2.1.1 := hg _ hKc hE1 hE2 (hn1.trans hn2.symm)
      exact Subtype.ext (Subtype.ext heq)
  have hiff := (tfae_paracompact_iff_openSigmaLocallyFinite_iff_locallyFinite_iff_closedLocallyFinite
    hX).out 2 1
  exact hiff.mp hσ

/-- Given paracompactness, open star-countable refinements give open star-finite refinements: each
component (a clopen set) is handled by `exists_starFinite_refinement_of_clopen`, and different
components are disjoint. -/
private lemma starFinite_of_iv (hpara : IsParacompact X)
    (hiv : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ IsStarCountable B) :
    ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧ IsStarFinite B := by
  intro S A hA
  obtain ⟨T, V, hVo, hVr, hVs⟩ := hiv S A hA
  have hN : IsNormalSpace X := isNormalSpace_of_isParacompact hpara
  have hcp : IsCountablyParacompact X := hpara.isCountablyParacompact
  have hstar : IsStarCountableSet (range V) := isStarCountableSet_range hVs
  have hcov : ⋃₀ range V = univ := by rw [Set.sUnion_range]; exact hVo.1
  have hopen : ∀ E ∈ range V, IsOpen E := by
    rintro E ⟨t, rfl⟩
    exact hVo.2 t
  let 𝒦 : Set (Set (Set X)) := {K | ∃ G ∈ range V, K = compOf (range V) G}
  have hcls : ∀ K K' : ↥𝒦, ∀ x : X, x ∈ ⋃₀ K.1 → x ∈ ⋃₀ K'.1 → K = K' := by
    intro K K' x hx hx'
    obtain ⟨G, _, hKG⟩ := K.2
    obtain ⟨G', _, hK'G'⟩ := K'.2
    apply Subtype.ext
    rw [hKG, hK'G']
    rw [hKG] at hx
    rw [hK'G'] at hx'
    exact compOf_eq_of_inter hx hx'
  have hL : ∀ K : ↥𝒦, ∃ (T' : Type u) (B' : T' → Set X), (∀ t, IsOpen (B' t)) ∧
      (⋃ t, B' t) = ⋃₀ K.1 ∧ (∀ t, ∃ E ∈ K.1, B' t ⊆ E) ∧ IsStarFinite B' := by
    intro K
    obtain ⟨G, _, hKG⟩ := K.2
    rw [hKG]
    exact exists_starFinite_refinement_of_clopen hN hcp (compOf (range V) G)
      (countable_compOf hstar G) (fun E hE => hopen E hE.1)
      (isOpen_sUnion_compOf hopen G) (isClosed_sUnion_compOf hopen hcov G)
  choose T' B' hB' using hL
  refine ⟨Σ K : ↥𝒦, T' K, fun p => B' p.1 p.2, ⟨?_, fun p => (hB' p.1).1 p.2⟩, ?_, ?_⟩
  · refine Set.eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ t, V t := by
      rw [hVo.1]
      exact Set.mem_univ x
    obtain ⟨t, hxt⟩ := Set.mem_iUnion.1 hx
    let K0 : ↥𝒦 := ⟨compOf (range V) (V t), ⟨V t, ⟨t, rfl⟩, rfl⟩⟩
    have hxK0 : x ∈ ⋃₀ K0.1 := ⟨V t, compOf_mem_self ⟨t, rfl⟩, hxt⟩
    rw [← (hB' K0).2.1] at hxK0
    obtain ⟨t', ht'⟩ := Set.mem_iUnion.1 hxK0
    exact Set.mem_iUnion.2 ⟨⟨K0, t'⟩, ht'⟩
  · intro p
    obtain ⟨E, hE, hsub⟩ := (hB' p.1).2.2.1 p.2
    have hEV : E ∈ range V := by
      obtain ⟨G, _, hKG⟩ := p.1.2
      rw [hKG] at hE
      exact hE.1
    obtain ⟨t', rfl⟩ := hEV
    obtain ⟨s, hs⟩ := hVr t'
    exact ⟨s, hsub.trans hs⟩
  · unfold IsStarFinite
    rintro ⟨K0, t0⟩
    have hf := (hB' K0).2.2.2 t0
    refine (hf.image (Sigma.mk K0)).subset ?_
    rintro ⟨K, t⟩ ⟨x, hx1, hx2⟩
    have hxK : x ∈ ⋃₀ K.1 := by
      rw [← (hB' K).2.1]
      exact Set.mem_iUnion.2 ⟨t, hx1⟩
    have hxK0 : x ∈ ⋃₀ K0.1 := by
      rw [← (hB' K0).2.1]
      exact Set.mem_iUnion.2 ⟨t0, hx2⟩
    obtain rfl := hcls K K0 x hxK hxK0
    exact ⟨t, ⟨x, hx1, hx2⟩, rfl⟩

private lemma SP_of_P3 (hX : IsRegularSpace X) (h : PropP3 X) : IsStronglyParacompact X := by
  have hpara := isParacompact_of_iv hX h
  exact ⟨hpara.1, starFinite_of_iv hpara h⟩

end Final

/-- Engelking 5.3.10. For a regular space, strong paracompactness is equivalent to each of three
refinement conditions: closed refinements that are locally finite and star-finite, closed refinements
that are locally finite and star-countable, and open refinements that are star-countable. -/
theorem isStronglyParacompact_iff_of_isRegularSpace {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) :
    (IsStronglyParacompact X ↔
      ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ (T : Type u) (B : T → Set X), IsClosedCover B ∧ IsRefinement B A ∧
          LocallyFiniteFamily B ∧ IsStarFinite B) ∧
    (IsStronglyParacompact X ↔
      ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ (T : Type u) (B : T → Set X), IsClosedCover B ∧ IsRefinement B A ∧
          LocallyFiniteFamily B ∧ IsStarCountable B) ∧
    (IsStronglyParacompact X ↔
      ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B A ∧
          IsStarCountable B) := by
  refine ⟨⟨fun h => P1_of_SP hX h, fun h => SP_of_P3 hX (P3_of_P2 (P2_of_P1 h))⟩,
    ⟨fun h => P2_of_P1 (P1_of_SP hX h), fun h => SP_of_P3 hX (P3_of_P2 h)⟩,
    ⟨fun h => P3_of_P2 (P2_of_P1 (P1_of_SP hX h)), SP_of_P3 hX⟩⟩

end Engelking
