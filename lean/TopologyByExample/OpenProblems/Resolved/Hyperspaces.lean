/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
import Mathlib.Topology.Sets.VietorisTopology
import TopologyByExample.OpenProblems.Resolved.ContinuumTools
import Mathlib.Tactic

/-!
# Hyperspaces of a compact Hausdorff space

For a compact Hausdorff space `X`, the hyperspace of nonempty closed subsets and its subspace of
subcontinua are compact Hausdorff spaces, and the membership relation is closed. The set of all
subcontinua between two given subcontinua is connected. The usual proof of the last fact uses order
arcs; here it is deduced from boundary bumping, since a subcontinuum `M` properly contained in `D`
has arbitrarily small enlargements in `D`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Hyperspaces

variable {X : Type*} [TopologicalSpace X]

public theorem isOpen_subset {U : Set X} (hU : IsOpen U) :
    IsOpen {F : VietorisHyperspace X | F.val ⊆ U} := .basic _ (Or.inl ⟨U, hU, rfl⟩)

public theorem isOpen_meets {U : Set X} (hU : IsOpen U) :
    IsOpen {F : VietorisHyperspace X | (F.val ∩ U).Nonempty} := .basic _ (Or.inr ⟨U, hU, rfl⟩)

public theorem isClosed_subset {C : Set X} (hC : IsClosed C) :
    IsClosed {F : VietorisHyperspace X | F.val ⊆ C} := by
  rw [← isOpen_compl_iff]
  convert! isOpen_meets hC.isOpen_compl using 1
  ext F
  exact not_subset.trans ⟨fun ⟨x, h1, h2⟩ ↦ ⟨x, h1, h2⟩, fun ⟨x, h1, h2⟩ ↦ ⟨x, h1, h2⟩⟩

/-- Taking images under a continuous map is continuous. -/
public theorem continuous_of_image {Y : Type*} [TopologicalSpace Y] {f : X → Y} (hf : Continuous f)
    {g : VietorisHyperspace X → VietorisHyperspace Y} (hg : ∀ K, (g K).val = f '' K.val) :
    Continuous g := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · convert! isOpen_subset (hU.preimage hf) using 1
    ext K
    change (g K).val ⊆ U ↔ K.val ⊆ f ⁻¹' U
    rw [hg, image_subset_iff]
  · convert! isOpen_meets (hU.preimage hf) using 1
    ext K
    change ((g K).val ∩ U).Nonempty ↔ (K.val ∩ f ⁻¹' U).Nonempty
    rw [hg, ← image_inter_preimage, image_nonempty]

variable [CompactSpace X] [T2Space X]

private def toCompacts (F : VietorisHyperspace X) : TopologicalSpace.Compacts X :=
  ⟨F.val, F.property.1.isCompact⟩

private theorem isClosedEmbedding_toCompacts : IsClosedEmbedding (toCompacts (X := X)) := by
  have h1 : IsInducing (toCompacts (X := X)) := by
    refine ⟨?_⟩
    change _ = TopologicalSpace.induced _ (TopologicalSpace.induced _ _)
    rw [induced_compose]
    change _ = TopologicalSpace.induced _ (TopologicalSpace.generateFrom _)
    rw [induced_generateFrom_eq]
    change TopologicalSpace.generateFrom _ = _
    congr 1
    ext S
    constructor
    · rintro (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
      · exact ⟨_, Or.inl ⟨U, hU, rfl⟩, rfl⟩
      · exact ⟨_, Or.inr ⟨U, hU, rfl⟩, rfl⟩
    · rintro ⟨_, (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩), rfl⟩
      · exact Or.inl ⟨U, hU, rfl⟩
      · exact Or.inr ⟨U, hU, rfl⟩
  have h2 : range (toCompacts (X := X)) = {⊥}ᶜ := by
    ext K
    constructor
    · rintro ⟨F, rfl⟩ h
      have h3 : F.val = ∅ := congrArg (fun K : TopologicalSpace.Compacts X ↦ (K : Set X)) h
      exact F.property.2.ne_empty h3
    · intro h
      refine ⟨⟨K, K.isCompact.isClosed, ?_⟩, rfl⟩
      rw [← ne_empty_iff_nonempty]
      exact fun h' ↦ h (SetLike.coe_injective h')
  refine ⟨⟨h1, fun F G h ↦ Subtype.ext ?_⟩, ?_⟩
  · exact congrArg (fun K : TopologicalSpace.Compacts X ↦ (K : Set X)) h
  · rw [h2]
    exact TopologicalSpace.Compacts.isClopen_singleton_bot.isOpen.isClosed_compl

public instance : CompactSpace (VietorisHyperspace X) :=
  isClosedEmbedding_toCompacts.compactSpace

public instance : T2Space (VietorisHyperspace X) :=
  isClosedEmbedding_toCompacts.isEmbedding.t2Space

public instance [SecondCountableTopology X] : SecondCountableTopology (VietorisHyperspace X) :=
  isClosedEmbedding_toCompacts.isEmbedding.secondCountableTopology

omit [T2Space X] in
/-- Images of variable closed sets under a map that depends on a parameter. -/
public theorem continuous_image_param {W Y : Type*} [TopologicalSpace W] [TopologicalSpace Y]
    {κ : W → VietorisHyperspace X} (hκ : Continuous κ) {g : W × X → Y} (hg : Continuous g)
    {h : W → VietorisHyperspace Y} (hh : ∀ a, (h a).val = (fun x ↦ g (a, x)) '' (κ a).val) :
    Continuous h := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · refine isOpen_iff_forall_mem_open.2 fun a ha ↦ ?_
    replace ha : (h a).val ⊆ U := ha
    rw [hh, image_subset_iff] at ha
    obtain ⟨N, O, hN, hO, haN, hKO, hNO⟩ := generalized_tube_lemma (isCompact_singleton (x := a))
      (κ a).property.1.isCompact (hU.preimage hg) (by
        rintro ⟨a', x⟩ ⟨h1, h2⟩
        obtain rfl : a' = a := h1
        exact ha h2)
    refine ⟨N ∩ κ ⁻¹' {F | F.val ⊆ O}, ?_, hN.inter ((isOpen_subset hO).preimage hκ),
      haN rfl, hKO⟩
    rintro b ⟨hb, hb'⟩
    change (h b).val ⊆ U
    rw [hh, image_subset_iff]
    exact fun x hx ↦ hNO (mk_mem_prod hb (hb' hx))
  · refine isOpen_iff_forall_mem_open.2 fun a ha ↦ ?_
    obtain ⟨y, hy, hyU⟩ := ha
    rw [hh] at hy
    obtain ⟨x, hx, rfl⟩ := hy
    obtain ⟨N, O, hN, hO, haN, hxO, hNO⟩ := isOpen_prod_iff.1 (hU.preimage hg) a x hyU
    refine ⟨N ∩ κ ⁻¹' {F | (F.val ∩ O).Nonempty}, ?_, hN.inter ((isOpen_meets hO).preimage hκ),
      haN, ⟨x, hx, hxO⟩⟩
    rintro b ⟨hb, x', hx', hxO'⟩
    refine ⟨g (b, x'), ?_, hNO (mk_mem_prod hb hxO')⟩
    rw [hh]; exact ⟨x', hx', rfl⟩

private theorem isClosed_connected :
    IsClosed {F : VietorisHyperspace X | IsConnected F.val} := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro F hF
  have h1 : ¬ IsPreconnected F.val := fun h ↦ hF ⟨F.property.2, h⟩
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed F.property.1] at h1
  push Not at h1
  obtain ⟨P, Q, hP, hQ, hPQ, hd, hP', hQ'⟩ := h1
  obtain ⟨U, V, hU, hV, hPU, hQV, hUV⟩ := normal_separation hP hQ hd
  refine ⟨{F | F.val ⊆ U ∪ V} ∩ ({F | (F.val ∩ U).Nonempty} ∩ {F | (F.val ∩ V).Nonempty}), ?_,
    (isOpen_subset (hU.union hV)).inter ((isOpen_meets hU).inter (isOpen_meets hV)),
    hPQ.trans (union_subset_union hPU hQV), ?_, ?_⟩
  · rintro G ⟨h1, h2, h3⟩ hG
    obtain ⟨x, -, hx1, hx2⟩ := hG.isPreconnected U V hU hV h1 h2 h3
    exact disjoint_left.1 hUV hx1 hx2
  · obtain ⟨x, hx, hx'⟩ := not_subset.1 hQ'
    exact ⟨x, hx, hPU ((hPQ hx).resolve_right hx')⟩
  · obtain ⟨x, hx, hx'⟩ := not_subset.1 hP'
    exact ⟨x, hx, hQV ((hPQ hx).resolve_left hx')⟩

public theorem isClosedEmbedding_val :
    IsClosedEmbedding (Subtype.val : SubcontinuumHyperspace X → VietorisHyperspace X) :=
  isClosed_connected.isClosedEmbedding_subtypeVal

public instance : CompactSpace (SubcontinuumHyperspace X) := isClosedEmbedding_val.compactSpace

public instance : T2Space (SubcontinuumHyperspace X) :=
  isClosedEmbedding_val.isEmbedding.t2Space

/-- The membership relation is closed. -/
public theorem isClosed_mem : IsClosed {p : X × VietorisHyperspace X | p.1 ∈ p.2.val} := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  rintro ⟨x, F⟩ hx
  obtain ⟨U, V, hU, hV, hxU, hFV, hUV⟩ := SeparatedNhds.of_isCompact_isCompact
    (isCompact_singleton (x := x)) F.property.1.isCompact (disjoint_singleton_left.2 hx)
  refine ⟨U ×ˢ {G | G.val ⊆ V}, ?_, hU.prod (isOpen_subset hV), hxU rfl, hFV⟩
  rintro ⟨y, G⟩ ⟨hy, hG⟩ h
  exact disjoint_left.1 hUV hy (hG h)

omit [CompactSpace X] [T2Space X] in
/-- An open set of the hyperspace that contains `M` contains all enlargements of `M` in some
neighbourhood of `M`. -/
private theorem exists_enlarge {𝒰 : Set (VietorisHyperspace X)} (h𝒰 : IsOpen 𝒰)
    {M : VietorisHyperspace X} (hM : M ∈ 𝒰) :
    ∃ U, IsOpen U ∧ M.val ⊆ U ∧ ∀ M' : VietorisHyperspace X, M.val ⊆ M'.val → M'.val ⊆ U →
      M' ∈ 𝒰 := by
  induction h𝒰 with
  | basic 𝒰 h =>
    rcases h with ⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩
    · exact ⟨U, hU, hM, fun _ _ h ↦ h⟩
    · exact ⟨univ, isOpen_univ, subset_univ _, fun M' h _ ↦ hM.mono (inter_subset_inter_left _ h)⟩
  | univ => exact ⟨univ, isOpen_univ, subset_univ _, fun _ _ _ ↦ mem_univ _⟩
  | inter 𝒰 𝒱 _ _ ih₁ ih₂ =>
    obtain ⟨U, hU, hMU, h1⟩ := ih₁ hM.1
    obtain ⟨V, hV, hMV, h2⟩ := ih₂ hM.2
    exact ⟨U ∩ V, hU.inter hV, subset_inter hMU hMV, fun M' h h' ↦
      ⟨h1 M' h (h'.trans inter_subset_left), h2 M' h (h'.trans inter_subset_right)⟩⟩
  | sUnion S _ ih =>
    obtain ⟨𝒱, h𝒱, hM⟩ := hM
    obtain ⟨U, hU, hMU, h1⟩ := ih 𝒱 h𝒱 hM
    exact ⟨U, hU, hMU, fun M' h h' ↦ ⟨𝒱, h𝒱, h1 M' h h'⟩⟩

/-- If two disjoint closed sets cover all continua between `K` and `D`, then `K` and `D` lie in the
same one of them. -/
public theorem mem_of_between {𝒜 ℬ : Set (SubcontinuumHyperspace X)} (h𝒜 : IsClosed 𝒜)
    (hℬ : IsClosed ℬ) (hd : Disjoint 𝒜 ℬ) {K D : SubcontinuumHyperspace X}
    (hKD : K.val.val ⊆ D.val.val)
    (hcov : ∀ M : SubcontinuumHyperspace X, K.val.val ⊆ M.val.val → M.val.val ⊆ D.val.val →
      M ∈ 𝒜 ∪ ℬ) (hK : K ∈ 𝒜) : D ∈ 𝒜 := by
  let 𝒮 : Set (Set X) := {S | ∃ M ∈ 𝒜, M.val.val = S ∧ M.val.val ⊆ D.val.val}
  obtain ⟨S, hKS, hS⟩ := zorn_subset_nonempty 𝒮 (by
    intro c hc hchain hne
    have : Nonempty c := hne.to_subtype
    let T (S : c) : Set (SubcontinuumHyperspace X) :=
      {M | M ∈ 𝒜 ∧ M.val.val ⊆ D.val.val ∧ S.val ⊆ M.val.val}
    have hT (S : c) : IsClosed (T S) := by
      change IsClosed (𝒜 ∩ ({M : SubcontinuumHyperspace X | M.val.val ⊆ D.val.val} ∩
        {M : SubcontinuumHyperspace X | S.val ⊆ M.val.val}))
      refine h𝒜.inter (((isClosed_subset D.val.property.1).preimage
        continuous_subtypeVal).inter ?_)
      have : {M : SubcontinuumHyperspace X | S.val ⊆ M.val.val} =
          ⋂ x ∈ S.val, {M | x ∈ M.val.val} := by ext; simp [subset_def]
      change IsClosed {M : SubcontinuumHyperspace X | S.val ⊆ M.val.val}
      rw [this]
      exact isClosed_biInter fun x _ ↦ isClosed_mem.preimage
        (f := fun M : SubcontinuumHyperspace X ↦ (x, M.val))
        (continuous_const.prodMk continuous_subtypeVal)
    obtain ⟨M, hM⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed T
      (fun S S' ↦ by
        rcases hchain.total S.property S'.property with h | h
        · exact ⟨S', fun M hM ↦ ⟨hM.1, hM.2.1, h.trans hM.2.2⟩, Subset.rfl⟩
        · exact ⟨S, Subset.rfl, fun M hM ↦ ⟨hM.1, hM.2.1, h.trans hM.2.2⟩⟩)
      (fun S ↦ by
        obtain ⟨M, hM, h1, h2⟩ := hc S.property
        exact ⟨M, hM, h2, h1.symm.subset⟩) (fun S ↦ (hT S).isCompact) hT
    rw [mem_iInter] at hM
    obtain ⟨S₀⟩ := this
    exact ⟨M.val.val, ⟨M, (hM S₀).1, rfl, (hM S₀).2.1⟩, fun S hS ↦ (hM ⟨S, hS⟩).2.2⟩)
    K.val.val ⟨K, hK, rfl, hKD⟩
  obtain ⟨M, hM, rfl, hMD⟩ := hS.prop
  have hMℬ : M ∈ ℬᶜ := disjoint_left.1 hd hM
  obtain ⟨𝒰, h𝒰, h𝒰'⟩ := isOpen_induced_iff.1 hℬ.isOpen_compl
  obtain ⟨U, hU, hMU, hbig⟩ := exists_enlarge h𝒰 (M := M.val) (by
    have : M ∈ Subtype.val ⁻¹' 𝒰 := h𝒰' ▸ hMℬ
    exact this)
  obtain ⟨O, hO, hMO, hOU⟩ := normal_exists_closure_subset M.val.property.1 hU hMU
  -- an enlargement of `M` in `U` is equal to `M`
  have hmax (M' : SubcontinuumHyperspace X) (h1 : M.val.val ⊆ M'.val.val)
      (h2 : M'.val.val ⊆ D.val.val) (h3 : M'.val.val ⊆ U) : M' ∈ 𝒜 ∧ M'.val.val ⊆ M.val.val := by
    have h4 : M' ∈ ℬᶜ := h𝒰'.subset (hbig M'.val h1 h3)
    have h5 : M' ∈ 𝒜 := (hcov M' (hKS.trans h1) h2).resolve_right h4
    exact ⟨h5, hS.le_of_ge ⟨M', h5, rfl, h2⟩ h1⟩
  by_cases hDO : D.val.val ⊆ O
  · exact (hmax D hMD Subset.rfl (hDO.trans (subset_closure.trans hOU))).1
  · obtain ⟨z, hz⟩ := M.val.property.2
    obtain ⟨C, hC, hCc, hCconn, hzC, w, hwC, hwO⟩ := ContinuumTools.bump
      D.val.property.1.isCompact D.property hO hDO (hMD hz) (hMO hz)
    have h1 := (hmax ⟨⟨M.val.val ∪ C, M.val.property.1.union hCc.isClosed,
      M.val.property.2.mono subset_union_left⟩, M.property.union ⟨z, hz, hzC⟩ hCconn⟩
      subset_union_left (union_subset hMD (hC.trans inter_subset_right))
      (union_subset hMU (hC.trans (inter_subset_left.trans hOU)))).2
    exact absurd (hMO (h1 (Or.inr hwC))) hwO

/-- The set of all continua between two continua is connected. -/
public theorem isConnected_between {K D : SubcontinuumHyperspace X} (hKD : K.val.val ⊆ D.val.val) :
    IsConnected {M : SubcontinuumHyperspace X | K.val.val ⊆ M.val.val ∧ M.val.val ⊆ D.val.val} := by
  have hcl : IsClosed {M : SubcontinuumHyperspace X | K.val.val ⊆ M.val.val ∧
      M.val.val ⊆ D.val.val} := by
    have : {M : SubcontinuumHyperspace X | K.val.val ⊆ M.val.val} =
        ⋂ x ∈ K.val.val, {M | x ∈ M.val.val} := by ext; simp [subset_def]
    have h1 : IsClosed {M : SubcontinuumHyperspace X | K.val.val ⊆ M.val.val} := by
      rw [this]
      exact isClosed_biInter fun x _ ↦ isClosed_mem.preimage
        (f := fun M : SubcontinuumHyperspace X ↦ (x, M.val))
        (continuous_const.prodMk continuous_subtypeVal)
    exact h1.inter ((isClosed_subset D.val.property.1).preimage continuous_subtypeVal)
  refine ⟨⟨K, Subset.rfl, hKD⟩, (isPreconnected_iff_subset_of_fully_disjoint_closed hcl).2 ?_⟩
  have key (u v : Set (SubcontinuumHyperspace X)) (hu : IsClosed u) (hv : IsClosed v)
      (huv : {M : SubcontinuumHyperspace X | K.val.val ⊆ M.val.val ∧ M.val.val ⊆ D.val.val} ⊆ u ∪ v)
      (hd : Disjoint u v) (hK : K ∈ u) :
      {M : SubcontinuumHyperspace X | K.val.val ⊆ M.val.val ∧ M.val.val ⊆ D.val.val} ⊆ u :=
    fun M hM ↦ mem_of_between hu hv hd hM.1 (fun M' h1 h2 ↦ huv ⟨h1, h2.trans hM.2⟩) hK
  intro u v hu hv huv hd
  rcases huv ⟨Subset.rfl, hKD⟩ with h | h
  · exact Or.inl (key u v hu hv huv hd h)
  · exact Or.inr (key v u hv hu (by rwa [union_comm]) hd.symm h)

end TopologyByExample.OpenProblems.Resolved.Hyperspaces
