/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Gluing two points of a rigid dendrite

There is an arc connected rigid space that is not coherent.

Let `D` be a compact Hausdorff space without isolated points and `p, a, b ∈ D` distinct. Coarsen
the topology of `D`: an open set of `D` stays open when, if it contains `p`, it also contains a
punctured neighbourhood of `a` and one of `b`.

* The new topology is coarser, so injective paths of `D` remain injective paths, and it is `T₁`.
* Off `p` nothing changes. If `C` is a closed neighbourhood of `a` missing `p`, then `C` and
  `{p} ∪ (C \ {a})` are compact, but their intersection `C \ {a}` is not, as `a` lies in its
  closure in `D`.
* Two points other than `p` are separated by open sets of `D` missing `p`, while `p` cannot be
  separated from `a` or from `b`. So `p` is the only point that cannot be separated from two
  others, and a homeomorphism fixes `p` and restricts to a homeomorphism of `D \ {p}`.

With `D` the rigid dendrite and `p` its root, `D \ {p}` is rigid.

The declarations are in the namespace `TopologyByExample.GluedRoot`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologyByExample

namespace TopologyByExample.GluedRoot

variable {D : Type} [TopologicalSpace D]

/-- `D` with the point `p` glued to the punctured neighbourhoods of `a` and `b`. -/
def Glued (_p _a _b : D) : Type := D

variable (p a b : D)

/-- The identity from `D`. -/
def ofD (x : D) : Glued p a b := x

/-- The identity to `D`. -/
def toD (x : Glued p a b) : D := x

/-- Open sets of `D` that, when they contain `p`, contain punctured neighbourhoods of `a` and
`b`. -/
instance : TopologicalSpace (Glued p a b) where
  IsOpen U := IsOpen (ofD p a b ⁻¹' U) ∧
    (ofD p a b p ∈ U → insert a (ofD p a b ⁻¹' U) ∈ 𝓝 a ∧ insert b (ofD p a b ⁻¹' U) ∈ 𝓝 b)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨univ_mem' fun _ ↦ Or.inr trivial,
    univ_mem' fun _ ↦ Or.inr trivial⟩⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun h ↦ by
    have h1 := hU.2 h.1
    have h2 := hV.2 h.2
    refine ⟨?_, ?_⟩
    · rw [preimage_inter, insert_inter_distrib]
      exact inter_mem h1.1 h2.1
    · rw [preimage_inter, insert_inter_distrib]
      exact inter_mem h1.2 h2.2⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun h ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hU, hpU⟩ := h
      have h' := (hS U hU).2 hpU
      have hsub : ofD p a b ⁻¹' U ⊆ ofD p a b ⁻¹' ⋃₀ S := preimage_mono (subset_sUnion_of_mem hU)
      exact ⟨mem_of_superset h'.1 (insert_subset_insert hsub),
        mem_of_superset h'.2 (insert_subset_insert hsub)⟩

variable {p a b}

/-- The open sets of the glued topology. -/
theorem isOpen_iff {U : Set (Glued p a b)} : IsOpen U ↔ IsOpen (ofD p a b ⁻¹' U) ∧
    (ofD p a b p ∈ U → insert a (ofD p a b ⁻¹' U) ∈ 𝓝 a ∧ insert b (ofD p a b ⁻¹' U) ∈ 𝓝 b) :=
  Iff.rfl

/-- The glued topology is coarser. -/
theorem continuous_ofD : Continuous (ofD p a b) :=
  continuous_def.2 fun _ hU ↦ (isOpen_iff.1 hU).1

/-- Open sets of `D` missing `p` stay open. -/
theorem isOpen_of {U : Set D} (hU : IsOpen U) (hp : p ∉ U) :
    IsOpen (toD p a b ⁻¹' U) :=
  isOpen_iff.2 ⟨hU, fun h ↦ (hp h).elim⟩

/-- The glued space is `T₁`. -/
theorem t1Space [T1Space D] : T1Space (Glued p a b) := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨isOpen_compl_singleton (x := toD p a b x), fun _ ↦ ⟨?_, ?_⟩⟩
  · by_cases hx : toD p a b x = a
    · refine univ_mem' fun y ↦ ?_
      by_cases hy : y = a
      · exact Or.inl hy
      · exact Or.inr fun h ↦ hy (hx ▸ (mem_singleton_iff.1 h).symm ▸ rfl)
    · exact mem_of_superset (isOpen_compl_singleton.mem_nhds (Ne.symm hx)) (subset_insert _ _)
  · by_cases hx : toD p a b x = b
    · refine univ_mem' fun y ↦ ?_
      by_cases hy : y = b
      · exact Or.inl hy
      · exact Or.inr fun h ↦ hy (hx ▸ (mem_singleton_iff.1 h).symm ▸ rfl)
    · exact mem_of_superset (isOpen_compl_singleton.mem_nhds (Ne.symm hx)) (subset_insert _ _)

/-- Injective paths of `D` remain injective paths. -/
theorem injectivelyPathConnectedSpace [InjectivelyPathConnectedSpace D] :
    InjectivelyPathConnectedSpace (Glued p a b) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨γ, hγ⟩ := InjectivelyPathConnectedSpace.exists_injective_path
    (toD p a b x) (toD p a b y) hxy
  exact ⟨γ.map continuous_ofD, fun s t hst ↦ hγ hst⟩

/-- Two points can be separated by disjoint open sets. -/
def Sep {Y : Type} [TopologicalSpace Y] (x y : Y) : Prop :=
  ∃ U V : Set Y, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V

/-- Separation is preserved by homeomorphisms. -/
theorem sep_map {Y : Type} [TopologicalSpace Y] (h : Y ≃ₜ Y) {x y : Y} (hs : Sep x y) :
    Sep (h x) (h y) := by
  obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := hs
  exact ⟨h '' U, h '' V, h.isOpenMap _ hU, h.isOpenMap _ hV, mem_image_of_mem _ hx,
    mem_image_of_mem _ hy, (disjoint_image_iff h.injective).2 hd⟩

/-- Points other than `p` are separated. -/
theorem sep_of_ne [T2Space D] {x y : Glued p a b} (hx : toD p a b x ≠ p) (hy : toD p a b y ≠ p)
    (hxy : x ≠ y) : Sep x y := by
  obtain ⟨U, V, hU, hV, hxU, hyV, hd⟩ := t2_separation (x := toD p a b x) (y := toD p a b y) hxy
  refine ⟨toD p a b ⁻¹' (U \ {p}), toD p a b ⁻¹' (V \ {p}),
    isOpen_of (hU.sdiff isClosed_singleton) fun h ↦ h.2 rfl,
    isOpen_of (hV.sdiff isClosed_singleton) fun h ↦ h.2 rfl, ⟨hxU, hx⟩, ⟨hyV, hy⟩, ?_⟩
  exact Set.disjoint_left.2 fun z hz hz' ↦ Set.disjoint_left.1 hd hz.1 hz'.1

/-- `p` cannot be separated from a point `c` whose punctured neighbourhoods it sees. -/
theorem not_sep {c : D} (hiso : ¬IsOpen ({c} : Set D))
    (hcab : (∀ U : Set (Glued p a b), IsOpen U → ofD p a b p ∈ U →
      insert c (ofD p a b ⁻¹' U) ∈ 𝓝 c)) :
    ¬Sep (ofD p a b p) (ofD p a b c) := by
  rintro ⟨U, V, hU, hV, hpU, hcV, hd⟩
  have h1 := hcab U hU hpU
  have h2 : ofD p a b ⁻¹' V ∈ 𝓝 c := (isOpen_iff.1 hV).1.mem_nhds hcV
  obtain ⟨t, hts, hto, hct⟩ := mem_nhds_iff.1 (inter_mem h1 h2)
  have : ¬t ⊆ {c} := fun h ↦ hiso (by
    rwa [show t = {c} from Subset.antisymm h (singleton_subset_iff.2 hct)] at hto)
  obtain ⟨y, hyt, hyc⟩ := not_subset.1 this
  obtain ⟨hy1, hy2⟩ := hts hyt
  exact Set.disjoint_left.1 hd (hy1.resolve_left hyc) hy2

/-- `p` cannot be separated from `a`. -/
theorem not_sep_a (hiso : ¬IsOpen ({a} : Set D)) :
    ¬Sep (ofD p a b p) (ofD p a b a) :=
  not_sep hiso fun _ hU hp ↦ ((isOpen_iff.1 hU).2 hp).1

/-- `p` cannot be separated from `b`. -/
theorem not_sep_b (hiso : ¬IsOpen ({b} : Set D)) :
    ¬Sep (ofD p a b p) (ofD p a b b) :=
  not_sep hiso fun _ hU hp ↦ ((isOpen_iff.1 hU).2 hp).2

/-- On the points other than `p`, the identity to `D` is continuous. -/
theorem continuous_toD_sub [T1Space D] :
    Continuous (fun x : {y : Glued p a b // y ≠ ofD p a b p} ↦ toD p a b x.val) := by
  refine continuous_def.2 fun U hU ↦ isOpen_induced_iff.2 ⟨toD p a b ⁻¹' (U \ {p}),
    isOpen_of (hU.sdiff isClosed_singleton) fun h ↦ h.2 rfl, ?_⟩
  ext x
  exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, x.property⟩⟩

/-- The glued space is rigid when `D \ {p}` is. -/
theorem rigidSpace [T2Space D] (hap : a ≠ p) (hbp : b ≠ p) (hab : a ≠ b)
    (hia : ¬IsOpen ({a} : Set D)) (hib : ¬IsOpen ({b} : Set D))
    [RigidSpace {x : D // x ≠ p}] : RigidSpace (Glued p a b) := by
  have hfix : ∀ h : Glued p a b ≃ₜ Glued p a b, h (ofD p a b p) = ofD p a b p := by
    intro h
    by_contra hne
    have ka : h (ofD p a b a) = ofD p a b p := by
      by_contra hka
      exact not_sep_a hia (by
        simpa using sep_map h.symm (sep_of_ne hne hka fun heq ↦ hap (h.injective heq).symm))
    have kb : h (ofD p a b b) = ofD p a b p := by
      by_contra hkb
      exact not_sep_b hib (by
        simpa using sep_map h.symm (sep_of_ne hne hkb fun heq ↦ hbp (h.injective heq).symm))
    exact hab (h.injective (ka.trans kb.symm))
  have hmaps : ∀ (h : Glued p a b ≃ₜ Glued p a b) (x : D), x ≠ p →
      toD p a b (h (ofD p a b x)) ≠ p := fun h x hx heq ↦
    hx (h.injective ((hfix h).symm ▸ heq : h (ofD p a b x) = h (ofD p a b p)))
  have hcont : ∀ h : Glued p a b ≃ₜ Glued p a b,
      Continuous (fun x : {x : D // x ≠ p} ↦
        (⟨toD p a b (h (ofD p a b x.val)), hmaps h x.val x.property⟩ : {x : D // x ≠ p})) := by
    intro h
    refine Continuous.subtype_mk ?_ _
    have hc : Continuous (fun x : {x : D // x ≠ p} ↦
        (⟨h (ofD p a b x.val), hmaps h x.val x.property⟩ : {y : Glued p a b // y ≠ ofD p a b p})) :=
      (h.continuous.comp (continuous_ofD.comp continuous_subtypeVal)).subtype_mk _
    exact continuous_toD_sub.comp hc
  refine ⟨fun h ↦ ?_⟩
  let e : {x : D // x ≠ p} ≃ₜ {x : D // x ≠ p} :=
    { toFun := fun x ↦ ⟨toD p a b (h (ofD p a b x.val)), hmaps h x.val x.property⟩
      invFun := fun x ↦ ⟨toD p a b (h.symm (ofD p a b x.val)), hmaps h.symm x.val x.property⟩
      left_inv := fun x ↦ Subtype.ext (h.symm_apply_apply (ofD p a b x.val))
      right_inv := fun x ↦ Subtype.ext (h.apply_symm_apply (ofD p a b x.val))
      continuous_toFun := hcont h
      continuous_invFun := hcont h.symm }
  have he := RigidSpace.out e
  ext x : 1
  change h x = x
  by_cases hx : toD p a b x = p
  · have : x = ofD p a b p := hx
    rw [this, hfix]
  · have := congrArg Subtype.val (DFunLike.congr_fun he ⟨toD p a b x, hx⟩)
    exact this

/-- Compact sets missing `p` are compact in `D`. -/
theorem isCompact_toD [T1Space D] {K : Set (Glued p a b)} (hK : IsCompact K)
    (hp : ofD p a b p ∉ K) :
    IsCompact (ofD p a b ⁻¹' K) := by
  refine isCompact_of_finite_subcover fun U hUo hsU ↦ ?_
  have hcov : K ⊆ ⋃ i, toD p a b ⁻¹' (U i \ {p}) := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hsU hx)
    exact mem_iUnion.2 ⟨i, hi, fun h ↦ hp (by
      have : x = ofD p a b p := h
      exact this ▸ hx)⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover _
    (fun i ↦ isOpen_of ((hUo i).sdiff isClosed_singleton) fun h ↦ h.2 rfl) hcov
  refine ⟨t, fun x hx ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht hx)
  exact mem_iUnion₂.2 ⟨i, hi, hxi.1⟩

/-- The glued space is not coherent. -/
theorem not_coherentSpace [T2Space D] [CompactSpace D] (hap : a ≠ p)
    (hia : ¬IsOpen ({a} : Set D)) : ¬CoherentSpace (Glued p a b) := by
  intro hcoh
  have : T1Space (Glued p a b) := t1Space
  have hsat : ∀ S : Set (Glued p a b), IsSaturated S := fun S ↦
    Subset.antisymm (fun y hy ↦ by
      by_contra hyS
      exact (mem_sInter.1 hy {y}ᶜ ⟨isOpen_compl_singleton,
        fun z hz h ↦ hyS (mem_singleton_iff.1 h ▸ hz)⟩) rfl) (subset_saturation S)
  obtain ⟨C, hCa, hCc, hCp⟩ :=
    exists_mem_nhds_isClosed_subset (isOpen_compl_singleton.mem_nhds hap)
  have hCk : IsCompact C := hCc.isCompact
  let K₁ : Set (Glued p a b) := insert (ofD p a b p) (toD p a b ⁻¹' (C \ {a}))
  let K₂ : Set (Glued p a b) := ofD p a b '' C
  have hK₂ : IsCompact K₂ := hCk.image continuous_ofD
  have hK₁ : IsCompact K₁ := by
    classical
    refine isCompact_of_finite_subcover fun U hUo hsU ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hsU (mem_insert _ _))
    obtain ⟨W, hWs, hWo, haW⟩ := mem_nhds_iff.1 (((isOpen_iff.1 (hUo i₀)).2 hi₀).1)
    obtain ⟨t, ht⟩ := (hCk.diff hWo).elim_finite_subcover (fun i ↦ ofD p a b ⁻¹' U i)
      (fun i ↦ (isOpen_iff.1 (hUo i)).1) (fun x hx ↦ by
        have hx' : ofD p a b x ∈ K₁ := Or.inr ⟨hx.1, fun h ↦ hx.2 (by
          have : x = a := h
          exact this ▸ haW)⟩
        exact mem_iUnion.1 (hsU hx') |>.elim fun i hi ↦ mem_iUnion.2 ⟨i, hi⟩)
    refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
    rcases hx with hx | ⟨hxC, hxa⟩
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hx ▸ hi₀⟩
    · by_cases hxW : toD p a b x ∈ W
      · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _,
          (hWs hxW).resolve_left fun h ↦ hxa (mem_singleton_iff.2 h)⟩
      · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht ⟨hxC, hxW⟩)
        exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hxi⟩
  have hint := hcoh.isCompact_inter K₁ K₂ hK₁ (hsat _) hK₂ (hsat _)
  have hpK : ofD p a b p ∉ K₁ ∩ K₂ := fun h ↦ by
    obtain ⟨y, hyC, hy⟩ := h.2
    exact hCp hyC (by exact hy)
  have hD := isCompact_toD hint hpK
  have heq : ofD p a b ⁻¹' (K₁ ∩ K₂) = C \ {a} := by
    ext x
    refine ⟨fun h ↦ ?_, fun h ↦ ⟨Or.inr h, x, h.1, rfl⟩⟩
    rcases h.1 with h1 | h1
    · have hxp : x = p := h1
      obtain ⟨y, hyC, hy⟩ := h.2
      have hyx : y = x := hy
      exact (hCp hyC (hyx.trans hxp : y = p)).elim
    · exact h1
  rw [heq] at hD
  have hcl : a ∈ closure (C \ {a}) := by
    refine mem_closure_iff_nhds.2 fun N hN ↦ ?_
    obtain ⟨t, hts, hto, hat⟩ := mem_nhds_iff.1 (inter_mem hN hCa)
    have : ¬t ⊆ {a} := fun h ↦ hia (by
      rwa [show t = {a} from Subset.antisymm h (singleton_subset_iff.2 hat)] at hto)
    obtain ⟨y, hyt, hya⟩ := not_subset.1 this
    exact ⟨y, (hts hyt).1, (hts hyt).2, hya⟩
  exact (hD.isClosed.closure_subset hcl).2 rfl

end TopologyByExample.GluedRoot
