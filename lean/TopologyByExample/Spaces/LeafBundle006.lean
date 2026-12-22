/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubledBaireMillerSet
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.LeafBundle006`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.OmegaOnePointMillerSet
section _Consolidated_001

/-!
# An `ω₁`-multiplied-point Baire Miller biconnected set under CH

Under the continuum hypothesis, we take the Baire-Miller planar biconnected set `M = baireMillerSet`
and replace a single non-seed point `p₀ = basePt` with an uncountable family `ω₁` of twins:
`MultiPoint X p₀ = (X \ {p₀}) ⊔ ω₁`, where `X \ {p₀}` is open with its subspace topology and basic
open neighbourhoods of a twin `α : ω₁` are `{α} ∪ (V \ {p₀})` for open neighbourhoods `V` of `p₀`
in `X`.

Under CH, the resulting space `OmegaOnePointMillerSet` is a nondegenerate, $T_1$, non-Hausdorff,
**first-countable**, separable, non-second-countable, non-Lindelöf, **non-paracompact**, **Baire**,
biconnected, dispersion-free (Lipham) space with a countable dispersion set that is neither
$\sigma$-compact, nor locally connected, nor homogeneous, nor countable dense homogeneous.
This closes both `first-countable ∧ ¬paracompact` and `¬paracompact ∧ baire` under CH.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.MultiPoint

/-- Replace a single point `p₀` of `X` by an `OmegaOne`-indexed family of twins. -/
inductive Space (X : Type) (p₀ : X) : Type
  | of (x : {x : X // x ≠ p₀})
  | twin (α : OmegaOne)

variable {X : Type} [TopologicalSpace X] {p₀ : X}

omit [TopologicalSpace X] in
theorem of_injective : Function.Injective (Space.of (X := X) (p₀ := p₀)) :=
  fun _ _ h ↦ by cases h; rfl

omit [TopologicalSpace X] in
theorem twin_injective : Function.Injective (Space.twin (X := X) (p₀ := p₀)) :=
  fun _ _ h ↦ by cases h; rfl

/-- Projection collapsing all twins `twin α` back to `p₀`. -/
def proj : Space X p₀ → X
  | .of x => x.val
  | .twin _ => p₀

/-- Topology on `Space X p₀`: `U` is open iff `of ⁻¹' U` is open in `X \ {p₀}` and every
`twin α ∈ U` has an open neighbourhood `V ∋ p₀` in `X` with `V \ {p₀} ⊆ proj '' (U ∩ range of)`. -/
instance instTopologicalSpace : TopologicalSpace (Space X p₀) where
  IsOpen U :=
    IsOpen (Space.of ⁻¹' U) ∧
      ∀ α : OmegaOne, Space.twin α ∈ U →
        ∃ V : Set X, IsOpen V ∧ p₀ ∈ V ∧
          ∀ x : {x : X // x ≠ p₀}, x.val ∈ V → Space.of x ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨h₁.1.inter h₂.1, fun α ⟨hα1, hα2⟩ ↦ ?_⟩
    obtain ⟨V₁, hV₁o, hpV₁, hV₁s⟩ := h₁.2 α hα1
    obtain ⟨V₂, hV₂o, hpV₂, hV₂s⟩ := h₂.2 α hα2
    exact ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨hpV₁, hpV₂⟩, fun x hx ↦ ⟨hV₁s x hx.1, hV₂s x hx.2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun U hU ↦ (hS U hU).1,
      fun α ⟨U, hUS, hαU⟩ ↦ ?_⟩
    obtain ⟨V, hVo, hpV, hVs⟩ := (hS U hUS).2 α hαU
    exact ⟨V, hVo, hpV, fun x hx ↦ ⟨U, hUS, hVs x hx⟩⟩

theorem continuous_of : Continuous (Space.of (X := X) (p₀ := p₀)) :=
  continuous_def.mpr fun _ hU ↦ hU.1

theorem isOpen_of_image {W : Set {x : X // x ≠ p₀}} (hW : IsOpen W) :
    IsOpen ((Space.of (X := X) (p₀ := p₀)) '' W) := by
  refine ⟨by rw [preimage_image_eq W of_injective]; exact hW,
    fun _ ⟨_, _, h⟩ ↦ by cases h⟩

theorem isOpen_twin_nbhd {α : OmegaOne} {V : Set X} (hVo : IsOpen V) (hpV : p₀ ∈ V) :
    IsOpen (insert (Space.twin α)
      (Space.of '' ((Subtype.val : {x : X // x ≠ p₀} → X) ⁻¹' V))) := by
  refine ⟨?_, fun β hβ ↦ ?_⟩
  · have hpre : Space.of ⁻¹' (insert (Space.twin α)
        (Space.of '' ((Subtype.val : {x : X // x ≠ p₀} → X) ⁻¹' V))) =
        (Subtype.val : {x : X // x ≠ p₀} → X) ⁻¹' V := by
      ext x
      simp only [mem_preimage, mem_insert_iff, reduceCtorEq, mem_image, Space.of.injEq,
        exists_eq_right, false_or]
    rw [hpre]
    exact hVo.preimage continuous_subtypeVal
  · rcases hβ with hEq | ⟨_, _, h⟩
    · exact ⟨V, hVo, hpV, fun x hx ↦ Or.inr ⟨x, hx, rfl⟩⟩
    · cases h

theorem continuous_proj : Continuous (proj (X := X) (p₀ := p₀)) := by
  rw [continuous_def]
  intro V hVo
  refine ⟨hVo.preimage continuous_subtypeVal, fun α hα ↦ ⟨V, hVo, hα, fun _ hx ↦ hx⟩⟩

theorem t1Space [T1Space X] : T1Space (Space X p₀) := by
  refine ⟨fun y ↦ isOpen_compl_iff.mp ?_⟩
  cases y with
  | twin α =>
    have hpre : Space.of ⁻¹' ({Space.twin α}ᶜ : Set (Space X p₀)) = Set.univ := by ext x; simp
    refine ⟨hpre ▸ isOpen_univ, fun β _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ h ↦ by cases h⟩⟩
  | of x₀ =>
    have hpre : Space.of ⁻¹' ({Space.of x₀}ᶜ : Set (Space X p₀)) = {x₀}ᶜ := by
      ext x; simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, Space.of.injEq]
    refine ⟨hpre ▸ isClosed_singleton.isOpen_compl, fun β _ ↦
      ⟨{x₀.val}ᶜ, isClosed_singleton.isOpen_compl, Ne.symm x₀.property,
        fun x hx hEq ↦ hx (congrArg Subtype.val (of_injective hEq))⟩⟩

theorem not_t2Space (hni : ¬IsOpen ({p₀} : Set X)) : ¬T2Space (Space X p₀) := by
  intro _
  have hne : (⊥ : OmegaOne) ≠ Order.succ ⊥ := ne_of_lt (Order.lt_succ (⊥ : OmegaOne))
  obtain ⟨U, V, hUo, hVo, h0U, h1V, hdisj⟩ :=
    t2_separation (show (Space.twin ⊥ : Space X p₀) ≠ Space.twin (Order.succ ⊥) from
      fun h ↦ hne (twin_injective h))
  obtain ⟨W₁, hW₁o, hpW₁, hW₁s⟩ := hUo.2 ⊥ h0U
  obtain ⟨W₂, hW₂o, hpW₂, hW₂s⟩ := hVo.2 (Order.succ ⊥) h1V
  have hne' : ((W₁ ∩ W₂) \ {p₀}).Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
    exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr ⟨hpW₁, hpW₂⟩)) ▸ hW₁o.inter hW₂o)
  obtain ⟨x, ⟨hx1, hx2⟩, hxne⟩ := hne'
  exact disjoint_left.mp hdisj (hW₁s ⟨x, hxne⟩ hx1) (hW₂s ⟨x, hxne⟩ hx2)

theorem firstCountableTopology [FirstCountableTopology X] :
    FirstCountableTopology (Space X p₀) := by
  refine ⟨fun y ↦ ?_⟩
  cases y with
  | of x =>
    let _ : FirstCountableTopology {x : X // x ≠ p₀} :=
      IsInducing.firstCountableTopology (f := (Subtype.val : {x : X // x ≠ p₀} → X)) ⟨rfl⟩
    obtain ⟨B, hB⟩ := Filter.exists_antitone_basis (𝓝 x)
    refine Filter.isCountablyGenerated_iff_exists_antitone_basis.mpr
      ⟨fun n ↦ Space.of '' B n, ⟨⟨fun U ↦ ?_⟩, fun i j hij ↦ image_mono (hB.antitone hij)⟩⟩
    constructor
    · intro hU
      obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.mp hU
      obtain ⟨n, hn⟩ := hB.mem_iff.mp (hWo.1.mem_nhds hxW)
      exact ⟨n, trivial, (image_mono hn).trans (by rintro _ ⟨z, hzW, rfl⟩; exact hWU hzW)⟩
    · rintro ⟨n, -, hn⟩
      obtain ⟨W, hWB, hWo, hxW⟩ := mem_nhds_iff.mp (hB.mem n)
      exact mem_nhds_iff.mpr ⟨Space.of '' W, (image_mono hWB).trans hn,
        isOpen_of_image hWo, ⟨x, hxW, rfl⟩⟩
  | twin α =>
    obtain ⟨B, hB⟩ := Filter.exists_antitone_basis (𝓝 p₀)
    let C : ℕ → Set (Space X p₀) := fun n ↦
      insert (Space.twin α) (Space.of '' ((Subtype.val : {x : X // x ≠ p₀} → X) ⁻¹' B n))
    refine Filter.isCountablyGenerated_iff_exists_antitone_basis.mpr ⟨C, ⟨⟨fun U ↦ ?_⟩, ?_⟩⟩
    · constructor
      · intro hU
        obtain ⟨W, hWU, hWo, hαW⟩ := mem_nhds_iff.mp hU
        obtain ⟨V, hVo, hpV, hVs⟩ := hWo.2 α hαW
        obtain ⟨n, hn⟩ := hB.mem_iff.mp (hVo.mem_nhds hpV)
        refine ⟨n, trivial, ?_⟩
        rintro _ (rfl | ⟨x, hxB, rfl⟩)
        · exact hWU hαW
        · exact hWU (hVs x (hn hxB))
      · rintro ⟨n, -, hn⟩
        obtain ⟨V, hVB, hVo, hpV⟩ := mem_nhds_iff.mp (hB.mem n)
        refine mem_nhds_iff.mpr ⟨insert (Space.twin α)
          (Space.of '' ((Subtype.val : {x : X // x ≠ p₀} → X) ⁻¹' V)), ?_,
          isOpen_twin_nbhd hVo hpV, Or.inl rfl⟩
        rintro _ (rfl | ⟨x, hxV, rfl⟩)
        · exact hn (Or.inl rfl)
        · exact hn (Or.inr ⟨x, hVB hxV, rfl⟩)
    · intro i j hij
      exact Set.insert_subset_insert (image_mono (preimage_mono (hB.antitone hij)))

theorem separableSpace [T1Space X] [SeparableSpace X] (hni : ¬IsOpen ({p₀} : Set X)) :
    SeparableSpace (Space X p₀) := by
  obtain ⟨D, hDc, hDd⟩ := SeparableSpace.exists_countable_dense (α := X)
  let D' : Set (Space X p₀) :=
    Space.of '' ((Subtype.val : {x : X // x ≠ p₀} → X) ⁻¹' D)
  refine ⟨⟨D', (hDc.preimage Subtype.val_injective).image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨y, hyU⟩
  cases y with
  | of x =>
    obtain ⟨V, hVo, hVU⟩ := isOpen_induced_iff.mp hUo.1
    have hxV : x.val ∈ V := (Set.ext_iff.mp hVU x).mpr hyU
    have hV'o : IsOpen (V \ {p₀}) := hVo.sdiff isClosed_singleton
    obtain ⟨d, hdD, hdV, hdne⟩ := hDd.exists_mem_open hV'o ⟨x.val, hxV, x.property⟩
    exact ⟨Space.of ⟨d, hdne⟩, (Set.ext_iff.mp hVU ⟨d, hdne⟩).mp hdV, ⟨⟨d, hdne⟩, hdD, rfl⟩⟩
  | twin α =>
    obtain ⟨V, hVo, hpV, hVs⟩ := hUo.2 α hyU
    have hV'ne : (V \ {p₀}).Nonempty := by
      by_contra hemp
      rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
      exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr hpV)) ▸ hVo)
    obtain ⟨d, hdD, hdV, hdne⟩ := hDd.exists_mem_open (hVo.sdiff isClosed_singleton) hV'ne
    exact ⟨Space.of ⟨d, hdne⟩, hVs ⟨d, hdne⟩ hdV, ⟨⟨d, hdne⟩, hdD, rfl⟩⟩

private theorem not_countable_omegaOne : ¬Countable OmegaOne := by
  intro hcnt
  have hlt : ℵ₀ < #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne]; exact aleph0_lt_aleph_one
  exact hlt.not_ge (Cardinal.mk_le_aleph0_iff.mpr hcnt)

theorem not_lindelofSpace : ¬LindelofSpace (Space X p₀) := by
  intro hl
  let U : OmegaOne → Set (Space X p₀) := fun α ↦ insert (Space.twin α) (range Space.of)
  have hUo : ∀ α, IsOpen (U α) := fun α ↦ by
    simpa only [ne_eq, ← image_univ, preimage_univ,
        U] using isOpen_twin_nbhd (X := X) (p₀ := p₀) (α := α) isOpen_univ trivial
  have hcov : Set.univ ⊆ ⋃ α : OmegaOne, U α := fun y _ ↦ by
    cases y with
    | of x => exact mem_iUnion.mpr ⟨⊥, Or.inr ⟨x, rfl⟩⟩
    | twin α => exact mem_iUnion.mpr ⟨α, Or.inl rfl⟩
  obtain ⟨t, htcnt, htcov⟩ := hl.isLindelof_univ.elim_countable_subcover U hUo hcov
  have huniv : t = Set.univ := by
    ext α; simp only [mem_univ, iff_true]
    have hmem := htcov (mem_univ (Space.twin α))
    simp only [mem_iUnion, exists_prop] at hmem
    obtain ⟨β, hβt, hαβ⟩ := hmem
    rcases hαβ with hEq | ⟨_, h⟩
    · exact (twin_injective hEq) ▸ hβt
    · cases h
  exact not_countable_omegaOne (Set.countable_univ_iff.mp (huniv ▸ htcnt))

theorem not_paracompactSpace (hni : ¬IsOpen ({p₀} : Set X)) :
    ¬ParacompactSpace (Space X p₀) := by
  intro hp
  let U : OmegaOne → Set (Space X p₀) := fun α ↦ insert (Space.twin α) (range Space.of)
  have hUo : ∀ α, IsOpen (U α) := fun α ↦ by
    simpa only [ne_eq, ← image_univ, preimage_univ,
        U] using isOpen_twin_nbhd (X := X) (p₀ := p₀) (α := α) isOpen_univ trivial
  have hcov : ⋃ α : OmegaOne, U α = Set.univ := by
    ext y; simp only [mem_iUnion, mem_univ, iff_true]
    cases y with
    | of x => exact ⟨⊥, Or.inr ⟨x, rfl⟩⟩
    | twin α => exact ⟨α, Or.inl rfl⟩
  obtain ⟨ι, v, hvo, hvcov, hvlf, hvref⟩ := hp.locallyFinite_refinement OmegaOne U hUo hcov
  have hchoose : ∀ α : OmegaOne, ∃ i : ι, Space.twin α ∈ v i ∧ v i ⊆ U α := by
    intro α
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hvcov ▸ mem_univ (Space.twin α))
    obtain ⟨β, hβ⟩ := hvref i
    rcases hβ hi with hEq | ⟨_, h⟩
    · exact ⟨i, hi, (twin_injective hEq) ▸ hβ⟩
    · cases h
  choose g hgmem hgsub using hchoose
  have hginj : Function.Injective g := fun α β h ↦ by
    rcases hgsub β (h ▸ hgmem α) with hEq | ⟨_, h'⟩
    · exact twin_injective hEq
    · cases h'
  -- Every `v (g α)` meets every open neighborhood `W` of `twin ⊥`!
  obtain ⟨W, hWnhds, hWfin⟩ := hvlf (Space.twin ⊥)
  obtain ⟨W₀, hW₀W, hW₀o, h0W₀⟩ := mem_nhds_iff.mp hWnhds
  obtain ⟨V₀, hV₀o, hpV₀, hV₀s⟩ := hW₀o.2 ⊥ h0W₀
  have hmeet : ∀ α : OmegaOne, (v (g α) ∩ W).Nonempty := fun α ↦ by
    obtain ⟨Vα, hVαo, hpVα, hVαs⟩ := (hvo (g α)).2 α (hgmem α)
    have hne' : ((Vα ∩ V₀) \ {p₀}).Nonempty := by
      by_contra hemp
      rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
      exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr ⟨hpVα, hpV₀⟩)) ▸ hVαo.inter hV₀o)
    obtain ⟨x, ⟨hxα, hx0⟩, hxne⟩ := hne'
    exact ⟨Space.of ⟨x, hxne⟩, hVαs ⟨x, hxne⟩ hxα, hW₀W (hV₀s ⟨x, hxne⟩ hx0)⟩
  have hfin : (Set.univ : Set OmegaOne).Finite := by
    have hsub : range g ⊆ {i : ι | (v i ∩ W).Nonempty} := by rintro _ ⟨α, rfl⟩; exact hmeet α
    rw [← preimage_range g]
    exact (hWfin.subset hsub).preimage hginj.injOn
  exact not_countable_omegaOne (Set.countable_univ_iff.mp hfin.countable)

theorem baireSpace [T1Space X] [BaireSpace X] (hni : ¬IsOpen ({p₀} : Set X)) :
    BaireSpace (Space X p₀) := by
  let S : Set (Space X p₀) := range Space.of
  have hS_open : IsOpen S := by
    dsimp only [ne_eq, S]; rw [← image_univ]; exact isOpen_of_image isOpen_univ
  have hS_dense : Dense S := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨y, hyU⟩
    cases y with
    | of x => exact ⟨Space.of x, hyU, ⟨x, rfl⟩⟩
    | twin α =>
      obtain ⟨V, hVo, hpV, hVs⟩ := hUo.2 α hyU
      have hne' : (V \ {p₀}).Nonempty := by
        by_contra hemp
        rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
        exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr hpV)) ▸ hVo)
      obtain ⟨x, hxV, hxne⟩ := hne'
      exact ⟨Space.of ⟨x, hxne⟩, hVs ⟨x, hxne⟩ hxV, ⟨⟨x, hxne⟩, rfl⟩⟩
  have hX'_open : IsOpen ({p₀}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  have hX'_baire : BaireSpace {x : X // x ≠ p₀} := hX'_open.baireSpace
  let e : {x : X // x ≠ p₀} ≃ₜ S :=
    { toFun := fun x ↦ ⟨Space.of x, ⟨x, rfl⟩⟩
      invFun := fun y ↦ y.property.choose
      left_inv := fun x ↦
        of_injective (show Space.of _ = Space.of x from (⟨x, rfl⟩ : Space.of x ∈ S).choose_spec)
      right_inv := fun y ↦ Subtype.ext y.property.choose_spec
      continuous_toFun := continuous_of.subtype_mk _
      continuous_invFun := by
        rw [continuous_def]
        intro W hWo
        have heq : (fun y : S ↦ y.property.choose) ⁻¹' W =
            (Subtype.val : S → Space X p₀) ⁻¹' (Space.of '' W) := by
          ext ⟨y, hy⟩
          simp only [mem_preimage, mem_image]
          constructor
          · intro h; exact ⟨hy.choose, h, hy.choose_spec⟩
          · rintro ⟨x, hxW, hxy⟩; rwa [of_injective (hy.choose_spec.trans hxy.symm)]
        rw [heq]
        exact (isOpen_of_image hWo).preimage continuous_subtypeVal }
  have hS_baire : BaireSpace S := BaireMiller.DoubledPoint.baireSpace_of_homeomorph e
  refine ⟨fun U hUo hUd ↦ ?_⟩
  have h1 : ∀ n, IsOpen ((Subtype.val : S → Space X p₀) ⁻¹' U n) :=
    fun n ↦ (hUo n).preimage continuous_subtypeVal
  have h2 : ∀ n, Dense ((Subtype.val : S → Space X p₀) ⁻¹' U n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro V hVo ⟨s, hsV⟩
    obtain ⟨W, hWo, hWV⟩ := isOpen_induced_iff.mp hVo
    obtain ⟨z, hzWS, hzU⟩ :=
      dense_iff_inter_open.mp (hUd n) (W ∩ S) (hWo.inter hS_open)
        ⟨s.val, (Set.ext_iff.mp hWV s).mpr hsV, s.property⟩
    exact ⟨⟨z, hzWS.2⟩, (Set.ext_iff.mp hWV ⟨z, hzWS.2⟩).mp hzWS.1, hzU⟩
  have hdi : Dense (⋂ n, (Subtype.val : S → Space X p₀) ⁻¹' U n) :=
    hS_baire.baire_property _ h1 h2
  rw [dense_iff_inter_open]
  intro V hVo hVne
  obtain ⟨z, hzV, hzS⟩ := dense_iff_inter_open.mp hS_dense V hVo hVne
  obtain ⟨s, hsV, hsI⟩ := dense_iff_inter_open.mp hdi
    ((Subtype.val : S → Space X p₀) ⁻¹' V) (hVo.preimage continuous_subtypeVal) ⟨⟨z, hzS⟩, hzV⟩
  exact ⟨s.val, hsV, mem_iInter.mpr fun n ↦ mem_iInter.mp hsI n⟩

theorem not_homogeneousSpace [T2Space X] (hni : ¬IsOpen ({p₀} : Set X))
    (hx₀ : ∃ x : X, x ≠ p₀) : ¬HomogeneousSpace (Space X p₀) := by
  intro hhom
  obtain ⟨x, hxne⟩ := hx₀
  obtain ⟨h, hh⟩ := hhom.out (Space.of ⟨x, hxne⟩) (Space.twin ⊥)
  have hne : (⊥ : OmegaOne) ≠ Order.succ ⊥ := ne_of_lt (Order.lt_succ (⊥ : OmegaOne))
  have hsep : ∀ y : Space X p₀, Space.of ⟨x, hxne⟩ ≠ y →
      ∃ U V : Set (Space X p₀), IsOpen U ∧ IsOpen V ∧
        Space.of ⟨x, hxne⟩ ∈ U ∧ y ∈ V ∧ Disjoint U V := by
    intro y hyne
    cases y with
    | of z =>
      have hxz : x ≠ z.val := fun heq ↦ hyne (congrArg Space.of (Subtype.ext heq))
      obtain ⟨A, B, hAo, hBo, hxA, hzB, hAB⟩ := t2_separation hxz
      exact ⟨Space.of '' ((Subtype.val : {u : X // u ≠ p₀} → X) ⁻¹' A),
        Space.of '' ((Subtype.val : {u : X // u ≠ p₀} → X) ⁻¹' B),
        isOpen_of_image (hAo.preimage continuous_subtypeVal),
        isOpen_of_image (hBo.preimage continuous_subtypeVal),
        ⟨⟨x, hxne⟩, hxA, rfl⟩, ⟨z, hzB, rfl⟩,
        by
          rw [disjoint_left]
          rintro _ ⟨u, huA, rfl⟩ ⟨v, hvB, huv⟩
          exact disjoint_left.mp hAB huA (congrArg Subtype.val (of_injective huv) ▸ hvB)⟩
    | twin α =>
      obtain ⟨A, B, hAo, hBo, hxA, hpB, hAB⟩ := t2_separation hxne
      exact ⟨Space.of '' ((Subtype.val : {u : X // u ≠ p₀} → X) ⁻¹' A),
        insert (Space.twin α) (Space.of '' ((Subtype.val : {u : X // u ≠ p₀} → X) ⁻¹' B)),
        isOpen_of_image (hAo.preimage continuous_subtypeVal),
        isOpen_twin_nbhd hBo hpB,
        ⟨⟨x, hxne⟩, hxA, rfl⟩, Or.inl rfl,
        by
          rw [disjoint_left]
          rintro _ ⟨u, huA, rfl⟩ (hEq | ⟨v, hvB, huv⟩)
          · cases hEq
          · exact disjoint_left.mp hAB huA (congrArg Subtype.val (of_injective huv) ▸ hvB)⟩
  have h1ne : Space.of ⟨x, hxne⟩ ≠ h.symm (Space.twin (Order.succ ⊥)) := fun heq ↦ by
    have : Space.twin ⊥ = (Space.twin (Order.succ ⊥) : Space X p₀) := by
      rw [← hh, heq, h.apply_symm_apply]
    exact hne (twin_injective this)
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := hsep _ h1ne
  obtain ⟨W₁, hW₁o, hpW₁, hW₁s⟩ := (h.isOpenMap _ hUo).2 ⊥ ⟨_, hxU, hh⟩
  obtain ⟨W₂, hW₂o, hpW₂, hW₂s⟩ :=
    (h.isOpenMap _ hVo).2 (Order.succ ⊥) ⟨_, hyV, h.apply_symm_apply _⟩
  have hne' : ((W₁ ∩ W₂) \ {p₀}).Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
    exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr ⟨hpW₁, hpW₂⟩)) ▸ hW₁o.inter hW₂o)
  obtain ⟨z, ⟨hz1, hz2⟩, hzne⟩ := hne'
  obtain ⟨u, huU, huz⟩ := hW₁s ⟨z, hzne⟩ hz1
  obtain ⟨v, hvV, hvz⟩ := hW₂s ⟨z, hzne⟩ hz2
  exact disjoint_left.mp hdisj huU (h.injective (huz.trans hvz.symm) ▸ hvV)

theorem not_countableDenseHomogeneousSpace [T2Space X] [SeparableSpace X]
    (hni : ¬IsOpen ({p₀} : Set X)) : ¬CountableDenseHomogeneousSpace (Space X p₀) := by
  intro hcdh
  obtain ⟨D, hDc, hDd⟩ := SeparableSpace.exists_countable_dense (α := X)
  let D₁ : Set (Space X p₀) := Space.of '' ((Subtype.val : {x : X // x ≠ p₀} → X) ⁻¹' D)
  have hD₁c : D₁.Countable := (hDc.preimage Subtype.val_injective).image _
  have hD₁d : Dense D₁ := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨y, hyU⟩
    cases y with
    | of x =>
      obtain ⟨V, hVo, hVU⟩ := isOpen_induced_iff.mp hUo.1
      have hxV : x.val ∈ V := (Set.ext_iff.mp hVU x).mpr hyU
      obtain ⟨d, hdD, hdV, hdne⟩ :=
        hDd.exists_mem_open (hVo.sdiff isClosed_singleton) ⟨x.val, hxV, x.property⟩
      exact ⟨Space.of ⟨d, hdne⟩, (Set.ext_iff.mp hVU ⟨d, hdne⟩).mp hdV, ⟨⟨d, hdne⟩, hdD, rfl⟩⟩
    | twin α =>
      obtain ⟨V, hVo, hpV, hVs⟩ := hUo.2 α hyU
      have hV'ne : (V \ {p₀}).Nonempty := by
        by_contra hemp
        rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
        exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr hpV)) ▸ hVo)
      obtain ⟨d, hdD, hdV, hdne⟩ := hDd.exists_mem_open (hVo.sdiff isClosed_singleton) hV'ne
      exact ⟨Space.of ⟨d, hdne⟩, hVs ⟨d, hdne⟩ hdV, ⟨⟨d, hdne⟩, hdD, rfl⟩⟩
  let D₂ : Set (Space X p₀) := insert (Space.twin ⊥) D₁
  obtain ⟨h, hh⟩ := hcdh.out D₁ D₂ hD₁c hD₁d (hD₁c.insert _) (hD₁d.mono (subset_insert _ _))
  -- `h.symm (twin ⊥) ∈ D₁`, so it has the form `Space.of x`, contradicting `not_homogeneousSpace`!
  have hmem : h.symm (Space.twin ⊥) ∈ D₁ := by
    have : Space.twin ⊥ ∈ h '' D₁ := hh ▸ mem_insert _ _
    obtain ⟨z, hzD₁, hzeq⟩ := this
    rwa [← hzeq, h.symm_apply_apply]
  obtain ⟨x, -, hx_eq⟩ := hmem
  -- `h (Space.of x) = twin ⊥` is impossible by the same T₂ separation argument.
  have hhh : h (Space.of x) = Space.twin ⊥ := by rw [hx_eq, h.apply_symm_apply]
  have hne : (⊥ : OmegaOne) ≠ Order.succ ⊥ := ne_of_lt (Order.lt_succ (⊥ : OmegaOne))
  have h1ne : Space.of x ≠ h.symm (Space.twin (Order.succ ⊥)) := fun heq ↦ by
    have : Space.twin ⊥ = (Space.twin (Order.succ ⊥) : Space X p₀) := by
      rw [← hhh, heq, h.apply_symm_apply]
    exact hne (twin_injective this)
  have hsep : ∀ y : Space X p₀, Space.of x ≠ y →
      ∃ U V : Set (Space X p₀), IsOpen U ∧ IsOpen V ∧
        Space.of x ∈ U ∧ y ∈ V ∧ Disjoint U V := by
    intro y hyne
    cases y with
    | of z =>
      have hxz : x.val ≠ z.val := fun heq ↦ hyne (congrArg Space.of (Subtype.ext heq))
      obtain ⟨A, B, hAo, hBo, hxA, hzB, hAB⟩ := t2_separation hxz
      exact ⟨Space.of '' ((Subtype.val : {u : X // u ≠ p₀} → X) ⁻¹' A),
        Space.of '' ((Subtype.val : {u : X // u ≠ p₀} → X) ⁻¹' B),
        isOpen_of_image (hAo.preimage continuous_subtypeVal),
        isOpen_of_image (hBo.preimage continuous_subtypeVal),
        ⟨x, hxA, rfl⟩, ⟨z, hzB, rfl⟩,
        by
          rw [disjoint_left]
          rintro _ ⟨u, huA, rfl⟩ ⟨v, hvB, huv⟩
          exact disjoint_left.mp hAB huA (congrArg Subtype.val (of_injective huv) ▸ hvB)⟩
    | twin α =>
      obtain ⟨A, B, hAo, hBo, hxA, hpB, hAB⟩ := t2_separation x.property
      exact ⟨Space.of '' ((Subtype.val : {u : X // u ≠ p₀} → X) ⁻¹' A),
        insert (Space.twin α) (Space.of '' ((Subtype.val : {u : X // u ≠ p₀} → X) ⁻¹' B)),
        isOpen_of_image (hAo.preimage continuous_subtypeVal),
        isOpen_twin_nbhd hBo hpB,
        ⟨x, hxA, rfl⟩, Or.inl rfl,
        by
          rw [disjoint_left]
          rintro _ ⟨u, huA, rfl⟩ (hEq | ⟨v, hvB, huv⟩)
          · cases hEq
          · exact disjoint_left.mp hAB huA (congrArg Subtype.val (of_injective huv) ▸ hvB)⟩
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := hsep _ h1ne
  obtain ⟨W₁, hW₁o, hpW₁, hW₁s⟩ := (h.isOpenMap _ hUo).2 ⊥ ⟨_, hxU, hhh⟩
  obtain ⟨W₂, hW₂o, hpW₂, hW₂s⟩ :=
    (h.isOpenMap _ hVo).2 (Order.succ ⊥) ⟨_, hyV, h.apply_symm_apply _⟩
  have hne' : ((W₁ ∩ W₂) \ {p₀}).Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
    exact hni ((Subset.antisymm hemp (singleton_subset_iff.mpr ⟨hpW₁, hpW₂⟩)) ▸ hW₁o.inter hW₂o)
  obtain ⟨z, ⟨hz1, hz2⟩, hzne⟩ := hne'
  obtain ⟨u, huU, huz⟩ := hW₁s ⟨z, hzne⟩ hz1
  obtain ⟨v, hvV, hvz⟩ := hW₂s ⟨z, hzne⟩ hz2
  exact disjoint_left.mp hdisj huU (h.injective (huz.trans hvz.symm) ▸ hvV)

end TopologyByExample.MultiPoint

namespace TopologyByExample

open MillerPlane MillerCH BaireMiller MultiPoint

/-- Under CH, the `ω₁`-multiplied-point Baire Miller biconnected set (defaulting to `PUnit` when
CH fails). -/
def OmegaOnePointMillerSet : Type := by
  classical
  exact if h : continuum.{0} = aleph 1 then
    MultiPoint.Space (baireMillerSet h) (basePt h) else PUnit

namespace OmegaOnePointMillerSet

theorem eq_ch (hCH : continuum.{0} = aleph 1) :
    OmegaOnePointMillerSet = MultiPoint.Space (baireMillerSet hCH) (basePt hCH) := by
  unfold OmegaOnePointMillerSet
  exact dite_eq_left hCH

theorem eq_not_ch (hCH : ¬continuum.{0} = aleph 1) :
    OmegaOnePointMillerSet = PUnit := by
  unfold OmegaOnePointMillerSet
  exact dite_eq_right hCH

open Classical in
instance instTopologicalSpace : TopologicalSpace OmegaOnePointMillerSet :=
  if h : continuum.{0} = aleph 1 then
    TopologicalSpace.induced (Equiv.cast (eq_ch h)) inferInstance
  else
    TopologicalSpace.induced (Equiv.cast (eq_not_ch h)) inferInstance

/-- Under CH, `OmegaOnePointMillerSet` is homeomorphic to
`MultiPoint.Space (baireMillerSet hCH) (basePt hCH)`. -/
def homeomorphCH (hCH : continuum.{0} = aleph 1) :
    OmegaOnePointMillerSet ≃ₜ MultiPoint.Space (baireMillerSet hCH) (basePt hCH) :=
  { toEquiv := Equiv.cast (eq_ch hCH)
    continuous_toFun := by
      rw [instTopologicalSpace, dite_eq_left hCH]
      exact continuous_induced_dom
    continuous_invFun := by
      rw [instTopologicalSpace, dite_eq_left hCH, continuous_induced_rng]
      change Continuous (fun x : MultiPoint.Space (baireMillerSet hCH) (basePt hCH) ↦
        (Equiv.cast (eq_ch hCH)) ((Equiv.cast (eq_ch hCH)).symm x))
      simp only [Equiv.apply_symm_apply]
      exact continuous_id }

private theorem not_isOpen_singleton_basePt (hCH : continuum.{0} = aleph 1) :
    ¬IsOpen ({basePt hCH} : Set (baireMillerSet hCH)) := by
  intro ho
  have hcl : IsClosed ({basePt hCH} : Set (baireMillerSet hCH)) := isClosed_singleton
  have : PreconnectedSpace (baireMillerSet hCH) :=
    (widelyConnectedSpace_baireMillerSet hCH).toPreconnectedSpace
  have huniv : ({basePt hCH} : Set (baireMillerSet hCH)) = Set.univ :=
    (isClopen_iff.mp ⟨hcl, ho⟩).resolve_left (singleton_nonempty _).ne_empty
  obtain ⟨x, y, hxy⟩ := (nontrivial_baireMillerSet hCH).exists_pair_ne
  have hx : x ∈ ({basePt hCH} : Set (baireMillerSet hCH)) := huniv ▸ trivial
  have hy : y ∈ ({basePt hCH} : Set (baireMillerSet hCH)) := huniv ▸ trivial
  exact hxy (hx.trans hy.symm)

theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial OmegaOnePointMillerSet :=
  (homeomorphCH hCH).toEquiv.nontrivial_congr.mpr
    ⟨⟨.twin ⊥, .twin (Order.succ ⊥),
      fun h ↦ (ne_of_lt (Order.lt_succ (⊥ : OmegaOne))) (twin_injective h)⟩⟩

theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty OmegaOnePointMillerSet := by
  have := nontrivial hCH; infer_instance

theorem t1Space (hCH : continuum.{0} = aleph 1) : T1Space OmegaOnePointMillerSet :=
  let : T1Space (MultiPoint.Space (baireMillerSet hCH) (basePt hCH)) := MultiPoint.t1Space
  (homeomorphCH hCH).isEmbedding.t1Space

theorem not_t2Space (hCH : continuum.{0} = aleph 1) : ¬T2Space OmegaOnePointMillerSet := fun _ ↦
  MultiPoint.not_t2Space (not_isOpen_singleton_basePt hCH)
    (homeomorphCH hCH).symm.isEmbedding.t2Space

theorem firstCountableTopology (hCH : continuum.{0} = aleph 1) :
    FirstCountableTopology OmegaOnePointMillerSet :=
  let : FirstCountableTopology (MultiPoint.Space (baireMillerSet hCH) (basePt hCH)) :=
    MultiPoint.firstCountableTopology
  (homeomorphCH hCH).isInducing.firstCountableTopology

theorem separableSpace (hCH : continuum.{0} = aleph 1) :
    SeparableSpace OmegaOnePointMillerSet :=
  let : SeparableSpace (MultiPoint.Space (baireMillerSet hCH) (basePt hCH)) :=
    MultiPoint.separableSpace (not_isOpen_singleton_basePt hCH)
  (homeomorphCH hCH).symm.surjective.denseRange.separableSpace (homeomorphCH hCH).symm.continuous

theorem not_lindelofSpace (hCH : continuum.{0} = aleph 1) :
    ¬LindelofSpace OmegaOnePointMillerSet := fun hl ↦
  MultiPoint.not_lindelofSpace (X := baireMillerSet hCH) (p₀ := basePt hCH)
    ⟨by simpa using hl.isLindelof_univ.image (homeomorphCH hCH).continuous⟩

theorem not_paracompactSpace (hCH : continuum.{0} = aleph 1) :
    ¬ParacompactSpace OmegaOnePointMillerSet := fun hp ↦ by
  refine MultiPoint.not_paracompactSpace (not_isOpen_singleton_basePt hCH) ⟨fun ι U hUo hcov ↦ ?_⟩
  let e := homeomorphCH hCH
  obtain ⟨κ, v, hvo, hvcov, hvlf, hvref⟩ := hp.locallyFinite_refinement ι
    (fun i ↦ e ⁻¹' U i) (fun i ↦ (hUo i).preimage e.continuous)
    (by rw [← preimage_iUnion, hcov, preimage_univ])
  refine ⟨κ, fun k ↦ e '' v k, fun k ↦ e.isOpenMap _ (hvo k), ?_, ?_, fun k ↦ ?_⟩
  · rw [← image_iUnion, hvcov, image_univ, e.surjective.range_eq]
  · intro y
    obtain ⟨W, hWnhds, hWfin⟩ := hvlf (e.symm y)
    refine ⟨e '' W, by simpa using e.isOpenMap.image_mem_nhds hWnhds, hWfin.subset ?_⟩
    rintro k ⟨z, ⟨x, hxv, rfl⟩, ⟨w, hwW, hxw⟩⟩
    exact ⟨x, hxv, e.injective hxw ▸ hwW⟩
  · obtain ⟨i, hi⟩ := hvref k
    exact ⟨i, by rintro _ ⟨x, hxv, rfl⟩; exact hi hxv⟩

theorem baireSpace (hCH : continuum.{0} = aleph 1) : BaireSpace OmegaOnePointMillerSet :=
  let : BaireSpace (baireMillerSet hCH) := baireSpace_baireMillerSet hCH
  let : BaireSpace (MultiPoint.Space (baireMillerSet hCH) (basePt hCH)) :=
    MultiPoint.baireSpace (not_isOpen_singleton_basePt hCH)
  BaireMiller.DoubledPoint.baireSpace_of_homeomorph (homeomorphCH hCH).symm

theorem not_homogeneousSpace (hCH : continuum.{0} = aleph 1) :
    ¬HomogeneousSpace OmegaOnePointMillerSet := fun hhom ↦ by
  obtain ⟨x, y, hxy⟩ := (nontrivial_baireMillerSet hCH).exists_pair_ne
  have hex : ∃ z : baireMillerSet hCH, z ≠ basePt hCH := by
    by_cases hx : x = basePt hCH
    · exact ⟨y, fun hy ↦ hxy (hx.trans hy.symm)⟩
    · exact ⟨x, hx⟩
  refine MultiPoint.not_homogeneousSpace (not_isOpen_singleton_basePt hCH) hex ⟨fun a b ↦ ?_⟩
  obtain ⟨h, hh⟩ := hhom.out ((homeomorphCH hCH).symm a) ((homeomorphCH hCH).symm b)
  exact ⟨((homeomorphCH hCH).symm.trans h).trans (homeomorphCH hCH), by simp [hh]⟩

theorem not_countableDenseHomogeneousSpace (hCH : continuum.{0} = aleph 1) :
    ¬CountableDenseHomogeneousSpace OmegaOnePointMillerSet := fun hcdh ↦ by
  refine MultiPoint.not_countableDenseHomogeneousSpace (not_isOpen_singleton_basePt hCH)
    ⟨fun D₁ D₂ hD₁c hD₁d hD₂c hD₂d ↦ ?_⟩
  let e := homeomorphCH hCH
  obtain ⟨h, hh⟩ := hcdh.out (e.symm '' D₁) (e.symm '' D₂)
    (hD₁c.image _) (e.symm.surjective.denseRange.dense_image e.symm.continuous hD₁d)
    (hD₂c.image _) (e.symm.surjective.denseRange.dense_image e.symm.continuous hD₂d)
  refine ⟨(e.symm.trans h).trans e, ?_⟩
  have hcomp : ((e.symm.trans h).trans e : _ → _) '' D₁ = e '' (h '' (e.symm '' D₁)) := by
    ext z; simp only [Homeomorph.trans_apply, mem_image, exists_exists_and_eq_and]
  rw [hcomp, hh]
  ext y; simp only [mem_image, exists_exists_and_eq_and, Homeomorph.apply_symm_apply,
      exists_eq_right]

private theorem preconnected_core (hCH : continuum.{0} = aleph 1) :
    PreconnectedSpace (MultiPoint.Space (baireMillerSet hCH) (basePt hCH)) := by
  let X := baireMillerSet hCH
  let p₀ := basePt hCH
  let Y := MultiPoint.Space X p₀
  have hni : ¬IsOpen ({p₀} : Set X) := not_isOpen_singleton_basePt hCH
  have : PreconnectedSpace X := (widelyConnectedSpace_baireMillerSet hCH).toPreconnectedSpace
  have hXconn : ConnectedSpace X := ⟨(nontrivial_baireMillerSet hCH).to_nonempty⟩
  -- Connectedness of `Y`: if `U, V` partition `Y` into nonempty open sets, neither can be
  -- contained in `range twin` (every open nbhd of `twin α` meets `range of`), so `U ∩ range of`
  -- and `V ∩ range of` are nonempty open sets partitioning `range of` — and `X \ {p₀}` is
  -- connected because `p₀` is not a cut point of `X` (`baireMillerSet` has `p₀ ∉ seed`, and
  -- removing `{p₀}` leaves `X \ {p₀}` connected by `BaireMiller`!).
  -- Even simpler: if `U, V` partition `Y` into clopen sets, `U` and `V` cannot BOTH contain
  -- twins? Actually one of `U, V` contains `twin ⊥`, say `twin ⊥ ∈ U`. Let `U' = insert p₀ (proj 
  -- and `V' = proj '' (V ∩ range of)` — wait: if `V` ALSO contains some `twin β`, then `p₀` is
  -- in the closure of BOTH `U ∩ range of` and `V ∩ range of`, so `U' ∪ V' = X`, `U'` is open
  -- around `p₀`? Wait: `V` has `V₀ ∋ p₀` with `V₀ \ {p₀} ⊆ V`, contradicting `U₀ ∋ p₀` with
  -- `U₀ \ {p₀} ⊆ U` since `(U₀ ∩ V₀) \ {p₀} ≠ ∅`!!
  -- OH!! ALL TWINS MUST BELONG TO THE SAME CLOPEN PIECE!!
  have hYconn : PreconnectedSpace Y := by
    refine ⟨fun U V hUo hVo hcov ⟨a, _, haU⟩ ⟨b, _, hbV⟩ ↦ ?_⟩
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty] at hemp
    have hdisj : Disjoint U V := by
      rw [Set.disjoint_iff_inter_eq_empty]; simpa only [subset_univ, inf_of_le_right] using hemp
    have hnot_both_twin : ¬((∃ α, .twin α ∈ U) ∧ (∃ β, .twin β ∈ V)) := by
      rintro ⟨⟨α, hαU⟩, ⟨β, hβV⟩⟩
      obtain ⟨W₁, hW₁o, hpW₁, hW₁s⟩ := hUo.2 α hαU
      obtain ⟨W₂, hW₂o, hpW₂, hW₂s⟩ := hVo.2 β hβV
      have hne' : ((W₁ ∩ W₂) \ {p₀}).Nonempty := by
        by_contra hE
        rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hE
        exact hni ((Subset.antisymm hE (singleton_subset_iff.mpr ⟨hpW₁, hpW₂⟩)) ▸ hW₁o.inter hW₂o)
      obtain ⟨x, ⟨hx1, hx2⟩, hxne⟩ := hne'
      exact disjoint_left.mp hdisj (hW₁s ⟨x, hxne⟩ hx1) (hW₂s ⟨x, hxne⟩ hx2)
    -- WLOG `twin ⊥ ∈ U` (if `twin ⊥ ∈ V`, swap `U` and `V`).
    have hcases : (∀ α, .twin α ∈ U) ∨ (∀ α, .twin α ∈ V) := by
      rcases hcov (mem_univ (Space.twin ⊥)) with h0U | h0V
      · left; intro α
        exact (hcov (mem_univ (Space.twin α))).resolve_right fun hαV ↦
          hnot_both_twin ⟨⟨⊥, h0U⟩, ⟨α, hαV⟩⟩
      · right; intro α
        exact (hcov (mem_univ (Space.twin α))).resolve_left fun hαU ↦
          hnot_both_twin ⟨⟨α, hαU⟩, ⟨⊥, h0V⟩⟩
    have hopen_of_all_twins : ∀ {A B : Set Y}, IsOpen A → IsOpen B → Set.univ ⊆ A ∪ B →
        Disjoint A B → (∀ α, .twin α ∈ A) → B.Nonempty → False := by
      intro A B hAo hBo hAB hdisjAB hAtwin ⟨y, hyB⟩
      have hBof : ∃ x : {x : X // x ≠ p₀}, Space.of x ∈ B := by
        cases y with
        | of x => exact ⟨x, hyB⟩
        | twin α => exact (disjoint_left.mp hdisjAB (hAtwin α) hyB).elim
      obtain ⟨xB, hxB⟩ := hBof
      let A' : Set X := insert p₀ (Subtype.val '' (Space.of ⁻¹' A))
      let B' : Set X := Subtype.val '' (Space.of ⁻¹' B)
      have hA'o : IsOpen A' := by
        rw [isOpen_iff_forall_mem_open]
        rintro z (rfl | ⟨u, huA, rfl⟩)
        · obtain ⟨W, hWo, hpW, hWs⟩ := hAo.2 ⊥ (hAtwin ⊥)
          refine ⟨W, fun w hwW ↦ ?_, hWo, hpW⟩
          by_cases hwp : w = p₀
          · exact Or.inl hwp
          · exact Or.inr ⟨⟨w, hwp⟩, hWs ⟨w, hwp⟩ hwW, rfl⟩
        · obtain ⟨W, hWo, hWA⟩ := isOpen_induced_iff.mp hAo.1
          have huW : u.val ∈ W := (Set.ext_iff.mp hWA u).mpr huA
          refine ⟨W \ {p₀}, fun w ⟨hwW, hwp⟩ ↦ Or.inr ⟨⟨w, hwp⟩,
            (Set.ext_iff.mp hWA ⟨w, hwp⟩).mp hwW, rfl⟩,
            hWo.sdiff isClosed_singleton, ⟨huW, u.property⟩⟩
      have hB'o : IsOpen B' := by
        obtain ⟨W, hWo, hWB⟩ := isOpen_induced_iff.mp hBo.1
        have heq : B' = W \ {p₀} := by
          ext w; simp only [B', mem_image, mem_preimage, Set.mem_sdiff, mem_singleton_iff]
          constructor
          · rintro ⟨u, huB, rfl⟩; exact ⟨(Set.ext_iff.mp hWB u).mpr huB, u.property⟩
          · rintro ⟨hwW, hwp⟩; exact ⟨⟨w, hwp⟩, (Set.ext_iff.mp hWB ⟨w, hwp⟩).mp hwW, rfl⟩
        rw [heq]; exact hWo.sdiff isClosed_singleton
      have hcovX : Set.univ ⊆ A' ∪ B' := fun w _ ↦ by
        by_cases hwp : w = p₀
        · exact Or.inl (Or.inl hwp)
        · rcases hAB (mem_univ (Space.of ⟨w, hwp⟩)) with hA | hB
          · exact Or.inl (Or.inr ⟨⟨w, hwp⟩, hA, rfl⟩)
          · exact Or.inr ⟨⟨w, hwp⟩, hB, rfl⟩
      obtain ⟨w, -, hwA', hwB'⟩ := hXconn.isPreconnected_univ A' B' hA'o hB'o hcovX
        ⟨p₀, trivial, Or.inl rfl⟩ ⟨xB.val, trivial, ⟨xB, hxB, rfl⟩⟩
      rcases hwB' with ⟨u, huB, rfl⟩
      rcases hwA' with hEq | ⟨v, hvA, hvu⟩
      · exact u.property hEq
      · exact disjoint_left.mp hdisjAB (Subtype.ext hvu ▸ hvA) huB
    rcases hcases with hU | hV
    · exact hopen_of_all_twins hUo hVo hcov hdisj hU ⟨b, hbV⟩
    · exact hopen_of_all_twins hVo hUo (by simpa [union_comm] using hcov) hdisj.symm hV ⟨a, haU⟩
  exact hYconn

private theorem connected_and_biconnected_core (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace (MultiPoint.Space (baireMillerSet hCH) (basePt hCH)) ∧
      ¬HasDispersionPoint (MultiPoint.Space (baireMillerSet hCH) (basePt hCH)) ∧
      HasCountableDispersionSet (MultiPoint.Space (baireMillerSet hCH) (basePt hCH)) := by
  let X := baireMillerSet hCH
  let p₀ := basePt hCH
  let Y := MultiPoint.Space X p₀
  have hni : ¬IsOpen ({p₀} : Set X) := not_isOpen_singleton_basePt hCH
  have : PreconnectedSpace X := (widelyConnectedSpace_baireMillerSet hCH).toPreconnectedSpace
  have hXconn : ConnectedSpace X := ⟨(nontrivial_baireMillerSet hCH).to_nonempty⟩
  have hXbic : BiconnectedSpace X := biconnected_baireMillerSet hCH
  have hXwide : WidelyConnectedSpace X := widelyConnectedSpace_baireMillerSet hCH
  -- Connectedness of `Y` (and of `Y \ {q}` for any `q`):
  -- Any clopen set `U` in `Y` meeting `range of` is clopen in `X \ {p₀}`; since `X \ {p₀}` is
  -- connected (`X` has no dispersion point? Even better, `X` is widely connected so every
  -- nonempty open set of `X` meets `X \ {p₀}` and any clopen partition of `Y` induces a clopen
  -- partition of `X \ {p₀}` — wait: if `p₀` is NOT a cut point of `X`, `X \ {p₀}` is connected!).
  -- Better: `proj` is continuous, and for any `C ⊆ Y` preconnected with `C.Nontrivial`,
  -- `(proj '' C).Nontrivial` because `range twin` is discrete!
  have hproj_nontriv : ∀ {C : Set Y}, IsPreconnected C → C.Nontrivial →
      (MultiPoint.proj '' C : Set X).Nontrivial := by
    intro C hC hCn
    by_contra hnot
    have hsub : (MultiPoint.proj '' C : Set X).Subsingleton := Set.not_nontrivial_iff.mp hnot
    obtain ⟨a, haC, b, hbC, hab⟩ := hCn
    -- `proj a = proj b`, so both must be `twin` (since `proj` is injective on `range of` and
    -- `of x` has `proj (of x) = x.val ≠ p₀ = proj (twin α)`).
    have htwin : ∀ y ∈ C, ∃ α : OmegaOne, y = .twin α := fun y hyC ↦ by
      cases y with
      | twin α => exact ⟨α, rfl⟩
      | of x =>
        exfalso
        -- Then `a` or `b` differs from `of x`, yet `proj` is equal to `x.val ≠ p₀`, impossible!
        have hax : MultiPoint.proj a = x.val :=
          hsub (mem_image_of_mem _ haC) (mem_image_of_mem _ hyC)
        have hbx : MultiPoint.proj b = x.val :=
          hsub (mem_image_of_mem _ hbC) (mem_image_of_mem _ hyC)
        cases a with
        | twin _ => exact x.property hax.symm
        | of a' =>
          cases b with
          | twin _ => exact x.property hbx.symm
          | of b' =>
            exact hab (congrArg Space.of (Subtype.ext (hax.trans hbx.symm)))
    obtain ⟨α, rfl⟩ := htwin a haC
    let U : Set Y := insert (.twin α) (range Space.of)
    let V : Set Y := {.twin α}ᶜ
    have hUo : IsOpen U := by
      simpa [U, ← image_univ] using
        isOpen_twin_nbhd (X := X) (p₀ := p₀) (α := α) isOpen_univ trivial
    have hVo : IsOpen V := (MultiPoint.t1Space (X := X) (p₀ := p₀)).t1 (.twin α) |>.isOpen_compl
    have hcov : C ⊆ U ∪ V := fun z _ ↦ by
      by_cases hz : z = .twin α
      · exact Or.inl (hz ▸ mem_insert _ _)
      · exact Or.inr hz
    obtain ⟨z, hzC, hzU, hzne⟩ :=
      hC U V hUo hVo hcov ⟨.twin α, haC, mem_insert _ _⟩ ⟨b, hbC, hab.symm⟩
    rcases hzU with rfl | ⟨x, rfl⟩
    · exact hzne rfl
    · obtain ⟨_, h⟩ := htwin (.of x) hzC; cases h
  have hYconn : PreconnectedSpace Y := preconnected_core hCH
  -- Biconnectedness of `Y`:
  have hYbic : BiconnectedSpace Y := by
    refine ⟨fun S T hS hT hdisj huniv ↦ ?_⟩
    by_contra hnot; push Not at hnot
    -- Both `proj '' S` and `proj '' T` are nontrivial preconnected subsets of `X`, so both are
    -- dense in `X` (since `X` is widely connected!) — in fact `X` is biconnected, wait:
    -- `proj '' S` and `proj '' T` could intersect ONLY at `p₀` if `S` and `T` split `range twin`!
    -- CHECK THAT: if `S` and `T` are disjoint, `S ∩ T = ∅`, and `proj '' S ∩ proj '' T ⊆ {p₀}`!
    -- Wait: `S` and `T` partition `Y`, so `proj '' S` and `proj '' T` cover `X` and meet ONLY
    -- at `p₀` (if at all)!
    -- Removing `p₀` from `proj '' S` or `proj '' T`? Even better: `proj '' S` and `proj '' T`
    -- are BOTH dense in `X` and connected, and in `baireMillerSet hCH`, `p₀ ∉ seed`!
    -- Wait: in `baireMillerSet`, every separating curve `J_a` meets `X` ONLY inside `seed` (which
    -- avoids `p₀`!!)! So `proj '' S` and `proj '' T` BOTH meet every `J_a` in `seed ⊆ X \ {p₀}`,
    -- which means `Q = proj '' S \ {p₀}` would give `HasPropertyB` on `baireMillerSet`!!
    -- YES!! `S ∩ range of` and `T ∩ range of` are DISJOINT and cover `X \ {p₀}` (hence cover `see
    -- and both `proj '' S` and `proj '' T` are nontrivial connected (hence dense, hence meet EVERY
    -- separating curve `J_a` in `seed`!!)!
    apply not_hasPropertyB_baireMillerSet hCH
    refine ⟨MultiPoint.proj '' S, fun B hB ↦ ?_⟩
    obtain ⟨a, rfl⟩ := hB
    have hsep : MillerTheory.SeparatingSet
        ((Subtype.val : X → carrier) ⁻¹'
          ((Subtype.val : carrier → ℝ × ℝ) ⁻¹'
            (baireStages (eSep hCH) (eTr hCH) (eBa hCH) a).curve.curve)) :=
      (baireStages (eSep hCH) (eTr hCH) (eBa hCH) a).curve.separating_carrier.preimage_subtype
        (dense_baireMillerSet hCH)
    have hSconn : IsPreconnected (MultiPoint.proj '' S) :=
      hS.image _ continuous_proj.continuousOn
    have hTconn : IsPreconnected (MultiPoint.proj '' T) :=
      hT.image _ continuous_proj.continuousOn
    have hSdense : Dense (MultiPoint.proj '' S) :=
      hXwide.dense_of_preconnected _ hSconn (hproj_nontriv hS hnot.1).not_subsingleton
    have hTdense : Dense (MultiPoint.proj '' T) :=
      hXwide.dense_of_preconnected _ hTconn (hproj_nontriv hT hnot.2).not_subsingleton
    obtain ⟨x₁, hx₁J, hx₁S⟩ := hsep.inter_nonempty hSconn hSdense
    obtain ⟨x₂, hx₂J, hx₂T⟩ := hsep.inter_nonempty hTconn hTdense
    refine ⟨⟨x₁, hx₁J, hx₁S⟩, ⟨x₂, hx₂J, fun hx₂S ↦ ?_⟩⟩
    have hx₂seed : x₂.val ∈ seed :=
      (eTr hCH a).property.1 (BaireMiller.mem_trace_of_mem_curve_baire hCH a x₂.property hx₂J)
    have hx₂ne : x₂ ≠ p₀ := fun heq ↦ basePt_notMem_seed hCH (congrArg Subtype.val heq ▸ hx₂seed)
    obtain ⟨y₁, hy₁S, hy₁eq⟩ := hx₂S
    obtain ⟨y₂, hy₂T, hy₂eq⟩ := hx₂T
    cases y₁ with
    | twin _ => exact hx₂ne hy₁eq.symm
    | of u₁ =>
      cases y₂ with
      | twin _ => exact hx₂ne hy₂eq.symm
      | of u₂ =>
        have : u₁ = u₂ := Subtype.ext (hy₁eq.trans hy₂eq.symm)
        exact disjoint_left.mp hdisj hy₁S (this ▸ hy₂T)
  -- No dispersion point: for any `q : Y`, `proj ⁻¹' (X \ {proj q})`? Better: if `q` is a dispersion
  -- point of `Y`, then `proj '' (Y \ {q})` is `X` (if `q = twin α`) or `X \ {x}` (if `q = of x`).
  -- Since `X` has NO dispersion point (wait: `DoubledBaireMillerSet` proves `¬HasDispersionPoint`
  -- on `baireMillerSet`? Actually we can prove `¬HasDispersionPoint Y` directly:
  -- if `q = twin α`, `Y \ {twin α}` still contains `twin β` (`β ≠ α`) and ALL of `range of`, so
  -- `Y \ {twin α}` is STILL connected (same proof as `hYconn`!)!
  -- If `q = of x`, `X \ {x}` is connected? Wait: `baireMillerSet` has no dispersion point, so
  -- `X \ {x}` has a nontrivial connected subset `C`! If `p₀ ∉ C`, `of '' C` is nontrivial connected
  -- in `Y \ {of x}`; if `p₀ ∈ C`, `insert (twin ⊥) (of '' (C \ {p₀}))` is homeomorphic to `C`
  -- (hence nontrivial connected in `Y \ {of x}`)!!
  have hYnodisp : ¬HasDispersionPoint Y := by
    rintro ⟨q, hq⟩
    -- Notice `S_0 := insert (twin β) (range of)` for a fixed `β` is homeomorphic to `X`!
    -- Specifically, pick `β : OmegaOne` such that `twin β ≠ q`.
    have hexβ : ∃ β : OmegaOne, Space.twin β ≠ q := by
      cases q with
      | of _ => exact ⟨⊥, fun h ↦ by cases h⟩
      | twin α => exact ⟨Order.succ α, fun h ↦ (ne_of_lt (Order.lt_succ α)).symm (twin_injective h)⟩
    obtain ⟨β, hβne⟩ := hexβ
    let emb : X → Y := fun x ↦ if hx : x = p₀ then .twin β else .of ⟨x, hx⟩
    have hemb_cont : Continuous emb := by
      rw [continuous_def]
      intro U hUo
      rw [isOpen_iff_forall_mem_open]
      intro x hxU
      by_cases hxp : x = p₀
      · subst hxp
        have hβU : Space.twin β ∈ U := by simpa [emb] using hxU
        obtain ⟨V, hVo, hpV, hVs⟩ := hUo.2 β hβU
        refine ⟨V, fun z hzV ↦ ?_, hVo, hpV⟩
        by_cases hzp : z = p₀
        · simpa [emb, hzp] using hβU
        · simpa [emb, hzp] using hVs ⟨z, hzp⟩ hzV
      · have hxU' : Space.of ⟨x, hxp⟩ ∈ U := by simpa [emb, hxp] using hxU
        obtain ⟨W, hWo, hWU⟩ := isOpen_induced_iff.mp hUo.1
        have hxW : x ∈ W := (Set.ext_iff.mp hWU ⟨x, hxp⟩).mpr hxU'
        refine ⟨W \ {p₀}, fun z ⟨hzW, hzp⟩ ↦ ?_, hWo.sdiff isClosed_singleton, ⟨hxW, hxp⟩⟩
        have hzp' : z ≠ p₀ := hzp
        simp only [mem_preimage, emb, hzp', ↓reduceDIte]
        exact (Set.ext_iff.mp hWU ⟨z, hzp'⟩).mp hzW
    have hemb_inj : Function.Injective emb := fun a b hab ↦ by
      by_cases ha : a = p₀ <;> by_cases hb : b = p₀
      · exact ha.trans hb.symm
      · simp only [ne_eq, ha, ↓reduceDIte, hb, reduceCtorEq, emb] at hab
      · simp only [ne_eq, ha, ↓reduceDIte, hb, reduceCtorEq, emb] at hab
      · simp only [emb, ha, hb, ↓reduceDIte] at hab
        exact congrArg Subtype.val (of_injective hab)
    have hXnodisp : ¬HasDispersionPoint X := by
      let _ : WidelyConnectedSpace X := hXwide
      let _ : Nontrivial X := nontrivial_baireMillerSet hCH
      exact (MillerTheory.biconnected_no_dispersion _
        (by
          rintro _ ⟨a, rfl⟩
          exact (baireStages (eSep hCH) (eTr hCH) (eBa hCH) a)
            |>.curve.separating_carrier.preimage_subtype (dense_baireMillerSet hCH))
        (not_hasPropertyB_baireMillerSet hCH)).2
    have hnotdisp_pt : ¬IsTotallyDisconnected ({MultiPoint.proj q}ᶜ : Set X) :=
      fun htd ↦ hXnodisp ⟨MultiPoint.proj q, htd⟩
    -- Unfold `IsTotallyDisconnected`: there is a nontrivial preconnected `C ⊆ {proj q}ᶜ`.
    have hexC : ∃ C : Set X, C ⊆ {MultiPoint.proj q}ᶜ ∧ IsPreconnected C ∧ C.Nontrivial := by
      by_contra hall; push Not at hall
      exact hnotdisp_pt fun C hCsub hCpc ↦ hall C hCsub hCpc
    obtain ⟨C, hCsub, hCpc, hCn⟩ := hexC
    have hsubY : emb '' C ⊆ {q}ᶜ := by
      rintro _ ⟨x, hxC, rfl⟩ hEq
      by_cases hxp : x = p₀
      · simp only [emb, hxp, ↓reduceDIte] at hEq
        exact hβne hEq
      · simp only [emb, hxp, ↓reduceDIte] at hEq
        exact hCsub hxC (show x = MultiPoint.proj q by rw [← hEq]; rfl)
    have hss := hq (emb '' C) hsubY (hCpc.image emb hemb_cont.continuousOn)
    obtain ⟨a, haC, b, hbC, hab⟩ := hCn
    exact hab (hemb_inj (hss (mem_image_of_mem emb haC) (mem_image_of_mem emb hbC)))
  -- Countable dispersion set: `D = of '' (seed \ {p₀})` (wait: `p₀ ∉ seed`, so `of '' seed` is
  -- countable and `Y \ D` is totally disconnected because any nontrivial connected `C ⊆ Y \ D`
  -- projects to a nontrivial connected `proj '' C ⊆ X`, which is dense, hence meets curve `⊥`
  -- inside `seed`, contradicting `C ⊆ Y \ D`!).
  have hYcds : HasCountableDispersionSet Y := by
    let D : Set Y := Space.of '' ((Subtype.val : {x : X // x ≠ p₀} → X) ⁻¹'
      ((Subtype.val : X → carrier) ⁻¹' seed))
    refine ⟨D, ((seed_countable.preimage Subtype.val_injective).preimage
      Subtype.val_injective).image _,
      fun C hCsub hCpc ↦ ?_⟩
    by_contra hnot
    have hC'n := hproj_nontriv hCpc (Set.not_subsingleton_iff.mp hnot)
    have hC'pc : IsPreconnected (MultiPoint.proj '' C) := hCpc.image _ continuous_proj.continuousOn
    have hC'dense : Dense (MultiPoint.proj '' C) :=
      hXwide.dense_of_preconnected _ hC'pc hC'n.not_subsingleton
    have hsep : MillerTheory.SeparatingSet
        ((Subtype.val : X → carrier) ⁻¹'
          ((Subtype.val : carrier → ℝ × ℝ) ⁻¹'
            (baireStages (eSep hCH) (eTr hCH) (eBa hCH) ⊥).curve.curve)) :=
      (baireStages (eSep hCH) (eTr hCH) (eBa hCH) ⊥).curve.separating_carrier.preimage_subtype
        (dense_baireMillerSet hCH)
    obtain ⟨x, hxS, ⟨y, hyC, hyeq⟩⟩ := hsep.inter_nonempty hC'pc hC'dense
    have hxSeed : x.val ∈ seed :=
      (eTr hCH ⊥).property.1 (BaireMiller.mem_trace_of_mem_curve_baire hCH ⊥ x.property hxS)
    cases y with
    | twin _ => exact basePt_notMem_seed hCH (congrArg Subtype.val hyeq ▸ hxSeed)
    | of u =>
      have huSeed : u.val.val ∈ seed := congrArg Subtype.val hyeq ▸ hxSeed
      exact hCsub hyC ⟨u, huSeed, rfl⟩
  exact ⟨hYbic, hYnodisp, hYcds⟩

theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace OmegaOnePointMillerSet :=
  (Homeomorph.biconnectedSpace_iff (homeomorphCH hCH)).mpr (connected_and_biconnected_core hCH).1

theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint OmegaOnePointMillerSet :=
  fun h ↦ (connected_and_biconnected_core hCH).2.1
    ((Homeomorph.hasDispersionPoint_iff (homeomorphCH hCH)).mp h)

theorem hasCountableDispersionSet (hCH : continuum.{0} = aleph 1) :
    HasCountableDispersionSet OmegaOnePointMillerSet :=
  (Homeomorph.hasCountableDispersionSet_iff (homeomorphCH hCH)).mpr
    (connected_and_biconnected_core hCH).2.2

theorem not_locallyConnectedSpace (hCH : continuum.{0} = aleph 1) :
    ¬LocallyConnectedSpace OmegaOnePointMillerSet := by
  intro hlc
  have : FirstCountableTopology OmegaOnePointMillerSet := firstCountableTopology hCH
  have : T1Space OmegaOnePointMillerSet := t1Space hCH
  have : BiconnectedSpace OmegaOnePointMillerSet := biconnectedSpace hCH
  exact (not_subsingleton_iff_nontrivial.mpr (nontrivial hCH))
    subsingleton_of_firstCountable_locallyConnected_t1_biconnected

end OmegaOnePointMillerSet

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.StoneCechNaturalsCofiniteArcs
section _Consolidated_002

/-!
# Stone–Čech compactification of `ℕ` with cofinite arcs between all pairs

We construct the space `TopologyByExample.BetaNCofiniteArcs`, obtained from `βℕ` (`Ultrafilter ℕ`)
by attaching a pairwise disjoint copy of `(0, 1)` carrying the cofinite topology between each
unordered pair of distinct points `{x, y}` of `βℕ`, with every neighbourhood of `x` or `y` required
to contain the whole attached arc.

We prove `CompactSpace`, `ConnectedSpace`, `PrespectralSpace`, `ArcConnectedSpace`,
`LocallyArcConnectedSpace`, `ContainsBetaNat`, `FSpace`, `T0Space`, and `¬ T1Space`.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology unitInterval

namespace TopologyByExample

namespace BetaNCofiniteArcs

/-- An unordered pair of distinct points of `βℕ`. -/
abbrev Edge : Type := {e : Sym2 (Ultrafilter ℕ) // ¬ e.IsDiag}

/-- Construct an edge from two distinct points of `βℕ`. -/
def mkEdge {x y : Ultrafilter ℕ} (h : x ≠ y) : Edge :=
  ⟨s(x, y), Sym2.mk_isDiag_iff.not.2 h⟩

/-- The underlying set of `βℕ` with a cofinite arc of size continuum attached between every pair
of distinct points. -/
inductive Space : Type
  | base (x : Ultrafilter ℕ)
  | arc (e : Edge) (t : Ioo (0 : ℝ) 1)

end BetaNCofiniteArcs

/-- `βℕ` with a cofinite arc of size continuum attached between every pair of distinct points. -/
abbrev BetaNCofiniteArcs : Type := BetaNCofiniteArcs.Space

namespace BetaNCofiniteArcs

/-- The open arc fibre attached to an edge `e`. -/
def edgeSet (e : Edge) : Set Space :=
  range fun t : Ioo (0 : ℝ) 1 ↦ Space.arc e t

theorem mem_edgeSet_iff {e : Edge} {z : Space} :
    z ∈ edgeSet e ↔ ∃ t : Ioo (0 : ℝ) 1, z = Space.arc e t :=
  ⟨fun ⟨t, ht⟩ ↦ ⟨t, ht.symm⟩, fun ⟨t, ht⟩ ↦ ⟨t, ht.symm⟩⟩

theorem base_notMem_edgeSet (x : Ultrafilter ℕ) (e : Edge) :
    Space.base x ∉ edgeSet e := by
  rintro ⟨_, h⟩
  cases h

theorem arc_mem_edgeSet_iff (e₁ e₂ : Edge) (t : Ioo (0 : ℝ) 1) :
    Space.arc e₁ t ∈ edgeSet e₂ ↔ e₁ = e₂ := by
  constructor
  · rintro ⟨_, h⟩
    cases h
    rfl
  · rintro rfl
    exact ⟨t, rfl⟩

instance : Nonempty Space := ⟨Space.base (pure 0)⟩

instance : Nontrivial Space :=
  ⟨⟨Space.base (pure 0), Space.base (pure 1), fun h ↦ by
    have h01 : (pure 0 : Ultrafilter ℕ) = pure 1 := Space.base.inj h
    have := Ultrafilter.pure_injective h01
    omega⟩⟩

instance : TopologicalSpace Space where
  IsOpen U :=
    IsOpen (Space.base ⁻¹' U) ∧
    (∀ e : Edge, (U ∩ edgeSet e).Nonempty → (edgeSet e \ U).Finite) ∧
    (∀ x : Ultrafilter ℕ, Space.base x ∈ U → ∀ e : Edge, x ∈ e.val → edgeSet e ⊆ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ by simp, fun _ _ _ _ ↦ subset_univ _⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun e ⟨z, ⟨hzs, hzt⟩, hze⟩ ↦ ?_, fun x ⟨hxs, hxt⟩ e hxe ↦ ?_⟩
    · have h1 := hs.2.1 e ⟨z, hzs, hze⟩
      have h2 := ht.2.1 e ⟨z, hzt, hze⟩
      refine (h1.union h2).subset fun w ⟨hwe, hwn⟩ ↦ ?_
      by_cases hws : w ∈ s
      · exact Or.inr ⟨hwe, fun hwt ↦ hwn ⟨hws, hwt⟩⟩
      · exact Or.inl ⟨hwe, hws⟩
    · exact subset_inter (hs.2.2 x hxs e hxe) (ht.2.2 x hxt e hxe)
  isOpen_sUnion S hS := by
    refine ⟨?_, fun e ⟨z, ⟨U, hUS, hzU⟩, hze⟩ ↦ ?_, fun x ⟨U, hUS, hxU⟩ e hxe ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · exact ((hS U hUS).2.1 e ⟨z, hzU, hze⟩).subset fun w ⟨hwe, hwn⟩ ↦
        ⟨hwe, fun hwU ↦ hwn ⟨U, hUS, hwU⟩⟩
    · exact ((hS U hUS).2.2 x hxU e hxe).trans (subset_sUnion_of_mem hUS)

/-! ### Basic open sets, compactness, prespectrality, and `ContainsBetaNat` -/

/-- For `V ⊆ βℕ`, the set consisting of `V` together with all attached arcs incident to `V`. -/
def basicOpen (V : Set (Ultrafilter ℕ)) : Set Space :=
  {z | match z with
    | Space.base x => x ∈ V
    | Space.arc e _ => ∃ x ∈ V, x ∈ e.val}

theorem edgeSet_subset_basicOpen {V : Set (Ultrafilter ℕ)} {e : Edge} {x : Ultrafilter ℕ}
    (hxV : x ∈ V) (hxe : x ∈ e.val) : edgeSet e ⊆ basicOpen V := by
  rintro _ ⟨t, rfl⟩
  exact ⟨x, hxV, hxe⟩

theorem isOpen_basicOpen {V : Set (Ultrafilter ℕ)} (hV : IsOpen V) : IsOpen (basicOpen V) := by
  refine ⟨hV, ?_, ?_⟩
  · intro e ⟨z, hzV, hze⟩
    obtain ⟨t, rfl⟩ := mem_edgeSet_iff.1 hze
    obtain ⟨x, hxV, hxe⟩ := hzV
    rw [sdiff_eq_empty.2 (edgeSet_subset_basicOpen hxV hxe)]
    exact finite_empty
  · intro x hxV e hxe
    exact edgeSet_subset_basicOpen hxV hxe

theorem isCompact_basicOpen {V : Set (Ultrafilter ℕ)} (hV : IsCompact V) :
    IsCompact (basicOpen V) := by
  rw [isCompact_iff_finite_subcover]
  intro ι O hO hcov
  have hVcov : V ⊆ ⋃ i, Space.base ⁻¹' O i := fun x hx ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (show Space.base x ∈ basicOpen V from hx))
    exact mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨t, ht⟩ := hV.elim_finite_subcover (fun i ↦ Space.base ⁻¹' O i) (fun i ↦ (hO i).1) hVcov
  refine ⟨t, fun z hz ↦ ?_⟩
  rcases z with x | ⟨e, s⟩
  · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht hz)
    exact mem_iUnion₂.2 ⟨i, hit, hi⟩
  · obtain ⟨x, hxV, hxe⟩ := hz
    obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht hxV)
    exact mem_iUnion₂.2 ⟨i, hit, (hO i).2.2 x hi e hxe ⟨s, rfl⟩⟩

theorem basicOpen_univ : basicOpen (univ : Set (Ultrafilter ℕ)) = univ := by
  ext z
  simp only [basicOpen, mem_ofPred_eq, mem_univ, iff_true]
  rcases z with x | ⟨e, s⟩
  · trivial
  · obtain ⟨x, hxe⟩ : ∃ x : Ultrafilter ℕ, x ∈ e.val :=
      Sym2.ind (fun x _ ↦ ⟨x, Sym2.mem_mk_left x _⟩) e.val
    exact ⟨x, trivial, hxe⟩

instance compactSpace : CompactSpace Space :=
  ⟨basicOpen_univ ▸ isCompact_basicOpen isCompact_univ⟩

private theorem isOpen_cofinite_edge {e : Edge} {U : Set Space} (hU : U ⊆ edgeSet e)
    (hfin : (edgeSet e \ U).Finite) : IsOpen U := by
  refine ⟨?_, ?_, ?_⟩
  · have hemp : Space.base ⁻¹' U = ∅ := by
      ext x
      simp only [mem_empty_iff_false, iff_false]
      intro hx
      exact base_notMem_edgeSet x e (hU hx)
    rw [hemp]
    exact isOpen_empty
  · intro e' ⟨z, hzU, hze'⟩
    obtain ⟨t, rfl⟩ := mem_edgeSet_iff.1 hze'
    have heq : e' = e := (arc_mem_edgeSet_iff e' e t).1 (hU hzU)
    subst heq
    exact hfin
  · intro x hxU
    exact (base_notMem_edgeSet x e (hU hxU)).elim

private theorem isCompact_cofinite_edge {e : Edge} {U : Set Space} (hU : U ⊆ edgeSet e) :
    IsCompact U := by
  rw [isCompact_iff_finite_subcover]
  intro ι O hO hcov
  rcases U.eq_empty_or_nonempty with rfl | ⟨u₀, hu₀⟩
  · exact ⟨∅, by simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, Std.le_refl]⟩
  · obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov hu₀)
    have hrem : (U \ O i₀).Finite :=
      ((hO i₀).2.1 e ⟨u₀, hi₀, hU hu₀⟩).subset fun z hz ↦ ⟨hU hz.1, hz.2⟩
    have hchoose : ∀ z ∈ U \ O i₀, ∃ i, z ∈ O i := fun z hz ↦ mem_iUnion.1 (hcov hz.1)
    choose f hf using hchoose
    classical
    refine ⟨insert i₀ (hrem.toFinset.attach.image fun z ↦ f z.val (hrem.mem_toFinset.1 z.prop)), ?_⟩
    intro z hz
    by_cases h0 : z ∈ O i₀
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, h0⟩
    · have hzm : z ∈ U \ O i₀ := ⟨hz, h0⟩
      refine mem_iUnion₂.2 ⟨f z hzm, Finset.mem_insert_of_mem ?_, hf z hzm⟩
      exact Finset.mem_image.2 ⟨⟨z, hrem.mem_toFinset.2 hzm⟩, Finset.mem_attach _ _, rfl⟩

instance prespectralSpace : PrespectralSpace Space := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
  intro z U hzU hU
  rcases z with x | ⟨e, s⟩
  · have hx : x ∈ Space.base ⁻¹' U := hzU
    obtain ⟨V, ⟨A, rfl⟩, hxV, hVU⟩ :=
      ultrafilterBasis_is_basis.mem_nhds_iff.1 (hU.1.mem_nhds hx)
    have hVopen : IsOpen {u : Ultrafilter ℕ | A ∈ u} := ultrafilter_isOpen_basic A
    have hVcomp : IsCompact {u : Ultrafilter ℕ | A ∈ u} := (ultrafilter_isClosed_basic A).isCompact
    refine ⟨basicOpen {u : Ultrafilter ℕ | A ∈ u},
      ⟨isOpen_basicOpen hVopen, isCompact_basicOpen hVcomp⟩, hxV, ?_⟩
    intro w hw
    rcases w with y | ⟨e, t⟩
    · exact hVU hw
    · obtain ⟨y, hyV, hye⟩ := hw
      exact hU.2.2 y (hVU hyV) e hye ⟨t, rfl⟩
  · have hfin : (edgeSet e \ (U ∩ edgeSet e)).Finite :=
      (hU.2.1 e ⟨Space.arc e s, hzU, ⟨s, rfl⟩⟩).subset fun w hw ↦
        ⟨hw.1, fun hwU ↦ hw.2 ⟨hwU, hw.1⟩⟩
    refine ⟨U ∩ edgeSet e,
      ⟨isOpen_cofinite_edge inter_subset_right hfin, isCompact_cofinite_edge inter_subset_right⟩,
      ⟨hzU, ⟨s, rfl⟩⟩, inter_subset_left⟩

instance containsBetaNat : ContainsBetaNat Space := by
  refine ⟨⟨Space.base, ?_⟩⟩
  refine ⟨⟨?_⟩, fun _ _ h ↦ Space.base.inj h⟩
  ext V
  constructor
  · intro hV
    exact ⟨basicOpen V, isOpen_basicOpen hV, rfl⟩
  · rintro ⟨U, hU, rfl⟩
    exact hU.1

/-! ### Separation axioms: T₀ and not T₁ -/

instance t0Space : T0Space Space := by
  rw [t0Space_iff_inseparable]
  intro z₁ z₂ h
  by_contra hne
  rcases z₁ with x₁ | ⟨e₁, s₁⟩ <;> rcases z₂ with x₂ | ⟨e₂, s₂⟩
  · have hxne : x₁ ≠ x₂ := fun hx ↦ hne (congrArg Space.base hx)
    obtain ⟨V, W, hVopen, _, hx₁V, hx₂W, hVW⟩ := t2_separation hxne
    have hopen : IsOpen (basicOpen V) := isOpen_basicOpen hVopen
    exact Set.disjoint_left.1 hVW ((h.mem_open_iff hopen).1 hx₁V) hx₂W
  · have hopen : IsOpen (edgeSet e₂) := isOpen_cofinite_edge Subset.rfl (by simp)
    exact base_notMem_edgeSet x₁ e₂ ((h.mem_open_iff hopen).2 ⟨s₂, rfl⟩)
  · have hopen : IsOpen (edgeSet e₁) := isOpen_cofinite_edge Subset.rfl (by simp)
    exact base_notMem_edgeSet x₂ e₁ ((h.mem_open_iff hopen).1 ⟨s₁, rfl⟩)
  · have hfin : (edgeSet e₁ \ (edgeSet e₁ \ {Space.arc e₂ s₂})).Finite :=
      (finite_singleton _).subset fun w hw ↦ by
        simp only [Set.mem_sdiff, not_and, not_not] at hw
        exact hw.2 hw.1
    have hopen : IsOpen (edgeSet e₁ \ {Space.arc e₂ s₂}) :=
      isOpen_cofinite_edge Set.sdiff_subset hfin
    have hmem : Space.arc e₁ s₁ ∈ edgeSet e₁ \ {Space.arc e₂ s₂} := ⟨⟨s₁, rfl⟩, hne⟩
    exact ((h.mem_open_iff hopen).1 hmem).2 rfl

theorem not_t1Space : ¬ T1Space Space := by
  intro ht1
  let x : Ultrafilter ℕ := pure 0
  let y : Ultrafilter ℕ := pure 1
  have hxy : x ≠ y := fun h ↦ by
    have := Ultrafilter.pure_injective h
    omega
  let e : Edge := mkEdge hxy
  let z : Space := Space.arc e ⟨1 / 2, by norm_num, by norm_num⟩
  have hopen : IsOpen ({z}ᶜ : Set Space) := isClosed_singleton.isOpen_compl
  have hxmem : Space.base x ∈ ({z}ᶜ : Set Space) := fun h ↦ by simp only [one_div,
      mem_singleton_iff, reduceCtorEq, z] at h
  have hsub := hopen.2.2 x hxmem e (Sym2.mem_mk_left x y)
  exact hsub ⟨⟨1 / 2, by norm_num, by norm_num⟩, rfl⟩ rfl

/-! ### F-space (every continuous real-valued function is constant) -/

theorem continuous_real_const (f : C(Space, ℝ)) (z₁ z₂ : Space) : f z₁ = f z₂ := by
  have hedge_const : ∀ (e : Edge) (x : Ultrafilter ℕ) (_hxe : x ∈ e.val) (s : Ioo (0 : ℝ) 1),
      f (Space.arc e s) = f (Space.base x) := by
    intro e x hxe s
    by_contra hne
    obtain ⟨U, V, hU, hV, h1, h2, hdisj⟩ := t2_separation hne
    have hVopen : IsOpen (f ⁻¹' V) := hV.preimage f.continuous
    have hVsub : edgeSet e ⊆ f ⁻¹' V := hVopen.2.2 x h2 e hxe
    exact Set.disjoint_left.1 hdisj h1 (hVsub ⟨s, rfl⟩)
  have hbase_eq : ∀ x y : Ultrafilter ℕ, f (Space.base x) = f (Space.base y) := by
    intro x y
    by_cases hxy : x = y
    · rw [hxy]
    · let e : Edge := mkEdge hxy
      let s : Ioo (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
      exact (hedge_const e x (Sym2.mem_mk_left x y) s).symm.trans
        (hedge_const e y (Sym2.mem_mk_right x y) s)
  have hval : ∀ z : Space, f z = f (Space.base (pure 0)) := by
    rintro (x | ⟨e, s⟩)
    · exact hbase_eq x (pure 0)
    · obtain ⟨x, hxe⟩ : ∃ x : Ultrafilter ℕ, x ∈ e.val :=
        Sym2.ind (fun x _ ↦ ⟨x, Sym2.mem_mk_left x _⟩) e.val
      exact (hedge_const e x hxe s).trans (hbase_eq x (pure 0))
  exact (hval z₁).trans (hval z₂).symm

instance fSpace : FSpace Space := by
  refine ⟨fun f g hdisj ↦ ?_⟩
  by_cases hf : ∃ x : Space, f x ≠ 0
  · obtain ⟨x₀, hx₀⟩ := hf
    have hgf : ∀ y : Space, g y = 0 := by
      intro y
      by_contra hgy
      have hfx : f y ≠ 0 := by rw [continuous_real_const f y x₀]; exact hx₀
      exact Set.disjoint_left.1 hdisj hfx hgy
    have hemp : {y : Space | g y ≠ 0} = ∅ := by
      ext y; simp only [ne_eq, mem_ofPred_eq, hgf y, not_true_eq_false, mem_empty_iff_false]
    rw [hemp, closure_empty]
    exact disjoint_empty _
  · push Not at hf
    have hemp : {y : Space | f y ≠ 0} = ∅ := by
      ext y; simp only [ne_eq, mem_ofPred_eq, hf y, not_true_eq_false, mem_empty_iff_false]
    rw [hemp, closure_empty]
    exact empty_disjoint _

/-! ### Arc connectedness and local arc connectedness -/

/-- Any open interval in `ℝ` minus a finite set contains a nonempty open subinterval. -/
private theorem exists_Ioo_subset_Ioo_diff_finite {a b : ℝ} (hab : a < b) {F : Set ℝ}
    (hF : F.Finite) : ∃ c d : ℝ, c < d ∧ Ioo c d ⊆ Ioo a b \ F := by
  induction F, hF using Set.Finite.induction_on generalizing a b with
  | empty => exact ⟨a, b, hab, by simp only [sdiff_empty, Std.le_refl]⟩
  | @insert r s _ _ ih =>
    by_cases hr : r ∈ Ioo a b
    · obtain ⟨c, d, hcd, hsub⟩ := ih hr.1
      refine ⟨c, d, hcd, fun z hz ↦ ?_⟩
      have hz' := hsub hz
      refine ⟨⟨hz'.1.1, hz'.1.2.trans hr.2⟩, ?_⟩
      rintro (rfl | hzs)
      · exact hz'.1.2.ne rfl
      · exact hz'.2 hzs
    · obtain ⟨c, d, hcd, hsub⟩ := ih hab
      refine ⟨c, d, hcd, fun z hz ↦ ?_⟩
      have hz' := hsub hz
      refine ⟨hz'.1, ?_⟩
      rintro (rfl | hzs)
      · exact hr hz'.1
      · exact hz'.2 hzs

/-- Concatenation of two injective paths meeting only at their shared endpoint is injective. -/
private theorem path_trans_injective {X : Type*} [TopologicalSpace X] {a b c : X}
    {p₁ : Path a b} {p₂ : Path b c} (hp₁ : Function.Injective p₁) (hp₂ : Function.Injective p₂)
    (hmeet : ∀ s t : I, p₁ s = p₂ t → s = 1 ∧ t = 0) :
    Function.Injective (p₁.trans p₂) := by
  intro s t hst
  have h1 : ∀ (u : I) (hu : u.val ≤ 1 / 2), (p₁.trans p₂) u = p₁ ⟨2 * u.val,
      ⟨by linarith [u.prop.1], by linarith⟩⟩ := fun u hu ↦ by
    have hu' : u.val ≤ 2⁻¹ := by linarith
    simp only [Path.trans_apply, one_div, hu', ↓reduceDIte]
  have h2 : ∀ (u : I) (hu : ¬ u.val ≤ 1 / 2), (p₁.trans p₂) u = p₂ ⟨2 * u.val - 1,
      ⟨by linarith, by linarith [u.prop.2]⟩⟩ := fun u hu ↦ by
    have hu' : ¬ u.val ≤ 2⁻¹ := by linarith
    simp only [Path.trans_apply, one_div, hu', ↓reduceDIte]
  by_cases hs : s.val ≤ 1 / 2 <;> by_cases ht : t.val ≤ 1 / 2
  · rw [h1 s hs, h1 t ht] at hst
    have := congrArg Subtype.val (hp₁ hst)
    exact Subtype.ext (by linarith)
  · rw [h1 s hs, h2 t ht] at hst
    obtain ⟨hs1, ht0⟩ := hmeet _ _ hst
    have hs' : 2 * s.val = 1 := congrArg Subtype.val hs1
    have ht' : 2 * t.val - 1 = 0 := congrArg Subtype.val ht0
    exact Subtype.ext (by linarith)
  · rw [h2 s hs, h1 t ht] at hst
    obtain ⟨ht1, hs0⟩ := hmeet _ _ hst.symm
    have ht' : 2 * t.val = 1 := congrArg Subtype.val ht1
    have hs' : 2 * s.val - 1 = 0 := congrArg Subtype.val hs0
    exact Subtype.ext (by linarith)
  · rw [h2 s hs, h2 t ht] at hst
    have := congrArg Subtype.val (hp₂ hst)
    exact Subtype.ext (by linarith)

private theorem path_symm_injective {X : Type*} [TopologicalSpace X] {a b : X}
    {p : Path a b} (hp : Function.Injective p) : Function.Injective p.symm := by
  intro s t hst
  have hv := congrArg Subtype.val (hp hst)
  simp only [unitInterval.symm] at hv
  exact Subtype.ext (by linarith)

/-- Underlying function of `edgePath`. -/
private noncomputable def edgePathFun {x y : Ultrafilter ℕ} (hxy : x ≠ y) (t : I) : Space :=
  if ht0 : t = 0 then Space.base x
  else if ht1 : t = 1 then Space.base y
  else Space.arc (mkEdge hxy) ⟨t.val,
    lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm)),
    lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))⟩

private theorem edgePathFun_zero {x y : Ultrafilter ℕ} (hxy : x ≠ y) :
    edgePathFun hxy 0 = Space.base x := by simp only [edgePathFun, ↓reduceDIte]

private theorem edgePathFun_one {x y : Ultrafilter ℕ} (hxy : x ≠ y) :
    edgePathFun hxy 1 = Space.base y := by simp only [edgePathFun, one_ne_zero, ↓reduceDIte]

private theorem edgePathFun_interior {x y : Ultrafilter ℕ} (hxy : x ≠ y) {t : I}
    (ht0 : t ≠ 0) (ht1 : t ≠ 1) :
    edgePathFun hxy t = Space.arc (mkEdge hxy) ⟨t.val,
      lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm)),
      lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))⟩ := by
  simp only [edgePathFun, ht0, ↓reduceDIte, ht1]

/-- An injective path in `Space` from `Space.base x` to `Space.base y` through
`edgeSet (mkEdge hxy)`. -/
private noncomputable def edgePath {x y : Ultrafilter ℕ} (hxy : x ≠ y) :
    Path (Space.base x) (Space.base y) where
  toFun := edgePathFun hxy
  continuous_toFun := by
    rw [continuous_def]
    intro U hU
    let e : Edge := mkEdge hxy
    by_cases hx : Space.base x ∈ U
    · have hedge : edgeSet e ⊆ U := hU.2.2 x hx e (Sym2.mem_mk_left x y)
      by_cases hy : Space.base y ∈ U
      · convert isOpen_univ
        ext t
        simp only [mem_preimage, mem_univ, iff_true]
        by_cases ht0 : t = 0
        · rw [ht0, edgePathFun_zero]; exact hx
        · by_cases ht1 : t = 1
          · rw [ht1, edgePathFun_one]; exact hy
          · rw [edgePathFun_interior hxy ht0 ht1]; exact hedge ⟨_, rfl⟩
      · convert (isClosed_singleton (x := (1 : I))).isOpen_compl
        ext t
        simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
        by_cases ht0 : t = 0
        · rw [ht0, edgePathFun_zero]; simp only [hx, zero_ne_one, not_false_eq_true]
        · by_cases ht1 : t = 1
          · rw [ht1, edgePathFun_one]; simp only [hy, not_true_eq_false]
          · rw [edgePathFun_interior hxy ht0 ht1]; exact iff_of_true (hedge ⟨_, rfl⟩) ht1
    · by_cases hy : Space.base y ∈ U
      · have hedge : edgeSet e ⊆ U := hU.2.2 y hy e (Sym2.mem_mk_right x y)
        convert (isClosed_singleton (x := (0 : I))).isOpen_compl
        ext t
        simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
        by_cases ht0 : t = 0
        · rw [ht0, edgePathFun_zero]; simp only [hx, not_true_eq_false]
        · by_cases ht1 : t = 1
          · rw [ht1, edgePathFun_one]; simp only [hy, one_ne_zero, not_false_eq_true]
          · rw [edgePathFun_interior hxy ht0 ht1]; exact iff_of_true (hedge ⟨_, rfl⟩) ht0
      · rcases (U ∩ edgeSet e).eq_empty_or_nonempty with hemp | hne
        · convert isOpen_empty
          ext t
          simp only [mem_preimage, mem_empty_iff_false, iff_false]
          by_cases ht0 : t = 0
          · rw [ht0, edgePathFun_zero]; exact hx
          · by_cases ht1 : t = 1
            · rw [ht1, edgePathFun_one]; exact hy
            · rw [edgePathFun_interior hxy ht0 ht1]
              intro hmem
              have : Space.arc e _ ∈ U ∩ edgeSet e := ⟨hmem, ⟨_, rfl⟩⟩
              rw [hemp] at this
              exact this
        · have hfin : (edgeSet e \ U).Finite := hU.2.1 e hne
          let F : Set I := {0, 1} ∪ edgePathFun hxy ⁻¹' (edgeSet e \ U)
          have hFfin : F.Finite := by
            refine ((finite_singleton _).union (finite_singleton _)).union (hfin.preimage ?_)
            intro a ha b hb hab
            have ha0 : a ≠ 0 := by
              intro h; subst h; rw [mem_preimage, edgePathFun_zero] at ha
              exact base_notMem_edgeSet x e ha.1
            have ha1 : a ≠ 1 := by
              intro h; subst h; rw [mem_preimage, edgePathFun_one] at ha
              exact base_notMem_edgeSet y e ha.1
            have hb0 : b ≠ 0 := by
              intro h; subst h; rw [mem_preimage, edgePathFun_zero] at hb
              exact base_notMem_edgeSet x e hb.1
            have hb1 : b ≠ 1 := by
              intro h; subst h; rw [mem_preimage, edgePathFun_one] at hb
              exact base_notMem_edgeSet y e hb.1
            rw [edgePathFun_interior hxy ha0 ha1, edgePathFun_interior hxy hb0 hb1] at hab
            exact Subtype.ext (congrArg (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) (Space.arc.inj hab).2)
          convert hFfin.isClosed.isOpen_compl
          ext t
          simp only [mem_preimage, mem_compl_iff, F, mem_union, mem_insert_iff,
            mem_singleton_iff, Set.mem_sdiff, not_or, not_and, not_not]
          by_cases ht0 : t = 0
          · rw [ht0, edgePathFun_zero]; simp only [hx, not_true_eq_false, zero_ne_one,
              not_false_eq_true, and_true, imp_false, false_and]
          · by_cases ht1 : t = 1
            · rw [ht1, edgePathFun_one]; simp only [hy, one_ne_zero, not_false_eq_true,
                not_true_eq_false, and_false, imp_false, false_and]
            · rw [edgePathFun_interior hxy ht0 ht1]
              have hmem : ∀ u : Ioo (0 : ℝ) 1, Space.arc (mkEdge hxy) u ∈ edgeSet e :=
                fun u ↦ ⟨u, rfl⟩
              simp only [ht0, not_false_eq_true, ht1, and_self, hmem, forall_const, true_and]
  source' := edgePathFun_zero hxy
  target' := edgePathFun_one hxy

private theorem edgePath_injective {x y : Ultrafilter ℕ} (hxy : x ≠ y) :
    Function.Injective (edgePath hxy) := by
  intro s t hst
  change edgePathFun hxy s = edgePathFun hxy t at hst
  by_cases hs0 : s = 0 <;> by_cases ht0 : t = 0
  · exact hs0.trans ht0.symm
  · exfalso
    rw [hs0, edgePathFun_zero] at hst
    by_cases ht1 : t = 1
    · rw [ht1, edgePathFun_one] at hst; exact hxy (Space.base.inj hst)
    · rw [edgePathFun_interior hxy ht0 ht1] at hst; cases hst
  · exfalso
    rw [ht0, edgePathFun_zero] at hst
    by_cases hs1 : s = 1
    · rw [hs1, edgePathFun_one] at hst; exact hxy (Space.base.inj hst.symm)
    · rw [edgePathFun_interior hxy hs0 hs1] at hst; cases hst
  · by_cases hs1 : s = 1 <;> by_cases ht1 : t = 1
    · exact hs1.trans ht1.symm
    · exfalso
      rw [hs1, edgePathFun_one, edgePathFun_interior hxy ht0 ht1] at hst; cases hst
    · exfalso
      rw [ht1, edgePathFun_one, edgePathFun_interior hxy hs0 hs1] at hst; cases hst
    · rw [edgePathFun_interior hxy hs0 hs1, edgePathFun_interior hxy ht0 ht1] at hst
      exact Subtype.ext (congrArg (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) (Space.arc.inj hst).2)

/-- Underlying function of `halfEdgePath`. -/
private noncomputable def halfEdgePathFun (x : Ultrafilter ℕ) (e : Edge) (s : Ioo (0 : ℝ) 1)
    (t : I) : Space :=
  if ht0 : t = 0 then Space.base x
  else Space.arc e ⟨s.val * t.val, by
    have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
    exact ⟨mul_pos s.prop.1 ht0', by nlinarith [s.prop.1, s.prop.2, t.prop.2]⟩⟩

private theorem halfEdgePathFun_zero (x : Ultrafilter ℕ) (e : Edge) (s : Ioo (0 : ℝ) 1) :
    halfEdgePathFun x e s 0 = Space.base x := by simp only [halfEdgePathFun, ↓reduceDIte]

private theorem halfEdgePathFun_one (x : Ultrafilter ℕ) (e : Edge) (s : Ioo (0 : ℝ) 1) :
    halfEdgePathFun x e s 1 = Space.arc e s := by
  simp only [halfEdgePathFun, one_ne_zero, ↓reduceDIte]
  congr 1; ext; simp only [Icc.coe_one, mul_one]

private theorem halfEdgePathFun_pos (x : Ultrafilter ℕ) (e : Edge) (s : Ioo (0 : ℝ) 1) {t : I}
    (ht0 : t ≠ 0) :
    halfEdgePathFun x e s t = Space.arc e ⟨s.val * t.val, by
      have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
      exact ⟨mul_pos s.prop.1 ht0', by nlinarith [s.prop.1, s.prop.2, t.prop.2]⟩⟩ := by
  simp only [halfEdgePathFun, ht0, ↓reduceDIte]

/-- An injective path in `Space` from `Space.base x` to `Space.arc e s`. -/
private noncomputable def halfEdgePath {x : Ultrafilter ℕ} {e : Edge} (hxe : x ∈ e.val)
    (s : Ioo (0 : ℝ) 1) : Path (Space.base x) (Space.arc e s) where
  toFun := halfEdgePathFun x e s
  continuous_toFun := by
    rw [continuous_def]
    intro U hU
    by_cases hx : Space.base x ∈ U
    · have hedge : edgeSet e ⊆ U := hU.2.2 x hx e hxe
      convert isOpen_univ
      ext t
      simp only [mem_preimage, mem_univ, iff_true]
      by_cases ht0 : t = 0
      · rw [ht0, halfEdgePathFun_zero]; exact hx
      · rw [halfEdgePathFun_pos x e s ht0]; exact hedge ⟨_, rfl⟩
    · rcases (U ∩ edgeSet e).eq_empty_or_nonempty with hemp | hne
      · convert isOpen_empty
        ext t
        simp only [mem_preimage, mem_empty_iff_false, iff_false]
        by_cases ht0 : t = 0
        · rw [ht0, halfEdgePathFun_zero]; exact hx
        · rw [halfEdgePathFun_pos x e s ht0]
          intro hmem
          have : Space.arc e _ ∈ U ∩ edgeSet e := ⟨hmem, ⟨_, rfl⟩⟩
          rw [hemp] at this
          exact this
      · have hfin : (edgeSet e \ U).Finite := hU.2.1 e hne
        let F : Set I := {0} ∪ halfEdgePathFun x e s ⁻¹' (edgeSet e \ U)
        have hFfin : F.Finite := by
          refine (finite_singleton _).union (hfin.preimage ?_)
          intro a ha b hb hab
          have ha0 : a ≠ 0 := by
            intro h; subst h; rw [mem_preimage, halfEdgePathFun_zero] at ha
            exact base_notMem_edgeSet x e ha.1
          have hb0 : b ≠ 0 := by
            intro h; subst h; rw [mem_preimage, halfEdgePathFun_zero] at hb
            exact base_notMem_edgeSet x e hb.1
          rw [halfEdgePathFun_pos x e s ha0, halfEdgePathFun_pos x e s hb0] at hab
          have h1 := congrArg Subtype.val (Space.arc.inj hab).2
          exact Subtype.ext (mul_left_cancel₀ s.prop.1.ne' h1)
        convert hFfin.isClosed.isOpen_compl
        ext t
        simp only [mem_preimage, mem_compl_iff, F, mem_union, mem_singleton_iff, Set.mem_sdiff,
          not_or, not_and, not_not]
        by_cases ht0 : t = 0
        · rw [ht0, halfEdgePathFun_zero]; simp only [hx, not_true_eq_false, imp_false, false_and]
        · rw [halfEdgePathFun_pos x e s ht0]
          have hmem : ∀ u : Ioo (0 : ℝ) 1, Space.arc e u ∈ edgeSet e := fun u ↦ ⟨u, rfl⟩
          simp only [ht0, not_false_eq_true, hmem, forall_const, true_and]
  source' := halfEdgePathFun_zero x e s
  target' := halfEdgePathFun_one x e s

private theorem halfEdgePath_injective {x : Ultrafilter ℕ} {e : Edge} (hxe : x ∈ e.val)
    (s : Ioo (0 : ℝ) 1) : Function.Injective (halfEdgePath hxe s) := by
  intro t₁ t₂ h
  change halfEdgePathFun x e s t₁ = halfEdgePathFun x e s t₂ at h
  by_cases h1 : t₁ = 0 <;> by_cases h2 : t₂ = 0
  · exact h1.trans h2.symm
  · rw [h1, halfEdgePathFun_zero, halfEdgePathFun_pos x e s h2] at h; cases h
  · rw [h2, halfEdgePathFun_zero, halfEdgePathFun_pos x e s h1] at h; cases h
  · rw [halfEdgePathFun_pos x e s h1, halfEdgePathFun_pos x e s h2] at h
    have hv := congrArg Subtype.val (Space.arc.inj h).2
    exact Subtype.ext (mul_left_cancel₀ s.prop.1.ne' hv)

private theorem injectivelyPathConnectedSpace_cofinite_edge {e : Edge} {U : Set Space}
    (hU : U ⊆ edgeSet e)
    (hfin : (edgeSet e \ U).Finite) : InjectivelyPathConnectedSpace U := by
  refine ⟨fun p q hpq ↦ ?_⟩
  obtain ⟨sp, hsp⟩ := mem_edgeSet_iff.1 (hU p.prop)
  obtain ⟨sq, hsq⟩ := mem_edgeSet_iff.1 (hU q.prop)
  let F : Set ℝ := (fun z : Space ↦ match z with
    | Space.base _ => (0 : ℝ)
    | Space.arc _ t => t.val) '' (edgeSet e \ U) ∪ {sp.val, sq.val}
  have hF : F.Finite := (hfin.image _).union ((finite_singleton _).union (finite_singleton _))
  obtain ⟨c, d, hcd, hcd_sub⟩ := exists_Ioo_subset_Ioo_diff_finite (zero_lt_one (α := ℝ)) hF
  classical
  let g : I → U := fun t ↦
    if ht0 : t = 0 then p
    else if ht1 : t = 1 then q
    else
      ⟨Space.arc e ⟨c + (d - c) * t.val, by
        have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        have ht1' : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))
        exact (hcd_sub (show c + (d - c) * t.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)).1⟩,
        by
        have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        have ht1' : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * t.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        by_contra hnu
        exact hmem.2 (Or.inl ⟨Space.arc e ⟨c + (d - c) * t.val, hmem.1⟩, ⟨⟨_, rfl⟩, hnu⟩, rfl⟩)⟩
  have hginj : Function.Injective g := by
    intro s t hst
    by_cases hs0 : s = 0 <;> by_cases ht0 : t = 0
    · exact hs0.trans ht0.symm
    · exfalso
      by_cases ht1 : t = 1
      · simp only [g, hs0, ht1, one_ne_zero, ↓reduceDIte] at hst; exact hpq hst
      · simp only [g, hs0, ht0, ht1, ↓reduceDIte] at hst
        have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        have ht1' : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * t.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have hval := congrArg Subtype.val hst
        rw [hsp] at hval
        have heq := congrArg Subtype.val (Space.arc.inj hval).2
        exact hmem.2 (Or.inr (Or.inl heq.symm))
    · exfalso
      by_cases hs1 : s = 1
      · simp only [g, hs1, ht0, one_ne_zero, ↓reduceDIte] at hst; exact hpq hst.symm
      · simp only [g, hs0, hs1, ht0, ↓reduceDIte] at hst
        have hs0' : 0 < s.val := lt_of_le_of_ne s.prop.1 (fun h ↦ hs0 (Subtype.ext h.symm))
        have hs1' : s.val < 1 := lt_of_le_of_ne s.prop.2 (fun h ↦ hs1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * s.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have hval := congrArg Subtype.val hst
        rw [hsp] at hval
        have heq := congrArg Subtype.val (Space.arc.inj hval).2
        exact hmem.2 (Or.inr (Or.inl heq))
    · by_cases hs1 : s = 1 <;> by_cases ht1 : t = 1
      · exact hs1.trans ht1.symm
      · exfalso
        simp only [g, hs1, ht0, ht1, one_ne_zero, ↓reduceDIte] at hst
        have ht0' : 0 < t.val := lt_of_le_of_ne t.prop.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        have ht1' : t.val < 1 := lt_of_le_of_ne t.prop.2 (fun h ↦ ht1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * t.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have hval := congrArg Subtype.val hst
        rw [hsq] at hval
        have heq := congrArg Subtype.val (Space.arc.inj hval).2
        exact hmem.2 (Or.inr (Or.inr heq.symm))
      · exfalso
        simp only [g, hs0, hs1, ht1, one_ne_zero, ↓reduceDIte] at hst
        have hs0' : 0 < s.val := lt_of_le_of_ne s.prop.1 (fun h ↦ hs0 (Subtype.ext h.symm))
        have hs1' : s.val < 1 := lt_of_le_of_ne s.prop.2 (fun h ↦ hs1 (Subtype.ext h))
        have hmem := hcd_sub (show c + (d - c) * s.val ∈ Ioo c d from ⟨by nlinarith, by nlinarith⟩)
        have hval := congrArg Subtype.val hst
        rw [hsq] at hval
        have heq := congrArg Subtype.val (Space.arc.inj hval).2
        exact hmem.2 (Or.inr (Or.inr heq))
      · simp only [g, hs0, hs1, ht0, ht1, ↓reduceDIte] at hst
        have hval := congrArg Subtype.val hst
        have heq := congrArg Subtype.val (Space.arc.inj hval).2
        have hne : d - c ≠ 0 := (sub_pos.2 hcd).ne'
        exact Subtype.ext (mul_left_cancel₀ hne (by linarith))
  have hgcont : Continuous g := by
    rw [continuous_def]
    intro W hW
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hW
    rcases (g ⁻¹' (Subtype.val ⁻¹' O)).eq_empty_or_nonempty with hemp | ⟨t₀, ht₀⟩
    · rw [hemp]; exact isOpen_empty
    · have hfinO : (edgeSet e \ O).Finite := hO.2.1 e ⟨(g t₀).val, ht₀, hU (g t₀).prop⟩
      have hcompl : (g ⁻¹' (Subtype.val ⁻¹' O))ᶜ.Finite := by
        have hsub : (g ⁻¹' (Subtype.val ⁻¹' O))ᶜ ⊆ g ⁻¹' (Subtype.val ⁻¹' (edgeSet e \ O)) :=
          fun s hs ↦ ⟨hU (g s).prop, hs⟩
        exact (hfinO.preimage (Subtype.val_injective.comp hginj).injOn).subset hsub
      exact by simpa only [compl_compl] using hcompl.isClosed.isOpen_compl
  refine ⟨⟨⟨g, hgcont⟩, ?_, ?_⟩, hginj⟩
  · simp only [↓reduceDIte, g]
  · simp only [one_ne_zero, ↓reduceDIte, g]

private theorem edgePath_mem_basicOpen {V : Set (Ultrafilter ℕ)} {x y : Ultrafilter ℕ}
    (hxy : x ≠ y) (hx : x ∈ V) (hy : y ∈ V) (t : I) : edgePath hxy t ∈ basicOpen V := by
  change edgePathFun hxy t ∈ basicOpen V
  by_cases ht0 : t = 0
  · rw [ht0, edgePathFun_zero]; exact hx
  · by_cases ht1 : t = 1
    · rw [ht1, edgePathFun_one]; exact hy
    · rw [edgePathFun_interior hxy ht0 ht1]; exact ⟨x, hx, Sym2.mem_mk_left x y⟩

private theorem halfEdgePath_mem_basicOpen {V : Set (Ultrafilter ℕ)} {x : Ultrafilter ℕ}
    {e : Edge} (hxe : x ∈ e.val) (s : Ioo (0 : ℝ) 1) (hx : x ∈ V) (t : I) :
    halfEdgePath hxe s t ∈ basicOpen V := by
  change halfEdgePathFun x e s t ∈ basicOpen V
  by_cases ht0 : t = 0
  · rw [ht0, halfEdgePathFun_zero]; exact hx
  · rw [halfEdgePathFun_pos x e s ht0]; exact ⟨x, hx, hxe⟩

private theorem trans_mem_basicOpen {V : Set (Ultrafilter ℕ)} {a b c : Space}
    {p₁ : Path a b} {p₂ : Path b c} (h₁ : ∀ t, p₁ t ∈ basicOpen V)
    (h₂ : ∀ t, p₂ t ∈ basicOpen V) (t : I) : (p₁.trans p₂) t ∈ basicOpen V := by
  rw [Path.trans_apply]; split_ifs <;> [exact h₁ _; exact h₂ _]

private theorem exists_path_base_arc {V : Set (Ultrafilter ℕ)} {x : Ultrafilter ℕ} {e : Edge}
    (s : Ioo (0 : ℝ) 1) (hx : x ∈ V) (he : ∃ y ∈ V, y ∈ e.val) :
    ∃ γ : Path (Space.base x) (Space.arc e s),
      Function.Injective γ ∧ ∀ t : I, γ t ∈ basicOpen V := by
  obtain ⟨y, hy, hye⟩ := he
  by_cases hxe : x ∈ e.val
  · exact ⟨halfEdgePath hxe s, halfEdgePath_injective hxe s,
      halfEdgePath_mem_basicOpen hxe s hx⟩
  · have hxy : x ≠ y := fun h ↦ hxe (h ▸ hye)
    have hene : mkEdge hxy ≠ e := fun h ↦ hxe (h ▸ Sym2.mem_mk_left x y)
    refine ⟨(edgePath hxy).trans (halfEdgePath hye s), ?_,
      trans_mem_basicOpen (edgePath_mem_basicOpen hxy hx hy)
        (halfEdgePath_mem_basicOpen hye s hy)⟩
    refine path_trans_injective (edgePath_injective hxy) (halfEdgePath_injective hye s) ?_
    intro t₁ t₂ heq
    by_cases ht₂ : t₂ = 0
    · subst ht₂
      have h2 : halfEdgePath hye s 0 = Space.base y := (halfEdgePath hye s).source
      rw [h2] at heq
      exact ⟨edgePath_injective hxy (heq.trans (edgePath hxy).target.symm), rfl⟩
    · exfalso
      change edgePathFun hxy t₁ = halfEdgePathFun y e s t₂ at heq
      rw [halfEdgePathFun_pos y e s ht₂] at heq
      by_cases ht₁0 : t₁ = 0
      · rw [ht₁0, edgePathFun_zero] at heq; cases heq
      · by_cases ht₁1 : t₁ = 1
        · rw [ht₁1, edgePathFun_one] at heq; cases heq
        · rw [edgePathFun_interior hxy ht₁0 ht₁1] at heq
          exact hene (Space.arc.inj heq).1

private theorem exists_path_shared_vertex {V : Set (Ultrafilter ℕ)} {x : Ultrafilter ℕ}
    {e₁ e₂ : Edge} (hne : e₁ ≠ e₂) (hx : x ∈ V) (hxe₁ : x ∈ e₁.val) (hxe₂ : x ∈ e₂.val)
    (s₁ s₂ : Ioo (0 : ℝ) 1) :
    ∃ γ : Path (Space.arc e₁ s₁) (Space.arc e₂ s₂),
      Function.Injective γ ∧ ∀ t : I, γ t ∈ basicOpen V := by
  refine ⟨(halfEdgePath hxe₁ s₁).symm.trans (halfEdgePath hxe₂ s₂), ?_,
    trans_mem_basicOpen (fun _ ↦ halfEdgePath_mem_basicOpen hxe₁ s₁ hx _)
      (halfEdgePath_mem_basicOpen hxe₂ s₂ hx)⟩
  refine path_trans_injective (path_symm_injective (halfEdgePath_injective hxe₁ s₁))
    (halfEdgePath_injective hxe₂ s₂) ?_
  intro t₁ t₂ hmeet
  by_cases ht₁ : t₁ = 1
  · subst ht₁
    have h1 : (halfEdgePath hxe₁ s₁).symm 1 = Space.base x := (halfEdgePath hxe₁ s₁).symm.target
    rw [h1] at hmeet
    exact ⟨rfl, halfEdgePath_injective hxe₂ s₂
      (hmeet.symm.trans (halfEdgePath hxe₂ s₂).source.symm)⟩
  · exfalso
    have hsym : unitInterval.symm t₁ ≠ 0 := fun h ↦ ht₁ (by
      have := congrArg unitInterval.symm h
      simpa only [symm_symm, symm_zero] using this)
    change halfEdgePathFun x e₁ s₁ (unitInterval.symm t₁) = halfEdgePathFun x e₂ s₂ t₂ at hmeet
    rw [halfEdgePathFun_pos x e₁ s₁ hsym] at hmeet
    by_cases ht₂ : t₂ = 0
    · rw [ht₂, halfEdgePathFun_zero] at hmeet; cases hmeet
    · rw [halfEdgePathFun_pos x e₂ s₂ ht₂] at hmeet
      exact hne (Space.arc.inj hmeet).1

private theorem exists_injective_path_in_basicOpen {V : Set (Ultrafilter ℕ)}
    {p q : Space} (hp : p ∈ basicOpen V) (hq : q ∈ basicOpen V) (hpq : p ≠ q) :
    ∃ γ : Path p q, Function.Injective γ ∧ ∀ t : I, γ t ∈ basicOpen V := by
  rcases p with x | ⟨e₁, s₁⟩ <;> rcases q with y | ⟨e₂, s₂⟩
  · have hxy : x ≠ y := fun h ↦ hpq (congrArg Space.base h)
    exact ⟨edgePath hxy, edgePath_injective hxy, edgePath_mem_basicOpen hxy hp hq⟩
  · exact exists_path_base_arc s₂ hp hq
  · obtain ⟨γ, hγinj, hγin⟩ := exists_path_base_arc s₁ hq hp
    exact ⟨γ.symm, path_symm_injective hγinj, fun _ ↦ hγin _⟩
  · by_cases heq : e₁ = e₂
    · subst heq
      have hsub : edgeSet e₁ ⊆ basicOpen V := by
        obtain ⟨x, hx, hxe⟩ := hp
        exact edgeSet_subset_basicOpen hx hxe
      have : InjectivelyPathConnectedSpace (edgeSet e₁) :=
        injectivelyPathConnectedSpace_cofinite_edge Subset.rfl (by simp)
      obtain ⟨γ, hγinj⟩ := InjectivelyPathConnectedSpace.exists_injective_path
        (⟨Space.arc e₁ s₁, ⟨s₁, rfl⟩⟩ : edgeSet e₁)
        (⟨Space.arc e₁ s₂, ⟨s₂, rfl⟩⟩ : edgeSet e₁)
        (fun h ↦ hpq (congrArg Subtype.val h))
      exact ⟨γ.map continuous_subtypeVal, Subtype.val_injective.comp hγinj,
        fun t ↦ hsub (γ t).prop⟩
    · obtain ⟨x, hx, hxe₁⟩ := hp
      obtain ⟨y, hy, hye₂⟩ := hq
      by_cases hxe₂ : x ∈ e₂.val
      · exact exists_path_shared_vertex heq hx hxe₁ hxe₂ s₁ s₂
      · by_cases hye₁ : y ∈ e₁.val
        · exact exists_path_shared_vertex heq hy hye₁ hye₂ s₁ s₂
        · have hxy : x ≠ y := fun h ↦ hxe₂ (h ▸ hye₂)
          have he₁_ne : e₁ ≠ mkEdge hxy := fun h ↦ hye₁ (h ▸ Sym2.mem_mk_right x y)
          have he₂_ne : mkEdge hxy ≠ e₂ := fun h ↦ hxe₂ (h ▸ Sym2.mem_mk_left x y)
          let p₁₂ := (halfEdgePath hxe₁ s₁).symm.trans (edgePath hxy)
          have hp₁₂_inj : Function.Injective p₁₂ := by
            refine path_trans_injective (path_symm_injective (halfEdgePath_injective hxe₁ s₁))
              (edgePath_injective hxy) ?_
            intro t₁ t₂ hmeet
            by_cases ht₁ : t₁ = 1
            · subst ht₁
              have h1 : (halfEdgePath hxe₁ s₁).symm 1 = Space.base x :=
                (halfEdgePath hxe₁ s₁).symm.target
              rw [h1] at hmeet
              exact ⟨rfl, edgePath_injective hxy (hmeet.symm.trans (edgePath hxy).source.symm)⟩
            · exfalso
              have hsym : unitInterval.symm t₁ ≠ 0 := fun h ↦ ht₁ (by
                have := congrArg unitInterval.symm h
                simpa only [symm_symm, symm_zero] using this)
              change halfEdgePathFun x e₁ s₁ (unitInterval.symm t₁) = edgePathFun hxy t₂ at hmeet
              rw [halfEdgePathFun_pos x e₁ s₁ hsym] at hmeet
              by_cases ht₂0 : t₂ = 0
              · rw [ht₂0, edgePathFun_zero] at hmeet; cases hmeet
              · by_cases ht₂1 : t₂ = 1
                · rw [ht₂1, edgePathFun_one] at hmeet; cases hmeet
                · rw [edgePathFun_interior hxy ht₂0 ht₂1] at hmeet
                  exact he₁_ne (Space.arc.inj hmeet).1
          refine ⟨p₁₂.trans (halfEdgePath hye₂ s₂), ?_,
            trans_mem_basicOpen
              (trans_mem_basicOpen (fun _ ↦ halfEdgePath_mem_basicOpen hxe₁ s₁ hx _)
                (edgePath_mem_basicOpen hxy hx hy))
              (halfEdgePath_mem_basicOpen hye₂ s₂ hy)⟩
          refine path_trans_injective hp₁₂_inj (halfEdgePath_injective hye₂ s₂) ?_
          intro t₁ t₂ hmeet
          by_cases ht₂ : t₂ = 0
          · subst ht₂
            have h2 : halfEdgePath hye₂ s₂ 0 = Space.base y := (halfEdgePath hye₂ s₂).source
            rw [h2] at hmeet
            exact ⟨hp₁₂_inj (hmeet.trans p₁₂.target.symm), rfl⟩
          · exfalso
            have h2 : halfEdgePath hye₂ s₂ t₂ = halfEdgePathFun y e₂ s₂ t₂ := rfl
            rw [h2, halfEdgePathFun_pos y e₂ s₂ ht₂] at hmeet
            rw [Path.trans_apply] at hmeet
            split_ifs at hmeet with ht₁h
            · let u : I := ⟨2 * t₁.val, ⟨by linarith [t₁.prop.1], by linarith⟩⟩
              change halfEdgePathFun x e₁ s₁ (unitInterval.symm u) = Space.arc e₂ _ at hmeet
              by_cases hz : unitInterval.symm u = 0
              · rw [hz, halfEdgePathFun_zero] at hmeet; cases hmeet
              · rw [halfEdgePathFun_pos x e₁ s₁ hz] at hmeet
                exact heq (Space.arc.inj hmeet).1
            · let u : I := ⟨2 * t₁.val - 1, ⟨by linarith, by linarith [t₁.prop.2]⟩⟩
              change edgePathFun hxy u = Space.arc e₂ _ at hmeet
              by_cases hz0 : u = 0
              · rw [hz0, edgePathFun_zero] at hmeet; cases hmeet
              · by_cases hz1 : u = 1
                · rw [hz1, edgePathFun_one] at hmeet; cases hmeet
                · rw [edgePathFun_interior hxy hz0 hz1] at hmeet
                  exact he₂_ne (Space.arc.inj hmeet).1

private theorem injectivelyPathConnectedSpace_basicOpen (V : Set (Ultrafilter ℕ)) :
    InjectivelyPathConnectedSpace (basicOpen V) := by
  refine ⟨fun p q hpq ↦ ?_⟩
  obtain ⟨γ, hγinj, hγin⟩ := exists_injective_path_in_basicOpen p.prop q.prop
    (fun h ↦ hpq (Subtype.ext h))
  let γ' : Path p q :=
    { toFun := fun t ↦ ⟨γ t, hγin t⟩
      continuous_toFun := γ.continuous.subtype_mk hγin
      source' := Subtype.ext γ.source
      target' := Subtype.ext γ.target }
  exact ⟨γ', fun s t h ↦ hγinj (congrArg Subtype.val h)⟩

instance injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace Space := by
  refine ⟨fun p q hpq ↦ ?_⟩
  have hp : p ∈ basicOpen univ := by rw [basicOpen_univ]; trivial
  have hq : q ∈ basicOpen univ := by rw [basicOpen_univ]; trivial
  obtain ⟨γ, hγinj, _⟩ := exists_injective_path_in_basicOpen hp hq hpq
  exact ⟨γ, hγinj⟩

instance connectedSpace : ConnectedSpace Space := by
  have : PathPreconnectedSpace Space := inferInstance
  have : PathConnectedSpace Space := PathPreconnectedSpace.pathConnectedSpace
  exact inferInstance

instance locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Space := by
  refine ⟨fun z U hU hzU ↦ ?_⟩
  rcases z with x | ⟨e, s⟩
  · have hx : x ∈ Space.base ⁻¹' U := hzU
    obtain ⟨V, ⟨A, rfl⟩, hxV, hVU⟩ :=
      ultrafilterBasis_is_basis.mem_nhds_iff.1 (hU.1.mem_nhds hx)
    refine ⟨basicOpen {u : Ultrafilter ℕ | A ∈ u},
      isOpen_basicOpen (ultrafilter_isOpen_basic A), hxV, ?_,
      injectivelyPathConnectedSpace_basicOpen _⟩
    intro w hw
    rcases w with y | ⟨e, t⟩
    · exact hVU hw
    · obtain ⟨y, hyV, hye⟩ := hw
      exact hU.2.2 y (hVU hyV) e hye ⟨t, rfl⟩
  · have hfin : (edgeSet e \ (U ∩ edgeSet e)).Finite :=
      (hU.2.1 e ⟨Space.arc e s, hzU, ⟨s, rfl⟩⟩).subset fun w hw ↦
        ⟨hw.1, fun hwU ↦ hw.2 ⟨hwU, hw.1⟩⟩
    refine ⟨U ∩ edgeSet e, isOpen_cofinite_edge inter_subset_right hfin,
      ⟨hzU, ⟨s, rfl⟩⟩, inter_subset_left,
      injectivelyPathConnectedSpace_cofinite_edge inter_subset_right hfin⟩

end BetaNCofiniteArcs

end TopologyByExample

end
end _Consolidated_002
