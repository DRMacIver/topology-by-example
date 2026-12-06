/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch7

/-!
# `Engelking.Ch7.Part1` (part 1 of 4)

This module consolidates 25 items of the library, each in its own section, in dependency order:

* `Engelking.Ch7.S7_1.I7_1_1`
* `Engelking.Ch7.S7_1.I7_1_D_Ex_closure`
* `Engelking.Ch7.S7_1.I7_1_14`
* `Engelking.Ch7.S7_1.I7_1_3`
* `Engelking.Ch7.S7_1.I7_1_D_large_Ind_homeo`
* `Engelking.Ch7.S7_1.I7_1_D_dim_homeo`
* `Engelking.Ch7.S7_1.I7_1_D_ind_homeo`
* `Engelking.Ch7.S7_1.I7_1_19b`
* `Engelking.Ch7.S7_1.I7_1_2`
* `Engelking.Ch7.S7_1.I7_1_D_dim_subspace`
* `Engelking.Ch7.S7_1.I7_1_D_ind_base`
* `Engelking.Ch7.S7_1.I7_1_D_Ex_largest`
* `Engelking.Ch7.S7_1.I7_1_D_Ind_normal_U`
* `Engelking.Ch7.S7_1.I7_1_D_ind_regular_U`
* `Engelking.Ch7.S7_1.I7_1_D_ind_subspace_defined`
* `Engelking.Ch7.S7_1.I7_1_D_shrinking_order`
* `Engelking.Ch7.S7_1.I7_1_D_shrinking_order_bound`
* `Engelking.Ch7.S7_2.I7_2_5`
* `Engelking.Ch7.S7_2.I7_2_13`
* `Engelking.Ch7.S7_2.I7_2_2`
* `Engelking.Ch7.S7_3.I7_3_6`
* `Engelking.Ch7.S7_3.I7_3_App_thm2`
* `Engelking.Ch7.S7_3.I7_3_App_ineq_13`
* `Engelking.Ch7.S7_3.I7_3_App_lemma1`
* `Engelking.Ch7.S7_3.I7_3_App_lemma2`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I7_1_1

open Set Topology
namespace Engelking

universe u

/-- A lower bound `ind X ≥ -1` holds for every space (the values of `levelValue` are at least `-1`). -/
private theorem ind_ge_neg_one_aux (X : Type u) [TopologicalSpace X] : ((-1 : ℤ) : WithTop ℤ) ≤ ind X := by
  classical
  unfold ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- The levels `IndLEShift k` pass to every space that embeds in a space of that level. Each step
uses the same argument as the book: an open `U1` with small frontier in the big space pulls back to
an open set whose frontier embeds into the frontier of `U1`. -/
private theorem indLEShift_of_isEmbedding (k : ℕ) :
    ∀ (X : Type u) [TopologicalSpace X] (Y : Type u) [TopologicalSpace Y] (f : Y → X),
      IsEmbedding f → IndLEShift k X → IndLEShift k Y := by
  induction k with
  | zero =>
    intro X _ Y _ f hf h
    have hE : IsEmpty X := h
    show IsEmpty Y
    exact ⟨fun y => isEmptyElim (f y)⟩
  | succ k ih =>
    intro X _ Y _ f hf h y V hV
    obtain ⟨hVo, hyV⟩ := hV
    obtain ⟨V1, hV1o, hV1⟩ := hf.isInducing.isOpen_iff.1 hVo
    have hfy : f y ∈ V1 := by
      rw [← hV1] at hyV
      exact hyV
    obtain ⟨U1, hU1, hU1V1, hk⟩ := h (f y) V1 ⟨hV1o, hfy⟩
    obtain ⟨hU1o, hfyU1⟩ := hU1
    have hUo : IsOpen (f ⁻¹' U1) := hU1o.preimage hf.continuous
    have hmap : ∀ p ∈ frontier (f ⁻¹' U1), f p ∈ frontier U1 := by
      intro p hp
      rw [frontier, hUo.interior_eq] at hp
      rw [frontier, hU1o.interior_eq]
      exact ⟨closure_minimal (Set.preimage_mono subset_closure)
        (isClosed_closure.preimage hf.continuous) hp.1, hp.2⟩
    have hg : IsEmbedding (Set.codRestrict (f ∘ Subtype.val) (frontier U1)
        (fun p => hmap p.1 p.2)) :=
      (hf.comp IsEmbedding.subtypeVal).codRestrict (frontier U1) (fun p => hmap p.1 p.2)
    refine ⟨f ⁻¹' U1, ⟨hUo, hfyU1⟩, ?_, ih ↥(frontier U1) ↥(frontier (f ⁻¹' U1)) _ hg hk⟩
    intro z hz
    rw [← hV1]
    exact hU1V1 hz

/-- Engelking 7.1.1: for a subspace `M` of a regular space `X`, the small inductive dimension of `M`
is at most that of `X`. -/
theorem ind_subspace_le_ind {X : Type u} [TopologicalSpace X] (hX : IsRegularSpace X) (M : Set X) :
    ind ↥M ≤ ind X := by
  -- The argument below does not use regularity; `ind` is only defined for regular spaces in the book.
  have _hreg : IsRegularSpace X := hX
  rcases eq_or_ne (ind X) ⊤ with htop | hne
  · rw [htop]
    exact le_top
  obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.1 hne
  have hm1 : -1 ≤ m := WithTop.coe_le_coe.1 (hm ▸ ind_ge_neg_one_aux X)
  rcases eq_or_lt_of_le hm1 with hm' | hm'
  · subst hm'
    have hE : IsEmpty X := (ind_eq_neg_one_iff X).1 hm.symm
    have hEM : IsEmpty ↥M := ⟨fun x => isEmptyElim x.1⟩
    exact le_of_eq (((ind_eq_neg_one_iff ↥M).2 hEM).trans hm)
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le (by omega : 0 ≤ m)
    have hle : ind X ≤ ((n : ℤ) : WithTop ℤ) := hm.symm.le
    have h2 : IndLEShift (n + 1) X := (ind_le_iff X n).1 hle
    have h3 : IndLEShift (n + 1) ↥M :=
      indLEShift_of_isEmbedding (n + 1) X ↥M Subtype.val IsEmbedding.subtypeVal h2
    exact ((ind_le_iff ↥M n).2 h3).trans hm.le

end Engelking

end I7_1_1

section I7_1_D_Ex_closure

open Set Topology
namespace Engelking

universe u

/-- Engelking 7.1.D.Ex-closure. For an open set `U` of a Tychonoff space `X`, the closure in `βX`
of `Ex U` equals the closure in `βX` of `U`. This is the book's identity `Ex Ū = Ū` with the bar
read as closure in `βX`. -/
theorem closure_Ex_eq_closure_image_of_isOpen {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {U : Set X} (hU : IsOpen U) :
    closure (Ex U) = closure (stoneCechUnit '' U) := by
  -- Trace of `Ex U` on `X` is `U`, so `Ex U` meets the dense copy of `X` in `stoneCechUnit '' U`.
  have htrace : stoneCechUnit '' U = Ex U ∩ range stoneCechUnit := by
    rw [← image_preimage_eq_inter_range, stoneCechUnit_preimage_Ex hX hU]
  -- The open set `Ex U` lies in the closure of its intersection with the dense set `X`.
  have hsub : Ex U ⊆ closure (stoneCechUnit '' U) := by
    rw [htrace]
    exact (denseRange_stoneCechUnit : Dense (range (stoneCechUnit : X → StoneCech X))).open_subset_closure_inter
      (isOpen_Ex U)
  apply le_antisymm
  · exact closure_minimal hsub isClosed_closure
  · apply closure_mono
    rw [htrace]
    exact inter_subset_left

/-- Engelking 7.1.D.Ex-closure. For open sets `U ⊆ V` of a Tychonoff space `X`, `Ex U` is contained
in `Ex V`. -/
theorem Ex_subset_Ex_of_isOpen_of_subset {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ⊆ V) :
    Ex U ⊆ Ex V := by
  -- The Tychonoff and openness hypotheses are not needed for monotonicity.
  have _h1 := hX
  have _h2 := hU
  have _h3 := hV
  exact Ex_mono hUV

end Engelking

end I7_1_D_Ex_closure

section I7_1_14

open Set Topology
namespace Engelking

universe u

/-- Helper: disjoint closed sets of a normal space have disjoint closures in `βX`. The Urysohn
function is extended to `βX` through the universal property. -/
private theorem disjoint_closure_stoneCechUnit_of_disjoint_I7_1_14 {X : Type u} [TopologicalSpace X]
    [T4Space X] {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  obtain ⟨f, hf0, hf1, hfI⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  let g : X → unitInterval := fun x => ⟨f x, hfI x⟩
  have hg : Continuous g := Continuous.subtype_mk f.continuous _
  let φ := stoneCechExtend hg
  have hφ : Continuous φ := continuous_stoneCechExtend hg
  have hφe : ∀ x, φ (stoneCechUnit x) = g x := fun x => stoneCechExtend_stoneCechUnit hg x
  have hA0 : ∀ x ∈ A, g x = 0 := fun x hx => Subtype.ext (show f x = 0 from hf0 hx)
  have hB1 : ∀ x ∈ B, g x = 1 := fun x hx => Subtype.ext (show f x = 1 from hf1 hx)
  have hA' : closure (stoneCechUnit '' A) ⊆ φ ⁻¹' {0} := by
    apply closure_minimal _ (isClosed_singleton.preimage hφ)
    rintro _ ⟨x, hx, rfl⟩
    show φ (stoneCechUnit x) = 0
    rw [hφe]
    exact hA0 x hx
  have hB' : closure (stoneCechUnit '' B) ⊆ φ ⁻¹' {1} := by
    apply closure_minimal _ (isClosed_singleton.preimage hφ)
    rintro _ ⟨x, hx, rfl⟩
    show φ (stoneCechUnit x) = 1
    rw [hφe]
    exact hB1 x hx
  refine Set.disjoint_left.2 fun p hpA hpB => ?_
  have h0 : φ p = 0 := hA' hpA
  have h1 : φ p = 1 := hB' hpB
  rw [h0] at h1
  exact zero_ne_one h1

/-- Helper: if `p` lies in the closure of `F` and `O` is an open neighbourhood of `p` in `βX`,
then `p` lies in the closure of the points of `F` whose images lie in `O`. -/
private theorem mem_closure_image_inter_preimage_of_isOpen {X : Type u} [TopologicalSpace X]
    {F : Set X} {p : StoneCech X} {O : Set (StoneCech X)} (hO : IsOpen O) (hp : p ∈ O)
    (hpF : p ∈ closure (stoneCechUnit '' F)) :
    p ∈ closure (stoneCechUnit '' (F ∩ stoneCechUnit ⁻¹' O)) := by
  rw [mem_closure_iff] at hpF ⊢
  intro N hN hpN
  obtain ⟨y, ⟨hyN, hyO⟩, x, hxF, hxy⟩ := hpF (N ∩ O) (hN.inter hO) ⟨hpN, hp⟩
  refine ⟨y, hyN, x, ⟨hxF, ?_⟩, hxy⟩
  rw [mem_preimage, hxy]
  exact hyO

/-- Helper: for closed `F`, `G` of a normal space, the closures of the images in `βX` meet only
in the closure of the image of `F ∩ G`. -/
private theorem closure_inter_closure_stoneCechUnit_subset {X : Type u} [TopologicalSpace X]
    [T4Space X] {F G : Set X} (hF : IsClosed F) (hG : IsClosed G) :
    closure (stoneCechUnit '' F) ∩ closure (stoneCechUnit '' G) ⊆
      closure (stoneCechUnit '' (F ∩ G)) := by
  rintro p ⟨hpF, hpG⟩
  by_contra hp
  obtain ⟨ψ, hψ0, hψ1, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_closure (s := stoneCechUnit '' (F ∩ G))) isClosed_singleton
    (Set.disjoint_singleton_right.2 hp)
  have hψp : ψ p = 1 := hψ1 (Set.mem_singleton p)
  have hcont : Continuous (fun x => ψ (stoneCechUnit x)) :=
    ψ.continuous.comp continuous_stoneCechUnit
  have hF' : IsClosed (F ∩ {x | 1 / 2 ≤ ψ (stoneCechUnit x)}) :=
    hF.inter (isClosed_le continuous_const hcont)
  have hG' : IsClosed (G ∩ {x | 1 / 2 ≤ ψ (stoneCechUnit x)}) :=
    hG.inter (isClosed_le continuous_const hcont)
  have hdisj : Disjoint (F ∩ {x | 1 / 2 ≤ ψ (stoneCechUnit x)})
      (G ∩ {x | 1 / 2 ≤ ψ (stoneCechUnit x)}) := by
    rw [Set.disjoint_left]
    rintro x ⟨hxF, hx⟩ ⟨hxG, _⟩
    have hK : stoneCechUnit x ∈ closure (stoneCechUnit '' (F ∩ G)) :=
      subset_closure ⟨x, ⟨hxF, hxG⟩, rfl⟩
    have h0 : ψ (stoneCechUnit x) = 0 := hψ0 hK
    have h2 : (1 / 2 : ℝ) ≤ ψ (stoneCechUnit x) := hx
    rw [h0] at h2
    norm_num at h2
  have hsep := disjoint_closure_stoneCechUnit_of_disjoint_I7_1_14 hF' hG' hdisj
  have hO : IsOpen {q : StoneCech X | (1 / 2 : ℝ) < ψ q} := isOpen_lt continuous_const ψ.continuous
  have hpO : p ∈ {q : StoneCech X | (1 / 2 : ℝ) < ψ q} := by
    show (1 / 2 : ℝ) < ψ p
    rw [hψp]
    norm_num
  have hpF' := mem_closure_image_inter_preimage_of_isOpen hO hpO hpF
  have hpG' := mem_closure_image_inter_preimage_of_isOpen hO hpO hpG
  have hpF'' : p ∈ closure (stoneCechUnit '' (F ∩ {x | 1 / 2 ≤ ψ (stoneCechUnit x)})) :=
    closure_mono (image_mono (inter_subset_inter_right _ fun x hx =>
      le_of_lt (show (1 / 2 : ℝ) < ψ (stoneCechUnit x) from hx))) hpF'
  have hpG'' : p ∈ closure (stoneCechUnit '' (G ∩ {x | 1 / 2 ≤ ψ (stoneCechUnit x)})) :=
    closure_mono (image_mono (inter_subset_inter_right _ fun x hx =>
      le_of_lt (show (1 / 2 : ℝ) < ψ (stoneCechUnit x) from hx))) hpG'
  exact Set.disjoint_left.1 hsep hpF'' hpG''

/-- Engelking 7.1.14. For an open set `U` of a normal space `X`, the frontier in `βX` of `Ex U` is the
closure in `βX` of the image of the frontier `Fr U` of `U` in `X`. -/
theorem frontier_Ex_eq_closure_stoneCechUnit_frontier {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) {U : Set X} (hU : IsOpen U) :
    frontier (Ex U) = closure (stoneCechUnit '' frontier U) := by
  have : T4Space X := isNormalSpace_iff_t4Space.1 hX
  have hTych : IsTychonoff X := isTychonoff_iff_t35Space.2 inferInstance
  have hcl : closure (Ex U) = closure (stoneCechUnit '' U) :=
    closure_Ex_eq_closure_image_of_isOpen hTych hU
  have hfr : frontier U = closure U ∩ Uᶜ := by
    rw [frontier, hU.interior_eq, Set.sdiff_eq]
  rw [frontier, hcl, (isOpen_Ex U).interior_eq]
  apply Set.Subset.antisymm
  · rintro p ⟨hpU, hpE⟩
    have hpE' : p ∈ closure (stoneCechUnit '' Uᶜ) := by
      by_contra h
      exact hpE h
    have hpU' : p ∈ closure (stoneCechUnit '' (closure U)) :=
      closure_mono (image_mono subset_closure) hpU
    rw [hfr]
    exact closure_inter_closure_stoneCechUnit_subset isClosed_closure hU.isClosed_compl
      ⟨hpU', hpE'⟩
  · apply closure_minimal
    · rintro _ ⟨x, hx, rfl⟩
      rw [hfr] at hx
      obtain ⟨hxcl, hxU⟩ := hx
      refine ⟨?_, ?_⟩
      · exact (image_closure_subset_closure_image continuous_stoneCechUnit) ⟨x, hxcl, rfl⟩
      · exact fun hEx => hEx (subset_closure ⟨x, hxU, rfl⟩)
    · exact isClosed_closure.sdiff (isOpen_Ex U)

end Engelking

end I7_1_14

section I7_1_3

open Set Topology
namespace Engelking

universe u

/-- Helper: `Ind Y` is never below `-1`. -/
private theorem ind_closed_ge_neg_one (Y : Type u) [TopologicalSpace Y] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind Y := by
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: the codomain restriction of a closed embedding into a set containing its range is again a
closed embedding. -/
private theorem ind_closed_isClosedEmbedding_codRestrict {Y X : Type u} [TopologicalSpace Y]
    [TopologicalSpace X] {f : Y → X} (hf : IsClosedEmbedding f) (T : Set X) (hT : ∀ y, f y ∈ T) :
    IsClosedEmbedding (Set.codRestrict f T hT) := by
  refine ⟨?_, ?_⟩
  · exact (IsEmbedding.subtypeVal).of_comp_iff.1 hf.isEmbedding
  · have hrange : Set.range (Set.codRestrict f T hT) = Subtype.val ⁻¹' Set.range f := by
      ext y
      constructor
      · rintro ⟨z, rfl⟩
        exact ⟨z, rfl⟩
      · rintro ⟨z, hz⟩
        exact ⟨z, Subtype.ext hz⟩
    rw [hrange]
    exact hf.isClosed_range.preimage continuous_subtypeVal

/-- Level form of 7.1.3, proved by induction on the level `k`. Unlike 7.1.1 the argument needs no
normality: a closed set `A` of `Y` is sent to a closed set of `X`, the open set `U` given by the
hypothesis on `X` pulls back to an open set of `Y`, and its frontier maps into the frontier of `U`
as a closed embedding. -/
private theorem indLargeLEShift_of_closedEmbedding (k : ℕ) :
    ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : Y → X),
      IsClosedEmbedding f → IndLargeLEShift k X → IndLargeLEShift k Y := by
  induction k with
  | zero =>
    intro X Y _ _ f _ h
    have : IsEmpty X := h
    show IsEmpty Y
    exact ⟨fun y => this.false (f y)⟩
  | succ k ih =>
    intro X Y _ _ f hf h A V hA hV hAV
    obtain ⟨O, hO, hOV⟩ := hf.isEmbedding.isInducing.isOpen_iff.1 hV
    have hfA : f '' A ⊆ O := by
      rintro _ ⟨a, ha, rfl⟩
      have : a ∈ f ⁻¹' O := by
        rw [hOV]
        exact hAV ha
      exact this
    have hfAc : IsClosed (f '' A) := hf.isClosedMap A hA
    obtain ⟨U, hU, hAU, hUO, hk⟩ := h (f '' A) O hfAc hO hfA
    have hU' : IsOpen (f ⁻¹' U) := hU.preimage hf.continuous
    refine ⟨f ⁻¹' U, hU', ?_, ?_, ?_⟩
    · intro a ha
      exact hAU ⟨a, ha, rfl⟩
    · intro y hy
      have : y ∈ f ⁻¹' O := hUO hy
      rw [hOV] at this
      exact this
    · have hmaps : ∀ y ∈ frontier (f ⁻¹' U), f y ∈ frontier U := by
        intro y hy
        rw [hU'.frontier_eq] at hy
        rw [hU.frontier_eq]
        exact ⟨map_mem_closure hf.continuous hy.1 (fun z hz => hz), hy.2⟩
      have hcl : IsClosedEmbedding (f ∘ (Subtype.val : frontier (f ⁻¹' U) → Y)) :=
        hf.comp (IsClosed.isClosedEmbedding_subtypeVal (isClosed_frontier : IsClosed (frontier (f ⁻¹' U))))
      have hg := ind_closed_isClosedEmbedding_codRestrict hcl (frontier U)
        (fun y => hmaps y.1 y.2)
      exact ih _ _ _ hg hk

/-- Engelking 7.1.3. If `M` is a closed subspace of a normal space `X`, then the Brouwer-Čech
dimension of `M` is at most that of `X`. -/
theorem Ind_closed_subspace_le {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (M : Set X) (hM : IsClosed M) :
    Ind ↥M ≤ Ind X := by
  -- The argument does not use normality; `Ind` is only defined for normal spaces in the book.
  have _hn : IsNormalSpace X := hX
  rcases eq_or_ne (Ind X) ⊤ with htop | hne
  · rw [htop]
    exact le_top
  obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.1 hne
  have hm1 : -1 ≤ m := WithTop.coe_le_coe.1 (hm ▸ ind_closed_ge_neg_one X)
  rcases eq_or_lt_of_le hm1 with hm' | hm'
  · subst hm'
    have hE : IsEmpty X := (Ind_eq_neg_one_iff X).1 hm.symm
    have hEM : IsEmpty ↥M := ⟨fun x => isEmptyElim x.1⟩
    exact le_of_eq (((Ind_eq_neg_one_iff ↥M).2 hEM).trans hm)
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le (by omega : 0 ≤ m)
    have hle : Ind X ≤ ((n : ℤ) : WithTop ℤ) := hm.symm.le
    have h2 : IndLargeLEShift (n + 1) X := (Ind_le_iff X n).1 hle
    have h3 : IndLargeLEShift (n + 1) ↥M :=
      indLargeLEShift_of_closedEmbedding (n + 1) X ↥M Subtype.val
        (IsClosed.isClosedEmbedding_subtypeVal hM) h2
    exact ((Ind_le_iff ↥M n).2 h3).trans hm.le

end Engelking

end I7_1_3

section I7_1_D_large_Ind_homeo

open Set Topology
namespace Engelking

universe u

/-- Helper: the levels `IndLargeLEShift k` are preserved by homeomorphisms. The induction runs on the
level `k`, and at each step the homeomorphism carries the closed set, the open set, the open set `U`
and the frontier of `U` across to the other space. -/
private theorem indLargeLEShift_of_homeo (k : ℕ) :
    ∀ {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y],
      (X ≃ₜ Y) → IndLargeLEShift k X → IndLargeLEShift k Y := by
  induction k with
  | zero =>
    intro X Y _ _ e h
    have hX : IsEmpty X := h
    show IsEmpty Y
    exact ⟨fun y => hX.false (e.symm y)⟩
  | succ k ih =>
    intro X Y _ _ e h
    show ∀ (A V : Set Y), IsClosed A → IsOpen V → A ⊆ V →
      ∃ U : Set Y, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift k ↥(frontier U)
    intro A V hA hV hAV
    obtain ⟨U', hU'o, hA'U', hU'V', hk⟩ :=
      h (e ⁻¹' A) (e ⁻¹' V) (hA.preimage e.continuous) (hV.preimage e.continuous)
        (Set.preimage_mono hAV)
    refine ⟨e '' U', e.isOpenMap _ hU'o, ?_, ?_, ?_⟩
    · rw [← Set.image_preimage_eq A e.surjective]
      exact Set.image_mono hA'U'
    · rintro _ ⟨x, hx, rfl⟩
      exact hU'V' hx
    · have hfr : e '' frontier U' = frontier (e '' U') := e.image_frontier U'
      exact ih ((e.image (frontier U')).trans (Homeomorph.setCongr hfr)) hk

/-- Engelking 7.1.D.large-Ind-homeo. Homeomorphic spaces have the same large inductive
(Brouwer-Čech) dimension `Ind`. No normality hypothesis is needed: `Ind` is defined by a
condition on open and closed sets and frontiers, which a homeomorphism preserves. -/
theorem Ind_eq_of_homeomorphic {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hXY : Homeomorphic X Y) : Ind X = Ind Y := by
  obtain ⟨e⟩ := homeomorphic_iff_nonempty.mp hXY
  have hP : (fun k => IndLargeLEShift k X) = (fun k => IndLargeLEShift k Y) :=
    funext fun k => propext
      ⟨indLargeLEShift_of_homeo k e, indLargeLEShift_of_homeo k e.symm⟩
  unfold Ind
  rw [hP]

end Engelking

end I7_1_D_large_Ind_homeo

section I7_1_D_dim_homeo

open Set Topology
namespace Engelking

universe u

/-- Preimages of functionally closed sets under a homeomorphism are functionally closed.
(The witness function is composed with the homeomorphism.) -/
private theorem dimHomeo_isFunctionallyClosed_preimage {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) {B : Set Y} (hB : IsFunctionallyClosed B) :
    IsFunctionallyClosed (e ⁻¹' B) := by
  obtain ⟨f, hf, rfl⟩ := hB
  exact ⟨f ∘ e, hf.comp e.continuous, by ext x; simp⟩

/-- Preimages of functionally open sets under a homeomorphism are functionally open. -/
private theorem dimHomeo_isFunctionallyOpen_preimage {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) {B : Set Y} (hB : IsFunctionallyOpen B) :
    IsFunctionallyOpen (e ⁻¹' B) := by
  unfold IsFunctionallyOpen at hB ⊢
  rw [← Set.preimage_compl]
  exact dimHomeo_isFunctionallyClosed_preimage e hB

/-- If `DimLE n X` holds and `e : X ≃ₜ Y`, then `DimLE n Y` holds: a functionally open cover
of `Y` pulls back to one of `X`, is refined there, and the refinement is pushed back to `Y`. -/
private theorem dimHomeo_dimLE_transfer {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) {n : ℤ} (h : DimLE n X) : DimLE n Y := by
  intro k U hU
  have hcov : ⋃ i, U i = univ := hU.1
  have hcov' : ⋃ i, e ⁻¹' (U i) = univ := by
    rw [← Set.preimage_iUnion, hcov, Set.preimage_univ]
  obtain ⟨m, V', hV', href, hord⟩ :=
    h k (fun i => e ⁻¹' (U i)) ⟨hcov', fun i => dimHomeo_isFunctionallyOpen_preimage e (hU.2 i)⟩
  refine ⟨m, fun j => e.symm ⁻¹' (V' j), ?_, ?_, ?_⟩
  · refine ⟨?_, fun j => dimHomeo_isFunctionallyOpen_preimage e.symm (hV'.2 j)⟩
    have hV'cov : ⋃ j, V' j = univ := hV'.1
    show ⋃ j, e.symm ⁻¹' (V' j) = univ
    rw [← Set.preimage_iUnion, hV'cov, Set.preimage_univ]
  · intro j
    obtain ⟨s, hs⟩ := href j
    refine ⟨s, fun y hy => ?_⟩
    have hy' : e.symm y ∈ V' j := hy
    have := hs hy'
    simpa using this
  · intro F hF
    ext y
    simp only [Set.mem_empty_iff_false, iff_false]
    intro hy
    have hx : e.symm y ∈ ⋂ s ∈ F, V' s :=
      Set.mem_iInter₂.2 fun s hs => Set.mem_iInter₂.1 hy s hs
    rw [hord F hF] at hx
    simp at hx

/-- Engelking 7.1.D.dim-homeo. If Tychonoff spaces `X` and `Y` are homeomorphic, then the
Čech-Lebesgue dimension `dim` takes the same value on `X` and on `Y`. -/
theorem dim_eq_of_homeomorphic {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsTychonoff X) (hY : IsTychonoff Y) (hXY : Homeomorphic X Y) : dim X = dim Y := by
  -- The Tychonoff hypotheses are not needed: `dim` is defined by the same recipe on every space.
  have _hXY' : IsTychonoff X ∧ IsTychonoff Y := ⟨hX, hY⟩
  obtain ⟨f, hf⟩ := hXY
  obtain ⟨e, _⟩ := isHomeomorphism_iff_exists_homeomorph.1 hf
  have hP : (fun k : ℕ => DimLE ((k : ℤ) - 1) X) = (fun k : ℕ => DimLE ((k : ℤ) - 1) Y) :=
    funext fun k => propext ⟨dimHomeo_dimLE_transfer e, dimHomeo_dimLE_transfer e.symm⟩
  unfold dim
  rw [hP]

end Engelking

end I7_1_D_dim_homeo

section I7_1_D_ind_homeo

open Set Topology
namespace Engelking

universe u

/-- Helper for 7.1.D.ind-homeo. A homeomorphism carries the level condition `IndLEShift k` from `X`
to `Y`. The induction is on the level `k`, and the statement is quantified over all spaces of the
universe, because the frontier of an open set is a new space at each step. -/
private theorem indLEShift_of_homeo (k : ℕ) :
    ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y],
      (X ≃ₜ Y) → IndLEShift k X → IndLEShift k Y := by
  induction k with
  | zero =>
    intro X Y _ _ f h
    have h' : IsEmpty X := h
    exact ⟨fun y => isEmptyElim (f.symm y)⟩
  | succ k ih =>
    intro X Y _ _ f hX y V hV
    -- Pull `V` back to `X` through `f`, use the level condition there, and push the open set back.
    have hW : IsNbhd (f.symm y) (f ⁻¹' V) :=
      ⟨hV.1.preimage f.continuous, by simpa using hV.2⟩
    obtain ⟨U, hU, hUW, hfr⟩ := hX (f.symm y) (f ⁻¹' V) hW
    refine ⟨f '' U, ⟨f.isOpenMap U hU.1, ⟨f.symm y, hU.2, by simp⟩⟩, ?_, ?_⟩
    · rintro _ ⟨z, hz, rfl⟩
      exact hUW hz
    · -- `f` maps the frontier of `U` onto the frontier of `f '' U`, so the subspaces are homeomorphic.
      have h_iff : ∀ z : X, z ∈ frontier U ↔ f z ∈ frontier (f '' U) := by
        intro z
        rw [← f.image_frontier]
        exact f.injective.mem_set_image.symm
      exact ih _ _ (f.subtype (p := fun z => z ∈ frontier U)
        (q := fun z => z ∈ frontier (f '' U)) h_iff) hfr

/-- Engelking 7.1.D.ind-homeo. If two spaces are homeomorphic, then their small inductive
(Menger-Urysohn) dimensions `ind` agree. The dimension `ind` is defined for regular spaces, so
the regularity of `X` is assumed; a homeomorphic `Y` is then regular as well. -/
theorem ind_eq_of_homeomorphic {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsRegularSpace X) (hXY : Homeomorphic X Y) : ind X = ind Y := by
  -- The level conditions are defined for every space, so regularity is not needed for the argument.
  have _hreg := hX
  obtain ⟨f⟩ := homeomorphic_iff_nonempty.1 hXY
  have hP : (fun k => IndLEShift k X) = (fun k => IndLEShift k Y) :=
    funext fun k => propext ⟨indLEShift_of_homeo k X Y f, indLEShift_of_homeo k Y X f.symm⟩
  unfold ind
  rw [hP]

end Engelking

end I7_1_D_ind_homeo

section I7_1_19b

open Set Topology
namespace Engelking

universe u

/-- Helper for 7.1.19b: a homeomorphism carries the level condition `IndLEShift k` from `X` to `Y`.
(Same argument as the homeomorphism invariance of `ind`, copied here as a private helper.) -/
private theorem indLEShift_of_homeo_19b (k : ℕ) :
    ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y],
      (X ≃ₜ Y) → IndLEShift k X → IndLEShift k Y := by
  induction k with
  | zero =>
    intro X Y _ _ f h
    have h' : IsEmpty X := h
    exact ⟨fun y => isEmptyElim (f.symm y)⟩
  | succ k ih =>
    intro X Y _ _ f hX y V hV
    have hW : IsNbhd (f.symm y) (f ⁻¹' V) :=
      ⟨hV.1.preimage f.continuous, by simpa using hV.2⟩
    obtain ⟨U, hU, hUW, hfr⟩ := hX (f.symm y) (f ⁻¹' V) hW
    refine ⟨f '' U, ⟨f.isOpenMap U hU.1, ⟨f.symm y, hU.2, by simp⟩⟩, ?_, ?_⟩
    · rintro _ ⟨z, hz, rfl⟩
      exact hUW hz
    · have h_iff : ∀ z : X, z ∈ frontier U ↔ f z ∈ frontier (f '' U) := by
        intro z
        rw [← f.image_frontier]
        exact f.injective.mem_set_image.symm
      exact ih _ _ (f.subtype (p := fun z => z ∈ frontier U)
        (q := fun z => z ∈ frontier (f '' U)) h_iff) hfr

/-- Helper for 7.1.19b: if the frontier of a set is empty, the level `IndLEShift 0` (emptiness) holds for it. -/
private theorem indLEShift_zero_of_frontier_empty {X : Type u} [TopologicalSpace X] {U : Set X}
    (h : frontier U = ∅) : IndLEShift 0 ↥(frontier U) := by
  show IsEmpty ↥(frontier U)
  exact ⟨fun z => by simpa [h] using z.2⟩

/-- Helper for 7.1.19b: a point of the zero-sphere has its single coordinate squared equal to `1`. -/
private theorem unitSphere_zero_sq (y : ↥(unitSphere 0)) : y.1 0 ^ 2 = 1 := by
  have h : ∑ i : Fin 1, (y.1 i) ^ 2 = 1 := y.2
  rw [Fin.sum_univ_one] at h
  exact h

/-- Engelking 7.1.19b. Cited from Section 7.3: every point `x` of Euclidean `(n+1)`-space and every
neighbourhood `V` of `x` admit a neighbourhood `U` of `x` inside `V` whose frontier is homeomorphic to
the unit `n`-sphere `S^n`. The book states this here and gives its proof in Section 7.3. -/
def Cited.euclidean_nbhd_frontier_sphere : Prop :=
  ∀ (n : ℕ) (x : Fin (n + 1) → ℝ) (V : Set (Fin (n + 1) → ℝ)), IsNbhd x V →
    ∃ U : Set (Fin (n + 1) → ℝ), IsNbhd x U ∧ U ⊆ V ∧
      Homeomorphic ↥(frontier U) ↥(unitSphere n)

/-- Engelking 7.1.19b. Cited from Section 7.3: every point `x` of the unit `(n+1)`-sphere and every
neighbourhood `V` of `x` in the sphere admit a neighbourhood `U` of `x` inside `V` whose frontier is
homeomorphic to the unit `n`-sphere `S^n`. The book states this here and gives its proof in Section 7.3. -/
def Cited.unitSphere_nbhd_frontier_sphere : Prop :=
  ∀ (n : ℕ) (x : ↥(unitSphere (n + 1))) (V : Set ↥(unitSphere (n + 1))), IsNbhd x V →
    ∃ U : Set ↥(unitSphere (n + 1)), IsNbhd x U ∧ U ⊆ V ∧
      Homeomorphic ↥(frontier U) ↥(unitSphere n)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The small inductive dimension of
Euclidean `n`-space is exactly `n`. -/
def Cited.ind_euclidean_eq : Prop :=
  ∀ n : ℕ, ind (Fin n → ℝ) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The large inductive dimension of
Euclidean `n`-space is exactly `n`. -/
def Cited.Ind_euclidean_eq : Prop :=
  ∀ n : ℕ, Ind (Fin n → ℝ) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The covering dimension of
Euclidean `n`-space is exactly `n`. -/
def Cited.dim_euclidean_eq : Prop :=
  ∀ n : ℕ, dim (Fin n → ℝ) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The small inductive dimension of the
unit `n`-sphere is exactly `n`. -/
def Cited.ind_unitSphere_eq : Prop :=
  ∀ n : ℕ, ind ↥(unitSphere n) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The large inductive dimension of the
unit `n`-sphere is exactly `n`. -/
def Cited.Ind_unitSphere_eq : Prop :=
  ∀ n : ℕ, Ind ↥(unitSphere n) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The covering dimension of the unit
`n`-sphere is exactly `n`. -/
def Cited.dim_unitSphere_eq : Prop :=
  ∀ n : ℕ, dim ↥(unitSphere n) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The small inductive dimension of the unit
`n`-cube is exactly `n`. -/
def Cited.ind_unitCube_eq : Prop :=
  ∀ n : ℕ, ind (Fin n → unitInterval) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The large inductive dimension of the unit
`n`-cube is exactly `n`. -/
def Cited.Ind_unitCube_eq : Prop :=
  ∀ n : ℕ, Ind (Fin n → unitInterval) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The covering dimension of the unit
`n`-cube is exactly `n`. -/
def Cited.dim_unitCube_eq : Prop :=
  ∀ n : ℕ, dim (Fin n → unitInterval) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b. The case `n = 0` of the boundary claim for Euclidean space: `ℝ⁰` is a point, every
neighbourhood `V` of it is the whole space, and `U = ℝ⁰` has empty frontier, the book's `S^{-1} = ∅`. -/
theorem euclidean_zero_exists_nbhd_frontier_empty (x : Fin 0 → ℝ) (V : Set (Fin 0 → ℝ)) (hV : IsNbhd x V) :
    ∃ U : Set (Fin 0 → ℝ), IsNbhd x U ∧ U ⊆ V ∧ frontier U = ∅ := by
  refine ⟨Set.univ, ⟨isOpen_univ, Set.mem_univ x⟩, ?_, frontier_univ⟩
  intro y _
  have : y = x := Subsingleton.elim y x
  rw [this]
  exact hV.2

/-- Engelking 7.1.19b. The case `n = 0` of the boundary claim for spheres: the `0`-sphere `S⁰` is two points,
every point has a neighbourhood `U` that is also closed, so its frontier is empty, the book's `S^{-1} = ∅`. -/
theorem unitSphere_zero_exists_nbhd_frontier_empty (x : ↥(unitSphere 0)) (V : Set ↥(unitSphere 0))
    (hV : IsNbhd x V) :
    ∃ U : Set ↥(unitSphere 0), IsNbhd x U ∧ U ⊆ V ∧ frontier U = ∅ := by
  -- The sign of the single coordinate separates the two points: `y₀ x₀ > 0` iff `y = x`.
  set g : ↥(unitSphere 0) → ℝ := fun y => y.1 0 * x.1 0 with hg
  have hgc : Continuous g := by
    rw [hg]
    exact ((continuous_apply 0).comp continuous_subtypeVal).mul continuous_const
  have hset : ({x} : Set ↥(unitSphere 0)) = g ⁻¹' Set.Ioi 0 := by
    ext y
    simp only [Set.mem_singleton_iff, Set.mem_preimage, Set.mem_Ioi, hg]
    constructor
    · intro h
      rw [h]
      have hx := unitSphere_zero_sq x
      nlinarith [hx]
    · intro hpos
      have hy := unitSphere_zero_sq y
      have hx := unitSphere_zero_sq x
      apply Subtype.ext
      funext i
      fin_cases i
      show y.1 0 = x.1 0
      have h1 : (y.1 0 - x.1 0) * (y.1 0 + x.1 0) = 0 := by nlinarith
      rcases mul_eq_zero.1 h1 with h | h
      · linarith
      · exfalso
        have : y.1 0 = -x.1 0 := by linarith
        rw [this] at hpos
        nlinarith [sq_nonneg (x.1 0)]
  have hopen : IsOpen ({x} : Set ↥(unitSphere 0)) := by
    rw [hset]
    exact isOpen_Ioi.preimage hgc
  have hclosed : IsClosed ({x} : Set ↥(unitSphere 0)) := isClosed_singleton
  refine ⟨{x}, ⟨hopen, Set.mem_singleton x⟩, ?_, ?_⟩
  · rw [Set.singleton_subset_iff]
    exact hV.2
  · rw [hopen.frontier_eq, hclosed.closure_eq, Set.sdiff_self]

/-- Engelking 7.1.19b. The small inductive dimension of the unit `n`-sphere is at most `n`, by induction on `n`,
using the boundary claim for spheres (`Cited.unitSphere_nbhd_frontier_sphere`) and that the boundaries are
spheres of one lower dimension. -/
theorem ind_unitSphere_le (n : ℕ) (hS : Cited.unitSphere_nbhd_frontier_sphere) :
    ind ↥(unitSphere n) ≤ ((n : ℤ) : WithTop ℤ) := by
  -- Induction showing the level `IndLEShift (n + 1)` for the sphere `S^n`.
  have key : ∀ m : ℕ, IndLEShift (m + 1) ↥(unitSphere m) := by
    intro m
    induction m with
    | zero =>
      intro x V hV
      obtain ⟨U, hU, hUV, hfr⟩ := unitSphere_zero_exists_nbhd_frontier_empty x V hV
      exact ⟨U, hU, hUV, indLEShift_zero_of_frontier_empty hfr⟩
    | succ m ih =>
      intro x V hV
      obtain ⟨U, hU, hUV, hhom⟩ := hS m x V hV
      obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hhom
      exact ⟨U, hU, hUV, indLEShift_of_homeo_19b (m + 1) _ _ e.symm ih⟩
  exact (ind_le_iff _ n).2 (key n)

/-- Engelking 7.1.19b. The small inductive dimension of Euclidean `n`-space is at most `n`, by induction on `n`,
using the boundary claim for Euclidean space (`Cited.euclidean_nbhd_frontier_sphere`) and the bound for spheres
(`ind_unitSphere_le`). -/
theorem ind_euclidean_le (n : ℕ) (hE : Cited.euclidean_nbhd_frontier_sphere)
    (hS : Cited.unitSphere_nbhd_frontier_sphere) :
    ind (Fin n → ℝ) ≤ ((n : ℤ) : WithTop ℤ) := by
  rw [ind_le_iff]
  cases n with
  | zero =>
    intro x V hV
    obtain ⟨U, hU, hUV, hfr⟩ := euclidean_zero_exists_nbhd_frontier_empty x V hV
    exact ⟨U, hU, hUV, indLEShift_zero_of_frontier_empty hfr⟩
  | succ m =>
    intro x V hV
    obtain ⟨U, hU, hUV, hhom⟩ := hE m x V hV
    obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hhom
    have hS' : IndLEShift (m + 1) ↥(unitSphere m) := (ind_le_iff _ m).1 (ind_unitSphere_le m hS)
    exact ⟨U, hU, hUV, indLEShift_of_homeo_19b (m + 1) _ _ e.symm hS'⟩

/-- Helper for 7.1.19b: if every point of the level set `f = c` is a limit of points where `f > c`, then the
frontier of `{f > c}` is the level set `{f = c}`. -/
private theorem frontier_gt_eq_19b_I7_1_19b {X : Type*} [TopologicalSpace X] {f : X → ℝ} (hf : Continuous f)
    (c : ℝ) (h : ∀ y, f y = c → y ∈ closure {z | c < f z}) :
    frontier {z | c < f z} = {z | f z = c} := by
  ext y
  constructor
  · intro hy
    rw [frontier, (isOpen_lt continuous_const hf).interior_eq] at hy
    have hsub : {z | c < f z} ⊆ {z | c ≤ f z} := by
      intro z hz
      have hz' : c < f z := hz
      exact le_of_lt hz'
    have h2 : c ≤ f y := closure_minimal hsub (isClosed_le continuous_const hf) hy.1
    have h3 : ¬ c < f y := hy.2
    exact le_antisymm (not_lt.1 h3) h2
  · intro hy
    have hy' : f y = c := hy
    rw [frontier, (isOpen_lt continuous_const hf).interior_eq]
    refine ⟨h y hy', ?_⟩
    intro hlt
    have hlt' : c < f y := hlt
    rw [hy'] at hlt'
    exact lt_irrefl _ hlt'

/-- Helper for 7.1.19b: the inner product on `Fin m → ℝ`. -/
private noncomputable def dot19b_I7_1_19b {m : ℕ} (z w : Fin m → ℝ) : ℝ := ∑ i, z i * w i

/-- Helper for 7.1.19b: the reflection `z ↦ z - (2 ⟨z,u⟩ / ⟨u,u⟩) u` (the identity when `u = 0`). -/
private noncomputable def hh19b_I7_1_19b {m : ℕ} (u : Fin m → ℝ) (z : Fin m → ℝ) : Fin m → ℝ :=
  fun i => z i - (2 * dot19b_I7_1_19b z u / dot19b_I7_1_19b u u) * u i

private theorem dot19b_comm_I7_1_19b {m : ℕ} (z w : Fin m → ℝ) : dot19b_I7_1_19b z w = dot19b_I7_1_19b w z := by
  unfold dot19b_I7_1_19b
  exact Finset.sum_congr rfl fun i _ => mul_comm _ _

private theorem dot19b_sub_smul_I7_1_19b {m : ℕ} (z u w : Fin m → ℝ) (a b : ℝ) :
    dot19b_I7_1_19b (fun i => z i - a * u i) (fun i => w i - b * u i)
      = dot19b_I7_1_19b z w - b * dot19b_I7_1_19b z u - a * dot19b_I7_1_19b u w + a * b * dot19b_I7_1_19b u u := by
  have key : ∀ i, (z i - a * u i) * (w i - b * u i)
      = z i * w i - b * (z i * u i) - a * (u i * w i) + a * b * (u i * u i) := fun i => by ring
  unfold dot19b_I7_1_19b
  simp only [key, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]

private theorem dot19b_sub_smul_left_I7_1_19b {m : ℕ} (z u : Fin m → ℝ) (a : ℝ) :
    dot19b_I7_1_19b (fun i => z i - a * u i) u = dot19b_I7_1_19b z u - a * dot19b_I7_1_19b u u := by
  have key : ∀ i, (z i - a * u i) * u i = z i * u i - a * (u i * u i) := fun i => by ring
  unfold dot19b_I7_1_19b
  simp only [key, Finset.sum_sub_distrib, ← Finset.mul_sum]

private theorem dot19b_hh_I7_1_19b {m : ℕ} (u z w : Fin m → ℝ) :
    dot19b_I7_1_19b (hh19b_I7_1_19b u z) (hh19b_I7_1_19b u w) = dot19b_I7_1_19b z w := by
  unfold hh19b_I7_1_19b
  rw [dot19b_sub_smul_I7_1_19b, dot19b_comm_I7_1_19b u w]
  by_cases hQ : dot19b_I7_1_19b u u = 0
  · rw [hQ]; simp
  · field_simp
    ring

private theorem hh19b_hh_I7_1_19b {m : ℕ} (u z : Fin m → ℝ) : hh19b_I7_1_19b u (hh19b_I7_1_19b u z) = z := by
  by_cases hQ : dot19b_I7_1_19b u u = 0
  · funext i
    simp [hh19b_I7_1_19b, hQ]
  · have hw : ∀ i, hh19b_I7_1_19b u z i = z i - (2 * dot19b_I7_1_19b z u / dot19b_I7_1_19b u u) * u i := fun i => rfl
    have hd : dot19b_I7_1_19b (hh19b_I7_1_19b u z) u = - dot19b_I7_1_19b z u := by
      have e : hh19b_I7_1_19b u z = fun i => z i - (2 * dot19b_I7_1_19b z u / dot19b_I7_1_19b u u) * u i := rfl
      rw [e, dot19b_sub_smul_left_I7_1_19b]
      field_simp
      ring
    funext i
    show hh19b_I7_1_19b u z i - (2 * dot19b_I7_1_19b (hh19b_I7_1_19b u z) u / dot19b_I7_1_19b u u) * u i = z i
    rw [hd, hw i]
    ring

/-- Helper for 7.1.19b: the Euclidean boundary claim, with the open ball replaced by the sublevel set of
the squared distance (the topology of `Fin n → ℝ` is that of the sup norm, so balls are handled by hand). -/
private theorem euclidean_claim_19b : Cited.euclidean_nbhd_frontier_sphere := by
  intro n x V hV
  obtain ⟨hVo, hxV⟩ := hV
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hVo x hxV
  set r : ℝ := δ / 2 with hr
  have hr0 : 0 < r := by rw [hr]; positivity
  set g : (Fin (n + 1) → ℝ) → ℝ := fun y => ∑ i, (y i - x i) ^ 2 with hg
  have hgc : Continuous g := by
    rw [hg]
    fun_prop
  set U : Set (Fin (n + 1) → ℝ) := {z | -r ^ 2 < -g z} with hU
  have hUo : IsOpen U := isOpen_lt continuous_const hgc.neg
  have hxU : x ∈ U := by
    show -r ^ 2 < -g x
    have : g x = 0 := by simp [hg]
    rw [this]
    nlinarith
  have hUV : U ⊆ V := by
    intro y hy
    have hy' : g y < r ^ 2 := by
      have : -r ^ 2 < -g y := hy
      linarith
    apply hball
    rw [Metric.mem_ball, dist_pi_lt_iff (by linarith)]
    intro i
    rw [Real.dist_eq]
    have hi : (y i - x i) ^ 2 ≤ g y :=
      Finset.single_le_sum (f := fun i => (y i - x i) ^ 2) (fun j _ => sq_nonneg _) (Finset.mem_univ i)
    have habs : |y i - x i| < r := abs_lt_of_sq_lt_sq (by linarith) hr0.le
    linarith
  have hfr : frontier U = {z | -g z = -r ^ 2} := by
    have := frontier_gt_eq_19b_I7_1_19b (f := fun z => -g z) hgc.neg (-r ^ 2) (by
      intro y hy
      have hy' : g y = r ^ 2 := by
        have : -g y = -r ^ 2 := hy
        linarith
      let γ : ℝ → (Fin (n + 1) → ℝ) := fun t i => x i + t * (y i - x i)
      have hγc : Continuous γ := by
        simp only [γ]
        fun_prop
      have hγ1 : γ 1 = y := by
        funext i
        simp [γ]
      have htend : Filter.Tendsto γ (nhdsWithin 1 (Set.Iio 1)) (nhds y) := by
        rw [← hγ1]
        exact (hγc.tendsto 1).mono_left nhdsWithin_le_nhds
      refine mem_closure_of_tendsto htend ?_
      filter_upwards [Ioo_mem_nhdsLT (zero_lt_one' ℝ)] with t ht
      have hgt : g (γ t) = t ^ 2 * g y := by
        have key : ∀ i, (γ t i - x i) ^ 2 = t ^ 2 * (y i - x i) ^ 2 := fun i => by
          simp only [γ]; ring
        simp only [hg, key, ← Finset.mul_sum]
      show -r ^ 2 < -g (γ t)
      rw [hgt, hy']
      have h1 : t ^ 2 < 1 := by nlinarith [ht.1, ht.2]
      nlinarith [mul_pos (pow_pos hr0 2) (sub_pos.2 h1)])
    rw [hU]
    exact this
  refine ⟨U, ⟨hUo, hxU⟩, hUV, ?_⟩
  rw [hfr]
  have hr' : r ≠ 0 := hr0.ne'
  have memInv : ∀ v : ↥(unitSphere n), (fun i => x i + r * v.1 i) ∈ {z : Fin (n + 1) → ℝ | -g z = -r ^ 2} := by
    intro v
    have hv : ∑ i, v.1 i ^ 2 = 1 := v.2
    show -g (fun i => x i + r * v.1 i) = -r ^ 2
    have : g (fun i => x i + r * v.1 i) = r ^ 2 * ∑ i, v.1 i ^ 2 := by
      simp only [hg, add_sub_cancel_left, mul_pow, ← Finset.mul_sum]
    rw [this, hv]
    ring
  have memTo : ∀ p : ↥{z : Fin (n + 1) → ℝ | -g z = -r ^ 2}, (fun i => (p.1 i - x i) / r) ∈ unitSphere n := by
    intro p
    have hp : -g p.1 = -r ^ 2 := p.2
    show ∑ i, ((p.1 i - x i) / r) ^ 2 = 1
    have hp2 : ∑ i, (p.1 i - x i) ^ 2 = r ^ 2 := by
      have : g p.1 = ∑ i, (p.1 i - x i) ^ 2 := rfl
      linarith
    simp only [div_pow, ← Finset.sum_div, hp2]
    exact div_self (pow_ne_zero 2 hr')
  have hc1 : Continuous fun p : ↥{z : Fin (n + 1) → ℝ | -g z = -r ^ 2} =>
      (fun i => (p.1 i - x i) / r : Fin (n + 1) → ℝ) := by
    refine continuous_pi fun i => ?_
    have hpi : Continuous fun p : ↥{z : Fin (n + 1) → ℝ | -g z = -r ^ 2} => p.1 i :=
      (continuous_apply i).comp continuous_subtypeVal
    exact (hpi.sub continuous_const).div_const r
  have hc2 : Continuous fun v : ↥(unitSphere n) => (fun i => x i + r * v.1 i : Fin (n + 1) → ℝ) := by
    refine continuous_pi fun i => ?_
    exact continuous_const.add (continuous_const.mul ((continuous_apply i).comp continuous_subtypeVal))
  exact homeomorphic_iff_nonempty.2 ⟨{
    toFun := fun p => ⟨fun i => (p.1 i - x i) / r, memTo p⟩
    invFun := fun v => ⟨fun i => x i + r * v.1 i, memInv v⟩
    left_inv := fun p => by
      apply Subtype.ext
      funext i
      show x i + r * ((p.1 i - x i) / r) = p.1 i
      field_simp
      ring
    right_inv := fun v => by
      apply Subtype.ext
      funext i
      show ((x i + r * v.1 i) - x i) / r = v.1 i
      field_simp
      ring
    continuous_toFun := Continuous.subtype_mk hc1 memTo
    continuous_invFun := Continuous.subtype_mk hc2 memInv }⟩

/-- Helper for 7.1.19b: the first unit vector `e₀ = (1, 0, …, 0)` in `ℝ^{n+2}`. -/
private noncomputable def e19b_I7_1_19b (n : ℕ) : Fin (n + 1 + 1) → ℝ := fun i => if i = 0 then 1 else 0

private theorem dot19b_e19b_I7_1_19b {n : ℕ} (w : Fin (n + 1 + 1) → ℝ) : dot19b_I7_1_19b w (e19b_I7_1_19b n) = w 0 := by
  unfold dot19b_I7_1_19b e19b_I7_1_19b
  simp [mul_ite]

private theorem dot19b_of_mem_I7_1_19b {n : ℕ} {z : Fin (n + 1) → ℝ} (h : z ∈ unitSphere n) :
    dot19b_I7_1_19b z z = 1 := by
  have h' : ∑ i, z i ^ 2 = 1 := h
  unfold dot19b_I7_1_19b
  simpa only [sq] using h'

private theorem mem_of_dot19b_I7_1_19b {n : ℕ} {z : Fin (n + 1) → ℝ} (h : dot19b_I7_1_19b z z = 1) :
    z ∈ unitSphere n := by
  show ∑ i, z i ^ 2 = 1
  unfold dot19b_I7_1_19b at h
  simpa only [sq] using h

private theorem dot19b_sub_right_I7_1_19b {m : ℕ} (z w v : Fin m → ℝ) :
    dot19b_I7_1_19b z (fun i => w i - v i) = dot19b_I7_1_19b z w - dot19b_I7_1_19b z v := by
  have key : ∀ i, z i * (w i - v i) = z i * w i - z i * v i := fun i => by ring
  unfold dot19b_I7_1_19b
  simp only [key, Finset.sum_sub_distrib]

private theorem dot19b_sub_self_I7_1_19b {m : ℕ} (z w : Fin m → ℝ) :
    dot19b_I7_1_19b (fun i => z i - w i) (fun i => z i - w i)
      = dot19b_I7_1_19b z z - 2 * dot19b_I7_1_19b z w + dot19b_I7_1_19b w w := by
  have key : ∀ i, (z i - w i) * (z i - w i) = z i * z i - 2 * (z i * w i) + w i * w i :=
    fun i => by ring
  unfold dot19b_I7_1_19b
  simp only [key, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]

private theorem dot19b_sub_sq_I7_1_19b {m : ℕ} (z w : Fin m → ℝ) :
    ∑ i, (z i - w i) ^ 2 = dot19b_I7_1_19b z z - 2 * dot19b_I7_1_19b z w + dot19b_I7_1_19b w w := by
  have key : ∀ i, (z i - w i) ^ 2 = z i * z i - 2 * (z i * w i) + w i * w i :=
    fun i => by ring
  unfold dot19b_I7_1_19b
  simp only [key, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]

/-- Helper for 7.1.19b: the vector `x - e₀`, whose reflection sends `x` to `e₀`. -/
private noncomputable def nv19b_I7_1_19b {n : ℕ} (x : Fin (n + 1 + 1) → ℝ) : Fin (n + 1 + 1) → ℝ :=
  fun i => x i - e19b_I7_1_19b n i

private theorem dot19b_succ_I7_1_19b {n : ℕ} (w : Fin (n + 2) → ℝ) :
    dot19b_I7_1_19b w w = w 0 * w 0 + dot19b_I7_1_19b (fun i => w i.succ) (fun i => w i.succ) := by
  unfold dot19b_I7_1_19b
  rw [Fin.sum_univ_succ]

private theorem dot19b_cons_I7_1_19b {n : ℕ} (a b : ℝ) (v : Fin (n + 1) → ℝ) :
    dot19b_I7_1_19b (Fin.cons a (fun i => b * v i) : Fin (n + 2) → ℝ)
      (Fin.cons a (fun i => b * v i) : Fin (n + 2) → ℝ) = a * a + b * b * dot19b_I7_1_19b v v := by
  rw [dot19b_succ_I7_1_19b]
  simp only [Fin.cons_zero, Fin.cons_succ]
  unfold dot19b_I7_1_19b
  rw [Finset.mul_sum]
  congr 1
  exact Finset.sum_congr rfl fun i _ => by ring

/-- Helper for 7.1.19b: `(x - e₀)`-reflection sends the unit vector `x` to `e₀`. -/
private theorem hh_nv_x_I7_1_19b {n : ℕ} (x : Fin (n + 1 + 1) → ℝ) (hx : dot19b_I7_1_19b x x = 1) :
    hh19b_I7_1_19b (nv19b_I7_1_19b x) x = e19b_I7_1_19b n := by
  have hxe : dot19b_I7_1_19b x (e19b_I7_1_19b n) = x 0 := dot19b_e19b_I7_1_19b x
  have hee : dot19b_I7_1_19b (e19b_I7_1_19b n) (e19b_I7_1_19b n) = 1 := by
    rw [dot19b_e19b_I7_1_19b]
    simp [e19b_I7_1_19b]
  have hdot1 : dot19b_I7_1_19b x (nv19b_I7_1_19b x) = 1 - x 0 := by
    unfold nv19b_I7_1_19b
    rw [dot19b_sub_right_I7_1_19b, hx, hxe]
  have hQ : dot19b_I7_1_19b (nv19b_I7_1_19b x) (nv19b_I7_1_19b x) = 2 - 2 * x 0 := by
    unfold nv19b_I7_1_19b
    rw [dot19b_sub_self_I7_1_19b, hx, hxe, hee]
    ring
  by_cases h0 : x 0 = 1
  · have hz : dot19b_I7_1_19b (nv19b_I7_1_19b x) (nv19b_I7_1_19b x) = 0 := by rw [hQ, h0]; ring
    have hnv : ∀ i, nv19b_I7_1_19b x i = 0 := by
      have hterm : ∀ i ∈ (Finset.univ : Finset (Fin (n + 1 + 1))),
          0 ≤ nv19b_I7_1_19b x i * nv19b_I7_1_19b x i := fun i _ => mul_self_nonneg _
      have hsum := (Finset.sum_eq_zero_iff_of_nonneg hterm).1 (by
        unfold dot19b_I7_1_19b at hz
        exact hz)
      intro i
      exact mul_self_eq_zero.1 (hsum i (Finset.mem_univ i))
    funext i
    show x i - (2 * dot19b_I7_1_19b x (nv19b_I7_1_19b x) / dot19b_I7_1_19b (nv19b_I7_1_19b x) (nv19b_I7_1_19b x)) * nv19b_I7_1_19b x i = e19b_I7_1_19b n i
    have hi := hnv i
    rw [hi]
    have : x i = e19b_I7_1_19b n i := by
      unfold nv19b_I7_1_19b at hi
      linarith
    rw [mul_zero, sub_zero, this]
  · have hne : (2 - 2 * x 0) ≠ 0 := by
      intro h
      exact h0 (by linarith)
    have hcoef : 2 * dot19b_I7_1_19b x (nv19b_I7_1_19b x) / dot19b_I7_1_19b (nv19b_I7_1_19b x) (nv19b_I7_1_19b x) = 1 := by
      rw [hdot1, hQ, div_eq_one_iff_eq hne]
      ring
    funext i
    show x i - (2 * dot19b_I7_1_19b x (nv19b_I7_1_19b x) / dot19b_I7_1_19b (nv19b_I7_1_19b x) (nv19b_I7_1_19b x)) * nv19b_I7_1_19b x i = e19b_I7_1_19b n i
    rw [hcoef]
    unfold nv19b_I7_1_19b
    ring

/-- Helper for 7.1.19b: the reflection `hh19b` of a vector `y` has `0`-th coordinate `⟨y, x⟩`. -/
private theorem hh_nv_zero_I7_1_19b {n : ℕ} (x y : Fin (n + 1 + 1) → ℝ) (hx : dot19b_I7_1_19b x x = 1) :
    hh19b_I7_1_19b (nv19b_I7_1_19b x) y 0 = dot19b_I7_1_19b y x := by
  have h1 := dot19b_hh_I7_1_19b (nv19b_I7_1_19b x) y x
  rw [hh_nv_x_I7_1_19b x hx, dot19b_e19b_I7_1_19b] at h1
  exact h1

private theorem continuous_hh19b_I7_1_19b {m : ℕ} (u : Fin m → ℝ) : Continuous (hh19b_I7_1_19b u) := by
  unfold hh19b_I7_1_19b dot19b_I7_1_19b
  fun_prop

private theorem dot19b_div_I7_1_19b {m : ℕ} (a : Fin m → ℝ) (s : ℝ) :
    dot19b_I7_1_19b (fun i => a i / s) (fun i => a i / s) = dot19b_I7_1_19b a a / (s * s) := by
  unfold dot19b_I7_1_19b
  rw [Finset.sum_div]
  exact Finset.sum_congr rfl fun i _ => by ring

private theorem frontier_homeo19b_I7_1_19b {n : ℕ} (c : ℝ) (hc1 : -1 < c) (hc2 : c < 1)
    (nvec : Fin (n + 1 + 1) → ℝ) :
    Homeomorphic ↥{y : ↥(unitSphere (n + 1)) | hh19b_I7_1_19b nvec y.1 0 = c} ↥(unitSphere n) := by
  have hs2 : Real.sqrt (1 - c ^ 2) ^ 2 = 1 - c ^ 2 := Real.sq_sqrt (by nlinarith)
  have hs0 : 0 < Real.sqrt (1 - c ^ 2) := Real.sqrt_pos.2 (by nlinarith)
  set s : ℝ := Real.sqrt (1 - c ^ 2) with hsdef
  have hsz : s ≠ 0 := hs0.ne'
  have hss : s * s = 1 - c * c := by linear_combination hs2
  have memTo : ∀ p : ↥{y : ↥(unitSphere (n + 1)) | hh19b_I7_1_19b nvec y.1 0 = c},
      (fun i : Fin (n + 1) => hh19b_I7_1_19b nvec p.1.1 i.succ / s) ∈ unitSphere n := by
    intro p
    have hp : hh19b_I7_1_19b nvec p.1.1 0 = c := p.2
    have hdot : dot19b_I7_1_19b (hh19b_I7_1_19b nvec p.1.1) (hh19b_I7_1_19b nvec p.1.1) = 1 := by
      rw [dot19b_hh_I7_1_19b]
      exact dot19b_of_mem_I7_1_19b p.1.2
    have hdot' := dot19b_succ_I7_1_19b (hh19b_I7_1_19b nvec p.1.1)
    rw [hdot, hp] at hdot'
    apply mem_of_dot19b_I7_1_19b
    rw [dot19b_div_I7_1_19b]
    have htail : dot19b_I7_1_19b (fun i => hh19b_I7_1_19b nvec p.1.1 i.succ) (fun i => hh19b_I7_1_19b nvec p.1.1 i.succ)
        = 1 - c * c := by linarith
    rw [htail, hss]
    exact div_self (by nlinarith)
  let Cv : (Fin (n + 1) → ℝ) → (Fin (n + 1 + 1) → ℝ) := fun v =>
    (Fin.cons c (fun i => s * v i) : Fin (n + 1 + 1) → ℝ)
  have memInv : ∀ v : ↥(unitSphere n), hh19b_I7_1_19b nvec (Cv v.1) ∈ unitSphere (n + 1) := by
    intro v
    apply mem_of_dot19b_I7_1_19b
    rw [dot19b_hh_I7_1_19b]
    have hv := dot19b_of_mem_I7_1_19b v.2
    show dot19b_I7_1_19b (Cv v.1) (Cv v.1) = 1
    simp only [Cv]
    rw [dot19b_cons_I7_1_19b, hv]
    linear_combination hs2
  have condInv : ∀ v : ↥(unitSphere n), hh19b_I7_1_19b nvec (hh19b_I7_1_19b nvec (Cv v.1)) 0 = c := by
    intro v
    rw [hh19b_hh_I7_1_19b]
    simp [Cv]
  have hCv : Continuous Cv := by
    refine Continuous.finCons continuous_const ?_
    exact continuous_pi fun i => continuous_const.mul (continuous_apply i)
  have hCvS : Continuous fun v : ↥(unitSphere n) => Cv v.1 :=
    hCv.comp continuous_subtypeVal
  have hC0 : ∀ p : ↥{y : ↥(unitSphere (n + 1)) | hh19b_I7_1_19b nvec y.1 0 = c},
      Cv (fun i : Fin (n + 1) => hh19b_I7_1_19b nvec p.1.1 i.succ / s) = hh19b_I7_1_19b nvec p.1.1 := by
    intro p
    have hp : hh19b_I7_1_19b nvec p.1.1 0 = c := p.2
    funext j
    refine Fin.cases ?_ (fun i => ?_) j
    · simp [Cv, hp]
    · simp only [Cv, Fin.cons_succ]
      field_simp
  have hcTo : Continuous fun p : ↥{y : ↥(unitSphere (n + 1)) | hh19b_I7_1_19b nvec y.1 0 = c} =>
      (fun i : Fin (n + 1) => hh19b_I7_1_19b nvec p.1.1 i.succ / s) := by
    refine continuous_pi fun i => ?_
    have h1 : Continuous fun p : ↥{y : ↥(unitSphere (n + 1)) | hh19b_I7_1_19b nvec y.1 0 = c} =>
        hh19b_I7_1_19b nvec p.1.1 := (continuous_hh19b_I7_1_19b nvec).comp (continuous_subtypeVal.comp continuous_subtypeVal)
    exact ((continuous_apply i.succ).comp h1).div_const s
  exact homeomorphic_iff_nonempty.2 ⟨{
    toFun := fun p => ⟨fun i => hh19b_I7_1_19b nvec p.1.1 i.succ / s, memTo p⟩
    invFun := fun v => ⟨⟨hh19b_I7_1_19b nvec (Cv v.1), memInv v⟩, condInv v⟩
    left_inv := fun p => by
      apply Subtype.ext
      apply Subtype.ext
      show hh19b_I7_1_19b nvec (Cv (fun i : Fin (n + 1) => hh19b_I7_1_19b nvec p.1.1 i.succ / s)) = p.1.1
      rw [hC0 p, hh19b_hh_I7_1_19b]
    right_inv := fun v => by
      apply Subtype.ext
      funext i
      show hh19b_I7_1_19b nvec (hh19b_I7_1_19b nvec (Cv v.1)) i.succ / s = v.1 i
      rw [hh19b_hh_I7_1_19b]
      simp only [Cv, Fin.cons_succ]
      field_simp
    continuous_toFun := Continuous.subtype_mk hcTo memTo
    continuous_invFun := Continuous.subtype_mk
      (Continuous.subtype_mk ((continuous_hh19b_I7_1_19b nvec).comp hCvS) memInv) condInv }⟩

/-- Helper for 7.1.19b: the clamped parameter `min (max u 0) ((1 - c) / 2)`, equal to `u` for small `u > 0`. -/
private noncomputable def kap19b_I7_1_19b (c u : ℝ) : ℝ := min (max u 0) ((1 - c) / 2)

/-- Helper for 7.1.19b: the scaling factor that keeps the curve on the sphere. -/
private noncomputable def rho19b_I7_1_19b (c u : ℝ) : ℝ :=
  Real.sqrt ((1 - (c + kap19b_I7_1_19b c u) ^ 2) / (1 - c ^ 2))

private theorem kap19b_nonneg_I7_1_19b {c : ℝ} (hc : c < 1) (u : ℝ) : 0 ≤ kap19b_I7_1_19b c u :=
  le_min (le_max_right _ _) (by linarith)

private theorem kap19b_le_I7_1_19b {c : ℝ} (u : ℝ) : kap19b_I7_1_19b c u ≤ (1 - c) / 2 :=
  min_le_right _ _

private theorem kap19b_zero_I7_1_19b {c : ℝ} (hc : c < 1) : kap19b_I7_1_19b c 0 = 0 := by
  unfold kap19b_I7_1_19b
  rw [max_self]
  exact min_eq_left (by linarith)

private theorem kap19b_eq_I7_1_19b {c u : ℝ} (h0 : 0 < u) (h1 : u ≤ (1 - c) / 2) : kap19b_I7_1_19b c u = u := by
  unfold kap19b_I7_1_19b
  rw [max_eq_left h0.le, min_eq_left h1]

private theorem kap19b_continuous_I7_1_19b (c : ℝ) : Continuous (fun u => kap19b_I7_1_19b c u) := by
  unfold kap19b_I7_1_19b
  exact (continuous_id.max continuous_const).min continuous_const

private theorem rho19b_sq_I7_1_19b {c : ℝ} (hc1 : -1 < c) (hc2 : c < 1) (u : ℝ) :
    rho19b_I7_1_19b c u * rho19b_I7_1_19b c u * (1 - c ^ 2) = 1 - (c + kap19b_I7_1_19b c u) ^ 2 := by
  have hk0 := kap19b_nonneg_I7_1_19b hc2 u
  have hk1 := kap19b_le_I7_1_19b (c := c) u
  have hA : 0 ≤ 1 - (c + kap19b_I7_1_19b c u) ^ 2 := by nlinarith
  have hB : 0 < 1 - c ^ 2 := by nlinarith
  unfold rho19b_I7_1_19b
  rw [Real.mul_self_sqrt (div_nonneg hA hB.le), div_mul_cancel₀ _ hB.ne']

private theorem rho19b_zero_I7_1_19b {c : ℝ} (hc1 : -1 < c) (hc2 : c < 1) : rho19b_I7_1_19b c 0 = 1 := by
  have hB : 0 < 1 - c ^ 2 := by nlinarith
  unfold rho19b_I7_1_19b
  rw [kap19b_zero_I7_1_19b hc2]
  simp only [add_zero]
  rw [div_self (by nlinarith), Real.sqrt_one]

private theorem rho19b_continuous_I7_1_19b (c : ℝ) : Continuous (fun u => rho19b_I7_1_19b c u) := by
  unfold rho19b_I7_1_19b
  have hk := kap19b_continuous_I7_1_19b c
  have h1 : Continuous fun u => (1 - (c + kap19b_I7_1_19b c u) ^ 2) / (1 - c ^ 2) := by
    refine Continuous.div_const ?_ _
    exact continuous_const.sub ((continuous_const.add hk).pow 2)
  exact Real.continuous_sqrt.comp h1

/-- Helper for 7.1.19b: points of the sphere level set `{y₀ = c}` are limits of points of the cap `{y₀ > c}`. -/
private theorem approx19b_I7_1_19b {n : ℕ} {c : ℝ} (hc1 : -1 < c) (hc2 : c < 1) (nvec : Fin (n + 1 + 1) → ℝ)
    (y : ↥(unitSphere (n + 1))) (hy : hh19b_I7_1_19b nvec y.1 0 = c) :
    y ∈ closure {z : ↥(unitSphere (n + 1)) | c < hh19b_I7_1_19b nvec z.1 0} := by
  have hw1 : dot19b_I7_1_19b (hh19b_I7_1_19b nvec y.1) (hh19b_I7_1_19b nvec y.1) = 1 := by
    rw [dot19b_hh_I7_1_19b]
    exact dot19b_of_mem_I7_1_19b y.2
  have hw0 : hh19b_I7_1_19b nvec y.1 0 = c := hy
  have hwtail : dot19b_I7_1_19b (fun i => hh19b_I7_1_19b nvec y.1 i.succ) (fun i => hh19b_I7_1_19b nvec y.1 i.succ)
      = 1 - c * c := by
    have := dot19b_succ_I7_1_19b (hh19b_I7_1_19b nvec y.1)
    rw [hw1, hw0] at this
    linarith
  set w : Fin (n + 1 + 1) → ℝ := hh19b_I7_1_19b nvec y.1 with hwdef
  let C : ℝ → (Fin (n + 1 + 1) → ℝ) := fun u =>
    (Fin.cons (c + kap19b_I7_1_19b c u) (fun i : Fin (n + 1) => rho19b_I7_1_19b c u * w i.succ) : Fin (n + 1 + 1) → ℝ)
  have hdotC : ∀ u, dot19b_I7_1_19b (C u) (C u) = 1 := by
    intro u
    simp only [C]
    rw [dot19b_cons_I7_1_19b, hwtail]
    linear_combination rho19b_sq_I7_1_19b hc1 hc2 u
  have memG : ∀ u, hh19b_I7_1_19b nvec (C u) ∈ unitSphere (n + 1) := fun u => by
    apply mem_of_dot19b_I7_1_19b
    rw [dot19b_hh_I7_1_19b, hdotC u]
  have hCc : Continuous C := by
    refine Continuous.finCons ((continuous_const).add (kap19b_continuous_I7_1_19b c)) ?_
    refine continuous_pi fun i => ?_
    exact (rho19b_continuous_I7_1_19b c).mul continuous_const
  let Γ : ℝ → ↥(unitSphere (n + 1)) := fun u => ⟨hh19b_I7_1_19b nvec (C u), memG u⟩
  have hΓc : Continuous Γ := Continuous.subtype_mk ((continuous_hh19b_I7_1_19b nvec).comp hCc) memG
  have hC0 : C 0 = w := by
    funext j
    refine Fin.cases ?_ (fun i => ?_) j
    · simp only [C, kap19b_zero_I7_1_19b hc2, add_zero, Fin.cons_zero]
      exact hw0.symm
    · simp only [C, Fin.cons_succ, rho19b_zero_I7_1_19b hc1 hc2, one_mul]
  have hΓ0 : Γ 0 = y := by
    apply Subtype.ext
    show hh19b_I7_1_19b nvec (C 0) = y.1
    rw [hC0, hwdef, hh19b_hh_I7_1_19b]
  have htend : Filter.Tendsto Γ (nhdsWithin 0 (Set.Ioi 0)) (nhds y) := by
    have ht := hΓc.tendsto 0
    rw [hΓ0] at ht
    exact ht.mono_left nhdsWithin_le_nhds
  have hev : ∀ᶠ u in nhdsWithin (0 : ℝ) (Set.Ioi 0), Γ u ∈ {z : ↥(unitSphere (n + 1)) | c < hh19b_I7_1_19b nvec z.1 0} := by
    filter_upwards [Ioo_mem_nhdsGT (show (0 : ℝ) < (1 - c) / 2 by linarith)] with u hu
    show c < hh19b_I7_1_19b nvec (hh19b_I7_1_19b nvec (C u)) 0
    rw [hh19b_hh_I7_1_19b]
    simp only [C, Fin.cons_zero]
    rw [kap19b_eq_I7_1_19b hu.1 hu.2.le]
    linarith [hu.1]
  exact mem_closure_of_tendsto htend hev

/-- Engelking 7.1.19b (helper): the sphere boundary claim for `S^{n+1}`, using the reflection that moves `x` to
the pole `e₀` and the cap `{y₀ > c}` there. -/
private theorem unitSphere_claim_19b : Cited.unitSphere_nbhd_frontier_sphere := by
  intro n x V hV
  obtain ⟨hVo, hxV⟩ := hV
  obtain ⟨O, hO, hOV⟩ := isOpen_induced_iff.1 hVo
  have hxO : x.1 ∈ O := by
    rw [← hOV] at hxV
    exact hxV
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hO x.1 hxO
  set r : ℝ := min (δ / 2) 1 with hr
  have hr0 : 0 < r := lt_min (by linarith) one_pos
  have hrδ : r ≤ δ / 2 := min_le_left _ _
  have hr1 : r ≤ 1 := min_le_right _ _
  set c : ℝ := 1 - r ^ 2 / 2 with hc
  have hc1 : -1 < c := by nlinarith
  have hc2 : c < 1 := by nlinarith
  have hx1 : dot19b_I7_1_19b x.1 x.1 = 1 := dot19b_of_mem_I7_1_19b x.2
  have hcont : Continuous fun y : ↥(unitSphere (n + 1)) => hh19b_I7_1_19b (nv19b_I7_1_19b x.1) y.1 0 :=
    (continuous_apply 0).comp ((continuous_hh19b_I7_1_19b _).comp continuous_subtypeVal)
  refine ⟨{y : ↥(unitSphere (n + 1)) | c < hh19b_I7_1_19b (nv19b_I7_1_19b x.1) y.1 0}, ⟨?_, ?_⟩, ?_, ?_⟩
  · exact isOpen_lt continuous_const hcont
  · show c < hh19b_I7_1_19b (nv19b_I7_1_19b x.1) x.1 0
    rw [hh_nv_x_I7_1_19b x.1 hx1]
    have h0 : e19b_I7_1_19b n 0 = 1 := by simp [e19b_I7_1_19b]
    rw [h0]
    exact hc2
  · intro y hy
    have hy' : c < hh19b_I7_1_19b (nv19b_I7_1_19b x.1) y.1 0 := hy
    rw [hh_nv_zero_I7_1_19b x.1 y.1 hx1] at hy'
    rw [← hOV]
    apply hball
    rw [Metric.mem_ball, dist_pi_lt_iff hδ]
    intro i
    rw [Real.dist_eq]
    have hy1 : dot19b_I7_1_19b y.1 y.1 = 1 := dot19b_of_mem_I7_1_19b y.2
    have hsum : ∑ j, (y.1 j - x.1 j) ^ 2 = 2 - 2 * dot19b_I7_1_19b y.1 x.1 := by
      rw [dot19b_sub_sq_I7_1_19b, hy1, hx1]
      ring
    have hi : (y.1 i - x.1 i) ^ 2 ≤ ∑ j, (y.1 j - x.1 j) ^ 2 :=
      Finset.single_le_sum (f := fun j => (y.1 j - x.1 j) ^ 2) (fun j _ => sq_nonneg _)
        (Finset.mem_univ i)
    have hlt : (y.1 i - x.1 i) ^ 2 < r ^ 2 := by linarith
    have habs : |y.1 i - x.1 i| < r := abs_lt_of_sq_lt_sq hlt hr0.le
    linarith
  · have hfr : frontier {y : ↥(unitSphere (n + 1)) | c < hh19b_I7_1_19b (nv19b_I7_1_19b x.1) y.1 0}
        = {y : ↥(unitSphere (n + 1)) | hh19b_I7_1_19b (nv19b_I7_1_19b x.1) y.1 0 = c} :=
      frontier_gt_eq_19b_I7_1_19b hcont c (fun y hy => approx19b_I7_1_19b hc1 hc2 (nv19b_I7_1_19b x.1) y hy)
    rw [hfr]
    exact frontier_homeo19b_I7_1_19b c hc1 hc2 (nv19b_I7_1_19b x.1)

/-- Engelking 7.1.19b. The small inductive dimension of the unit `n`-cube is at most `n`, by an easy induction
on `n` (the book's "by an easy induction", not spelled out there). -/
theorem ind_unitCube_le (n : ℕ) :
    ind (Fin n → unitInterval) ≤ ((n : ℤ) : WithTop ℤ) := by
  have hE : Cited.euclidean_nbhd_frontier_sphere := euclidean_claim_19b
  have hS : Cited.unitSphere_nbhd_frontier_sphere := unitSphere_claim_19b
  let f : (Fin n → unitInterval) → (Fin n → ℝ) := fun y i => (y i : ℝ)
  have hf : Topology.IsEmbedding f := Topology.IsEmbedding.piMap (fun _ => Topology.IsEmbedding.subtypeVal)
  have hhom : Homeomorphic (Fin n → unitInterval) ↥(Set.range f) :=
    homeomorphic_iff_nonempty.2 ⟨hf.toHomeomorph⟩
  have hreg : IsRegularSpace (Fin n → unitInterval) := isRegularSpace_iff_t3Space.2 inferInstance
  have h1 : ind (Fin n → unitInterval) = ind ↥(Set.range f) := ind_eq_of_homeomorphic hreg hhom
  have h2 : ind ↥(Set.range f) ≤ ind (Fin n → ℝ) :=
    ind_subspace_le_ind (isRegularSpace_iff_t3Space.2 inferInstance) (Set.range f)
  have h3 : ind (Fin n → ℝ) ≤ ((n : ℤ) : WithTop ℤ) := ind_euclidean_le n hE hS
  rw [h1]
  exact h2.trans h3

end Engelking

end I7_1_19b

section I7_1_2

open Set Topology
namespace Engelking

universe u

/-- A closed subspace of a normal space is normal (a closed embedding preserves normality). -/
private theorem isNormalSpace_closed_subtype_aux {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (F : Set X) (hF : IsClosed F) : IsNormalSpace ↥F := by
  obtain ⟨hT1, hN⟩ := isNormalSpace_iff.1 hX
  have := hT1
  have := hN
  exact isNormalSpace_iff.2 ⟨inferInstance, hF.isClosedEmbedding_subtypeVal.normalSpace⟩

/-- Induction step: the Brouwer-Čech level `k` gives the Menger-Urysohn level `k` on normal spaces. -/
private theorem indLEShift_of_indLargeLEShift (k : ℕ) :
    ∀ (X : Type u) [TopologicalSpace X], IsNormalSpace X → IndLargeLEShift k X → IndLEShift k X := by
  induction k with
  | zero =>
    intro X _ _ h
    exact h
  | succ k ih =>
    intro X _ hX h x V hV
    have hT1 : T1Space X := (isNormalSpace_iff.1 hX).1
    have hVo : IsOpen V := hV.1
    have hxV : x ∈ V := hV.2
    obtain ⟨U, hUo, hxU, hUV, hk⟩ :=
      h {x} V (isClosed_singleton) hVo (singleton_subset_iff.2 hxV)
    exact ⟨U, ⟨hUo, hxU (mem_singleton x)⟩, hUV, ih _ (isNormalSpace_closed_subtype_aux hX _ isClosed_frontier) hk⟩

/-- A level of `levelValue` is never below `-1`. -/
private theorem neg_one_le_levelValue_aux (P : ℕ → Prop) : ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  classical
  unfold levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    have := Int.natCast_nonneg (Nat.find h)
    omega
  · exact le_top

/-- Engelking 7.1.2. On a normal space, the small inductive dimension `ind` is at most the
large inductive dimension `Ind`. -/
theorem ind_le_Ind_of_isNormalSpace {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    ind X ≤ Ind X := by
  by_cases htop : Ind X = ⊤
  · rw [htop]
    exact le_top
  obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.1 htop
  have hm1 : -1 ≤ m := by
    have h := neg_one_le_levelValue_aux (fun k => IndLargeLEShift k X)
    have h' : ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := h
    rw [← hm] at h'
    exact WithTop.coe_le_coe.1 h'
  by_cases hneg : m = -1
  · have hE : IsEmpty X := (Ind_eq_neg_one_iff X).1 (by rw [← hm, hneg])
    have h1 : ind X = ((-1 : ℤ) : WithTop ℤ) := (ind_eq_neg_one_iff X).2 hE
    exact le_of_eq (h1.trans (by rw [← hm, hneg]))
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ m by omega)
    have hle : Ind X ≤ ((n : ℤ) : WithTop ℤ) := le_of_eq hm.symm
    exact le_trans ((ind_le_iff X n).2 (indLEShift_of_indLargeLEShift (n + 1) X hX
      ((Ind_le_iff X n).1 hle))) (le_of_eq hm)

end Engelking

end I7_1_2

section I7_1_D_dim_subspace

open Set Topology
namespace Engelking

universe u

/-- Engelking 7.1.D.dim-subspace. The Tychonoff property is hereditary: every subspace `M` of a
Tychonoff space `X` is Tychonoff. Since `dim` is defined for Tychonoff spaces, `dim` is therefore
defined on every subspace of a space on which it is defined. -/
theorem isTychonoff_subspace_of_isTychonoff {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (M : Set X) : IsTychonoff ↥M := by
  -- Unfold the book's definition: a `T₁` part and the functional separation of points from
  -- closed sets. Both parts pass to the subspace: `T₁` is inherited, and a closed set of `M`
  -- is the trace of a closed set of `X`, whose separating function restricts to `M`.
  unfold IsTychonoff at hX ⊢
  obtain ⟨h1, h2⟩ := hX
  refine ⟨inferInstance, ?_⟩
  intro x F hF hx
  obtain ⟨C, hC, rfl⟩ := isClosed_induced_iff.1 hF
  obtain ⟨f, hf, hfx, hfC⟩ := h2 (x : X) C hC hx
  exact ⟨f ∘ Subtype.val, hf.comp continuous_subtypeVal, hfx,
    fun y hy => hfC y hy⟩

end Engelking

end I7_1_D_dim_subspace

section I7_1_D_ind_base

open Set Topology
namespace Engelking

universe u

/-- Helper: `ind Y ≤ -1` exactly when `Y` is empty; the level `-1` is only ever reached by the empty space. -/
private theorem neg_one_le_ind (Y : Type u) [TopologicalSpace Y] : ((-1 : ℤ) : WithTop ℤ) ≤ ind Y := by
  unfold ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

private theorem ind_le_neg_one_iff (Y : Type u) [TopologicalSpace Y] :
    ind Y ≤ ((-1 : ℤ) : WithTop ℤ) ↔ IsEmpty Y := by
  constructor
  · intro h
    exact (ind_eq_neg_one_iff Y).1 (le_antisymm h (neg_one_le_ind Y))
  · intro h
    exact ((ind_eq_neg_one_iff Y).2 h).le

/-- Helper: the bridge `ind Y ≤ k - 1 ↔ IndLEShift k Y` for every natural `k`. -/
private theorem ind_le_sub_one_iff (Y : Type u) [TopologicalSpace Y] (k : ℕ) :
    ind Y ≤ (((k : ℤ) - 1 : ℤ) : WithTop ℤ) ↔ IndLEShift k Y := by
  cases k with
  | zero =>
    have e : (((((0 : ℕ) : ℤ) - 1 : ℤ)) : WithTop ℤ) = ((-1 : ℤ) : WithTop ℤ) := by norm_num
    rw [e, ind_le_neg_one_iff]
    exact Iff.rfl
  | succ k =>
    have e : ((((k + 1 : ℕ) : ℤ) - 1 : ℤ)) = ((k : ℕ) : ℤ) := by push_cast; ring
    rw [e]
    exact ind_le_iff Y k

/-- Helper: unfolding of the level `1`: every point has arbitrarily small neighbourhoods with empty frontier. -/
private theorem indLEShift_one_iff (Y : Type u) [TopologicalSpace Y] :
    IndLEShift 1 Y ↔ ∀ (x : Y) (V : Set Y), IsNbhd x V →
      ∃ U : Set Y, IsNbhd x U ∧ U ⊆ V ∧ IsEmpty ↥(frontier U) :=
  Iff.rfl

/-- Helper: an element `w ≤ 0` of `WithTop ℤ` which is not `≤ -1` equals `0`. -/
private theorem eq_zero_of_le_zero_of_not_le_neg_one {w : WithTop ℤ}
    (h0 : w ≤ ((0 : ℤ) : WithTop ℤ)) (h1 : ¬ w ≤ ((-1 : ℤ) : WithTop ℤ)) :
    w = ((0 : ℤ) : WithTop ℤ) := by
  induction w using WithTop.recTopCoe with
  | top => exact absurd h0 (by simp)
  | coe m =>
    simp only [WithTop.coe_le_coe] at h0 h1
    have hm : m = 0 := by omega
    rw [hm]

/-- Engelking 7.1.D.ind-base. For a regular space `X` and an integer `n ≥ 0`, `ind X ≤ n` holds exactly when
`X` has a base `B` such that `ind (Fr U) ≤ n - 1` for every `U ∈ B`. The frontier is taken as a subspace. -/
theorem ind_le_iff_exists_base_frontier {X : Type u} [TopologicalSpace X] (hX : IsRegularSpace X) (n : ℕ) :
    ind X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∃ B : Set (Set X), IsBase B ∧
        ∀ U ∈ B, ind ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  have _ := hX
  simp only [ind_le_sub_one_iff]
  rw [ind_le_iff X n]
  constructor
  · intro h
    refine ⟨{U : Set X | IsOpen U ∧ IndLEShift n ↥(frontier U)}, ?_, fun U hU => hU.2⟩
    rw [isBase_iff_forall_isNbhd]
    refine ⟨fun U hU => hU.1, fun x V hV => ?_⟩
    obtain ⟨U, hU, hUV, hk⟩ := h x V hV
    exact ⟨U, ⟨hU.1, hk⟩, hU.2, hUV⟩
  · rintro ⟨B, hB, hBk⟩ x V hV
    obtain ⟨U, hUB, hxU, hUV⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x V hV
    exact ⟨U, ⟨(isBase_iff_forall_isNbhd.1 hB).1 U hUB, hxU⟩, hUV, hBk U hUB⟩

/-- Engelking 7.1.D.ind-base. For a regular space `X`, `ind X = 0` holds exactly when `X` is zero-dimensional
in the sense of Section 6.2. -/
theorem ind_eq_zero_iff_isZeroDimensional {X : Type u} [TopologicalSpace X] (hX : IsRegularSpace X) :
    ind X = ((0 : ℤ) : WithTop ℤ) ↔ IsZeroDimensional X := by
  have key : ind X = ((0 : ℤ) : WithTop ℤ) ↔ IndLEShift 1 X ∧ ¬ IsEmpty X := by
    have e1 : (((((1 : ℕ) : ℤ) - 1 : ℤ)) : WithTop ℤ) = ((0 : ℤ) : WithTop ℤ) := by norm_num
    constructor
    · intro h
      refine ⟨(ind_le_sub_one_iff X 1).1 (by rw [e1]; exact h.le), fun hE => ?_⟩
      have h2 := (ind_eq_neg_one_iff X).2 hE
      rw [h] at h2
      norm_num at h2
    · rintro ⟨h1, hE⟩
      have hle : ind X ≤ ((0 : ℤ) : WithTop ℤ) := by
        have := (ind_le_sub_one_iff X 1).2 h1
        rwa [e1] at this
      exact eq_zero_of_le_zero_of_not_le_neg_one hle (fun hh => hE ((ind_le_neg_one_iff X).1 hh))
  rw [key]
  constructor
  · rintro ⟨h1, hE⟩
    have h1' := (indLEShift_one_iff X).1 h1
    have hne : Nonempty X := not_isEmpty_iff.1 hE
    have hT1 : T1Space X := (isRegularSpace_iff.1 hX).1
    have hBase : IsBase {U : Set X | IsOpen U ∧ frontier U = ∅} := by
      rw [isBase_iff_forall_isNbhd]
      refine ⟨fun U hU => hU.1, fun x V hV => ?_⟩
      obtain ⟨U, hU, hUV, hE'⟩ := h1' x V hV
      exact ⟨U, ⟨hU.1, Set.isEmpty_coe_sort.1 hE'⟩, hU.2, hUV⟩
    exact ⟨hne, hT1, {U : Set X | IsOpen U ∧ frontier U = ∅}, hBase,
      fun U hU => isClopen_iff_frontier_eq_empty.2 hU.2⟩
  · rintro ⟨hne, _, B, hB, hcl⟩
    refine ⟨(indLEShift_one_iff X).2 ?_, not_isEmpty_iff.2 hne⟩
    intro x V hV
    obtain ⟨U, hUB, hxU, hUV⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x V hV
    exact ⟨U, ⟨(isBase_iff_forall_isNbhd.1 hB).1 U hUB, hxU⟩, hUV,
      Set.isEmpty_coe_sort.2 (isClopen_iff_frontier_eq_empty.1 (hcl U hUB))⟩

end Engelking

end I7_1_D_ind_base

section I7_1_D_Ex_largest

open Set Topology
namespace Engelking

universe u

/-- Engelking 7.1.D.Ex-largest. For an open set `U` of a Tychonoff space `X`, the trace on `X` of
the set `Ex U` is `U`. -/
theorem stoneCechUnit_preimage_Ex_eq_of_isOpen {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {U : Set X} (hU : IsOpen U) :
    stoneCechUnit ⁻¹' Ex U = U := by
  -- The trace of `Ex U` on `X` is `U` (the book's first display): this is the glossary bridge.
  exact stoneCechUnit_preimage_Ex hX hU

/-- Engelking 7.1.D.Ex-largest. For an open set `U` of a Tychonoff space `X`, the set `Ex U` is
open in `βX`. -/
theorem isOpen_Ex_of_isOpen_of_isTychonoff {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {U : Set X} (hU : IsOpen U) :
    IsOpen (Ex U) := by
  -- `Ex U` is the complement of a closure, hence open; this is the glossary bridge.
  -- The hypotheses are not needed for this step; they are discarded by a constant function.
  exact (fun _ _ => isOpen_Ex U) hX hU

/-- Engelking 7.1.D.Ex-largest. For an open set `U` of a Tychonoff space `X`, every open subset
`W` of `βX` whose trace on `X` is `U` is contained in `Ex U`, so `Ex U` is the largest such set. -/
theorem subset_Ex_of_isOpen_of_trace_eq {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {U : Set X} (hU : IsOpen U) {W : Set (StoneCech X)}
    (hW : IsOpen W) (hWU : stoneCechUnit ⁻¹' W = U) :
    W ⊆ Ex U := by
  -- Any open `W` with trace `U` misses the closure of `X \ U`, so `W ⊆ Ex U`.
  -- Only `hW` and `hWU` are needed; the other hypotheses are discarded by a constant function.
  exact (fun _ _ => Ex_largest hW hWU) hX hU

end Engelking

end I7_1_D_Ex_largest

section I7_1_D_Ind_normal_U

open Set Topology
namespace Engelking

universe u

/-- Helper: `Ind Y` is never below `-1`. -/
private lemma ind_normal_U_ge_neg_one (Y : Type u) [TopologicalSpace Y] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind Y := by
  unfold Ind levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    omega
  · exact le_top

/-- Helper: the level condition `IndLargeLEShift m` is the bound `Ind ≤ m - 1`. -/
private lemma ind_normal_U_le_sub_one_iff (m : ℕ) (Y : Type u) [TopologicalSpace Y] :
    Ind Y ≤ ((((m : ℤ) - 1 : ℤ)) : WithTop ℤ) ↔ IndLargeLEShift m Y := by
  cases m with
  | zero =>
    have h1 : (((0 : ℕ) : ℤ) - 1 : ℤ) = -1 := by norm_num
    rw [h1]
    constructor
    · intro h
      exact (Ind_eq_neg_one_iff Y).1 (le_antisymm h (ind_normal_U_ge_neg_one Y))
    · intro h
      exact ((Ind_eq_neg_one_iff Y).2 h).le
  | succ n =>
    have h1 : (((n + 1 : ℕ) : ℤ) - 1 : ℤ) = (n : ℤ) := by omega
    rw [h1]
    exact Ind_le_iff Y n

/-- Helper: the codomain restriction of a closed embedding into a set containing its range is again a
closed embedding. -/
private lemma ind_normal_U_isClosedEmbedding_codRestrict {Y X : Type u} [TopologicalSpace Y]
    [TopologicalSpace X] {f : Y → X} (hf : IsClosedEmbedding f) (T : Set X) (hT : ∀ y, f y ∈ T) :
    IsClosedEmbedding (Set.codRestrict f T hT) := by
  refine ⟨?_, ?_⟩
  · exact (IsEmbedding.subtypeVal).of_comp_iff.1 hf.isEmbedding
  · have hrange : Set.range (Set.codRestrict f T hT) = Subtype.val ⁻¹' Set.range f := by
      ext y
      constructor
      · rintro ⟨z, rfl⟩
        exact ⟨z, rfl⟩
      · rintro ⟨z, hz⟩
        exact ⟨z, Subtype.ext hz⟩
    rw [hrange]
    exact hf.isClosed_range.preimage continuous_subtypeVal

/-- Helper (closed subspaces, level form): for every level `k`, if `X` has `IndLargeLEShift k`
then so does every space admitting a closed embedding into `X`. Proved by induction on `k`, without
normality. This is the level form of 7.1.3, used here only for the frontiers of the sets `U`. -/
private lemma ind_normal_U_closedEmb (k : ℕ) : ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (f : Y → X), IsClosedEmbedding f → IndLargeLEShift k X → IndLargeLEShift k Y := by
  induction k with
  | zero =>
    intro X Y _ _ f _ h
    have : IsEmpty X := h
    show IsEmpty Y
    exact ⟨fun y => this.false (f y)⟩
  | succ k ih =>
    intro X Y _ _ f hf h A V hA hV hAV
    obtain ⟨O, hO, hOV⟩ := hf.isEmbedding.isInducing.isOpen_iff.1 hV
    have hfA : f '' A ⊆ O := by
      rintro _ ⟨a, ha, rfl⟩
      have : a ∈ f ⁻¹' O := by
        rw [hOV]
        exact hAV ha
      exact this
    have hfAc : IsClosed (f '' A) := hf.isClosedMap A hA
    obtain ⟨U, hU, hAU, hUO, hk⟩ := h (f '' A) O hfAc hO hfA
    have hU' : IsOpen (f ⁻¹' U) := hU.preimage hf.continuous
    refine ⟨f ⁻¹' U, hU', ?_, ?_, ?_⟩
    · intro a ha
      exact hAU ⟨a, ha, rfl⟩
    · intro y hy
      have : y ∈ f ⁻¹' O := hUO hy
      rw [hOV] at this
      exact this
    · have hmaps : ∀ y ∈ frontier (f ⁻¹' U), f y ∈ frontier U := by
        intro y hy
        rw [hU'.frontier_eq] at hy
        rw [hU.frontier_eq]
        exact ⟨map_mem_closure hf.continuous hy.1 (fun z hz => hz), hy.2⟩
      have hcl : IsClosedEmbedding (f ∘ (Subtype.val : frontier (f ⁻¹' U) → Y)) :=
        hf.comp (IsClosed.isClosedEmbedding_subtypeVal (isClosed_frontier : IsClosed (frontier (f ⁻¹' U))))
      have hg := ind_normal_U_isClosedEmbedding_codRestrict hcl (frontier U)
        (fun y => hmaps y.1 y.2)
      exact ih _ _ _ hg hk

/-- Engelking 7.1.D.Ind-normal-U. For a normal space `X` and `n ≥ 0`, `Ind X ≤ n` holds exactly when every closed
set `A` inside an open set `V` has an open neighbourhood `U` whose closure lies in `V` and whose frontier has
`Ind ≤ n - 1`. The book notes that the closure condition can be assumed in (BČ2). -/
theorem Ind_le_iff_exists_closure_subset_frontier {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (n : ℕ) :
    Ind X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ A V : Set X, IsClosed A → IsOpen V → A ⊆ V →
        ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ V ∧
          Ind ↥(frontier U) ≤ ((((n : ℤ) - 1 : ℤ)) : WithTop ℤ) := by
  rw [Ind_le_iff]
  constructor
  · intro h A V hA hV hAV
    obtain ⟨U1, V1, hU1, hV1, hAU1, hVcV1, hUV1⟩ :=
      hX.2 A Vᶜ hA hV.isClosed_compl (Set.eq_empty_iff_forall_notMem.2 fun x hx => hx.2 (hAV hx.1))
    have hU1V1 : U1 ⊆ V1ᶜ := fun x hx hv => Set.eq_empty_iff_forall_notMem.1 hUV1 x ⟨hx, hv⟩
    have hcl : closure U1 ⊆ V1ᶜ := closure_minimal hU1V1 hV1.isClosed_compl
    have hV1V : V1ᶜ ⊆ V := fun x hx => by
      by_contra hxV
      exact hx (hVcV1 hxV)
    obtain ⟨U, hU, hAU, hUU1, hk⟩ := h A U1 hA hU1 hAU1
    exact ⟨U, hU, hAU, ((closure_mono hUU1).trans hcl).trans hV1V, (ind_normal_U_le_sub_one_iff n _).2 hk⟩
  · intro h A V hA hV hAV
    obtain ⟨U, hU, hAU, hcl, hk⟩ := h A V hA hV hAV
    exact ⟨U, hU, hAU, (subset_closure : U ⊆ closure U).trans hcl, (ind_normal_U_le_sub_one_iff n _).1 hk⟩

/-- Engelking 7.1.D.Ind-normal-U. For a normal space `X` and `n ≥ 0`, `Ind X ≤ n` holds exactly when every pair of
disjoint closed sets `A`, `B` is separated by a partition `L` with `Ind L ≤ n - 1`. -/
theorem Ind_le_iff_forall_disjoint_closed_exists_partition {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (n : ℕ) :
    Ind X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ A B : Set X, IsClosed A → IsClosed B → A ∩ B = ∅ →
        ∃ L : Set X, IsPartition L A B ∧ Ind ↥L ≤ ((((n : ℤ) - 1 : ℤ)) : WithTop ℤ) := by
  rw [Ind_le_iff]
  constructor
  · intro h A B hA hB hAB
    have hAV : A ⊆ Bᶜ := fun a ha hb => Set.eq_empty_iff_forall_notMem.1 hAB a ⟨ha, hb⟩
    obtain ⟨U, hU, hAU, hcl, hk⟩ :=
      (Ind_le_iff_exists_closure_subset_frontier hX n).1 (by rw [Ind_le_iff]; exact h) A Bᶜ hA hB.isOpen_compl hAV
    refine ⟨frontier U, ⟨isClosed_frontier, U, (closure U)ᶜ, hU, isClosed_closure.isOpen_compl, hAU, ?_, ?_, ?_⟩, hk⟩
    · exact fun b hb hcb => hcl hcb hb
    · exact Set.eq_empty_iff_forall_notMem.2 fun x hx => hx.2 (subset_closure hx.1)
    · rw [hU.frontier_eq]
      ext x
      simp only [mem_compl_iff, mem_union, mem_sdiff]
      tauto
  · intro H A V hA hV hAV
    have hd : A ∩ Vᶜ = ∅ := Set.eq_empty_iff_forall_notMem.2 fun x hx => hx.2 (hAV hx.1)
    obtain ⟨L, ⟨_, U0, V0, hU0, hV0, hAU0, hBV0, hUV0, hLcomp⟩, hLn⟩ :=
      H A Vᶜ hA hV.isClosed_compl hd
    have hUV : U0 ⊆ V := fun x hx => by
      by_contra hxV
      have hxV0 : x ∈ V0 := hBV0 hxV
      exact Set.eq_empty_iff_forall_notMem.1 hUV0 x ⟨hx, hxV0⟩
    have hFL : frontier U0 ⊆ L := by
      intro x hx
      rw [hU0.frontier_eq] at hx
      by_contra hxL
      have hxc : x ∈ Lᶜ := hxL
      rw [hLcomp] at hxc
      rcases hxc with hxU | hxV0
      · exact hx.2 hxU
      · obtain ⟨y, hyV0, hyU0⟩ := mem_closure_iff.1 hx.1 V0 hV0 hxV0
        exact Set.eq_empty_iff_forall_notMem.1 hUV0 y ⟨hyU0, hyV0⟩
    have hLn' : IndLargeLEShift n ↥L := (ind_normal_U_le_sub_one_iff n L).1 hLn
    have hemb : IsClosedEmbedding
        (Set.codRestrict (Subtype.val : frontier U0 → X) L (fun y => hFL y.2)) :=
      ind_normal_U_isClosedEmbedding_codRestrict
        (IsClosed.isClosedEmbedding_subtypeVal (isClosed_frontier : IsClosed (frontier U0))) L
        (fun y => hFL y.2)
    exact ⟨U0, hU0, hAU0, hUV, ind_normal_U_closedEmb n ↥L ↥(frontier U0) _ hemb hLn'⟩

end Engelking

end I7_1_D_Ind_normal_U

section I7_1_D_ind_regular_U

open Set Topology
namespace Engelking

universe u

/-! ### Helper lemmas (private) -/

/-- `ind` is never below `-1`. -/
private theorem neg_one_le_ind_aux (Y : Type u) [TopologicalSpace Y] :
    ((-1 : ℤ) : WithTop ℤ) ≤ ind Y := by
  unfold ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- The bound `ind Y ≤ k - 1` for a natural number `k` is the level condition `IndLEShift k`. -/
private theorem ind_le_pred_iff_aux (Y : Type u) [TopologicalSpace Y] (k : ℕ) :
    ind Y ≤ (((k : ℤ) - 1 : ℤ) : WithTop ℤ) ↔ IndLEShift k Y := by
  cases k with
  | zero =>
    rw [show (((0 : ℕ) : ℤ) - 1 : ℤ) = -1 by norm_num]
    constructor
    · intro h
      exact (ind_eq_neg_one_iff Y).1 (le_antisymm h (neg_one_le_ind_aux Y))
    · intro h
      exact ((ind_eq_neg_one_iff Y).2 h).le
  | succ k =>
    rw [show (((k + 1 : ℕ) : ℤ) - 1 : ℤ) = (k : ℤ) by push_cast; ring]
    exact ind_le_iff Y k

/-- Passing the level condition `IndLEShift` to a closed subspace (given by a closed embedding) keeps
it. The induction is over all spaces, so the closed embedding of the frontier is handled uniformly. -/
private theorem indLEShift_of_isClosedEmbedding (k : ℕ) :
    ∀ {Z : Type u} [TopologicalSpace Z], IndLEShift k Z →
      ∀ {Y : Type u} [TopologicalSpace Y] (f : Y → Z), IsClosedEmbedding f → IndLEShift k Y := by
  induction k with
  | zero =>
    intro Z _ hZ Y _ f _
    have : IsEmpty Z := hZ
    exact ⟨fun y => isEmptyElim (f y)⟩
  | succ k ih =>
    intro Z _ hZ Y _ f hf y V hV
    obtain ⟨hVo, hyV⟩ := hV
    obtain ⟨W, hWo, hWV⟩ := hf.isInducing.isOpen_iff.1 hVo
    have hfyW : f y ∈ W := by
      rw [← hWV] at hyV
      exact hyV
    obtain ⟨U, ⟨hUo, hfyU⟩, hUW, hfr⟩ := hZ (f y) W ⟨hWo, hfyW⟩
    have hopen : IsOpen (f ⁻¹' U) := hUo.preimage hf.continuous
    have hsub : ∀ p ∈ frontier (f ⁻¹' U), f p ∈ frontier U := by
      intro p hp
      rw [frontier, hopen.interior_eq] at hp
      rw [frontier, hUo.interior_eq]
      exact ⟨map_mem_closure hf.continuous hp.1 (mapsTo_preimage f U), hp.2⟩
    have hg : IsClosedEmbedding
        (fun p : ↥(frontier (f ⁻¹' U)) => (⟨f p.1, hsub p.1 p.2⟩ : ↥(frontier U))) := by
      apply (IsClosedEmbedding.of_comp_iff isClosed_frontier.isClosedEmbedding_subtypeVal).1
      exact hf.comp isClosed_frontier.isClosedEmbedding_subtypeVal
    refine ⟨f ⁻¹' U, ⟨hopen, hfyU⟩, ?_, ?_⟩
    · rw [← hWV]
      exact Set.preimage_mono hUW
    · exact ih hfr _ hg

/-! ### The theorems of 7.1.D.ind-regular-U -/

/-- Engelking 7.1.D.ind-regular-U. In a regular space with `ind X ≤ n`, the open set `U` from the
definition of `ind` (MU2) can be chosen with closure contained in any prescribed neighbourhood `V`
of the point. -/
theorem regular_exists_nbhd_closure_subset_of_ind_le {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) (n : ℕ) (hind : ind X ≤ ((n : ℤ) : WithTop ℤ))
    (x : X) (V : Set X) (hV : IsNbhd x V) :
    ∃ U : Set X, IsNbhd x U ∧ closure U ⊆ V ∧
      ind ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  have hreg : RegularSpace X := (isRegularSpace_iff.1 hX).2
  obtain ⟨hVo, hxV⟩ := hV
  obtain ⟨t, ht, htc, htV⟩ := exists_mem_nhds_isClosed_subset (hVo.mem_nhds hxV)
  have hW : IsNbhd x (interior t) := ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 ht⟩
  obtain ⟨U, hU, hUW, hfr⟩ := (ind_le_iff X n).1 hind x (interior t) hW
  refine ⟨U, hU, ?_, (ind_le_pred_iff_aux _ n).2 hfr⟩
  exact (closure_mono hUW).trans ((closure_minimal interior_subset htc).trans htV)

/-- Engelking 7.1.D.ind-regular-U. For a regular space and an integer `n ≥ 0`, the inequality
`ind X ≤ n` holds exactly when every point can be separated from each closed set not containing it
by a partition whose subspace has `ind ≤ n - 1`. -/
theorem regular_ind_le_iff_exists_partition_ind_le {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) (n : ℕ) :
    ind X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ (x : X) (F : Set X), IsClosed F → x ∉ F →
        ∃ L : Set X, IsPartition L {x} F ∧
          ind ↥L ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  constructor
  · intro hind x F hF hxF
    obtain ⟨U, hU, hUcl, hfr⟩ :=
      regular_exists_nbhd_closure_subset_of_ind_le hX n hind x Fᶜ ⟨hF.isOpen_compl, hxF⟩
    have hFsub : F ⊆ (closure U)ᶜ := fun y hy hcl => hUcl hcl hy
    have hdisj : U ∩ (closure U)ᶜ = ∅ := by
      ext y
      constructor
      · intro h
        exact (h.2 (subset_closure h.1)).elim
      · intro h
        exact False.elim h
    have hcompl : (frontier U)ᶜ = U ∪ (closure U)ᶜ := by
      ext y
      simp only [frontier, hU.1.interior_eq, mem_compl_iff, mem_union, mem_sdiff]
      tauto
    exact ⟨frontier U,
      ⟨isClosed_frontier, U, (closure U)ᶜ, hU.1, isClosed_closure.isOpen_compl,
        Set.singleton_subset_iff.2 hU.2, hFsub, hdisj, hcompl⟩, hfr⟩
  · intro H
    rw [ind_le_iff X n]
    intro x V hV
    obtain ⟨hVo, hxV⟩ := hV
    have hxint : x ∈ interior V := by
      rw [hVo.interior_eq]
      exact hxV
    obtain ⟨L, ⟨hLcl, A, B, hA, hB, hxA, hFB, hAB, hcompl⟩, hLind⟩ :=
      H x (interior V)ᶜ isOpen_interior.isClosed_compl (fun h => h hxint)
    have hdisjAB : Disjoint A B := Set.disjoint_iff_inter_eq_empty.2 hAB
    have hAB' : A ⊆ Bᶜ := fun a ha hb => Set.disjoint_left.1 hdisjAB ha hb
    have hclA : closure A ⊆ Bᶜ := closure_minimal hAB' hB.isClosed_compl
    have hAint : A ⊆ interior V := by
      intro a ha
      by_contra hc
      exact Set.disjoint_left.1 hdisjAB ha (hFB hc)
    have hsubL : frontier A ⊆ L := by
      intro p hp
      rw [frontier, hA.interior_eq] at hp
      by_contra hpL
      have hpc : p ∈ Lᶜ := hpL
      rw [hcompl] at hpc
      rcases hpc with h | h
      · exact hp.2 h
      · exact hclA hp.1 h
    have hf : IsClosedEmbedding (fun p : ↥(frontier A) => (⟨p.1, hsubL p.2⟩ : ↥L)) := by
      apply (IsClosedEmbedding.of_comp_iff hLcl.isClosedEmbedding_subtypeVal).1
      exact isClosed_frontier.isClosedEmbedding_subtypeVal
    have hLI : IndLEShift n ↥L := (ind_le_pred_iff_aux ↥L n).1 hLind
    exact ⟨A, ⟨hA, hxA (Set.mem_singleton x)⟩, hAint.trans interior_subset,
      indLEShift_of_isClosedEmbedding n hLI _ hf⟩

end Engelking

end I7_1_D_ind_regular_U

section I7_1_D_ind_subspace_defined

open Set Topology
namespace Engelking

universe u

/-- Engelking 7.1.D.ind-subspace-defined. Regularity is hereditary: every subspace `M` of a
regular space `X` is regular. Since `ind` is defined exactly for regular spaces, `ind` is therefore
defined on every subspace of a space on which it is defined. -/
theorem isRegularSpace_subspace_of_isRegularSpace {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) (M : Set X) : IsRegularSpace ↥M := by
  -- Book-regularity is `T₁` plus regularity; both pass to subspaces.
  rw [isRegularSpace_iff] at hX ⊢
  obtain ⟨h1, h2⟩ := hX
  exact ⟨inferInstance, inferInstance⟩

end Engelking

end I7_1_D_ind_subspace_defined

section I7_1_D_shrinking_order

open Set Topology
namespace Engelking

universe u

/-- Helper: if every level satisfying `P` also satisfies `Q`, then `levelValue Q ≤ levelValue P`. -/
private theorem levelValue_anti_aux {P Q : ℕ → Prop} (h : ∀ k, P k → Q k) :
    levelValue Q ≤ levelValue P := by
  classical
  by_cases hP : ∃ k, P k
  · have hQ : ∃ k, Q k := ⟨Nat.find hP, h _ (Nat.find_spec hP)⟩
    unfold levelValue
    simp only [hP, hQ, reduceDIte]
    apply WithTop.coe_le_coe.2
    have := Nat.find_min' hQ (h _ (Nat.find_spec hP))
    omega
  · unfold levelValue
    simp only [hP, reduceDIte]
    exact le_top

/-- Engelking 7.1.D.shrinking-order. If `A` is a cover of `X` and `B` is a shrinking of `A`, then the order of `B`
is at most the order of `A`. -/
theorem ord_shrinking_le_ord {X : Type u} {S : Type*} (A B : S → Set X) (hA : IsCover A)
    (hB : IsShrinking A B) :
    ord B ≤ ord A := by
  -- A shrinking only shrinks the members, so any order bound for `A` is one for `B`
  -- (the intersections of `B` are contained in those of `A`); this is compared level by level.
  have hBA : ∀ s, B s ⊆ A s := hB.2
  unfold ord
  -- The cover hypothesis is not needed for the inequality itself.
  have _ := hA
  apply levelValue_anti_aux
  intro k hk F hF
  apply Set.eq_empty_of_subset_empty
  intro x hx
  have hx' : x ∈ ⋂ s ∈ F, A s :=
    Set.mem_iInter₂.2 fun s hs => hBA s (Set.mem_iInter₂.1 hx s hs)
  rw [hk F hF] at hx'
  exact hx'

end Engelking

end I7_1_D_shrinking_order

section I7_1_D_shrinking_order_bound

open Set Topology
namespace Engelking

universe u

/-- If `P k → Q k` for all `k`, then the value of `Q` is at most the value of `P`. -/
private theorem levelValue_mono {P Q : ℕ → Prop} (h : ∀ k, P k → Q k) :
    levelValue Q ≤ levelValue P := by
  classical
  unfold levelValue
  by_cases hP : ∃ k : ℕ, P k
  · have hQ : ∃ k : ℕ, Q k := ⟨_, h _ (Nat.find_spec hP)⟩
    rw [dite_eq_left_of_eq_true (eq_true hP), dite_eq_left_of_eq_true (eq_true hQ)]
    have hle : Nat.find hQ ≤ Nat.find hP := Nat.find_min' hQ (h _ (Nat.find_spec hP))
    exact WithTop.coe_le_coe.mpr (by omega)
  · rw [dite_eq_right_of_eq_false (eq_false hP)]
    by_cases hQ : ∃ k : ℕ, Q k
    · rw [dite_eq_left_of_eq_true (eq_true hQ)]
      exact le_top
    · rw [dite_eq_right_of_eq_false (eq_false hQ)]

-- `Engelking.ord_shrinking_le_ord` is also declared, with the same statement, in `Engelking.Ch7.S7_1.I7_1_D_shrinking_order`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

end Engelking

end I7_1_D_shrinking_order_bound

section I7_2_5

open Set Topology
namespace Engelking

universe u

/-! ### Helpers -/

/-- The combinatorial core of 7.2.5. Given open sequences `U`, `V` covering `X` (one of the two
sequences at each stage), with `A` covered by the `U`s, `B` covered by the `V`s, `Ū_n ∩ B = ∅`
and `V̄_n ∩ A = ∅`, we build `W = ⋃ G_i` with `G_i = U_i \ ⋃_{j<i} V̄_j`, and the complementary open
set `V' = ⋃ H_i` with `H_i = V_i \ ⋃_{j≤i} Ū_j`. The frontier of `W` is controlled by the first
member of the sequence `U_0, V_0, U_1, V_1, …` containing the point, as in the book. -/
private theorem exists_sandwich_core_7_2_5 {X : Type u} [TopologicalSpace X] {A B : Set X}
    {U V : ℕ → Set X} (hUo : ∀ n, IsOpen (U n)) (hVo : ∀ n, IsOpen (V n))
    (hcov : ∀ x, ∃ n, x ∈ U n ∨ x ∈ V n) (hAU : A ⊆ ⋃ n, U n) (hBV : B ⊆ ⋃ n, V n)
    (hUB : ∀ n, closure (U n) ∩ B = ∅) (hVA : ∀ n, closure (V n) ∩ A = ∅) :
    ∃ W : Set X, IsOpen W ∧ A ⊆ W ∧ closure W ⊆ Bᶜ ∧
      frontier W ⊆ ⋃ n, (frontier (U n) ∪ frontier (V n)) := by
  classical
  obtain ⟨G, hG⟩ : ∃ G : ℕ → Set X, ∀ i, G i = U i \ ⋃ j ∈ Finset.range i, closure (V j) :=
    ⟨_, fun i => rfl⟩
  obtain ⟨H, hH⟩ : ∃ H : ℕ → Set X,
      ∀ i, H i = V i \ ⋃ j ∈ Finset.range (i + 1), closure (U j) := ⟨_, fun i => rfl⟩
  have hGo : ∀ i, IsOpen (G i) := fun i => by
    rw [hG]
    exact (hUo i).sdiff (isClosed_biUnion_finset fun j _ => isClosed_closure)
  have hHo : ∀ i, IsOpen (H i) := fun i => by
    rw [hH]
    exact (hVo i).sdiff (isClosed_biUnion_finset fun j _ => isClosed_closure)
  have hGmem : ∀ i x, x ∈ G i ↔ x ∈ U i ∧ ∀ j < i, x ∉ closure (V j) := by
    intro i x
    simp only [hG, mem_sdiff, mem_iUnion, Finset.mem_range, exists_prop, not_exists, not_and]
  have hHmem : ∀ i x, x ∈ H i ↔ x ∈ V i ∧ ∀ j < i + 1, x ∉ closure (U j) := by
    intro i x
    simp only [hH, mem_sdiff, mem_iUnion, Finset.mem_range, exists_prop, not_exists, not_and]
  -- the two open sets are disjoint
  have hWV : Disjoint (⋃ i, G i) (⋃ i, H i) := by
    rw [Set.disjoint_left]
    intro x hxW hxV
    obtain ⟨i, hi⟩ := mem_iUnion.1 hxW
    obtain ⟨k, hk⟩ := mem_iUnion.1 hxV
    rw [hGmem] at hi
    rw [hHmem] at hk
    rcases lt_or_ge k i with h | h
    · exact hi.2 k h (subset_closure hk.1)
    · exact hk.2 i (by omega) (subset_closure hi.1)
  have hAG : A ⊆ ⋃ i, G i := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hAU hx)
    refine mem_iUnion.2 ⟨i, (hGmem i x).2 ⟨hi, fun j _ hxc => ?_⟩⟩
    exact (Set.eq_empty_iff_forall_notMem.1 (hVA j)) x ⟨hxc, hx⟩
  have hBH : B ⊆ ⋃ i, H i := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hBV hx)
    refine mem_iUnion.2 ⟨i, (hHmem i x).2 ⟨hi, fun j _ hxc => ?_⟩⟩
    exact (Set.eq_empty_iff_forall_notMem.1 (hUB j)) x ⟨hxc, hx⟩
  refine ⟨⋃ i, G i, isOpen_iUnion hGo, hAG, ?_, ?_⟩
  · intro x hx hxB
    exact Set.disjoint_left.1 (hWV.closure_left (isOpen_iUnion hHo)) hx (hBH hxB)
  · intro x hx
    rw [(isOpen_iUnion hGo).frontier_eq] at hx
    obtain ⟨hxcl, hxW⟩ := hx
    have hxV : x ∉ ⋃ i, H i := fun hxV =>
      Set.disjoint_left.1 (hWV.closure_left (isOpen_iUnion hHo)) hxcl hxV
    have hex := hcov x
    have hspec := Nat.find_spec hex
    have hmin : ∀ m < Nat.find hex, x ∉ U m ∧ x ∉ V m := fun m hm =>
      not_or.1 (Nat.find_min hex hm)
    set n := Nat.find hex with hn
    by_cases hUn : x ∈ U n
    · have hnotG : x ∉ G n := fun h => hxW (mem_iUnion.2 ⟨n, h⟩)
      rw [hGmem] at hnotG
      have hex' : ∃ j < n, x ∈ closure (V j) := by
        by_contra hc
        simp only [not_exists, not_and] at hc
        exact hnotG ⟨hUn, hc⟩
      obtain ⟨j, hj, hxc⟩ := hex'
      have hxVj : x ∉ V j := (hmin j hj).2
      refine mem_iUnion.2 ⟨j, Set.mem_union_right _ ?_⟩
      rw [(hVo j).frontier_eq]
      exact ⟨hxc, hxVj⟩
    · have hVn : x ∈ V n := hspec.resolve_left hUn
      have hnotH : x ∉ H n := fun h => hxV (mem_iUnion.2 ⟨n, h⟩)
      rw [hHmem] at hnotH
      have hex' : ∃ j < n + 1, x ∈ closure (U j) := by
        by_contra hc
        simp only [not_exists, not_and] at hc
        exact hnotH ⟨hVn, hc⟩
      obtain ⟨j, hj, hxc⟩ := hex'
      have hxUj : x ∉ U j := by
        rcases lt_or_ge j n with h | h
        · exact (hmin j h).1
        · have hjn : j = n := by omega
          rw [hjn]
          exact hUn
      refine mem_iUnion.2 ⟨j, Set.mem_union_left _ ?_⟩
      rw [(hUo j).frontier_eq]
      exact ⟨hxc, hxUj⟩

/-- In a regular space, a neighbourhood of a point contains the closure of a member of a base
containing the point. -/
private theorem exists_base_closure_subset_7_2_5 {X : Type u} [TopologicalSpace X] [RegularSpace X]
    {𝓑 : Set (Set X)} (h𝓑 : IsBase 𝓑) {x : X} {O : Set X} (hO : O ∈ 𝓝 x) :
    ∃ W ∈ 𝓑, x ∈ W ∧ closure W ⊆ O := by
  obtain ⟨t, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset hO
  have hxint : x ∈ interior t := mem_interior_iff_mem_nhds.2 ht
  obtain ⟨W, hWb, hxW, hWt⟩ :=
    (isBase_iff_isTopologicalBasis.1 h𝓑).exists_subset_of_mem_open hxint isOpen_interior
  exact ⟨W, hWb, hxW, (closure_minimal (hWt.trans interior_subset) htc).trans hts⟩

/-- Engelking 7.2.5. In a Lindelöf space with a base `𝓑`, any two disjoint closed sets `A` and `B` can be
separated by an open set `W` whose closure avoids `B`, in such a way that the frontier of `W` is covered by
the frontiers of countably many members of `𝓑`. -/
theorem exists_isOpen_sandwich_frontier_subset_iUnion_frontier_base
    {X : Type u} [TopologicalSpace X] [Nonempty X] (hX : IsLindelofSpace X) {𝓑 : Set (Set X)} (h𝓑 : IsBase 𝓑)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ W : Set X, IsOpen W ∧ ∃ Wi : ℕ → Set X, (∀ i, Wi i ∈ 𝓑) ∧
      A ⊆ W ∧ W ⊆ closure W ∧ closure W ⊆ Bᶜ ∧ frontier W ⊆ ⋃ i, frontier (Wi i) := by
  classical
  obtain ⟨hT3, hL⟩ := isLindelofSpace_iff_mathlib.1 hX
  have : RegularSpace X := (isRegularSpace_iff.1 hX.1).2
  have : LindelofSpace X := hL
  have hloc : ∀ x : X, ∃ W ∈ 𝓑, x ∈ W ∧ (closure W ∩ A = ∅ ∨ closure W ∩ B = ∅) := by
    intro x
    by_cases hxA : x ∈ A
    · have hxB : x ∉ B := fun hxB => Set.disjoint_left.1 hAB hxA hxB
      obtain ⟨W, hWb, hxW, hWc⟩ :=
        exists_base_closure_subset_7_2_5 h𝓑 (hB.isOpen_compl.mem_nhds hxB)
      exact ⟨W, hWb, hxW, Or.inr (Set.eq_empty_iff_forall_notMem.2 fun y hy => hWc hy.1 hy.2)⟩
    · obtain ⟨W, hWb, hxW, hWc⟩ :=
        exists_base_closure_subset_7_2_5 h𝓑 (hA.isOpen_compl.mem_nhds hxA)
      exact ⟨W, hWb, hxW, Or.inl (Set.eq_empty_iff_forall_notMem.2 fun y hy => hWc hy.1 hy.2)⟩
  choose W hWb hxW hWsep using hloc
  have hWo : ∀ y, IsOpen (W y) := fun y => (isBase_iff_isTopologicalBasis.1 h𝓑).isOpen (hWb y)
  -- a countable subcover, indexed by ℕ
  obtain ⟨r, hr, hcov⟩ := isLindelof_univ.elim_countable_subcover W hWo
    (fun x _ => mem_iUnion.2 ⟨x, hxW x⟩)
  have hne : r.Nonempty := by
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨c, hc, -⟩ := Set.mem_iUnion₂.1 (hcov (mem_univ x))
    exact ⟨c, hc⟩
  obtain ⟨f, hf⟩ := hr.exists_eq_range hne
  have hcoverN : ∀ x, ∃ n, x ∈ W (f n) := by
    intro x
    obtain ⟨c, hc, hxc⟩ := Set.mem_iUnion₂.1 (hcov (mem_univ x))
    rw [hf] at hc
    obtain ⟨n, rfl⟩ := hc
    exact ⟨n, hxc⟩
  -- split the sequence into the members whose closures meet `A` (U) and the others (V)
  obtain ⟨U, hU⟩ : ∃ U : ℕ → Set X, ∀ n,
      U n = if (closure (W (f n)) ∩ A).Nonempty then W (f n) else ∅ := ⟨_, fun n => rfl⟩
  obtain ⟨V, hV⟩ : ∃ V : ℕ → Set X, ∀ n,
      V n = if (closure (W (f n)) ∩ A).Nonempty then ∅ else W (f n) := ⟨_, fun n => rfl⟩
  have hUo : ∀ n, IsOpen (U n) := fun n => by
    rw [hU]
    split_ifs
    · exact hWo (f n)
    · exact isOpen_empty
  have hVo : ∀ n, IsOpen (V n) := fun n => by
    rw [hV]
    split_ifs
    · exact isOpen_empty
    · exact hWo (f n)
  have hcovUV : ∀ x, ∃ n, x ∈ U n ∨ x ∈ V n := by
    intro x
    obtain ⟨n, hn⟩ := hcoverN x
    refine ⟨n, ?_⟩
    rw [hU, hV]
    by_cases h : (closure (W (f n)) ∩ A).Nonempty <;> simp [h, hn]
  have hAU : A ⊆ ⋃ n, U n := by
    intro x hx
    obtain ⟨n, hn⟩ := hcoverN x
    refine mem_iUnion.2 ⟨n, ?_⟩
    have hne' : (closure (W (f n)) ∩ A).Nonempty := ⟨x, subset_closure hn, hx⟩
    rw [hU]
    simp [hne', hn]
  have hBV : B ⊆ ⋃ n, V n := by
    intro x hx
    obtain ⟨n, hn⟩ := hcoverN x
    refine mem_iUnion.2 ⟨n, ?_⟩
    rw [hV]
    have hnA : ¬ (closure (W (f n)) ∩ A).Nonempty := by
      intro hne'
      rcases hWsep (f n) with h | h
      · exact hne'.ne_empty h
      · exact Set.eq_empty_iff_forall_notMem.1 h x ⟨subset_closure hn, hx⟩
    simp [hnA, hn]
  have hUB : ∀ n, closure (U n) ∩ B = ∅ := by
    intro n
    rw [hU]
    split_ifs with h
    · rcases hWsep (f n) with h' | h'
      · exact absurd h' h.ne_empty
      · exact h'
    · simp
  have hVA : ∀ n, closure (V n) ∩ A = ∅ := by
    intro n
    rw [hV]
    split_ifs with h
    · simp
    · exact Set.not_nonempty_iff_eq_empty.1 h
  have hfU : ∀ n, frontier (U n) ⊆ frontier (W (f n)) := by
    intro n
    rw [hU]
    split_ifs
    · exact subset_rfl
    · simp
  have hfV : ∀ n, frontier (V n) ⊆ frontier (W (f n)) := by
    intro n
    rw [hV]
    split_ifs
    · simp
    · exact subset_rfl
  obtain ⟨W', hW'o, hAW', hcl, hfr⟩ :=
    exists_sandwich_core_7_2_5 hUo hVo hcovUV hAU hBV hUB hVA
  refine ⟨W', hW'o, fun n => W (f n), fun n => hWb (f n), hAW', subset_closure, hcl, ?_⟩
  intro x hx
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hfr hx)
  refine mem_iUnion.2 ⟨n, ?_⟩
  rcases (Set.mem_union _ _ _).1 hn with h | h
  · exact hfU n h
  · exact hfV n h

end Engelking

end I7_2_5

section I7_2_13

open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u}

/-- A finite union of members of a family, when the class `C` contains `∅` and is closed under binary unions. -/
private theorem biUnion_mem_of {C : Set X → Prop} {m : ℕ} (V : Fin m → Set X) (h0 : C ∅)
    (hUn : ∀ A B : Set X, C A → C B → C (A ∪ B)) (hVC : ∀ i, C (V i)) (T : Finset (Fin m)) :
    C (⋃ s ∈ T, V s) := by
  refine Finset.induction_on T (by simpa using h0) ?_
  intro a T _ ih
  rw [Finset.set_biUnion_insert]
  exact hUn _ _ (hVC a) ih

/-- Shrinking the members of an indexed family can only lower its order. -/
private theorem orderLE_of_subset {S : Type*} {A B : S → Set X} {n : ℤ} (hsub : ∀ s, A s ⊆ B s)
    (hB : OrderLE B n) : OrderLE A n := by
  intro F hF
  have hsubset : (⋂ s ∈ F, A s) ⊆ ⋂ s ∈ F, B s :=
    fun x hx => Set.mem_iInter₂.2 fun s hs => hsub s (Set.mem_iInter₂.1 hx s hs)
  rw [hB F hF] at hsubset
  exact Set.subset_empty_iff.1 hsubset

/-- Core of 7.2.13. Let `C` be a class of sets containing `∅` and closed under finite unions and intersections,
and suppose the hypothesis of 7.2.13 holds for `C`. Then every finite `C`-cover has a `C`-shrinking of order `≤ n`.

Proof outline (the book's argument, made into a minimal-counterexample argument). Suppose a cover `V0` has no
`C`-shrinking of order `≤ n`. Among the `C`-shrinkings of `V0` with the same property, pick one, `V`, for which the
number of index sets with nonempty intersection is minimal. Then `V` is a swelling of each of its `C`-shrinkings.
Since `V` has order `> n`, some `n + 2` members meet. Merge the other members into one set to get an `(n + 2)`-cover
`U'`. A `C`-shrinking `W` of `U'` with empty total intersection yields a `C`-shrinking `V'` of `V` with the same
`n + 2` members having empty intersection, contradicting the swelling property. -/
private theorem shrink_core {C : Set X → Prop} (h0 : C ∅) (hI : ∀ A B : Set X, C A → C B → C (A ∩ B))
    (hUn : ∀ A B : Set X, C A → C B → C (A ∪ B)) (n : ℕ)
    (hn : ∀ U : Fin (n + 2) → Set X, IsCover U → (∀ i, C (U i)) →
      ∃ W : Fin (n + 2) → Set X, IsCover W ∧ IsShrinking U W ∧ (∀ i, C (W i)) ∧ ⋂ i, W i = ∅)
    {m : ℕ} (V0 : Fin m → Set X) (hV0 : IsCover V0) (hV0C : ∀ i, C (V0 i)) :
    ∃ W : Fin m → Set X, IsCover W ∧ IsShrinking V0 W ∧ (∀ i, C (W i)) ∧ OrderLE W (n : ℤ) := by
  classical
  by_contra hcon
  have key : ∀ k : ℕ, ∀ V : Fin m → Set X, IsCover V → (∀ i, C (V i)) →
      (¬ ∃ W : Fin m → Set X, IsCover W ∧ IsShrinking V W ∧ (∀ i, C (W i)) ∧ OrderLE W (n : ℤ)) →
      Set.ncard {F : Finset (Fin m) | (⋂ s ∈ F, V s).Nonempty} = k →
      ∃ V' : Fin m → Set X, IsCover V' ∧ (∀ i, C (V' i)) ∧
        (¬ ∃ W : Fin m → Set X, IsCover W ∧ IsShrinking V' W ∧ (∀ i, C (W i)) ∧ OrderLE W (n : ℤ)) ∧
        ∀ W : Fin m → Set X, IsCover W → IsShrinking V' W → (∀ i, C (W i)) →
          ∀ F : Finset (Fin m), (⋂ s ∈ F, V' s).Nonempty → (⋂ s ∈ F, W s).Nonempty := by
    intro k
    induction k using Nat.strong_induction_on with
    | _ k ih =>
      intro V hV hVC hbad hk
      by_cases hsw : ∀ W : Fin m → Set X, IsCover W → IsShrinking V W → (∀ i, C (W i)) →
          ∀ F : Finset (Fin m), (⋂ s ∈ F, V s).Nonempty → (⋂ s ∈ F, W s).Nonempty
      · exact ⟨V, hV, hVC, hbad, hsw⟩
      · push Not at hsw
        obtain ⟨W, hWc, hWs, hWC, F, hF, hWF⟩ := hsw
        have hbadW : ¬ ∃ W2 : Fin m → Set X, IsCover W2 ∧ IsShrinking W W2 ∧ (∀ i, C (W2 i)) ∧
            OrderLE W2 (n : ℤ) := by
          rintro ⟨W2, h2c, h2s, h2C, h2o⟩
          apply hbad
          exact ⟨W2, h2c, ⟨h2c, fun s => (h2s.2 s).trans (hWs.2 s)⟩, h2C, h2o⟩
        have hss : {G : Finset (Fin m) | (⋂ s ∈ G, W s).Nonempty} ⊂
            {G : Finset (Fin m) | (⋂ s ∈ G, V s).Nonempty} := by
          rw [Set.ssubset_def]
          refine ⟨?_, fun hsup => (Set.not_nonempty_iff_eq_empty.2 hWF) (hsup hF)⟩
          intro G hG
          exact Set.Nonempty.mono
            (fun x hx => Set.mem_iInter₂.2 fun s hs => hWs.2 s (Set.mem_iInter₂.1 hx s hs)) hG
        have hlt : Set.ncard {G : Finset (Fin m) | (⋂ s ∈ G, W s).Nonempty} < k := by
          rw [← hk]
          exact Set.ncard_lt_ncard hss
        exact ih _ hlt W hWc hWC hbadW rfl
  obtain ⟨V, hVc, hVC, hbad, hsw⟩ := key _ V0 hV0 hV0C hcon rfl
  -- `V` has order `> n`: some `n + 2` members meet.
  have hA : ∃ F : Finset (Fin m), n + 2 ≤ F.card ∧ (⋂ s ∈ F, V s).Nonempty := by
    by_contra hA
    apply hbad
    refine ⟨V, hVc, ⟨hVc, fun s => subset_refl _⟩, hVC, ?_⟩
    intro F hF
    apply Set.not_nonempty_iff_eq_empty.1
    intro hne
    exact hA ⟨F, by omega, hne⟩
  obtain ⟨F, hFc, hFne⟩ := hA
  obtain ⟨F', hF'sub, hF'card⟩ := Finset.exists_subset_card_eq hFc
  have hF'ne : (⋂ s ∈ F', V s).Nonempty := by
    refine Set.Nonempty.mono ?_ hFne
    intro x hx
    exact Set.mem_iInter₂.2 fun s hs => Set.mem_iInter₂.1 hx s (hF'sub hs)
  obtain ⟨g, hgi, hgmem⟩ : ∃ g : Fin (n + 2) → Fin m, Function.Injective g ∧ ∀ i, g i ∈ F' :=
    ⟨F'.orderEmbOfFin hF'card, (F'.orderEmbOfFin hF'card).injective,
      fun i => Finset.orderEmbOfFin_mem _ _ i⟩
  have : Nonempty (Fin (n + 2)) := ⟨0⟩
  obtain ⟨κ, hκ⟩ : ∃ κ : Fin m → Fin (n + 2), ∀ i, κ (g i) = i :=
    ⟨Function.invFun g, fun i => Function.leftInverse_invFun hgi i⟩
  -- The `(n + 2)`-cover: group the members of `V` according to `κ`.
  have hUC : ∀ i : Fin (n + 2), C (⋃ s ∈ Finset.univ.filter (fun s => κ s = i), V s) :=
    fun i => biUnion_mem_of V h0 hUn hVC _
  have hcov : IsCover (fun i : Fin (n + 2) => ⋃ s ∈ Finset.univ.filter (fun s => κ s = i), V s) := by
    refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hVc x
    exact ⟨κ s, Set.mem_iUnion₂.2 ⟨s, Finset.mem_filter.2 ⟨Finset.mem_univ _, rfl⟩, hs⟩⟩
  obtain ⟨W, hWc, hWs, hWC, hWeq⟩ := hn _ hcov hUC
  obtain ⟨V', hV'⟩ : ∃ V' : Fin m → Set X, ∀ s, V' s = W (κ s) ∩ V s :=
    ⟨fun s => W (κ s) ∩ V s, fun s => rfl⟩
  have hV'cov : IsCover V' := by
    refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hWc x
    have hxU : x ∈ ⋃ s ∈ Finset.univ.filter (fun s => κ s = i), V s := hWs.2 i hi
    obtain ⟨s, hs, hxs⟩ := Set.mem_iUnion₂.1 hxU
    have hκs : κ s = i := (Finset.mem_filter.1 hs).2
    refine ⟨s, ?_⟩
    rw [hV' s]
    exact ⟨by rw [hκs]; exact hi, hxs⟩
  have hV'C : ∀ s, C (V' s) := fun s => by
    rw [hV' s]
    exact hI _ _ (hWC _) (hVC s)
  have hV'shr : IsShrinking V V' :=
    ⟨hV'cov, fun s => by rw [hV' s]; exact Set.inter_subset_right⟩
  obtain ⟨x, hx⟩ := hsw V' hV'cov hV'shr hV'C F' hF'ne
  have hxW : ∀ i, x ∈ W i := fun i => by
    have h1 := Set.mem_iInter₂.1 hx (g i) (hgmem i)
    rw [hV' (g i), hκ i] at h1
    exact h1.1
  have hxW' : x ∈ ⋂ i, W i := Set.mem_iInter.2 hxW
  rw [hWeq] at hxW'
  simp at hxW'

/-- The whole space: functionally open sets form a class closed under the relevant operations. -/
private theorem fo_empty [TopologicalSpace X] : IsFunctionallyOpen (∅ : Set X) := by
  rw [isFunctionallyOpen_iff_exists_real]
  exact ⟨fun _ => 0, continuous_const, by ext x; simp⟩

private theorem fo_inter [TopologicalSpace X] {A B : Set X} (hA : IsFunctionallyOpen A) (hB : IsFunctionallyOpen B) :
    IsFunctionallyOpen (A ∩ B) := by
  obtain ⟨f, hf, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hA
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hB
  refine isFunctionallyOpen_iff_exists_real.2 ⟨fun x => f x * g x, hf.mul hg, ?_⟩
  ext x
  simp [mul_eq_zero]

private theorem fo_union [TopologicalSpace X] {A B : Set X} (hA : IsFunctionallyOpen A) (hB : IsFunctionallyOpen B) :
    IsFunctionallyOpen (A ∪ B) := by
  obtain ⟨f, hf, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hA
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hB
  refine isFunctionallyOpen_iff_exists_real.2 ⟨fun x => f x * f x + g x * g x, (hf.mul hf).add (hg.mul hg), ?_⟩
  have key : ∀ a b : ℝ, a * a + b * b = 0 ↔ a = 0 ∧ b = 0 := by
    intro a b
    constructor
    · intro h
      exact ⟨mul_self_eq_zero.1 (by linarith [mul_self_nonneg a, mul_self_nonneg b]),
        mul_self_eq_zero.1 (by linarith [mul_self_nonneg a, mul_self_nonneg b])⟩
    · rintro ⟨rfl, rfl⟩
      ring
  ext x
  simp only [Set.mem_union, Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff, key, not_and_or]

private theorem isOpen_of_fo [TopologicalSpace X] {A : Set X} (h : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 h
  exact isOpen_compl_singleton.preimage hg

/-- Urysohn-type step: a finite open cover of a normal space has a functionally open shrinking. -/
private theorem exists_fo_shrinking [TopologicalSpace X] [NormalSpace X] {k : ℕ} (W : Fin k → Set X) (hWc : IsCover W)
    (hWo : ∀ i, IsOpen (W i)) :
    ∃ W' : Fin k → Set X, IsCover W' ∧ (∀ i, IsFunctionallyOpen (W' i)) ∧ ∀ i, W' i ⊆ W i := by
  have hcov : (univ : Set X) ⊆ ⋃ i, W i := by
    intro x _
    obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hWc x
    exact mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨v, hv_sub, _, hv_cl⟩ :=
    exists_subset_iUnion_closure_subset isClosed_univ hWo (fun _ _ => Set.toFinite _) hcov
  have hU : ∀ i, ∃ f : C(X, ℝ), EqOn f 0 (W i)ᶜ ∧ EqOn f 1 (closure (v i)) ∧
      ∀ x, f x ∈ Set.Icc (0 : ℝ) 1 := by
    intro i
    refine exists_continuous_zero_one_of_isClosed (hWo i).isClosed_compl isClosed_closure ?_
    exact Set.disjoint_left.2 fun x hxc hxcl => hxc (hv_cl i hxcl)
  choose f hf0 hf1 _ using hU
  refine ⟨fun i => (f i : X → ℝ) ⁻¹' {0}ᶜ, ?_, ?_, ?_⟩
  · refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hv_sub (mem_univ x))
    refine ⟨i, ?_⟩
    have h1 : f i x = 1 := hf1 i (subset_closure hi)
    show f i x ≠ 0
    rw [h1]
    exact one_ne_zero
  · intro i
    exact isFunctionallyOpen_iff_exists_real.2 ⟨(f i : X → ℝ), (f i).continuous, rfl⟩
  · intro i x hx
    by_contra hxW
    have h0 : f i x = 0 := hf0 i hxW
    simp [h0] at hx

end Helpers

/-- Engelking 7.2.13 (Tychonoff case, with functionally open covers and shrinkings). Let `X` be a Tychonoff space and
`n` a natural number. If every functionally open cover of `X` indexed by `n + 2` elements has a functionally open
shrinking whose members have empty common intersection, then `dim X ≤ n`. -/
theorem dim_le_of_forall_functionallyOpen_shrinking_iInter_eq_empty {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (n : ℕ)
    (h : ∀ U : Fin (n + 2) → Set X, IsFunctionallyOpenCover U →
      ∃ W : Fin (n + 2) → Set X, IsFunctionallyOpenCover W ∧ IsShrinking U W ∧ ⋂ i, W i = ∅) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) := by
  have _unused := hX
  have hD : DimLE (n : ℤ) X := by
    intro k U hU
    obtain ⟨hUc, hUC⟩ := hU
    obtain ⟨W, hWc, hWs, hWC, hWo⟩ := shrink_core (C := IsFunctionallyOpen) fo_empty
      (fun A B hA hB => fo_inter hA hB) (fun A B hA hB => fo_union hA hB) n
      (fun U' hc hC => by
        obtain ⟨W', hW', hs, he⟩ := h U' (And.intro hc hC)
        obtain ⟨hW'c, hW'C⟩ := hW'
        exact ⟨W', hW'c, hs, hW'C, he⟩) U hUc hUC
    exact ⟨k, W, And.intro hWc hWC, fun t => ⟨t, hWs.2 t⟩, hWo⟩
  exact (dim_le_iff X n).2 hD

/-- Engelking 7.2.13 (normal case, with open covers and shrinkings). Let `X` be a normal space and `n` a natural
number. If every open cover of `X` indexed by `n + 2` elements has an open shrinking whose members have empty common
intersection, then `dim X ≤ n`. -/
theorem dim_le_of_forall_open_shrinking_iInter_eq_empty {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (n : ℕ)
    (h : ∀ U : Fin (n + 2) → Set X, IsOpenCover U →
      ∃ W : Fin (n + 2) → Set X, IsOpenCover W ∧ IsShrinking U W ∧ ⋂ i, W i = ∅) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) := by
  obtain ⟨-, hN⟩ := isNormalSpace_iff.1 hX
  have hD : DimLE (n : ℤ) X := by
    intro k U hU
    obtain ⟨hUc, hUC⟩ := hU
    have hUo : ∀ i, IsOpen (U i) := fun i => isOpen_of_fo (hUC i)
    obtain ⟨W, hWc, hWs, hWo, hWord⟩ := shrink_core (C := IsOpen) isOpen_empty
      (fun A B hA hB => hA.inter hB) (fun A B hA hB => hA.union hB) n
      (fun U' hc hC => by
        obtain ⟨W', hW', hs, he⟩ := h U' (And.intro hc hC)
        obtain ⟨hW'c, hW'C⟩ := hW'
        exact ⟨W', hW'c, hs, hW'C, he⟩) U hUc hUo
    obtain ⟨W', hW'c, hW'fo, hW'sub⟩ := exists_fo_shrinking W hWc hWo
    have hW'ord : OrderLE W' (n : ℤ) := orderLE_of_subset hW'sub hWord
    exact ⟨k, W', And.intro hW'c hW'fo, fun t => ⟨t, fun x hx => hWs.2 t (hW'sub t hx)⟩, hW'ord⟩
  exact (dim_le_iff X n).2 hD

end Engelking

end I7_2_13

section I7_2_2

open Set Topology
namespace Engelking

universe u

/-! ### Helpers -/

private theorem isOpen_of_isFunctionallyOpen' {Y : Type u} [TopologicalSpace Y] {A : Set Y}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 h
  exact isOpen_compl_singleton.preimage hg

/-- A space with no points has covering dimension at most `n`. -/
private theorem dimLE_of_isEmpty' {Y : Type u} [TopologicalSpace Y] [IsEmpty Y] (n : ℕ) :
    DimLE (n : ℤ) Y := by
  intro k U _
  refine ⟨0, fun j => j.elim0, ?_, fun t => t.elim0, ?_⟩
  · refine ⟨?_, fun j => j.elim0⟩
    unfold IsCover
    exact Set.eq_univ_of_forall fun y => isEmptyElim y
  · intro F hF
    have hF0 : F = ∅ := Finset.eq_empty_of_forall_notMem fun j _ => j.elim0
    subst hF0
    simp only [Finset.card_empty, Nat.cast_zero] at hF
    exfalso
    omega

/-! ### Shrinking a closed subspace (from the dimension of the subspace) -/

private theorem exists_open_shrink_of_dim {X : Type u} [TopologicalSpace X] {S : Type u}
    (hX : IsNormalSpace X) {G : Set X} (hG : IsClosed G) (n : ℕ) (hdim : DimLE (n : ℤ) ↥G)
    (A : S → Set X) (hA : ∀ s, IsOpen (A s)) (hcov : G ⊆ ⋃ s, A s)
    (hfin : {s | (A s ∩ G).Nonempty}.Finite) :
    ∃ B : S → Set X, (∀ s, IsOpen (B s)) ∧ G ⊆ ⋃ s, B s ∧ (∀ s, B s ⊆ A s) ∧
      OrderLE (fun s => B s ∩ G) (n : ℤ) := by
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  obtain ⟨v, hvG, -, hvA⟩ := exists_subset_iUnion_closure_subset hG hA
    (fun x hx => hfin.subset fun s hs => ⟨x, hs, hx⟩) hcov
  have hurys : ∀ s, ∃ f : C(X, ℝ), EqOn f 0 (A s)ᶜ ∧ EqOn f 1 (closure (v s)) ∧
      ∀ x, f x ∈ Set.Icc (0 : ℝ) 1 := fun s =>
    exists_continuous_zero_one_of_isClosed (hA s).isClosed_compl isClosed_closure
      (Set.disjoint_left.2 fun x hx hx' => hx (hvA s hx'))
  choose f hf0 hf1 _ using hurys
  obtain ⟨W, hW⟩ : ∃ W : S → Set X, ∀ s, W s = (f s) ⁻¹' {0}ᶜ := ⟨_, fun s => rfl⟩
  have hWo : ∀ s, IsOpen (W s) := fun s => by
    rw [hW s]; exact isOpen_compl_singleton.preimage (f s).continuous
  have hWA : ∀ s, W s ⊆ A s := by
    intro s x hx
    by_contra hxA
    rw [hW s, Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff] at hx
    exact hx (hf0 s hxA)
  have hWcov : G ⊆ ⋃ s, W s := by
    intro x hx
    obtain ⟨s, hs⟩ := Set.mem_iUnion.1 (hvG hx)
    refine Set.mem_iUnion.2 ⟨s, ?_⟩
    rw [hW s, Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff,
      hf1 s (subset_closure hs)]
    norm_num
  have hPfin : {s | (W s ∩ G).Nonempty}.Finite := by
    refine hfin.subset fun s hs => ?_
    obtain ⟨x, hx1, hx2⟩ := hs
    exact ⟨x, hWA s hx1, hx2⟩
  have := hPfin.to_subtype
  obtain ⟨k, ⟨e⟩⟩ := Finite.exists_equiv_fin {s : S // s ∈ {s : S | (W s ∩ G).Nonempty}}
  obtain ⟨U', hU'⟩ : ∃ U' : Fin k → Set ↥G, ∀ j, U' j = Subtype.val ⁻¹' W (e.symm j).1 :=
    ⟨_, fun j => rfl⟩
  have hU'fo : ∀ j, IsFunctionallyOpen (U' j) := by
    intro j
    rw [isFunctionallyOpen_iff_exists_real]
    refine ⟨fun y => f (e.symm j).1 y.1, (f (e.symm j).1).continuous.comp continuous_subtypeVal, ?_⟩
    ext y
    simp [hU', hW]
  have hU'cov : IsCover U' := by
    show ⋃ j, U' j = univ
    refine Set.eq_univ_of_forall fun y => Set.mem_iUnion.2 ?_
    obtain ⟨s, hs⟩ := Set.mem_iUnion.1 (hWcov y.2)
    have hsP : s ∈ {s : S | (W s ∩ G).Nonempty} := ⟨y.1, hs, y.2⟩
    refine ⟨e ⟨s, hsP⟩, ?_⟩
    rw [hU', Equiv.symm_apply_apply]
    exact hs
  have hUfo : IsFunctionallyOpenCover U' := by
    unfold IsFunctionallyOpenCover
    exact ⟨hU'cov, hU'fo⟩
  obtain ⟨m, V, hVfo, hVref, hVord⟩ := hdim k U' hUfo
  obtain ⟨hVcov, hVfo2⟩ := hVfo
  have hVcov' : ⋃ j, V j = univ := hVcov
  have hVopen : ∀ j, IsOpen (V j) := fun j => isOpen_of_isFunctionallyOpen' (hVfo2 j)
  obtain ⟨O, hOo, hOeq⟩ : ∃ O : Fin m → Set X, (∀ j, IsOpen (O j)) ∧
      ∀ j, Subtype.val ⁻¹' O j = V j := by
    have : ∀ j, ∃ O : Set X, IsOpen O ∧ Subtype.val ⁻¹' O = V j := fun j =>
      isOpen_induced_iff.1 (hVopen j)
    choose O hO hOeq using this
    exact ⟨O, hO, hOeq⟩
  have hVref' : ∀ j, ∃ s, V j ⊆ U' s := hVref
  choose σ hσ using hVref'
  have hVτ : ∀ j, ∃ s : S, V j ⊆ Subtype.val ⁻¹' W s := fun j =>
    ⟨(e.symm (σ j)).1, by have := hσ j; rwa [hU'] at this⟩
  choose τ hVτ using hVτ
  refine ⟨fun s => (⋃ j, ⋃ (_ : τ j = s), O j) ∩ W s, ?_, ?_, ?_, ?_⟩
  · exact fun s => (isOpen_iUnion fun j => isOpen_iUnion fun _ => hOo j).inter (hWo s)
  · intro x hx
    have hxV : (⟨x, hx⟩ : ↥G) ∈ ⋃ j, V j := by rw [hVcov']; exact Set.mem_univ _
    obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hxV
    have hxO : x ∈ O j := by rw [← hOeq j] at hj; exact hj
    have hxW : x ∈ W (τ j) := hVτ j hj
    exact Set.mem_iUnion.2 ⟨τ j, Set.mem_inter
      (Set.mem_iUnion.2 ⟨j, Set.mem_iUnion.2 ⟨rfl, hxO⟩⟩) hxW⟩
  · exact fun s x hx => hWA s hx.2
  · unfold OrderLE
    intro J hJ
    apply Set.eq_empty_iff_forall_notMem.2
    intro x hx
    have hne : J.Nonempty := Finset.card_pos.1 (by omega)
    obtain ⟨s0, hs0⟩ := hne
    have hxG : x ∈ G := (Set.mem_iInter₂.1 hx s0 hs0).2
    have hex : ∀ s ∈ J, ∃ j, τ j = s ∧ x ∈ O j := by
      intro s hs
      have h1 := (Set.mem_iInter₂.1 hx s hs).1.1
      obtain ⟨j, hj⟩ := Set.mem_iUnion.1 h1
      obtain ⟨hτj, hxO⟩ := Set.mem_iUnion.1 hj
      exact ⟨j, hτj, hxO⟩
    choose g hgτ hgO using hex
    have hinj : Set.InjOn (fun p : {s // s ∈ J} => g p.1 p.2) (J.attach : Set {s // s ∈ J}) := by
      intro p _ q _ hpq
      apply Subtype.ext
      dsimp only at hpq
      have h2 := congrArg τ hpq
      rwa [hgτ, hgτ] at h2
    have hcard : (J.attach.image (fun p : {s // s ∈ J} => g p.1 p.2)).card = J.card := by
      rw [Finset.card_image_of_injOn hinj, Finset.card_attach]
    have hJf : (n : ℤ) + 2 ≤ ((J.attach.image (fun p : {s // s ∈ J} => g p.1 p.2)).card : ℤ) := by
      rw [hcard]; exact hJ
    have hmem : (⟨x, hxG⟩ : ↥G) ∈ ⋂ j ∈ J.attach.image (fun p : {s // s ∈ J} => g p.1 p.2), V j := by
      refine Set.mem_iInter₂.2 fun j hj => ?_
      obtain ⟨p, _, rfl⟩ := Finset.mem_image.1 hj
      rw [← hOeq (g p.1 p.2)]
      exact hgO p.1 p.2
    have hemp := hVord _ hJf
    rw [hemp] at hmem
    exact Set.notMem_empty _ hmem

/-! ### The transfinite construction -/

section Core

variable {X : Type u} [TopologicalSpace X] {S : Type u} {I : Type u}

/-- The inductive hypothesis-style predicate: `new` is a valid stage `α` relative to earlier stages `Seq β`
(`β < α`): an open cover inside `U`, shrinking every earlier stage, satisfying the boundary condition, and
with the required order bound on `new ∩ G α`. -/
private structure IsGood [LinearOrder I] (U : S → Set X) (G : I → Set X) (n : ℕ) (α : I)
    (Seq : I → S → Set X) (new : S → Set X) : Prop where
  isOpen : ∀ s, IsOpen (new s)
  cover : ⋃ s, new s = univ
  sub_U : ∀ s, new s ⊆ U s
  sub_prev : ∀ β, β < α → ∀ s, new s ⊆ Seq β s
  diff : ∀ β, β < α → ∀ s, Seq β s \ new s ⊆ ⋃ γ ∈ Set.Icc β α, G γ
  order : OrderLE (fun s => new s ∩ G α) (n : ℤ)

/-- The hypotheses of the main construction. -/
private structure Setup [LinearOrder I] (U : S → Set X) (G : I → Set X) (n : ℕ) : Prop where
  hU : IsOpenCover U
  closed : ∀ i, IsClosed (G i)
  lf : LocallyFiniteFamily G
  meet : ∀ i, {s | (U s ∩ G i).Nonempty}.Finite
  shrink : ∀ i (A : S → Set X), (∀ s, IsOpen (A s)) → G i ⊆ ⋃ s, A s →
    {s | (A s ∩ G i).Nonempty}.Finite →
    ∃ B : S → Set X, (∀ s, IsOpen (B s)) ∧ G i ⊆ ⋃ s, B s ∧ (∀ s, B s ⊆ A s) ∧
      OrderLE (fun s => B s ∩ G i) (n : ℤ)

open scoped Classical in
/-- The family of earlier stages, extended by `∅` at and above `α`. -/
private noncomputable def extSeq [LinearOrder I] (α : I) (prev : ∀ β, β < α → S → Set X) (β : I) :
    S → Set X :=
  if h : β < α then prev β h else fun _ => ∅

open scoped Classical in
/-- `⋂_{β<α} Seq β s`, or `U s` when there is no `β < α`. -/
private noncomputable def ustarOf [LinearOrder I] (U : S → Set X) (α : I) (Seq : I → S → Set X) (s : S) : Set X :=
  if _h : ∃ β, β < α then ⋂ β, ⋂ (_ : β < α), Seq β s else U s

omit [TopologicalSpace X] in
private theorem ustarOf_subset_of_lt [LinearOrder I] (U : S → Set X) {α β : I} (hβ : β < α)
    (Seq : I → S → Set X) (s : S) : ustarOf U α Seq s ⊆ Seq β s := by
  unfold ustarOf
  rw [dite_eq_left ⟨β, hβ⟩]
  exact Set.iInter₂_subset β hβ

omit [TopologicalSpace X] in
private theorem ustarOf_subset_U [LinearOrder I] (U : S → Set X) (α : I) (Seq : I → S → Set X)
    (hS : ∀ β, β < α → ∀ s, Seq β s ⊆ U s) (s : S) : ustarOf U α Seq s ⊆ U s := by
  unfold ustarOf
  split_ifs with h
  · obtain ⟨β, hβ⟩ := h
    exact (Set.iInter₂_subset β hβ).trans (hS β hβ s)
  · exact subset_rfl

private theorem isGood_congr [LinearOrder I] {U : S → Set X} {G : I → Set X} {n : ℕ} (α : I)
    {Seq Seq' : I → S → Set X} (h : ∀ γ, γ < α → Seq γ = Seq' γ) (new : S → Set X) :
    IsGood U G n α Seq new ↔ IsGood U G n α Seq' new := by
  constructor
  · intro H
    exact { isOpen := H.isOpen, cover := H.cover, sub_U := H.sub_U,
            sub_prev := fun β hβ s => by rw [← h β hβ]; exact H.sub_prev β hβ s,
            diff := fun β hβ s => by rw [← h β hβ]; exact H.diff β hβ s,
            order := H.order }
  · intro H
    exact { isOpen := H.isOpen, cover := H.cover, sub_U := H.sub_U,
            sub_prev := fun β hβ s => by rw [h β hβ]; exact H.sub_prev β hβ s,
            diff := fun β hβ s => by rw [h β hβ]; exact H.diff β hβ s,
            order := H.order }

/-- Existence of the next stage, given that all earlier stages are valid. -/
private theorem exists_isGood [LinearOrder I] {U : S → Set X} {G : I → Set X} {n : ℕ}
    (su : Setup U G n) (α : I) (Seq : I → S → Set X)
    (hInv : ∀ β, β < α → IsGood U G n β Seq (Seq β)) :
    ∃ new, IsGood U G n α Seq new := by
  classical
  obtain ⟨hUcov, hUop⟩ := su.hU
  obtain ⟨W, hW⟩ : ∃ W : S → Set X, ∀ s, W s = ustarOf U α Seq s := ⟨_, fun _ => rfl⟩
  have hWU : ∀ s, W s ⊆ U s := fun s => by
    rw [hW s]
    exact ustarOf_subset_U U α Seq (fun β hβ s => (hInv β hβ).sub_U s) s
  have hWlt : ∀ β, β < α → ∀ s, W s ⊆ Seq β s := fun β hβ s => by
    rw [hW s]
    exact ustarOf_subset_of_lt U hβ Seq s
  have hWgood : (∀ s, IsOpen (W s)) ∧ ⋃ s, W s = univ := by
    by_cases hex : ∃ β, β < α
    · obtain ⟨β0, hβ0⟩ := hex
      by_cases hmax : ∃ γ1, γ1 < α ∧ ∀ β, β < α → β ≤ γ1
      · obtain ⟨γ1, hγ1, hmax⟩ := hmax
        have hWeq : W = Seq γ1 := by
          funext s
          rw [hW s]
          unfold ustarOf
          rw [dite_eq_left ⟨β0, hβ0⟩]
          apply Set.Subset.antisymm
          · exact Set.iInter₂_subset γ1 hγ1
          · refine Set.subset_iInter₂ fun β hβ => ?_
            rcases lt_or_eq_of_le (hmax β hβ) with h | h
            · exact (hInv γ1 hγ1).sub_prev β h s
            · subst h; exact subset_rfl
        rw [hWeq]
        exact ⟨fun s => (hInv γ1 hγ1).isOpen s, (hInv γ1 hγ1).cover⟩
      · push Not at hmax
        have hloc : ∀ x : X, ∃ N : Set X, IsOpen N ∧ x ∈ N ∧
            ∃ δ, δ < α ∧ ∀ s, N ∩ Seq δ s ⊆ W s := by
          intro x
          obtain ⟨N, ⟨hNo, hxN⟩, hfin⟩ := su.lf x
          have bound : ∀ M : Set I, M.Finite → (∀ γ ∈ M, γ < α) →
              ∃ δ, δ < α ∧ ∀ γ ∈ M, γ < δ := by
            intro M hM
            induction M, hM using Set.Finite.induction_on with
            | empty => intro _; exact ⟨β0, hβ0, fun γ hγ => absurd hγ (Set.notMem_empty γ)⟩
            | @insert a M haM hMfin ih =>
              intro hall
              obtain ⟨δ, hδ, hγδ⟩ := ih (fun γ hγ => hall γ (Set.mem_insert_of_mem _ hγ))
              have ha : a < α := hall a (Set.mem_insert _ _)
              by_cases hlt : a < δ
              · refine ⟨δ, hδ, fun γ hγ => ?_⟩
                rcases Set.mem_insert_iff.1 hγ with rfl | hγ'
                · exact hlt
                · exact hγδ γ hγ'
              · push Not at hlt
                obtain ⟨β, hβα, hab⟩ := hmax a ha
                refine ⟨β, hβα, fun γ hγ => ?_⟩
                rcases Set.mem_insert_iff.1 hγ with rfl | hγ'
                · exact hab
                · exact lt_of_lt_of_le (hγδ γ hγ') (le_trans hlt hab.le)
          have hMfin : {γ | γ < α ∧ (N ∩ G γ).Nonempty}.Finite :=
            hfin.subset fun γ hγ => hγ.2
          obtain ⟨δ, hδα, hδ⟩ := bound _ hMfin (fun γ hγ => hγ.1)
          refine ⟨N, hNo, hxN, δ, hδα, fun s => ?_⟩
          rintro y ⟨hyN, hyS⟩
          rw [hW s]
          unfold ustarOf
          rw [dite_eq_left ⟨β0, hβ0⟩]
          refine Set.mem_iInter₂.2 fun β hβ => ?_
          by_cases hβδ : β ≤ δ
          · rcases lt_or_eq_of_le hβδ with h | h
            · exact (hInv δ hδα).sub_prev β h s hyS
            · rw [h]; exact hyS
          · push Not at hβδ
            by_contra hyβ
            have hdiff := (hInv β hβ).diff δ hβδ s ⟨hyS, hyβ⟩
            obtain ⟨γ, hγI, hyγ⟩ := Set.mem_iUnion₂.1 hdiff
            have hγα : γ < α := lt_of_le_of_lt hγI.2 hβ
            have hγM : γ ∈ {γ | γ < α ∧ (N ∩ G γ).Nonempty} :=
              ⟨hγα, ⟨y, hyN, hyγ⟩⟩
            exact absurd hγI.1 (not_le.2 (hδ γ hγM))
        have hWopen : ∀ s, IsOpen (W s) := by
          intro s
          rw [isOpen_iff_forall_mem_open]
          intro x hx
          obtain ⟨N, hNo, hxN, δ, hδα, hδW⟩ := hloc x
          exact ⟨N ∩ Seq δ s, hδW s, hNo.inter ((hInv δ hδα).isOpen s),
            ⟨hxN, hWlt δ hδα s hx⟩⟩
        have hWcov' : ⋃ s, W s = univ := by
          refine Set.eq_univ_of_forall fun x => ?_
          obtain ⟨N, hNo, hxN, δ, hδα, hδW⟩ := hloc x
          have hx : x ∈ ⋃ s, Seq δ s := by
            rw [(hInv δ hδα).cover]; exact Set.mem_univ x
          obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hx
          exact Set.mem_iUnion.2 ⟨s, hδW s ⟨hxN, hs⟩⟩
        exact ⟨hWopen, hWcov'⟩
    · have hWeq : W = U := by
        funext s
        rw [hW s]
        unfold ustarOf
        rw [dite_eq_right hex]
      rw [hWeq]
      exact ⟨hUop, hUcov⟩
  obtain ⟨hWopen, hWcov⟩ := hWgood
  have hmeetW : {s | (W s ∩ G α).Nonempty}.Finite := by
    refine (su.meet α).subset fun s hs => ?_
    obtain ⟨x, hx1, hx2⟩ := hs
    exact ⟨x, hWU s hx1, hx2⟩
  obtain ⟨B, hBo, hBcov, hBW, hBord⟩ :=
    su.shrink α W hWopen (fun x _ => by rw [hWcov]; exact Set.mem_univ x) hmeetW
  have hdiffopen : ∀ s, IsOpen (W s \ G α) := fun s => by
    rw [Set.sdiff_eq]; exact (hWopen s).inter (su.closed α).isOpen_compl
  refine ⟨fun s => (W s \ G α) ∪ B s, ?_⟩
  refine ⟨fun s => (hdiffopen s).union (hBo s), ?_, ?_, ?_, ?_, ?_⟩
  · refine Set.eq_univ_of_forall fun x => ?_
    by_cases hx : x ∈ G α
    · obtain ⟨s, hs⟩ := Set.mem_iUnion.1 (hBcov hx)
      exact Set.mem_iUnion.2 ⟨s, Or.inr hs⟩
    · have hxW : x ∈ ⋃ s, W s := by rw [hWcov]; exact Set.mem_univ x
      obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hxW
      exact Set.mem_iUnion.2 ⟨s, Or.inl ⟨hs, hx⟩⟩
  · intro s x hx
    rcases hx with h | h
    · exact hWU s h.1
    · exact hWU s (hBW s h)
  · intro β hβ s x hx
    rcases hx with h | h
    · exact hWlt β hβ s h.1
    · exact hWlt β hβ s (hBW s h)
  · intro β hβ s y hy
    obtain ⟨hyS, hynew⟩ := hy
    by_cases hyG : y ∈ G α
    · exact Set.mem_iUnion₂.2 ⟨α, ⟨hβ.le, le_rfl⟩, hyG⟩
    · have hyW : y ∉ W s := fun h => hynew (Or.inl ⟨h, hyG⟩)
      have hyW' : y ∉ ustarOf U α Seq s := by rw [← hW s]; exact hyW
      unfold ustarOf at hyW'
      rw [dite_eq_left ⟨β, hβ⟩] at hyW'
      have hex2 : ∃ β', ∃ (_ : β' < α), y ∉ Seq β' s := by
        by_contra hcon
        push Not at hcon
        exact hyW' (Set.mem_iInter₂.2 fun β' hβ' => hcon β' hβ')
      obtain ⟨β', hβ'α, hyβ'⟩ := hex2
      rcases lt_trichotomy β β' with hlt | heq | hgt
      · obtain ⟨γ, hγ, hyγ⟩ :=
          Set.mem_iUnion₂.1 ((hInv β' hβ'α).diff β hlt s ⟨hyS, hyβ'⟩)
        exact Set.mem_iUnion₂.2 ⟨γ, ⟨hγ.1, le_trans hγ.2 hβ'α.le⟩, hyγ⟩
      · subst heq
        exact absurd hyS hyβ'
      · exact absurd ((hInv β hβ).sub_prev β' hgt s hyS) hyβ'
  · have heq : (fun s => ((W s \ G α) ∪ B s) ∩ G α) = fun s => B s ∩ G α := by
      funext s
      ext x
      constructor
      · rintro ⟨(h | h), hg⟩
        · exact absurd hg h.2
        · exact ⟨h, hg⟩
      · rintro ⟨h, hg⟩
        exact ⟨Or.inr h, hg⟩
    show OrderLE (fun s => ((W s \ G α) ∪ B s) ∩ G α) (n : ℤ)
    rw [heq]
    exact hBord

end Core

section Recursion

variable {X : Type u} [TopologicalSpace X] {S : Type u} {I : Type u}

open scoped Classical in
/-- One step of the transfinite construction: the next stage, if the earlier stages are valid. -/
private noncomputable def stepFam [LinearOrder I] {U : S → Set X} {G : I → Set X} {n : ℕ}
    (su : Setup U G n) (α : I) (prev : ∀ β, β < α → S → Set X) : S → Set X :=
  if hI : ∀ β, β < α → IsGood U G n β (extSeq α prev) (extSeq α prev β) then
    Classical.choose (exists_isGood su α (extSeq α prev) hI)
  else fun _ => ∅

/-- The whole transfinite sequence `α ↦ U_α`, defined by well-founded recursion. -/
private noncomputable def fam [LinearOrder I] {U : S → Set X} {G : I → Set X} {n : ℕ}
    (hwf : WellFounded (· < · : I → I → Prop)) (su : Setup U G n) : I → S → Set X :=
  WellFounded.fix (C := fun _ => S → Set X) hwf (fun α prev => stepFam su α prev)

private theorem fam_eq [LinearOrder I] {U : S → Set X} {G : I → Set X} {n : ℕ}
    (hwf : WellFounded (· < · : I → I → Prop)) (su : Setup U G n) (α : I) :
    fam hwf su α = stepFam su α (fun β _ => fam hwf su β) :=
  WellFounded.fix_eq _ _ _

private theorem fam_isGood [LinearOrder I] {U : S → Set X} {G : I → Set X} {n : ℕ}
    (hwf : WellFounded (· < · : I → I → Prop)) (su : Setup U G n) (α : I) :
    IsGood U G n α (fam hwf su) (fam hwf su α) := by
  refine hwf.induction (C := fun α => IsGood U G n α (fam hwf su) (fam hwf su α)) α ?_
  intro α ih
  have hI : ∀ β (hβ : β < α), IsGood U G n β (extSeq α (fun β _ => fam hwf su β))
      (extSeq α (fun β _ => fam hwf su β) β) := by
    intro β hβ
    have hext : extSeq α (fun β _ => fam hwf su β) β = fam hwf su β := by
      unfold extSeq
      rw [dite_eq_left hβ]
    rw [hext]
    exact (isGood_congr β (fun γ hγ => by
      unfold extSeq
      rw [dite_eq_left (hγ.trans hβ)]) _).mpr (ih β hβ)
  rw [fam_eq hwf su α]
  unfold stepFam
  rw [dite_eq_left hI]
  have hc := Classical.choose_spec (exists_isGood su α (extSeq α (fun β _ => fam hwf su β)) hI)
  exact (isGood_congr α (fun γ hγ => by
    unfold extSeq
    rw [dite_eq_left hγ]) _).mp hc

/-- The final shrinking: the stage at the top index, which is empty in `G`. -/
private theorem exists_shrink_of_setup [LinearOrder I] [OrderTop I] {U : S → Set X}
    {G : I → Set X} {n : ℕ} (hwf : WellFounded (· < · : I → I → Prop)) (su : Setup U G n)
    (hGtop : G ⊤ = ∅) (hGcov : ⋃ i, G i = univ) :
    ∃ V : S → Set X, IsOpenShrinking U V ∧ OrderLE V (n : ℤ) := by
  have hfin := fam_isGood hwf su ⊤
  refine ⟨fam hwf su ⊤, ?_, ?_⟩
  · unfold IsOpenShrinking IsShrinking
    exact ⟨⟨hfin.cover, fun s => hfin.sub_U s⟩, fun s => hfin.isOpen s⟩
  · unfold OrderLE
    intro J hJ
    apply Set.eq_empty_iff_forall_notMem.2
    intro x hx
    obtain ⟨γ, hxγ⟩ := Set.mem_iUnion.1
      (show x ∈ ⋃ i, G i by rw [hGcov]; exact Set.mem_univ x)
    have hγtop : γ ≠ ⊤ := by
      rintro rfl
      simp [hGtop] at hxγ
    have hγlt : γ < ⊤ := lt_top_iff_ne_top.2 hγtop
    have hemp : ⋂ s ∈ J, (fam hwf su γ s ∩ G γ) = ∅ := (fam_isGood hwf su γ).order J hJ
    have hmem : x ∈ ⋂ s ∈ J, (fam hwf su γ s ∩ G γ) := by
      refine Set.mem_iInter₂.2 fun s hs => ⟨?_, hxγ⟩
      exact hfin.sub_prev γ hγlt s (Set.mem_iInter₂.1 hx s hs)
    rw [hemp] at hmem
    exact Set.notMem_empty x hmem

omit [TopologicalSpace X] in
/-- Well-foundedness of `WithTop T` from that of `T`. -/
private theorem withTop_wellFounded {T : Type u} [LinearOrder T]
    (hT : WellFounded (· < · : T → T → Prop)) :
    WellFounded (· < · : WithTop T → WithTop T → Prop) := by
  have hcoe : ∀ t : T, Acc (· < · : WithTop T → WithTop T → Prop) (t : WithTop T) := fun t =>
    hT.induction (C := fun t => Acc (· < · : WithTop T → WithTop T → Prop) (t : WithTop T)) t
      fun t ih => Acc.intro _ fun y hy => by
        induction y using WithTop.recTopCoe with
        | top => exact absurd hy (not_top_lt)
        | coe s => exact ih s (WithTop.coe_lt_coe.1 hy)
  refine ⟨fun a => ?_⟩
  induction a using WithTop.recTopCoe with
  | top =>
    refine Acc.intro _ fun y hy => ?_
    induction y using WithTop.recTopCoe with
    | top => exact absurd hy (lt_irrefl _)
    | coe t => exact hcoe t
  | coe t => exact hcoe t

end Recursion

/-- Engelking 7.2.2. Let `U` be an open cover of a normal space `X`, and let `F` be a locally finite closed cover of `X`
each of whose members has covering dimension at most `n` and meets only finitely many of the sets `U s`. Then `U` has an
open shrinking of order at most `n`. -/
theorem exists_isOpenShrinking_orderLE_of_locallyFinite_closed_cover {X : Type u} [TopologicalSpace X]
    {S T : Type u} (hX : IsNormalSpace X) (U : S → Set X) (hU : IsOpenCover U)
    (F : T → Set X) (hF : IsClosedCover F) (hFlf : LocallyFiniteFamily F) (n : ℕ)
    (hdim : ∀ t, dim ↥(F t) ≤ ((n : ℤ) : WithTop ℤ))
    (hmeet : ∀ t, {s : S | (F t ∩ U s).Nonempty}.Finite) :
    ∃ V : S → Set X, IsOpenShrinking U V ∧ OrderLE V (n : ℤ) := by
  obtain ⟨hFcov, hFcl⟩ := hF
  let _ : LinearOrder T := IsWellOrder.linearOrder WellOrderingRel
  have hT : WellFounded (· < · : T → T → Prop) := WellOrderingRel.isWellOrder.wf
  have hW : WellFounded (· < · : WithTop T → WithTop T → Prop) := withTop_wellFounded hT
  let G : WithTop T → Set X := fun i => WithTop.recTopCoe (motive := fun _ => Set X) ∅ F i
  have hGtop : G ⊤ = ∅ := rfl
  have hGcoe : ∀ t : T, G (t : WithTop T) = F t := fun t => rfl
  have hdimDL : ∀ t, DimLE (n : ℤ) ↥(F t) := fun t => (dim_le_iff _ n).1 (hdim t)
  have hsu : Setup U G n := by
    refine ⟨hU, ?_, ?_, ?_, ?_⟩
    · intro i
      induction i using WithTop.recTopCoe with
      | top => rw [hGtop]; exact isClosed_empty
      | coe t => rw [hGcoe]; exact hFcl t
    · intro x
      obtain ⟨V, hV, hfinV⟩ := hFlf x
      refine ⟨V, hV, ?_⟩
      refine Set.Finite.subset (hfinV.image (fun t : T => (t : WithTop T))) fun i hi => ?_
      induction i using WithTop.recTopCoe with
      | top =>
        obtain ⟨y, _, hy⟩ := hi
        rw [hGtop] at hy
        exact absurd hy (Set.notMem_empty y)
      | coe t => exact ⟨t, hi, rfl⟩
    · intro i
      induction i using WithTop.recTopCoe with
      | top =>
        refine Set.Finite.subset Set.finite_empty fun s hs => ?_
        obtain ⟨y, _, hy⟩ := hs
        rw [hGtop] at hy
        exact absurd hy (Set.notMem_empty y)
      | coe t =>
        exact (hmeet t).subset fun s hs => by
          obtain ⟨y, h1, h2⟩ := hs
          exact ⟨y, h2, h1⟩
    · intro i A hA hcov hfin
      induction i using WithTop.recTopCoe with
      | top =>
        refine ⟨fun _ => ∅, fun _ => isOpen_empty, fun x hx => ?_, fun _ => Set.empty_subset _,
          ?_⟩
        · rw [hGtop] at hx
          exact absurd hx (Set.notMem_empty x)
        · unfold OrderLE
          intro J hJ
          have hne : J.Nonempty := Finset.card_pos.1 (by omega)
          obtain ⟨s0, hs0⟩ := hne
          apply Set.eq_empty_iff_forall_notMem.2
          intro x hx
          exact Set.notMem_empty x (Set.mem_iInter₂.1 hx s0 hs0).1
      | coe t => exact exists_open_shrink_of_dim hX (hFcl t) n (hdimDL t) A hA hcov hfin
  have hGcov : ⋃ i, G i = univ := by
    have hFcov' : ⋃ t, F t = univ := hFcov
    refine Set.eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ t, F t := by rw [hFcov']; exact Set.mem_univ x
    obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hx
    exact Set.mem_iUnion.2 ⟨(t : WithTop T), by rw [hGcoe]; exact ht⟩
  exact exists_shrink_of_setup hW hsu hGtop hGcov

end Engelking

end I7_2_2

section I7_3_6

open Set Topology
namespace Engelking

universe u

/-- A point of an open set lies in a member of a base that is contained in that open set. -/
private lemma exists_base_between {X : Type u} [TopologicalSpace X] {B : Set (Set X)} (hB : IsBase B)
    {V : Set X} (hV : IsOpen V) {x : X} (hx : x ∈ V) : ∃ U ∈ B, x ∈ U ∧ U ⊆ V := by
  obtain ⟨𝓐, h𝓐B, hVeq⟩ := hB.2 V hV ⟨x, hx⟩
  have hxU : x ∈ ⋃₀ 𝓐 := by
    rw [← hVeq]
    exact hx
  obtain ⟨U, hU𝓐, hxU'⟩ := hxU
  refine ⟨U, h𝓐B hU𝓐, hxU', ?_⟩
  rw [hVeq]
  exact subset_sUnion_of_mem hU𝓐

/-- A union of a subfamily of a locally finite family of clopen sets is clopen. -/
private lemma isClopen_sUnion_of_locFin {X : Type u} [TopologicalSpace X] {𝓕 𝓖 : Set (Set X)}
    (hF : LocallyFiniteSet 𝓕) (hclopen : ∀ U ∈ 𝓕, IsClopen U) (hG : 𝓖 ⊆ 𝓕) :
    IsClopen (⋃₀ 𝓖) := by
  refine ⟨?_, isOpen_sUnion fun U hU => (hclopen U (hG hU)).2⟩
  have hF' : LocallyFinite (fun U : 𝓕 => (U : Set X)) := locallyFiniteFamily_iff.1 hF
  have hinj : Function.Injective (fun U : 𝓖 => (⟨U.1, hG U.2⟩ : 𝓕)) := by
    intro a b h
    apply Subtype.ext
    have h' := congrArg (fun p : 𝓕 => (p : Set X)) h
    exact h'
  have hG' : LocallyFinite ((fun U : 𝓕 => (U : Set X)) ∘ fun U : 𝓖 => (⟨U.1, hG U.2⟩ : 𝓕)) :=
    LocallyFinite.comp_injective hF' hinj
  have heq : ⋃₀ 𝓖 = ⋃ U : 𝓖, (U : Set X) := by
    ext x
    simp [mem_sUnion]
  rw [heq]
  exact hG'.isClosed_iUnion fun U => (hclopen U (hG U.2)).1

/-- The `k`-th piece of a sequence of sets: the part of `W k` not covered by earlier members. -/
private def piece_I7_3_6 {X : Type u} (W : ℕ → Set X) (k : ℕ) : Set X :=
  W k \ ⋃ j ∈ Finset.range k, W j

private lemma mem_piece_I7_3_6 {X : Type u} {W : ℕ → Set X} {k : ℕ} {x : X} :
    x ∈ piece_I7_3_6 W k ↔ x ∈ W k ∧ ∀ j < k, x ∉ W j := by
  unfold piece_I7_3_6
  simp [Finset.mem_range]

/-- Disjointification of a clopen cover, followed by a union of pieces: a clopen set between `A` and `V`. -/
private lemma exists_clopen_between_of_split {X : Type u} [TopologicalSpace X] (W : ℕ → Set X)
    (hW : ∀ k, IsClopen (W k)) (hcov : ∀ x : X, ∃ k, x ∈ W k) {A V : Set X}
    (hsplit : ∀ k, W k ⊆ V ∨ Disjoint (W k) A) :
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ U ⊆ V := by
  classical
  have hPclopen : ∀ k, IsClopen (piece_I7_3_6 W k) := fun k =>
    (hW k).diff (isClopen_biUnion_finset fun j _ => hW j)
  have hPdisj : ∀ j k, j ≠ k → Disjoint (piece_I7_3_6 W j) (piece_I7_3_6 W k) := by
    intro j k hjk
    rcases lt_or_gt_of_ne hjk with h | h
    · exact Set.disjoint_left.2 fun x hxj hxk => (mem_piece_I7_3_6.1 hxk).2 j h (mem_piece_I7_3_6.1 hxj).1
    · exact Set.disjoint_left.2 fun x hxj hxk => (mem_piece_I7_3_6.1 hxj).2 k h (mem_piece_I7_3_6.1 hxk).1
  have hPcov : ∀ x : X, ∃ k, x ∈ piece_I7_3_6 W k := by
    intro x
    have hex : ∃ k, x ∈ W k := hcov x
    exact ⟨Nat.find hex, mem_piece_I7_3_6.2 ⟨Nat.find_spec hex, fun j hj => Nat.find_min hex hj⟩⟩
  have hmemU : ∀ x, x ∈ (⋃ k, ⋃ (_ : piece_I7_3_6 W k ⊆ V), piece_I7_3_6 W k) ↔
      ∃ k, piece_I7_3_6 W k ⊆ V ∧ x ∈ piece_I7_3_6 W k := by
    intro x
    simp only [mem_iUnion, exists_prop]
  have hopen : IsOpen (⋃ k, ⋃ (_ : piece_I7_3_6 W k ⊆ V), piece_I7_3_6 W k) :=
    isOpen_iUnion fun k => isOpen_iUnion fun _ => (hPclopen k).isOpen
  have hclosed : IsClosed (⋃ k, ⋃ (_ : piece_I7_3_6 W k ⊆ V), piece_I7_3_6 W k) := by
    rw [← isOpen_compl_iff]
    refine isOpen_iff_forall_mem_open.2 fun x hx => ?_
    obtain ⟨j, hxj⟩ := hPcov x
    refine ⟨piece_I7_3_6 W j, ?_, (hPclopen j).isOpen, hxj⟩
    intro y hyj hyU
    rw [hmemU] at hyU
    obtain ⟨k, hkV, hyk⟩ := hyU
    have hjk : j = k := by
      by_contra hne
      exact Set.disjoint_left.1 (hPdisj j k hne) hyj hyk
    subst hjk
    exact hx ((hmemU x).2 ⟨j, hkV, hxj⟩)
  refine ⟨⋃ k, ⋃ (_ : piece_I7_3_6 W k ⊆ V), piece_I7_3_6 W k, ⟨hclosed, hopen⟩, ?_, ?_⟩
  · intro a ha
    obtain ⟨j, haj⟩ := hPcov a
    have hWj : W j ⊆ V := (hsplit j).resolve_right fun hd => Set.disjoint_left.1 hd (mem_piece_I7_3_6.1 haj).1 ha
    have hpW : piece_I7_3_6 W j ⊆ W j := fun y hy => (mem_piece_I7_3_6.1 hy).1
    exact (hmemU a).2 ⟨j, fun y hy => hWj (hpW hy), haj⟩
  · intro x hx
    obtain ⟨k, hkV, hxk⟩ := (hmemU x).1 hx
    exact hkV hxk

/-- Engelking 7.3.6. A metrizable space that has a σ-locally finite base consisting of open-and-closed
sets satisfies `Ind X ≤ 0`. -/
theorem Ind_le_zero_of_isMetrizable_isSigmaLocallyFinite_clopen_base {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) {B : Set (Set X)} (hB : IsBase B) (hσ : IsSigmaLocallyFiniteSet B)
    (hclopen : ∀ U ∈ B, IsClopen U) :
    Ind X ≤ ((0 : ℤ) : WithTop ℤ) := by
  have _ := hX
  obtain ⟨F, hF, hBF⟩ := hσ
  have hFB : ∀ n, ∀ U ∈ F n, U ∈ B := fun n U hU => by
    rw [hBF]
    exact mem_iUnion.2 ⟨n, hU⟩
  refine (Ind_le_iff X 0).2 ?_
  intro A V hA hV hAV
  have hEclopen : ∀ n, IsClopen (⋃₀ {U | U ∈ F n ∧ U ⊆ V}) := fun n =>
    isClopen_sUnion_of_locFin (hF n) (fun U hU => hclopen U (hFB n U hU)) (fun U hU => hU.1)
  have hDclopen : ∀ n, IsClopen (⋃₀ {U | U ∈ F n ∧ Disjoint U A}) := fun n =>
    isClopen_sUnion_of_locFin (hF n) (fun U hU => hclopen U (hFB n U hU)) (fun U hU => hU.1)
  obtain ⟨W, hWdef⟩ : ∃ W : ℕ → Set X, ∀ k, W k = if k % 2 = 0 then
      ⋃₀ {U | U ∈ F (k / 2) ∧ U ⊆ V} else ⋃₀ {U | U ∈ F (k / 2) ∧ Disjoint U A} :=
    ⟨_, fun _ => rfl⟩
  have hWclopen : ∀ k, IsClopen (W k) := by
    intro k
    rw [hWdef]
    split_ifs
    · exact hEclopen (k / 2)
    · exact hDclopen (k / 2)
  have hWsplit : ∀ k, W k ⊆ V ∨ Disjoint (W k) A := by
    intro k
    rw [hWdef]
    split_ifs
    · left
      exact sUnion_subset fun U hU => hU.2
    · right
      exact disjoint_sUnion_left.2 fun U hU => hU.2
  have hWcov : ∀ x : X, ∃ k, x ∈ W k := by
    intro x
    by_cases hx : x ∈ A
    · obtain ⟨U, hUB, hxU, hUV⟩ := exists_base_between hB hV (hAV hx)
      have hUB' : U ∈ ⋃ n, F n := by
        rw [← hBF]
        exact hUB
      obtain ⟨n, hUn⟩ := mem_iUnion.1 hUB'
      refine ⟨2 * n, ?_⟩
      have h1 : 2 * n % 2 = 0 := by omega
      have h2 : 2 * n / 2 = n := by omega
      rw [hWdef]
      simp only [h1, h2, ↓reduceIte]
      exact mem_sUnion.2 ⟨U, ⟨hUn, hUV⟩, hxU⟩
    · obtain ⟨U, hUB, hxU, hUA⟩ := exists_base_between hB hA.isOpen_compl hx
      have hUB' : U ∈ ⋃ n, F n := by
        rw [← hBF]
        exact hUB
      obtain ⟨n, hUn⟩ := mem_iUnion.1 hUB'
      refine ⟨2 * n + 1, ?_⟩
      have h1 : ¬ ((2 * n + 1) % 2 = 0) := by omega
      have h2 : (2 * n + 1) / 2 = n := by omega
      rw [hWdef]
      simp only [h1, h2, ↓reduceIte]
      exact mem_sUnion.2 ⟨U, ⟨hUn, Set.disjoint_left.2 fun y hyU hyA => hUA hyU hyA⟩, hxU⟩
  obtain ⟨U, hUclopen, hAU, hUV⟩ := exists_clopen_between_of_split W hWclopen hWcov hWsplit
  exact ⟨U, hUclopen.isOpen, hAU, hUV,
    Set.isEmpty_coe_sort.2 (isClopen_iff_frontier_eq_empty.1 hUclopen)⟩

end Engelking

end I7_3_6

section I7_3_App_thm2

open Set Topology
namespace Engelking

-- LOCAL DEF: `R` is an `m`-dimensional simplex, i.e. `R = a₀…a_m` for linearly independent points `a₀, …, a_m`
-- (the dimension-indexed form of `IsSimplex`, which is not in the glossary).
def IsSimplexOfDim {n : ℕ} (m : ℕ) (R : Set (Fin n → ℝ)) : Prop :=
  ∃ a : Fin (m + 1) → (Fin n → ℝ), IsLinIndepPoints a ∧ R = simplexSpan a

/-- Coefficients of an affinely independent family are determined by the point they combine to. -/
private lemma coeff_eq_of_lin {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {c d : Fin (m + 1) → ℝ} (hcd : ∑ j, c j • a j = ∑ j, d j • a j) (hs : ∑ j, c j = ∑ j, d j) :
    c = d := by
  funext j
  have h1 : ∑ i, (c i - d i) • a i = 0 := by
    simp only [sub_smul, Finset.sum_sub_distrib, hcd, sub_self]
  have h2 : ∑ i, (c i - d i) = 0 := by
    rw [Finset.sum_sub_distrib, hs, sub_self]
  have h3 : c j - d j = 0 := ha (fun i => c i - d i) h1 h2 j
  linarith

/-- A vertex of a simplex is a point of it. -/
private lemma simplex_vertex_mem {n k : ℕ} (a : Fin (k + 1) → (Fin n → ℝ)) (i : Fin (k + 1)) :
    a i ∈ simplexSpan a :=
  ⟨fun j => if j = i then 1 else 0, by simp, fun j => by dsimp only; split_ifs <;> norm_num, by simp⟩

/-- Two presentations of the same simplex have the same vertices. -/
private lemma vertex_mem {n m m' : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} {a' : Fin (m' + 1) → (Fin n → ℝ)}
    (ha' : IsLinIndepPoints a') (hS : simplexSpan a = simplexSpan a') (i : Fin (m' + 1)) :
    ∃ j, a' i = a j := by
  obtain ⟨t, ht1, ht0, ht⟩ : ∃ t : Fin (m + 1) → ℝ, (∑ j, t j = 1) ∧ (∀ j, 0 ≤ t j) ∧
      a' i = ∑ j, t j • a j := by
    have : a' i ∈ simplexSpan a := by rw [hS]; exact simplex_vertex_mem a' i
    exact this
  have hj : ∀ j, ∃ s : Fin (m' + 1) → ℝ, (∑ l, s l = 1) ∧ (∀ l, 0 ≤ s l) ∧
      a j = ∑ l, s l • a' l := by
    intro j
    have : a j ∈ simplexSpan a' := by rw [← hS]; exact simplex_vertex_mem a j
    exact this
  choose s hs1 hs0 hs using hj
  have h1 : ∑ l, (∑ j, t j * s j l) • a' l = ∑ j, t j • a j := by
    calc ∑ l, (∑ j, t j * s j l) • a' l = ∑ l, ∑ j, t j • (s j l • a' l) := by
          refine Finset.sum_congr rfl fun l _ => ?_
          rw [Finset.sum_smul]
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [mul_smul]
      _ = ∑ j, ∑ l, t j • (s j l • a' l) := Finset.sum_comm
      _ = ∑ j, t j • a j := by
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [hs j, Finset.smul_sum]
  have key : ∑ l, (∑ j, t j * s j l) • a' l = ∑ l, (if l = i then (1 : ℝ) else 0) • a' l := by
    rw [h1, ← ht]
    simp
  have hsumc : ∑ l, ∑ j, t j * s j l = 1 := by
    rw [Finset.sum_comm]
    have : ∀ j, ∑ l, t j * s j l = t j := fun j => by rw [← Finset.mul_sum, hs1 j, mul_one]
    simp only [this]
    exact ht1
  have hc := coeff_eq_of_lin ha' key (by rw [hsumc]; simp)
  have hci : ∑ j, t j * s j i = 1 := by
    have := congrFun hc i
    simpa using this
  have hsle : ∀ j, s j i ≤ 1 := fun j => by
    have : s j i ≤ ∑ l, s j l := Finset.single_le_sum (f := fun l => s j l) (fun l _ => hs0 j l) (Finset.mem_univ i)
    linarith [hs1 j]
  have hzero : ∑ j, t j * (1 - s j i) = 0 := by
    have : ∑ j, t j * (1 - s j i) = ∑ j, t j - ∑ j, t j * s j i := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun j _ => by ring
    rw [this, ht1, hci, sub_self]
  have hnonneg : ∀ j ∈ Finset.univ, 0 ≤ t j * (1 - s j i) := fun j _ =>
    mul_nonneg (ht0 j) (by linarith [hsle j])
  have hterm := (Finset.sum_eq_zero_iff_of_nonneg hnonneg).1 hzero
  obtain ⟨j0, _, hj0⟩ := Finset.exists_ne_zero_of_sum_ne_zero (show ∑ j, t j ≠ 0 by rw [ht1]; norm_num)
  have hsi : s j0 i = 1 := by
    have := hterm j0 (Finset.mem_univ j0)
    have h2 : 1 - s j0 i = 0 := (mul_eq_zero.1 this).resolve_left hj0
    linarith
  have hrest : ∑ l ∈ Finset.univ.erase i, s j0 l = 0 := by
    have := Finset.add_sum_erase Finset.univ (s j0) (Finset.mem_univ i)
    linarith [hs1 j0]
  have hz : ∀ l ∈ Finset.univ.erase i, s j0 l = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg (fun l _ => hs0 j0 l)).1 hrest
  have hfin : ∑ l, s j0 l • a' l = a' i := by
    rw [Finset.sum_eq_single i]
    · rw [hsi, one_smul]
    · intro l _ hl
      rw [hz l (Finset.mem_erase.2 ⟨hl, Finset.mem_univ l⟩), zero_smul]
    · intro h; exact absurd (Finset.mem_univ i) h
  exact ⟨j0, hfin.symm.trans (hs j0).symm⟩

/-- A face of a simplex is convex. -/
private lemma face_convex {n : ℕ} {S F : Set (Fin n → ℝ)} (hF : IsFaceOf F S) : Convex ℝ F := by
  obtain ⟨_, _, _, _, _, _, _, hT⟩ := hF
  rw [hT, simplexSpan_eq_convexHull]
  exact convex_convexHull ℝ _

/-- A face of a simplex is the simplex spanned by some of its vertices. -/
private lemma face_form {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} {F : Set (Fin n → ℝ)}
    (hF : IsFaceOf F (simplexSpan a)) :
    ∃ (kk : ℕ) (h : Fin (kk + 1) → Fin (m + 1)), F = simplexSpan (a ∘ h) := by
  obtain ⟨m', a', ha', hS, kk, e, _, hT⟩ := hF
  choose g hg using vertex_mem ha' hS
  exact ⟨kk, g ∘ e, by rw [hT]; congr 1; funext k; exact hg (e k)⟩

/-- If a face is not contained in a convex set `G`, some vertex of the face lies outside `G`. -/
private lemma exists_vertex_outside {n m kk : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)}
    {h : Fin (kk + 1) → Fin (m + 1)} {F G : Set (Fin n → ℝ)} (hF : F = simplexSpan (a ∘ h))
    (hG : Convex ℝ G) (hnot : ¬ F ⊆ G) :
    ∃ j, a j ∈ F ∧ a j ∉ G := by
  by_contra hcon
  push Not at hcon
  apply hnot
  rw [hF, simplexSpan_eq_convexHull]
  refine convexHull_min ?_ hG
  rintro _ ⟨k, rfl⟩
  apply hcon (h k)
  rw [hF]
  exact simplex_vertex_mem (a ∘ h) k

/-- The barycentre of a face `F` (of the simplex with vertices `a`) has barycentric coordinates
`(k+1)⁻¹` at the vertices lying in `F`, and `0` at the others. -/
private lemma barycenter_coords {n m kk k : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {h : Fin (kk + 1) → Fin (m + 1)} {F : Set (Fin n → ℝ)} (hF : F = simplexSpan (a ∘ h))
    {a'' : Fin (k + 1) → (Fin n → ℝ)} (ha'' : IsLinIndepPoints a'') (hFa : F = simplexSpan a'') :
    ∃ c : Fin (m + 1) → ℝ, barycenterOf a'' = ∑ j, c j • a j ∧ ∑ j, c j = 1 ∧
      ∀ j, (a j ∈ F → 0 < c j) ∧ (a j ∉ F → c j = 0) := by
  have hS : simplexSpan (a ∘ h) = simplexSpan a'' := hF.symm.trans hFa
  choose g hg using vertex_mem ha'' hS
  have hdir : ∀ j, a j ∈ F → ∃ i, h (g i) = j := by
    intro j hj
    rw [hFa] at hj
    obtain ⟨t, ht1, ht0, ht⟩ : ∃ t : Fin (k + 1) → ℝ, (∑ i, t i = 1) ∧ (∀ i, 0 ≤ t i) ∧
        a j = ∑ i, t i • a'' i := hj
    by_contra hno
    push Not at hno
    have hrep : ∑ l, (∑ i, t i * (if h (g i) = l then (1 : ℝ) else 0)) • a l = a j := by
      rw [ht]
      simp only [Finset.sum_smul]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [hg i]
      simp [mul_ite, ite_smul]
    have hd1 : ∑ l, ∑ i, t i * (if h (g i) = l then (1 : ℝ) else 0) = 1 := by
      rw [Finset.sum_comm]
      have : ∀ i, ∑ l, t i * (if h (g i) = l then (1 : ℝ) else 0) = t i := fun i => by
        rw [← Finset.mul_sum]; simp
      simp only [this]
      exact ht1
    have he1 : ∑ l, (if l = j then (1 : ℝ) else 0) = 1 := by simp
    have hEa : ∑ l, (if l = j then (1 : ℝ) else 0) • a l = a j := by simp
    have hde := coeff_eq_of_lin ha (hrep.trans hEa.symm) (hd1.trans he1.symm)
    have := congrFun hde j
    simp [hno] at this
  refine ⟨fun j => ∑ i, ((k : ℝ) + 1)⁻¹ * (if h (g i) = j then (1 : ℝ) else 0), ?_, ?_, ?_⟩
  · unfold barycenterOf
    simp only [hg, Function.comp_apply, Finset.sum_smul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp [mul_ite, ite_smul]
  · have : ∀ i, ∑ j, ((k : ℝ) + 1)⁻¹ * (if h (g i) = j then (1 : ℝ) else 0) = ((k : ℝ) + 1)⁻¹ :=
      fun i => by rw [← Finset.mul_sum]; simp
    rw [Finset.sum_comm]
    simp only [this]
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    push_cast
    field_simp
  · intro j
    constructor
    · intro hj
      obtain ⟨i0, hi0⟩ := hdir j hj
      have hle : ((k : ℝ) + 1)⁻¹ * (if h (g i0) = j then (1 : ℝ) else 0) ≤
          ∑ i, ((k : ℝ) + 1)⁻¹ * (if h (g i) = j then (1 : ℝ) else 0) :=
        Finset.single_le_sum (f := fun i => ((k : ℝ) + 1)⁻¹ * (if h (g i) = j then (1 : ℝ) else 0))
          (fun i _ => mul_nonneg (by positivity) (by split_ifs <;> norm_num)) (Finset.mem_univ i0)
      have hterm : ((k : ℝ) + 1)⁻¹ * (if h (g i0) = j then (1 : ℝ) else 0) = ((k : ℝ) + 1)⁻¹ := by
        simp [hi0]
      rw [hterm] at hle
      exact lt_of_lt_of_le (by positivity) hle
    · intro hjF
      apply Finset.sum_eq_zero
      intro i _
      by_cases hi : h (g i) = j
      · exfalso
        apply hjF
        rw [hFa, ← hi]
        have hv := simplex_vertex_mem a'' i
        rw [hg i] at hv
        exact hv
      · simp [hi]

/-- Engelking 7.3.App.thm2. The barycentres of the members of a strictly decreasing chain of faces of a simplex
are linearly independent. -/
theorem linIndep_barycenters_of_strictChain_faces {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) (k : ℕ) (F : Fin (k + 1) → Set (Fin n → ℝ))
    (hF : ∀ i, IsFaceOf (F i) (simplexSpan a)) (hchain : ∀ i j, i < j → F j ⊂ F i)
    (b : Fin (k + 1) → (Fin n → ℝ)) (hb : ∀ i, IsBarycenterOfSimplex (F i) (b i)) :
    IsLinIndepPoints b := by
  have hcoord : ∀ i : Fin (k + 1), ∃ c : Fin (m + 1) → ℝ, b i = ∑ j, c j • a j ∧ ∑ j, c j = 1 ∧
      ∀ j, (a j ∈ F i → 0 < c j) ∧ (a j ∉ F i → c j = 0) := by
    intro i
    obtain ⟨kk, a'', ha'', hFa, hbi⟩ := hb i
    obtain ⟨kk', h, hFh⟩ := face_form (hF i)
    obtain ⟨c, hc1, hc2, hc3⟩ := barycenter_coords ha hFh ha'' hFa
    exact ⟨c, hbi.trans hc1, hc2, hc3⟩
  choose c hc_b hc_sum hc_pos using hcoord
  have hvert : ∀ i : Fin (k + 1), ∃ j, a j ∈ F i ∧ ∀ i', i < i' → a j ∉ F i' := by
    intro i
    obtain ⟨kk, h, hFh⟩ := face_form (hF i)
    by_cases hlt : i.val < k
    · obtain ⟨i1, hi1⟩ : ∃ i1 : Fin (k + 1), i1.val = i.val + 1 := ⟨⟨i.val + 1, by omega⟩, rfl⟩
      have hlt1 : i < i1 := Fin.lt_def.2 (by omega)
      have hsub : ∀ i' : Fin (k + 1), i < i' → F i' ⊆ F i1 := by
        intro i' hi'
        rcases Nat.lt_or_ge i1.val i'.val with h2 | h2
        · exact (hchain i1 i' (Fin.lt_def.2 h2)).1
        · have heq : i' = i1 := Fin.ext (by have := Fin.lt_def.1 hi'; omega)
          subst heq
          exact subset_rfl
      obtain ⟨j, hj1, hj2⟩ := exists_vertex_outside hFh (face_convex (hF i1))
        (hchain i i1 hlt1).2
      exact ⟨j, hj1, fun i' hi' hmem => hj2 (hsub i' hi' hmem)⟩
    · refine ⟨h 0, ?_, fun i' hi' => ?_⟩
      · rw [hFh]
        exact simplex_vertex_mem (a ∘ h) 0
      · exfalso
        have h1 := Fin.lt_def.1 hi'
        have h2 := i'.isLt
        have h3 := i.isLt
        omega
  choose v hv1 hv2 using hvert
  intro μ hμ hμs
  have e : ∑ j, (∑ i, μ i * c i j) • a j = ∑ i, μ i • b i := by
    simp only [Finset.sum_smul, mul_smul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [hc_b i, Finset.smul_sum]
  have hs2 : ∑ j, ∑ i, μ i * c i j = 0 := by
    rw [Finset.sum_comm]
    have : ∀ i, ∑ j, μ i * c i j = μ i := fun i => by rw [← Finset.mul_sum, hc_sum i, mul_one]
    simp only [this]
    exact hμs
  have ht : ∀ j, ∑ i, μ i * c i j = 0 :=
    ha (fun j => ∑ i, μ i * c i j) (e.trans hμ) hs2
  have key : ∀ n : ℕ, ∀ i : Fin (k + 1), i.val = n → μ i = 0 := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro i hi
      have h1 := ht (v i)
      rw [Finset.sum_eq_single i] at h1
      · rcases mul_eq_zero.1 h1 with h2 | h2
        · exact h2
        · have := (hc_pos i (v i)).1 (hv1 i)
          linarith
      · intro l _ hl
        rcases lt_or_gt_of_ne hl with hlt | hgt
        · rw [ih l.val (by have := Fin.lt_def.1 hlt; omega) l rfl, zero_mul]
        · rw [(hc_pos l (v i)).2 (hv2 i l hgt), mul_zero]
      · intro h; exact absurd (Finset.mem_univ i) h
  intro i
  exact key _ i rfl

/-- A simplex spanned by points depends only on the set of those points. -/
private lemma simplexSpan_eq_of_range_eq {n m k : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (b : Fin (k + 1) → (Fin n → ℝ)) (h : Set.range a = Set.range b) : simplexSpan a = simplexSpan b := by
  rw [simplexSpan_eq_convexHull, simplexSpan_eq_convexHull, h]

/-- The simplex spanned by a subfamily of the vertices lies in the simplex. -/
private lemma simplexSpan_comp_subset {n m k : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (h : Fin (k + 1) → Fin (m + 1)) : simplexSpan (a ∘ h) ⊆ simplexSpan a := by
  rw [simplexSpan_eq_convexHull, simplexSpan_eq_convexHull]
  apply convexHull_mono
  rintro _ ⟨i, rfl⟩
  exact ⟨h i, rfl⟩

/-- A simplex has only finitely many faces. -/
private lemma faces_finite {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) :
    {F : Set (Fin n → ℝ) | IsFaceOf F (simplexSpan a)}.Finite := by
  refine Set.Finite.subset (Set.finite_range
    (fun V : Set (Fin (m + 1)) => convexHull ℝ (a '' V))) ?_
  rintro F hF
  obtain ⟨kk, h, hFh⟩ := face_form hF
  refine ⟨Set.range h, ?_⟩
  rw [hFh, simplexSpan_eq_convexHull, Set.range_comp]

/-- Linearly independent points are pairwise distinct. -/
private lemma inj_of_linIndep {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a) :
    Function.Injective a := by
  intro i j hij
  by_contra hne
  have h := ha (fun k => (if k = i then (1 : ℝ) else 0) - (if k = j then 1 else 0)) ?_ ?_ i
  · simp [hne] at h
  · simp [sub_smul, ite_smul, Finset.sum_sub_distrib, hij]
  · simp [Finset.sum_sub_distrib]

/-- Two presentations of one simplex have the same vertices. -/
private lemma range_eq_of_simplexSpan_eq {n m m' : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)}
    {a' : Fin (m' + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a) (ha' : IsLinIndepPoints a')
    (hS : simplexSpan a = simplexSpan a') : Set.range a = Set.range a' := by
  apply Set.Subset.antisymm
  · rintro _ ⟨i, rfl⟩
    obtain ⟨j, hj⟩ := vertex_mem ha hS.symm i
    exact ⟨j, hj.symm⟩
  · rintro _ ⟨i, rfl⟩
    obtain ⟨j, hj⟩ := vertex_mem ha' hS i
    exact ⟨j, hj.symm⟩

/-- The dimension of a simplex is determined by the simplex. -/
private lemma dim_eq_of_simplexSpan_eq {n m m' : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)}
    {a' : Fin (m' + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a) (ha' : IsLinIndepPoints a')
    (hS : simplexSpan a = simplexSpan a') : m = m' := by
  have h := range_eq_of_simplexSpan_eq ha ha' hS
  have c1 := Nat.card_range_of_injective (inj_of_linIndep ha)
  have c2 := Nat.card_range_of_injective (inj_of_linIndep ha')
  rw [h] at c1
  rw [c1] at c2
  simp only [Nat.card_eq_fintype_card, Fintype.card_fin] at c2
  omega

/-- A face of a simplex is contained in it. -/
private lemma isFaceOf_subset {n : ℕ} {T S : Set (Fin n → ℝ)} (h : IsFaceOf T S) : T ⊆ S := by
  obtain ⟨m3, a3, _, hS3, k3, e, _, hT3⟩ := h
  rw [hT3, hS3]
  exact simplexSpan_comp_subset a3 e

/-- A simplex is a face of itself. -/
private lemma isFaceOf_self {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a) :
    IsFaceOf (simplexSpan a) (simplexSpan a) :=
  ⟨m, a, ha, rfl, m, id, Function.injective_id, rfl⟩

/-- The vertices of a face `T` of `R` are vertices of `R`. -/
private lemma range_subset_of_isFaceOf {n k m : ℕ} {b : Fin (k + 1) → (Fin n → ℝ)}
    {b' : Fin (m + 1) → (Fin n → ℝ)} (hb : IsLinIndepPoints b) (_hb' : IsLinIndepPoints b')
    {T R : Set (Fin n → ℝ)} (hT : T = simplexSpan b) (hR : R = simplexSpan b')
    (hTR : IsFaceOf T R) : Set.range b ⊆ Set.range b' := by
  obtain ⟨m3, a3, ha3, hRa3, k3, e, _, hTe⟩ := hTR
  have hS1 : simplexSpan (a3 ∘ e) = simplexSpan b := hTe.symm.trans hT
  have hS2 : simplexSpan b' = simplexSpan a3 := hR.symm.trans hRa3
  rintro _ ⟨i, rfl⟩
  obtain ⟨j, hj⟩ := vertex_mem hb hS1 i
  obtain ⟨l, hl⟩ := vertex_mem ha3 hS2 (e j)
  exact ⟨l, by rw [hj]; exact hl.symm⟩

/-- A face is the convex hull of the vertices of the simplex lying in it. -/
private lemma face_eq_hull {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} {F : Set (Fin n → ℝ)}
    (hF : IsFaceOf F (simplexSpan a)) :
    F = convexHull ℝ (a '' {j | a j ∈ F}) := by
  obtain ⟨kk, h, hFh⟩ := face_form hF
  have hv : ∀ k, a (h k) ∈ F := fun k => by
    rw [hFh]; exact simplex_vertex_mem (a ∘ h) k
  have e1 : simplexSpan (a ∘ h) ⊆ convexHull ℝ (a '' {j | a j ∈ F}) := by
    rw [simplexSpan_eq_convexHull]
    refine convexHull_min ?_ (convex_convexHull ℝ _)
    rintro _ ⟨k, rfl⟩
    exact subset_convexHull ℝ _ ⟨h k, hv k, rfl⟩
  refine Set.Subset.antisymm (hFh.subset.trans e1) (convexHull_min ?_ (face_convex hF))
  rintro _ ⟨j, hj, rfl⟩
  exact hj

/-- The barycentre of a face determines the face. -/
private lemma face_eq_of_barycenter_eq {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {F G : Set (Fin n → ℝ)} (hF : IsFaceOf F (simplexSpan a)) (hG : IsFaceOf G (simplexSpan a))
    {p : Fin n → ℝ} (hpF : IsBarycenterOfSimplex F p) (hpG : IsBarycenterOfSimplex G p) : F = G := by
  obtain ⟨kF, aF, haF, hFa, hpF'⟩ := hpF
  obtain ⟨kG, aG, haG, hGa, hpG'⟩ := hpG
  obtain ⟨kk, h, hFh⟩ := face_form hF
  obtain ⟨kk', h', hGh⟩ := face_form hG
  obtain ⟨c, hc1, hc2, hc3⟩ := barycenter_coords ha hFh haF hFa
  obtain ⟨d, hd1, hd2, hd3⟩ := barycenter_coords ha hGh haG hGa
  have E2 : ∑ j, c j • a j = ∑ j, d j • a j :=
    hc1.symm.trans ((hpF'.symm.trans hpG').trans hd1)
  have hcd : c = d := coeff_eq_of_lin ha E2 (hc2.trans hd2.symm)
  have key : ∀ j, a j ∈ F ↔ a j ∈ G := by
    intro j
    have e1 : a j ∈ F ↔ 0 < c j := ⟨(hc3 j).1, fun hp => by
      by_contra hn; exact hp.ne' ((hc3 j).2 hn)⟩
    have e2 : a j ∈ G ↔ 0 < d j := ⟨(hd3 j).1, fun hp => by
      by_contra hn; exact hp.ne' ((hd3 j).2 hn)⟩
    rw [e1, e2, hcd]
  have hVeq : {j | a j ∈ F} = {j | a j ∈ G} := Set.ext key
  calc F = convexHull ℝ (a '' {j | a j ∈ F}) := face_eq_hull hF
    _ = convexHull ℝ (a '' {j | a j ∈ G}) := by rw [hVeq]
    _ = G := (face_eq_hull hG).symm

/-- A strictly decreasing chain of `k+1` faces of an `m`-simplex has `k ≤ m`, and if `k = m` its first
member is the whole simplex. -/
private lemma chain_length_top {n m k : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (_ha : IsLinIndepPoints a)
    (F : Fin (k + 1) → Set (Fin n → ℝ)) (hF : ∀ i, IsFaceOf (F i) (simplexSpan a))
    (hchain : ∀ i j, i < j → F j ⊂ F i) : k ≤ m ∧ (k = m → F 0 = simplexSpan a) := by
  classical
  let V : Fin (k + 1) → Finset (Fin (m + 1)) := fun i => Finset.univ.filter (fun j => a j ∈ F i)
  have hmemV : ∀ i j, j ∈ V i ↔ a j ∈ F i := fun i j => by simp [V]
  have hVlt : ∀ i j : Fin (k + 1), i < j → (V j).card < (V i).card := by
    intro i j hij
    apply Finset.card_lt_card
    rw [Finset.ssubset_iff_subset_ne]
    constructor
    · intro x hx
      exact (hmemV i x).2 ((hchain i j hij).1 ((hmemV j x).1 hx))
    · intro heq
      apply (hchain i j hij).ne
      have key : ∀ x, a x ∈ F j ↔ a x ∈ F i := fun x => by
        have h1 := hmemV j x
        have h2 := hmemV i x
        rw [heq] at h1
        exact h1.symm.trans h2
      have hset : {x | a x ∈ F i} = {x | a x ∈ F j} := Set.ext fun x => (key x).symm
      calc F j = convexHull ℝ (a '' {x | a x ∈ F j}) := face_eq_hull (hF j)
        _ = convexHull ℝ (a '' {x | a x ∈ F i}) := by rw [hset]
        _ = F i := (face_eq_hull (hF i)).symm
  have hpos : ∀ i, 0 < (V i).card := fun i => by
    obtain ⟨kk, h, hFh⟩ := face_form (hF i)
    apply Finset.card_pos.2
    refine ⟨h 0, (hmemV i (h 0)).2 ?_⟩
    rw [hFh]
    exact simplex_vertex_mem (a ∘ h) 0
  have hdrop : ∀ d : ℕ, ∀ i : Fin (k + 1), i.val + d = k →
      d + (V (Fin.last k)).card ≤ (V i).card := by
    intro d
    induction d with
    | zero =>
      intro i hi
      have : i = Fin.last k := Fin.ext (by simp only [Fin.val_last]; omega)
      subst this
      simp
    | succ d ih =>
      intro i hi
      have hlt : i.val + 1 < k + 1 := by omega
      have h1 := ih ⟨i.val + 1, hlt⟩ (by show i.val + 1 + d = k; omega)
      have h2 := hVlt i ⟨i.val + 1, hlt⟩ (Fin.lt_def.2 (Nat.lt_succ_self _))
      omega
  have hlast := hpos (Fin.last k)
  have hV0 := hdrop k 0 (by simp)
  have hle : (V 0).card ≤ m + 1 := by
    have := Finset.card_le_univ (V 0)
    simpa using this
  refine ⟨by omega, fun hkm => ?_⟩
  have huniv : V 0 = Finset.univ := Finset.eq_univ_of_card _ (by simp; omega)
  have hall : ∀ j, a j ∈ F 0 := fun j => by
    have : j ∈ V 0 := by rw [huniv]; exact Finset.mem_univ j
    exact (hmemV 0 j).1 this
  rw [face_eq_hull (hF 0), simplexSpan_eq_convexHull]
  congr 1
  ext x
  constructor
  · rintro ⟨j, _, rfl⟩
    exact ⟨j, rfl⟩
  · rintro ⟨j, rfl⟩
    exact ⟨j, hall j, rfl⟩

/-- The barycentre of a simplex does not depend on the chosen vertices. -/
private lemma barycenterOf_eq_of_range_eq {n m : ℕ} {a a' : Fin (m + 1) → (Fin n → ℝ)}
    (_ha : Function.Injective a) (ha' : Function.Injective a') (hr : Set.range a = Set.range a') :
    barycenterOf a = barycenterOf a' := by
  have hmem : ∀ j, ∃ σ : Fin (m + 1), a σ = a' j := fun j => by
    have hj : a' j ∈ Set.range a := by rw [hr]; exact ⟨j, rfl⟩
    obtain ⟨σ, hσ⟩ := hj
    exact ⟨σ, hσ⟩
  choose σ hσ using hmem
  have hσinj : Function.Injective σ := fun i j hij => ha' (by rw [← hσ i, ← hσ j, hij])
  have hσbij : Function.Bijective σ := Finite.injective_iff_bijective.1 hσinj
  unfold barycenterOf
  simp only [← hσ]
  exact (Function.Bijective.sum_comp hσbij (fun j => ((m : ℝ) + 1)⁻¹ • a j)).symm

/-- The barycentre of a simplex `S = a₀…a_m` is `b(S)` computed from any presentation of `S`. -/
private lemma barycenter_of_simplex_eq {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {p : Fin n → ℝ} (hp : IsBarycenterOfSimplex (simplexSpan a) p) : p = barycenterOf a := by
  obtain ⟨mm, a', ha', hS, hpa⟩ := hp
  obtain rfl := dim_eq_of_simplexSpan_eq ha ha' hS
  rw [hpa]
  exact barycenterOf_eq_of_range_eq (inj_of_linIndep ha') (inj_of_linIndep ha)
    (range_eq_of_simplexSpan_eq ha' ha hS.symm)

/-- A point of a face has barycentric coordinates vanishing at the vertices outside the face. -/
private lemma coeff_zero_of_mem_face {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {F : Set (Fin n → ℝ)} (hF : IsFaceOf F (simplexSpan a)) {p : Fin n → ℝ} (hp : p ∈ F)
    {c : Fin (m + 1) → ℝ} (hc : p = ∑ j, c j • a j) (hs : ∑ j, c j = 1) (j : Fin (m + 1))
    (hj : a j ∉ F) : c j = 0 := by
  obtain ⟨kk, h, hFh⟩ := face_form hF
  have hp' := hp
  rw [hFh] at hp'
  obtain ⟨t, ht1, ht0, ht⟩ := hp'
  let d : Fin (m + 1) → ℝ := fun l => ∑ k, if h k = l then t k else 0
  have hd : ∑ l, d l • a l = ∑ k, t k • a (h k) := by
    simp only [d, Finset.sum_smul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    simp [ite_smul]
  have hd1 : ∑ l, d l = 1 := by
    simp only [d]
    rw [Finset.sum_comm]
    simp [ht1]
  have hcd : c = d := coeff_eq_of_lin ha (hc.symm.trans (ht.trans hd.symm)) (hs.trans hd1.symm)
  have hd0 : d j = 0 := by
    simp only [d]
    refine Finset.sum_eq_zero fun k _ => ?_
    split_ifs with hkj
    · exfalso
      apply hj
      rw [← hkj, hFh]
      exact simplex_vertex_mem (a ∘ h) k
    · rfl
  exact (congrFun hcd j).trans hd0

/-- Engelking 7.3.App.thm2. Let `m ≥ 1`. In the barycentric subdivision of an `m`-simplex `S`, an `(m-1)`-simplex `T`
that lies in an `(m-1)`-dimensional face of `S` is a face of exactly one `m`-simplex of the subdivision. -/
theorem barycentricSubdivision_face_unique_of_subset_facet {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) (hm : 1 ≤ m) (T : Set (Fin n → ℝ))
    (hT : IsBarycentricSubdivisionSimplex (simplexSpan a) T) (hTdim : IsSimplexOfDim (m - 1) T)
    (hface : ∃ F : Set (Fin n → ℝ), IsFaceOf F (simplexSpan a) ∧ IsSimplexOfDim (m - 1) F ∧ T ⊆ F) :
    ∃! R : Set (Fin n → ℝ), IsBarycentricSubdivisionSimplex (simplexSpan a) R ∧
      IsSimplexOfDim m R ∧ IsFaceOf T R := by
  obtain ⟨m0, rfl⟩ : ∃ m0, m = m0 + 1 := ⟨m - 1, by omega⟩
  simp only [Nat.add_sub_cancel] at hTdim hface
  obtain ⟨kT, FT, bT, hFT, hchT, hbT, hTb⟩ := hT
  have hbl : IsLinIndepPoints bT :=
    linIndep_barycenters_of_strictChain_faces a ha kT FT hFT hchT bT hbT
  obtain ⟨aT, haT, hTaT⟩ := hTdim
  have hkT : kT = m0 := dim_eq_of_simplexSpan_eq hbl haT (hTb.symm.trans hTaT)
  subst kT
  obtain ⟨F0, hF0, hF0dim, hTF0⟩ := hface
  obtain ⟨aF, haF, hF0aF⟩ := hF0dim
  have hmemT : bT 0 ∈ T := by rw [hTb]; exact simplex_vertex_mem bT 0
  have hFT0ne : FT 0 ≠ simplexSpan a := by
    intro heq
    have hb0 : bT 0 = barycenterOf a :=
      barycenter_of_simplex_eq ha (by rw [← heq]; exact hbT 0)
    have hmemS : barycenterOf a ∈ F0 := by
      rw [← hb0]
      exact hTF0 hmemT
    have hex : ∃ j, a j ∉ F0 := by
      by_contra hcon
      push Not at hcon
      have hSF : simplexSpan a ⊆ F0 := by
        rw [simplexSpan_eq_convexHull]
        exact convexHull_min (by rintro _ ⟨j, rfl⟩; exact hcon j) (face_convex hF0)
      have heqF : F0 = simplexSpan a := Set.Subset.antisymm (isFaceOf_subset hF0) hSF
      have := dim_eq_of_simplexSpan_eq ha haF (heqF.symm.trans hF0aF)
      omega
    obtain ⟨j, hj⟩ := hex
    have hsum : ∑ _j : Fin (m0 + 1 + 1), (((m0 + 1 : ℕ) : ℝ) + 1)⁻¹ = 1 := by
      rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      push_cast
      exact mul_inv_cancel₀ (by positivity)
    have hc := coeff_zero_of_mem_face (c := fun _ => (((m0 + 1 : ℕ) : ℝ) + 1)⁻¹) ha hF0 hmemS rfl
      hsum j hj
    exact (by positivity : (((m0 + 1 : ℕ) : ℝ) + 1)⁻¹ ≠ 0) hc
  have hFT0sub : FT 0 ⊂ simplexSpan a :=
    ssubset_iff_subset_ne.2 ⟨isFaceOf_subset (hFT 0), hFT0ne⟩
  let FR : Fin (m0 + 1 + 1) → Set (Fin n → ℝ) := Fin.cons (simplexSpan a) FT
  let bR0 : Fin (m0 + 1 + 1) → (Fin n → ℝ) := Fin.cons (barycenterOf a) bT
  have hFRface : ∀ i, IsFaceOf (FR i) (simplexSpan a) := by
    intro i
    induction i using Fin.cases with
    | zero => exact isFaceOf_self ha
    | succ i' => exact hFT i'
  have hsub0 : ∀ j : Fin (m0 + 1), FT j ⊆ FT 0 := by
    intro j
    by_cases hj : j = 0
    · rw [hj]
    · exact (hchT 0 j (Fin.pos_iff_ne_zero.2 hj)).1
  have hFRch : ∀ i j : Fin (m0 + 1 + 1), i < j → FR j ⊂ FR i := by
    intro i j hij
    induction i using Fin.cases with
    | zero =>
      induction j using Fin.cases with
      | zero => exact absurd hij (lt_irrefl _)
      | succ j' =>
        show FT j' ⊂ simplexSpan a
        refine ssubset_iff_subset_ne.2 ⟨(hsub0 j').trans hFT0sub.subset, fun heq => ?_⟩
        exact hFT0ne (Set.Subset.antisymm (isFaceOf_subset (hFT 0))
          (by rw [← heq]; exact hsub0 j'))
    | succ i' =>
      induction j using Fin.cases with
      | zero => exact absurd hij (not_lt.2 (Fin.zero_le _))
      | succ j' => exact hchT i' j' (Fin.succ_lt_succ_iff.1 hij)
  have hbR0 : ∀ i, IsBarycenterOfSimplex (FR i) (bR0 i) := by
    intro i
    induction i using Fin.cases with
    | zero => exact ⟨m0 + 1, a, ha, rfl, rfl⟩
    | succ i' => exact hbT i'
  have hlinR0 : IsLinIndepPoints bR0 :=
    linIndep_barycenters_of_strictChain_faces a ha (m0 + 1) FR hFRface hFRch bR0 hbR0
  have hR0chain : IsBarycentricSubdivisionSimplex (simplexSpan a) (simplexSpan bR0) :=
    ⟨m0 + 1, FR, bR0, hFRface, hFRch, hbR0, rfl⟩
  have hTface : IsFaceOf T (simplexSpan bR0) :=
    ⟨m0 + 1, bR0, hlinR0, rfl, m0, Fin.succ, Fin.succ_injective _, by rw [hTb]; congr 1⟩
  refine ⟨simplexSpan bR0, ⟨hR0chain, ⟨bR0, hlinR0, rfl⟩, hTface⟩, ?_⟩
  rintro R' ⟨hR'ch, hR'dim, hR'face⟩
  obtain ⟨kR, GR, bR', hGR, hchR, hbR, hR'eq⟩ := hR'ch
  have hlinR' : IsLinIndepPoints bR' :=
    linIndep_barycenters_of_strictChain_faces a ha kR GR hGR hchR bR' hbR
  obtain ⟨aR, haR, hR'aR⟩ := hR'dim
  have hkR : kR = m0 + 1 := dim_eq_of_simplexSpan_eq hlinR' haR (hR'eq.symm.trans hR'aR)
  subst kR
  have hGR0 : GR 0 = simplexSpan a := (chain_length_top ha GR hGR hchR).2 rfl
  have hb0 : bR' 0 = barycenterOf a :=
    barycenter_of_simplex_eq ha (by rw [← hGR0]; exact hbR 0)
  have hTsub : Set.range bT ⊆ Set.range bR' :=
    range_subset_of_isFaceOf hbl hlinR' hTb hR'eq hR'face
  have hsub : Set.range bR0 ⊆ Set.range bR' := by
    rintro _ ⟨i, rfl⟩
    induction i using Fin.cases with
    | zero => exact ⟨0, hb0.trans rfl⟩
    | succ i' => exact hTsub ⟨i', rfl⟩
  have hcard : (Set.range bR').ncard ≤ (Set.range bR0).ncard := by
    rw [Set.ncard_range_of_injective (inj_of_linIndep hlinR'),
      Set.ncard_range_of_injective (inj_of_linIndep hlinR0)]
  have heq : Set.range bR0 = Set.range bR' := Set.eq_of_subset_of_ncard_le hsub hcard
  rw [hR'eq]
  exact simplexSpan_eq_of_range_eq bR' bR0 heq.symm


/-! ### Flags of vertex sets

A simplex of the barycentric subdivision is determined by the set of vertex sets (of `S = a₀…a_m`) of the faces
in its chain.  We call a nonempty family of nonempty vertex sets which is totally ordered by inclusion a *flag*. -/

/-- The barycentre of the face of `a₀…a_m` spanned by the vertices with indices in `V`. -/
private noncomputable def bc {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (V : Finset (Fin (m + 1))) :
    Fin n → ℝ :=
  ∑ j, (if j ∈ V then ((V.card : ℝ))⁻¹ else 0) • a j

/-- The simplex spanned by the barycentres of the faces with vertex sets in `C`. -/
private noncomputable def hullOf {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (C : Finset (Finset (Fin (m + 1)))) : Set (Fin n → ℝ) :=
  convexHull ℝ (bc a '' ↑C)

/-- A nonempty family of nonempty vertex sets, totally ordered by inclusion. -/
private def IsFlag {m : ℕ} (C : Finset (Finset (Fin (m + 1)))) : Prop :=
  C.Nonempty ∧ (∀ V ∈ C, V.Nonempty) ∧ ∀ V ∈ C, ∀ W ∈ C, V ⊆ W ∨ W ⊆ V

private lemma cw_sum_I7_3_App_thm2 {m : ℕ} {V : Finset (Fin (m + 1))} (hV : V.Nonempty) :
    ∑ j, (if j ∈ V then ((V.card : ℝ))⁻¹ else 0) = 1 := by
  rw [Finset.sum_ite_mem, Finset.univ_inter, Finset.sum_const, nsmul_eq_mul]
  exact mul_inv_cancel₀ (by exact_mod_cast hV.card_pos.ne')

private lemma bc_eq_sum {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (V : Finset (Fin (m + 1))) :
    bc a V = ∑ j ∈ V, ((V.card : ℝ))⁻¹ • a j := by
  unfold bc
  simp only [ite_smul, zero_smul]
  rw [Finset.sum_ite_mem, Finset.univ_inter]

private lemma sum_bc {n m : ℕ} {ι : Type*} (s : Finset ι) (a : Fin (m + 1) → (Fin n → ℝ))
    (V : ι → Finset (Fin (m + 1))) (μ : ι → ℝ) :
    ∑ i ∈ s, μ i • bc a (V i) =
      ∑ j, (∑ i ∈ s, μ i * (if j ∈ V i then (((V i).card : ℝ))⁻¹ else 0)) • a j := by
  unfold bc
  simp only [Finset.smul_sum, Finset.sum_smul, smul_smul]
  exact Finset.sum_comm

private lemma linIndep_comp {n m k : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {e : Fin (k + 1) → Fin (m + 1)} (he : Function.Injective e) : IsLinIndepPoints (a ∘ e) := by
  rw [isLinIndepPoints_iff_affineIndependent] at *
  exact ha.comp_embedding ⟨e, he⟩

private lemma vertex_mem_hull_iff {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    (V : Set (Fin (m + 1))) (j : Fin (m + 1)) : a j ∈ convexHull ℝ (a '' V) ↔ j ∈ V := by
  constructor
  · intro h
    rw [isLinIndepPoints_iff_affineIndependent] at ha
    exact (ha.mem_affineSpan_iff j V).1 (convexHull_subset_affineSpan _ h)
  · intro h
    exact subset_convexHull ℝ _ ⟨j, h, rfl⟩

private lemma bc_mem_hull {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) {V : Finset (Fin (m + 1))}
    (hV : V.Nonempty) : bc a V ∈ convexHull ℝ (a '' ↑V) := by
  rw [bc_eq_sum]
  refine (convex_convexHull ℝ _).sum_mem (fun _ _ => by positivity) ?_
    (fun j hj => subset_convexHull ℝ _ ⟨j, hj, rfl⟩)
  rw [Finset.sum_const, nsmul_eq_mul]
  exact mul_inv_cancel₀ (by exact_mod_cast hV.card_pos.ne')

private lemma bc_mem_simplex {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) {V : Finset (Fin (m + 1))}
    (hV : V.Nonempty) : bc a V ∈ simplexSpan a := by
  rw [simplexSpan_eq_convexHull]
  exact convexHull_mono (by rintro _ ⟨j, _, rfl⟩; exact ⟨j, rfl⟩) (bc_mem_hull a hV)

private lemma hullOf_subset {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) {C : Finset (Finset (Fin (m + 1)))}
    (hC : ∀ V ∈ C, V.Nonempty) : hullOf a C ⊆ simplexSpan a := by
  rw [simplexSpan_eq_convexHull]
  refine convexHull_min ?_ (convex_convexHull ℝ _)
  rintro _ ⟨V, hV, rfl⟩
  rw [← simplexSpan_eq_convexHull]
  exact bc_mem_simplex a (hC V hV)

/-- The face spanned by a nonempty set of vertices, and its barycentre. -/
private lemma face_of_finset {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {V : Finset (Fin (m + 1))} (hV : V.Nonempty) :
    IsFaceOf (convexHull ℝ (a '' ↑V)) (simplexSpan a) ∧
      IsBarycenterOfSimplex (convexHull ℝ (a '' ↑V)) (bc a V) := by
  obtain ⟨k, hk⟩ : ∃ k, V.card = k + 1 := ⟨V.card - 1, by have := hV.card_pos; omega⟩
  have hlin : IsLinIndepPoints (a ∘ (V.orderEmbOfFin hk)) := linIndep_comp ha (V.orderEmbOfFin hk).injective
  have hS : convexHull ℝ (a '' ↑V) = simplexSpan (a ∘ (V.orderEmbOfFin hk)) := by
    rw [simplexSpan_eq_convexHull, Set.range_comp, Finset.range_orderEmbOfFin]
  refine ⟨⟨m, a, ha, rfl, k, V.orderEmbOfFin hk, (V.orderEmbOfFin hk).injective, hS⟩, k, _, hlin, hS, ?_⟩
  have hsum := Finset.sum_map Finset.univ (V.orderEmbOfFin hk).toEmbedding
    (fun j => ((k : ℝ) + 1)⁻¹ • a j)
  rw [Finset.map_orderEmbOfFin_univ] at hsum
  rw [bc_eq_sum, barycenterOf, hk]
  push_cast
  rw [hsum]
  rfl

/-- In a flag, a set of smaller cardinality is contained in a set of larger cardinality. -/
private lemma flag_sub {m : ℕ} {C : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) {V W : Finset (Fin (m + 1))}
    (hV : V ∈ C) (hW : W ∈ C) (hc : V.card ≤ W.card) : V ⊆ W := by
  rcases hC.2.2 V hV W hW with h | h
  · exact h
  · rw [Finset.eq_of_subset_of_card_le h hc]

private lemma flag_mono {m : ℕ} {C C' : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) (hsub : C' ⊆ C)
    (hne : C'.Nonempty) : IsFlag C' :=
  ⟨hne, fun V hV => hC.2.1 V (hsub hV), fun V hV W hW => hC.2.2 V (hsub hV) W (hsub hW)⟩

/-- A flag can be listed as a strictly decreasing chain. -/
private lemma chain_of_flag {m : ℕ} : ∀ (N : ℕ) (C : Finset (Finset (Fin (m + 1)))), C.card = N → IsFlag C →
    ∃ (k : ℕ) (W : Fin (k + 1) → Finset (Fin (m + 1))), (∀ i j, i < j → W j ⊂ W i) ∧
      Finset.univ.image W = C := by
  classical
  intro N
  induction N with
  | zero =>
    intro C hC hfl
    exact absurd (Finset.card_eq_zero.1 hC) hfl.1.ne_empty
  | succ N ih =>
    intro C hCc hfl
    obtain ⟨M, hM, hmax⟩ := C.exists_max_image Finset.card hfl.1
    have hlt : ∀ V ∈ C, V ≠ M → V ⊂ M := fun V hV hne =>
      Finset.ssubset_iff_subset_ne.2 ⟨flag_sub hfl hV hM (hmax V hV), hne⟩
    by_cases hE : C.erase M = ∅
    · refine ⟨0, fun _ => M, fun i j hij => absurd hij (by omega), ?_⟩
      have : C = {M} := by
        ext V
        constructor
        · intro hV
          by_contra hne
          have : V ∈ C.erase M := Finset.mem_erase.2 ⟨by simpa using hne, hV⟩
          rw [hE] at this
          simp at this
        · intro hV; rw [Finset.mem_singleton.1 hV]; exact hM
      rw [this]
      ext V; simp
    · have hne : (C.erase M).Nonempty := Finset.ne_empty_iff_nonempty.1 hE
      obtain ⟨k, W, hW, himg⟩ := ih (C.erase M) (by rw [Finset.card_erase_of_mem hM, hCc]; rfl)
        (flag_mono hfl (Finset.erase_subset _ _) hne)
      have hWC : ∀ i, W i ∈ C.erase M := fun i => by
        rw [← himg]; exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
      refine ⟨k + 1, Fin.cons M W, ?_, ?_⟩
      · intro i j hij
        induction i using Fin.cases with
        | zero =>
          induction j using Fin.cases with
          | zero => exact absurd hij (lt_irrefl _)
          | succ j' =>
            have h := Finset.mem_erase.1 (hWC j')
            exact hlt _ h.2 h.1
        | succ i' =>
          induction j using Fin.cases with
          | zero => exact absurd hij (not_lt.2 (Fin.zero_le _))
          | succ j' => exact hW i' j' (Fin.succ_lt_succ_iff.1 hij)
      · have : Finset.univ.image (Fin.cons M W : Fin (k + 1 + 1) → Finset (Fin (m + 1))) =
            insert M (Finset.univ.image W) := by
          ext V
          simp [Fin.exists_fin_succ, eq_comm]
        rw [this, himg, Finset.insert_erase hM]

/-- A flag yields a simplex of the barycentric subdivision. -/
private lemma flag_data {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {C : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) :
    ∃ (k : ℕ) (W : Fin (k + 1) → Finset (Fin (m + 1))), (∀ i j, i < j → W j ⊂ W i) ∧
      Finset.univ.image W = C ∧ IsLinIndepPoints (bc a ∘ W) ∧ hullOf a C = simplexSpan (bc a ∘ W) ∧
      IsBarycentricSubdivisionSimplex (simplexSpan a) (hullOf a C) ∧ C.card = k + 1 := by
  classical
  obtain ⟨k, W, hW, himg⟩ := chain_of_flag C.card C rfl hC
  have hWC : ∀ i, W i ∈ C := fun i => by
    rw [← himg]; exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
  have hWne : ∀ i, (W i).Nonempty := fun i => hC.2.1 _ (hWC i)
  let F : Fin (k + 1) → Set (Fin n → ℝ) := fun i => convexHull ℝ (a '' ↑(W i))
  have hF : ∀ i, IsFaceOf (F i) (simplexSpan a) := fun i => (face_of_finset ha (hWne i)).1
  have hFb : ∀ i, IsBarycenterOfSimplex (F i) (bc a (W i)) := fun i => (face_of_finset ha (hWne i)).2
  have hFch : ∀ i j, i < j → F j ⊂ F i := by
    intro i j hij
    refine Set.ssubset_iff_subset_ne.2 ⟨convexHull_mono (Set.image_mono (by
      exact_mod_cast (hW i j hij).subset)), fun heq => ?_⟩
    obtain ⟨x, hxi, hxj⟩ := Finset.exists_of_ssubset (hW i j hij)
    have h1 : a x ∈ F i := (vertex_mem_hull_iff ha _ x).2 hxi
    rw [← heq] at h1
    exact hxj ((vertex_mem_hull_iff ha _ x).1 h1)
  have hlin : IsLinIndepPoints (bc a ∘ W) :=
    linIndep_barycenters_of_strictChain_faces a ha k F hF hFch (bc a ∘ W) hFb
  have hhull : hullOf a C = simplexSpan (bc a ∘ W) := by
    rw [simplexSpan_eq_convexHull, Set.range_comp, hullOf, ← himg, Finset.coe_image, Finset.coe_univ,
      Set.image_univ]
  have hinj : Function.Injective W := by
    intro i j hij
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact (hW i j h).ne hij.symm
    · exact (hW j i h).ne hij
  refine ⟨k, W, hW, himg, hlin, hhull, ⟨k, F, bc a ∘ W, hF, hFch, hFb, hhull⟩, ?_⟩
  rw [← himg, Finset.card_image_of_injective _ hinj, Finset.card_univ, Fintype.card_fin]

/-- Every simplex of the barycentric subdivision comes from a flag. -/
private lemma chain_data {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {T : Set (Fin n → ℝ)} (hT : IsBarycentricSubdivisionSimplex (simplexSpan a) T) :
    ∃ C : Finset (Finset (Fin (m + 1))), IsFlag C ∧ T = hullOf a C := by
  classical
  obtain ⟨k, F, b, hF, hch, hb, rfl⟩ := hT
  let W : Fin (k + 1) → Finset (Fin (m + 1)) := fun i => Finset.univ.filter (fun j => a j ∈ F i)
  have hWF : ∀ i, F i = convexHull ℝ (a '' ↑(W i)) := fun i => by
    rw [face_eq_hull (hF i)]
    simp [W]
  have hWne : ∀ i, (W i).Nonempty := fun i => by
    obtain ⟨kk, h, hFh⟩ := face_form (hF i)
    refine ⟨h 0, ?_⟩
    simp only [W, Finset.mem_filter, Finset.mem_univ, true_and]
    rw [hFh]
    exact simplex_vertex_mem (a ∘ h) 0
  have hbW : ∀ i, b i = bc a (W i) := fun i => by
    obtain ⟨kk, a1, ha1, hF1, hb1⟩ := hb i
    have h2 := (face_of_finset ha (hWne i)).2
    rw [← hWF i, hF1] at h2
    rw [hb1, barycenter_of_simplex_eq ha1 h2]
  have hsub : ∀ i j, i ≤ j → W j ⊆ W i := by
    intro i j hij x hx
    simp only [W, Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
    rcases eq_or_lt_of_le hij with h | h
    · rw [h]; exact hx
    · exact (hch i j h).1 hx
  refine ⟨Finset.univ.image W, ⟨⟨W 0, Finset.mem_image_of_mem _ (Finset.mem_univ _)⟩, ?_, ?_⟩, ?_⟩
  · simp only [Finset.mem_image, Finset.mem_univ, true_and]
    rintro _ ⟨i, rfl⟩
    exact hWne i
  · simp only [Finset.mem_image, Finset.mem_univ, true_and]
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    rcases le_total i j with h | h
    · exact Or.inr (hsub i j h)
    · exact Or.inl (hsub j i h)
  · have hb' : b = bc a ∘ W := funext hbW
    rw [simplexSpan_eq_convexHull, hb', Set.range_comp, hullOf, Finset.coe_image, Finset.coe_univ,
      Set.image_univ]

/-- A nonnegative combination of indicator functions of a family of nested sets has all its nonempty
upper level sets in the family. -/
private lemma level_of_comb {N : ℕ} {ι : Type*} [Fintype ι] (V : ι → Finset (Fin N))
    (hV : ∀ i i', V i ⊆ V i' ∨ V i' ⊆ V i) (w : ι → ℝ) (hw : ∀ i, 0 ≤ w i)
    (lam : Fin N → ℝ) (hlam : ∀ j, lam j = ∑ i, if j ∈ V i then w i else 0)
    (t : ℝ) (ht : 0 < t) (hne : ∃ j, t ≤ lam j) :
    ∃ i, Finset.univ.filter (fun j => t ≤ lam j) = V i := by
  classical
  obtain ⟨j1, hj1⟩ := hne
  obtain ⟨j0, hj0U, hmin⟩ := (Finset.univ.filter (fun j => t ≤ lam j)).exists_min_image lam
    ⟨j1, by simpa using hj1⟩
  have hj0 : t ≤ lam j0 := by simpa using hj0U
  have hK : (Finset.univ.filter (fun i => j0 ∈ V i ∧ 0 < w i)).Nonempty := by
    by_contra hK
    rw [Finset.not_nonempty_iff_eq_empty, Finset.filter_eq_empty_iff] at hK
    have : lam j0 ≤ 0 := by
      rw [hlam j0]
      refine Finset.sum_nonpos fun i _ => ?_
      split_ifs with h
      · have := hK (Finset.mem_univ i)
        push Not at this
        exact this h
      · exact le_refl _
    linarith
  obtain ⟨i0, hi0K, hi0min⟩ := (Finset.univ.filter (fun i => j0 ∈ V i ∧ 0 < w i)).exists_min_image
    (fun i => (V i).card) hK
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi0K hi0min
  have hsub : ∀ i, j0 ∈ V i → 0 < w i → V i0 ⊆ V i := by
    intro i h1 h2
    rcases hV i0 i with h | h
    · exact h
    · rw [Finset.eq_of_subset_of_card_le h (hi0min i ⟨h1, h2⟩)]
  refine ⟨i0, ?_⟩
  ext l
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · intro hl
    by_contra hli0
    have hlt : lam l < lam j0 := by
      rw [hlam l, hlam j0]
      refine Finset.sum_lt_sum (fun i _ => ?_) ⟨i0, Finset.mem_univ _, ?_⟩
      · by_cases hli : l ∈ V i
        · rcases (hw i).lt_or_eq with hwi | hwi
          · have hj0i : j0 ∈ V i := by
              rcases hV i i0 with h | h
              · exact absurd (h hli) hli0
              · exact h hi0K.1
            simp [hli, hj0i]
          · rw [ite_eq_left hli, ← hwi]
            split_ifs <;> simp
        · rw [ite_eq_right hli]
          split_ifs
          · exact hw i
          · exact le_refl _
      · rw [ite_eq_right hli0, ite_eq_left hi0K.1]
        exact hi0K.2
    have := hmin l (by simpa using hl)
    linarith
  · intro hl
    refine le_trans hj0 ?_
    rw [hlam l, hlam j0]
    refine Finset.sum_le_sum fun i _ => ?_
    by_cases hj0i : j0 ∈ V i
    · rcases (hw i).lt_or_eq with hwi | hwi
      · have := hsub i hj0i hwi
        simp [hj0i, this hl]
      · rw [ite_eq_left hj0i, ← hwi]
        split_ifs <;> simp
    · rw [ite_eq_right hj0i]
      split_ifs
      · exact hw i
      · exact le_refl _

/-- Conversely, a nonnegative vector all of whose nonempty upper level sets lie in `C` is a nonnegative
combination of the barycentric coordinate vectors of members of `C`. -/
private lemma comb_of_level {N : ℕ} (C : Finset (Finset (Fin N))) :
    ∀ (s : ℕ) (lam : Fin N → ℝ), (Finset.univ.filter (fun j => 0 < lam j)).card = s →
    (∀ j, 0 ≤ lam j) →
    (∀ t : ℝ, 0 < t → (∃ j, t ≤ lam j) → Finset.univ.filter (fun j => t ≤ lam j) ∈ C) →
    ∃ ν : Finset (Fin N) → ℝ, (∀ V, 0 ≤ ν V) ∧
      ∀ j, lam j = ∑ V ∈ C, ν V * (if j ∈ V then ((V.card : ℝ))⁻¹ else 0) := by
  classical
  intro s
  induction s using Nat.strong_induction_on with
  | _ s ih =>
  intro lam hs h0 hlev
  by_cases hpos : ∃ j, 0 < lam j
  · obtain ⟨j0, hj0W, hmin⟩ := (Finset.univ.filter (fun j => 0 < lam j)).exists_min_image lam
      (by obtain ⟨j, hj⟩ := hpos; exact ⟨j, by simpa using hj⟩)
    have hj0 : 0 < lam j0 := by simpa using hj0W
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hmin
    set t0 := lam j0 with ht0
    set W := Finset.univ.filter (fun j => t0 ≤ lam j) with hWdef
    have hWC : W ∈ C := hlev t0 hj0 ⟨j0, le_refl _⟩
    have hmemW : ∀ j, j ∈ W ↔ 0 < lam j := fun j => by
      simp only [hWdef, Finset.mem_filter, Finset.mem_univ, true_and]
      exact ⟨fun h => lt_of_lt_of_le hj0 h, fun h => hmin j h⟩
    have hWne : W.Nonempty := ⟨j0, (hmemW j0).2 hj0⟩
    let lam' : Fin N → ℝ := fun j => lam j - if j ∈ W then t0 else 0
    have h0' : ∀ j, 0 ≤ lam' j := fun j => by
      simp only [lam']
      split_ifs with h
      · have : t0 ≤ lam j := by simpa [hWdef] using h
        linarith
      · linarith [h0 j]
    have hzero : ∀ j, j ∉ W → lam j = 0 := fun j hj => by
      rw [hmemW] at hj
      linarith [h0 j]
    have hlt : (Finset.univ.filter (fun j => 0 < lam' j)).card < s := by
      rw [← hs]
      refine lt_of_le_of_lt (Finset.card_le_card (t := (Finset.univ.filter (fun j => 0 < lam j)).erase j0)
        ?_) ?_
      · intro j hj
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, lam'] at hj
        refine Finset.mem_erase.2 ⟨?_, ?_⟩
        · intro hjj
          rw [hjj, ite_eq_left ((hmemW j0).2 hj0)] at hj
          linarith
        · simp only [Finset.mem_filter, Finset.mem_univ, true_and]
          split_ifs at hj with h
          · exact (hmemW j).1 h
          · linarith
      · exact Finset.card_erase_lt_of_mem hj0W
    have hlev' : ∀ t : ℝ, 0 < t → (∃ j, t ≤ lam' j) →
        Finset.univ.filter (fun j => t ≤ lam' j) ∈ C := by
      intro t ht hne
      have heq : ∀ j, t ≤ lam' j ↔ t + t0 ≤ lam j := fun j => by
        simp only [lam']
        split_ifs with h
        · constructor <;> intro <;> linarith
        · rw [hzero j h]
          constructor <;> intro <;> linarith
      have hf : Finset.univ.filter (fun j => t ≤ lam' j) = Finset.univ.filter (fun j => t + t0 ≤ lam j) := by
        ext j; simp [heq j]
      rw [hf]
      obtain ⟨j, hj⟩ := hne
      exact hlev (t + t0) (by linarith) ⟨j, (heq j).1 hj⟩
    obtain ⟨ν', hν'0, hν'⟩ := ih _ hlt lam' rfl h0' hlev'
    refine ⟨fun V => ν' V + if V = W then t0 * W.card else 0, fun V => ?_, fun j => ?_⟩
    · have := hν'0 V
      dsimp only
      split_ifs
      · positivity
      · linarith
    · have hWcard : (W.card : ℝ) ≠ 0 := by exact_mod_cast hWne.card_pos.ne'
      have e1 : lam j = lam' j + if j ∈ W then t0 else 0 := by simp only [lam']; ring
      rw [e1, hν' j]
      simp only [add_mul, Finset.sum_add_distrib, ite_mul, zero_mul]
      rw [Finset.sum_ite_eq' C W, ite_eq_left hWC]
      congr 1
      split_ifs
      · field_simp
      · simp
  · push Not at hpos
    refine ⟨fun _ => 0, fun _ => le_refl _, fun j => ?_⟩
    simp only [zero_mul, Finset.sum_const_zero]
    linarith [hpos j, h0 j]

/-- Coordinates of points of `hullOf a C`: every nonempty upper level set is in `C`. -/
private lemma level_of_mem {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {C : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) {x : Fin n → ℝ} (hx : x ∈ hullOf a C)
    (lam : Fin (m + 1) → ℝ) (hl1 : ∑ j, lam j = 1) (hlx : x = ∑ j, lam j • a j)
    (t : ℝ) (ht : 0 < t) (hne : ∃ j, t ≤ lam j) :
    Finset.univ.filter (fun j => t ≤ lam j) ∈ C := by
  classical
  obtain ⟨k, W, hW, himg, -, hhull, -, -⟩ := flag_data ha hC
  rw [hhull] at hx
  obtain ⟨μ, hμ1, hμ0, hμx⟩ := hx
  have hWC : ∀ i, W i ∈ C := fun i => by
    rw [← himg]; exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
  have hx2 : x = ∑ j, (∑ i, μ i * (if j ∈ W i then (((W i).card : ℝ))⁻¹ else 0)) • a j := by
    rw [hμx, ← sum_bc]; rfl
  have hs2 : ∑ j, (∑ i, μ i * (if j ∈ W i then (((W i).card : ℝ))⁻¹ else 0)) = 1 := by
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, cw_sum_I7_3_App_thm2 (hC.2.1 _ (hWC _)), mul_one]
    exact hμ1
  have hcoef := coeff_eq_of_lin ha (hlx.symm.trans hx2) (hl1.trans hs2.symm)
  have hcomp : ∀ i i', W i ⊆ W i' ∨ W i' ⊆ W i := fun i i' => hC.2.2 _ (hWC i) _ (hWC i')
  obtain ⟨i, hi⟩ := level_of_comb W hcomp (fun i => μ i * (((W i).card : ℝ))⁻¹)
    (fun i => mul_nonneg (hμ0 i) (by positivity)) lam
    (fun j => by rw [congrFun hcoef j]; simp only [mul_ite, mul_zero]) t ht hne
  rw [hi]
  exact hWC i

/-- A point of the simplex all of whose nonempty upper level sets (of barycentric coordinates) lie in `C`
belongs to `hullOf a C`. -/
private lemma mem_of_level {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) {C : Finset (Finset (Fin (m + 1)))}
    (hCne : ∀ V ∈ C, V.Nonempty) (lam : Fin (m + 1) → ℝ) (h0 : ∀ j, 0 ≤ lam j) (h1 : ∑ j, lam j = 1)
    (hlev : ∀ t : ℝ, 0 < t → (∃ j, t ≤ lam j) → Finset.univ.filter (fun j => t ≤ lam j) ∈ C) :
    ∑ j, lam j • a j ∈ hullOf a C := by
  classical
  obtain ⟨ν, hν0, hν⟩ := comb_of_level C _ lam rfl h0 hlev
  have hx : ∑ j, lam j • a j = ∑ V ∈ C, ν V • bc a (id V) := by
    rw [sum_bc]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [hν j]
    rfl
  have hs : ∑ V ∈ C, ν V = 1 := by
    rw [← h1]
    simp only [hν]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun V hV => ?_
    rw [← Finset.mul_sum, cw_sum_I7_3_App_thm2 (hCne V hV), mul_one]
  rw [hx]
  exact (convex_convexHull ℝ _).sum_mem (fun V _ => hν0 V) hs
    (fun V hV => subset_convexHull ℝ _ ⟨V, hV, rfl⟩)

private lemma coords_of_mem {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} {x : Fin n → ℝ}
    (hx : x ∈ simplexSpan a) :
    ∃ lam : Fin (m + 1) → ℝ, (∀ j, 0 ≤ lam j) ∧ ∑ j, lam j = 1 ∧ x = ∑ j, lam j • a j := by
  obtain ⟨t, h1, h0, hx⟩ := hx
  exact ⟨t, h0, h1, hx⟩

private lemma hullOf_inter {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {C D : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) (hD : IsFlag D) :
    hullOf a C ∩ hullOf a D = hullOf a (C ∩ D) := by
  classical
  apply Set.Subset.antisymm
  · rintro x ⟨hxC, hxD⟩
    obtain ⟨lam, h0, h1, hx⟩ := coords_of_mem (hullOf_subset a hC.2.1 hxC)
    rw [hx]
    refine mem_of_level a (fun V hV => hC.2.1 V (Finset.mem_inter.1 hV).1) lam h0 h1
      fun t ht hne => Finset.mem_inter.2 ⟨?_, ?_⟩
    · exact level_of_mem ha hC hxC lam h1 hx t ht hne
    · exact level_of_mem ha hD hxD lam h1 hx t ht hne
  · exact Set.subset_inter
      (convexHull_mono (Set.image_mono (by exact_mod_cast Finset.inter_subset_left)))
      (convexHull_mono (Set.image_mono (by exact_mod_cast Finset.inter_subset_right)))

/-- Every point of the simplex lies in some `hullOf a C`. -/
private lemma exists_flag_mem {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) {x : Fin n → ℝ}
    (hx : x ∈ simplexSpan a) : ∃ C : Finset (Finset (Fin (m + 1))), IsFlag C ∧ x ∈ hullOf a C := by
  classical
  obtain ⟨lam, h0, h1, rfl⟩ := coords_of_mem hx
  let C : Finset (Finset (Fin (m + 1))) := (Finset.univ.filter (fun j => 0 < lam j)).image
    (fun j => Finset.univ.filter (fun l => lam j ≤ lam l))
  have hpos : ∃ j, 0 < lam j := by
    by_contra h
    push Not at h
    have : ∑ j, lam j ≤ 0 := Finset.sum_nonpos fun j _ => h j
    linarith
  have hflag : IsFlag C := by
    refine ⟨?_, ?_, ?_⟩
    · obtain ⟨j, hj⟩ := hpos
      exact ⟨_, Finset.mem_image_of_mem _ (by simpa using hj)⟩
    · simp only [C, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
      rintro _ ⟨j, _, rfl⟩
      exact ⟨j, by simp⟩
    · simp only [C, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
      rintro _ ⟨j, _, rfl⟩ _ ⟨j', _, rfl⟩
      rcases le_total (lam j) (lam j') with h | h
      · right; intro l hl; simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hl ⊢; linarith
      · left; intro l hl; simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hl ⊢; linarith
  refine ⟨C, hflag, mem_of_level a hflag.2.1 lam h0 h1 fun t ht hne => ?_⟩
  obtain ⟨j1, hj1⟩ := hne
  obtain ⟨j0, hj0U, hmin⟩ := (Finset.univ.filter (fun j => t ≤ lam j)).exists_min_image lam
    ⟨j1, by simpa using hj1⟩
  have hj0 : t ≤ lam j0 := by simpa using hj0U
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hmin
  have : Finset.univ.filter (fun j => t ≤ lam j) = Finset.univ.filter (fun l => lam j0 ≤ lam l) := by
    ext l
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact ⟨fun h => hmin l h, fun h => le_trans hj0 h⟩
  rw [this]
  exact Finset.mem_image_of_mem _ (by simp only [Finset.mem_filter, Finset.mem_univ, true_and]; linarith)

/-- `bc a` is injective on nonempty vertex sets. -/
private lemma bc_inj {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {V W : Finset (Fin (m + 1))} (hV : V.Nonempty) (hW : W.Nonempty) (h : bc a V = bc a W) : V = W := by
  have hc := coeff_eq_of_lin (c := fun j => if j ∈ V then ((V.card : ℝ))⁻¹ else 0)
    (d := fun j => if j ∈ W then ((W.card : ℝ))⁻¹ else 0) ha h ((cw_sum_I7_3_App_thm2 hV).trans (cw_sum_I7_3_App_thm2 hW).symm)
  ext j
  have hj := congrFun hc j
  have hVc : ((V.card : ℝ))⁻¹ ≠ 0 := inv_ne_zero (by exact_mod_cast hV.card_pos.ne')
  have hWc : ((W.card : ℝ))⁻¹ ≠ 0 := inv_ne_zero (by exact_mod_cast hW.card_pos.ne')
  by_cases h1 : j ∈ V <;> by_cases h2 : j ∈ W
  · simp [h1, h2]
  · rw [ite_eq_left h1, ite_eq_right h2] at hj; exact absurd hj hVc
  · rw [ite_eq_right h1, ite_eq_left h2] at hj; exact absurd hj.symm hWc
  · simp [h1, h2]

private lemma hullOf_inj {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {C D : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) (hD : IsFlag D) (h : hullOf a C = hullOf a D) :
    C = D := by
  obtain ⟨k, W, -, himg, hlin, hhull, -, -⟩ := flag_data ha hC
  obtain ⟨k', W', -, himg', hlin', hhull', -, -⟩ := flag_data ha hD
  have hr := range_eq_of_simplexSpan_eq hlin hlin' (hhull.symm.trans (h.trans hhull'))
  have e1 : Set.range W = ↑C := by rw [← himg, Finset.coe_image, Finset.coe_univ, Set.image_univ]
  have e2 : Set.range W' = ↑D := by rw [← himg', Finset.coe_image, Finset.coe_univ, Set.image_univ]
  rw [Set.range_comp, Set.range_comp, e1, e2] at hr
  ext V
  constructor
  · intro hV
    obtain ⟨W0, hW0, he⟩ : bc a V ∈ bc a '' ↑D := by rw [← hr]; exact ⟨V, hV, rfl⟩
    rw [← bc_inj ha (hD.2.1 _ hW0) (hC.2.1 _ hV) he]
    exact hW0
  · intro hV
    obtain ⟨W0, hW0, he⟩ : bc a V ∈ bc a '' ↑C := by rw [hr]; exact ⟨V, hV, rfl⟩
    rw [← bc_inj ha (hC.2.1 _ hW0) (hD.2.1 _ hV) he]
    exact hW0

/-- The simplex of a nonempty subflag is a face. -/
private lemma sub_face {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {C C' : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) (hsub : C' ⊆ C) (hne : C'.Nonempty) :
    IsFaceOf (hullOf a C') (hullOf a C) := by
  classical
  obtain ⟨k, W, -, himg, hlin, hhull, -, -⟩ := flag_data ha hC
  let E : Finset (Fin (k + 1)) := Finset.univ.filter (fun i => W i ∈ C')
  have hE : E.Nonempty := by
    obtain ⟨V, hV⟩ := hne
    have : V ∈ Finset.univ.image W := himg ▸ hsub hV
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 this
    exact ⟨i, by simpa [E] using hV⟩
  obtain ⟨k', hk'⟩ : ∃ k', E.card = k' + 1 := ⟨E.card - 1, by have := hE.card_pos; omega⟩
  refine ⟨k, bc a ∘ W, hlin, hhull, k', E.orderEmbOfFin hk', (E.orderEmbOfFin hk').injective, ?_⟩
  rw [simplexSpan_eq_convexHull, Set.range_comp, Finset.range_orderEmbOfFin, hullOf]
  congr 1
  ext p
  constructor
  · rintro ⟨V, hV, rfl⟩
    have : V ∈ Finset.univ.image W := himg ▸ hsub hV
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 this
    exact ⟨i, by simpa [E] using hV, rfl⟩
  · rintro ⟨i, hi, rfl⟩
    exact ⟨W i, by simpa [E] using hi, rfl⟩

/-- A face of the simplex of a flag is the simplex of a nonempty subflag. -/
private lemma face_sub {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {C : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) {F : Set (Fin n → ℝ)}
    (hF : IsFaceOf F (hullOf a C)) : ∃ C' ⊆ C, C'.Nonempty ∧ F = hullOf a C' := by
  classical
  obtain ⟨k, W, -, himg, hlin, hhull, -, -⟩ := flag_data ha hC
  obtain ⟨m3, a3, ha3, hS3, k3, e, -, hF3⟩ := hF
  have hr := range_eq_of_simplexSpan_eq ha3 hlin (hS3.symm.trans hhull)
  have e1 : Set.range W = ↑C := by rw [← himg, Finset.coe_image, Finset.coe_univ, Set.image_univ]
  rw [Set.range_comp, e1] at hr
  refine ⟨C.filter (fun V => bc a V ∈ Set.range (a3 ∘ e)), Finset.filter_subset _ _, ?_, ?_⟩
  · obtain ⟨V, hV, he⟩ : a3 (e 0) ∈ bc a '' ↑C := by rw [← hr]; exact ⟨e 0, rfl⟩
    exact ⟨V, Finset.mem_filter.2 ⟨hV, 0, he.symm⟩⟩
  · rw [hF3, simplexSpan_eq_convexHull, hullOf]
    congr 1
    ext p
    constructor
    · rintro ⟨l, rfl⟩
      obtain ⟨V, hV, he⟩ : a3 (e l) ∈ bc a '' ↑C := by rw [← hr]; exact ⟨e l, rfl⟩
      exact ⟨V, by simp only [Finset.coe_filter, Set.mem_ofPred_eq]; exact ⟨hV, l, he.symm⟩, he⟩
    · rintro ⟨V, hV, rfl⟩
      simp only [Finset.coe_filter, Set.mem_ofPred_eq] at hV
      exact hV.2

private lemma mem_P_iff {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    (T : Set (Fin n → ℝ)) :
    IsBarycentricSubdivisionSimplex (simplexSpan a) T ↔ ∃ C, IsFlag C ∧ T = hullOf a C := by
  constructor
  · exact chain_data ha
  · rintro ⟨C, hC, rfl⟩
    obtain ⟨-, -, -, -, -, -, h, -⟩ := flag_data ha hC
    exact h

private lemma dim_iff {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {C : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) (d : ℕ) :
    IsSimplexOfDim d (hullOf a C) ↔ C.card = d + 1 := by
  obtain ⟨k, W, -, -, hlin, hhull, -, hcard⟩ := flag_data ha hC
  constructor
  · rintro ⟨a', ha', h⟩
    rw [hcard, dim_eq_of_simplexSpan_eq hlin ha' (hhull.symm.trans h)]
  · intro h
    obtain rfl : k = d := by omega
    exact ⟨bc a ∘ W, hlin, hhull⟩

/-- Engelking 7.3.App.thm2. The family of all simplexes `b(S₀)b(S₁)…b(S_k)` built from chains of faces of a simplex
`S` is a simplicial subdivision of `S`. -/
theorem barycentricSubdivision_isSimplicialSubdivision {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) :
    IsSimplicialSubdivision (simplexSpan a)
      {T | IsBarycentricSubdivisionSimplex (simplexSpan a) T} := by
  classical
  refine ⟨⟨m, a, ha, rfl⟩, ?_, ?_, ?_, ?_, ?_⟩
  · -- finitely many flags
    refine (Set.finite_range (fun C : Finset (Finset (Fin (m + 1))) => hullOf a C)).subset ?_
    intro T hT
    obtain ⟨C, -, rfl⟩ := (mem_P_iff ha T).1 hT
    exact ⟨C, rfl⟩
  · intro T hT
    obtain ⟨C, hC, rfl⟩ := (mem_P_iff ha T).1 hT
    obtain ⟨k, W, -, -, hlin, hhull, -, -⟩ := flag_data ha hC
    exact ⟨k, bc a ∘ W, hlin, hhull⟩
  · -- the simplexes cover `S`
    apply Set.Subset.antisymm
    · rintro x ⟨T, hT, hxT⟩
      obtain ⟨C, hC, rfl⟩ := (mem_P_iff ha T).1 hT
      exact hullOf_subset a hC.2.1 hxT
    · intro x hx
      obtain ⟨C, hC, hxC⟩ := exists_flag_mem a hx
      exact ⟨hullOf a C, (mem_P_iff ha _).2 ⟨C, hC, rfl⟩, hxC⟩
  · -- two simplexes meet in a common face
    intro T hT T' hT'
    obtain ⟨C, hC, rfl⟩ := (mem_P_iff ha T).1 hT
    obtain ⟨D, hD, rfl⟩ := (mem_P_iff ha T').1 hT'
    rw [hullOf_inter ha hC hD]
    by_cases hCD : (C ∩ D).Nonempty
    · exact Or.inr ⟨sub_face ha hC Finset.inter_subset_left hCD,
        sub_face ha hD Finset.inter_subset_right hCD⟩
    · left
      rw [Finset.not_nonempty_iff_eq_empty] at hCD
      simp [hullOf, hCD]
  · -- faces of members are members
    intro T hT F hF
    obtain ⟨C, hC, rfl⟩ := (mem_P_iff ha T).1 hT
    obtain ⟨C', hsub, hne, rfl⟩ := face_sub ha hC hF
    exact (mem_P_iff ha _).2 ⟨C', flag_mono hC hsub hne, rfl⟩

/-- Adding a set to a flag. -/
private lemma flag_insert {m : ℕ} {C : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C)
    {X : Finset (Fin (m + 1))} (hX : X.Nonempty) (hcomp : ∀ V ∈ C, V ⊆ X ∨ X ⊆ V) :
    IsFlag (insert X C) := by
  refine ⟨Finset.insert_nonempty _ _, ?_, ?_⟩
  · intro V hV
    rcases Finset.mem_insert.1 hV with rfl | hV
    · exact hX
    · exact hC.2.1 V hV
  · intro V hV W hW
    rcases Finset.mem_insert.1 hV with hVX | hV' <;> rcases Finset.mem_insert.1 hW with hWX | hW'
    · rw [hVX, hWX]; exact Or.inl subset_rfl
    · rw [hVX]; exact (hcomp W hW').symm
    · rw [hWX]; exact hcomp V hV'
    · exact hC.2.2 V hV' W hW'

/-- A flag of `m` sets in an `(m+1)`-element set containing the whole set extends to a flag of `m+1` sets in
exactly two ways. -/
private lemma two_extensions {m : ℕ} (C : Finset (Finset (Fin (m + 1)))) (hC : IsFlag C)
    (huniv : Finset.univ ∈ C) (hcard : C.card = m) :
    ∃ X₁ X₂ : Finset (Fin (m + 1)), X₁ ≠ X₂ ∧ X₁ ∉ C ∧ X₂ ∉ C ∧ IsFlag (insert X₁ C) ∧
      IsFlag (insert X₂ C) ∧ ∀ X, X ∉ C → IsFlag (insert X C) → X = X₁ ∨ X = X₂ := by
  classical
  have hcinj : ∀ V ∈ C, ∀ W ∈ C, V.card = W.card → V = W := fun V hV W hW h =>
    Finset.eq_of_subset_of_card_le (flag_sub hC hV hW h.le) h.ge
  set img := C.image Finset.card with himgdef
  have himg : img.card = m := by
    rw [Finset.card_image_of_injOn (fun V hV W hW h => hcinj V hV W hW h), hcard]
  have hrange : ∀ V ∈ C, 1 ≤ V.card ∧ V.card ≤ m + 1 := fun V hV =>
    ⟨(hC.2.1 V hV).card_pos, by simpa using Finset.card_le_univ V⟩
  have himgsub : img ⊆ Finset.Icc 1 (m + 1) := by
    intro c hc
    obtain ⟨V, hV, rfl⟩ := Finset.mem_image.1 hc
    exact Finset.mem_Icc.2 (hrange V hV)
  have htop : m + 1 ∈ img := Finset.mem_image.2 ⟨Finset.univ, huniv, by simp⟩
  -- the missing cardinality
  obtain ⟨s, hs1, hsm, hsimg⟩ : ∃ s, 1 ≤ s ∧ s ≤ m ∧ s ∉ img := by
    by_contra hcon
    push Not at hcon
    have : Finset.Icc 1 (m + 1) ⊆ img := by
      intro c hc
      rcases Finset.mem_Icc.1 hc with ⟨h1, h2⟩
      rcases Nat.lt_or_ge c (m + 1) with h | h
      · exact hcon c h1 (by omega)
      · rw [show c = m + 1 by omega]; exact htop
    have := Finset.card_le_card this
    rw [Nat.card_Icc, himg] at this
    omega
  have huniq : ∀ s', 1 ≤ s' → s' ≤ m + 1 → s' ∉ img → s' = s := by
    intro s' h1 h2 hs'
    by_contra hne
    have : img ⊆ ((Finset.Icc 1 (m + 1)).erase s).erase s' := by
      intro c hc
      refine Finset.mem_erase.2 ⟨fun h => hs' (h ▸ hc), Finset.mem_erase.2 ⟨fun h => hsimg (h ▸ hc),
        himgsub hc⟩⟩
    have := Finset.card_le_card this
    rw [Finset.card_erase_of_mem (Finset.mem_erase.2 ⟨hne, Finset.mem_Icc.2 ⟨h1, h2⟩⟩),
      Finset.card_erase_of_mem (Finset.mem_Icc.2 ⟨hs1, by omega⟩), Nat.card_Icc, himg] at this
    omega
  have hin : ∀ c, 1 ≤ c → c ≤ m + 1 → c ≠ s → ∃ V ∈ C, V.card = c := fun c h1 h2 hc => by
    by_contra hno
    exact hc (huniq c h1 h2 (fun h => hno (by simpa [himgdef] using h)))
  obtain ⟨A, hA, hAc⟩ := hin (s + 1) (by omega) (by omega) (by omega)
  have hAsup : ∀ V ∈ C, s < V.card → A ⊆ V := fun V hV h => flag_sub hC hA hV (by omega)
  obtain ⟨B, hBc, hBA, hBsub, hBX⟩ : ∃ B : Finset (Fin (m + 1)), B.card = s - 1 ∧ B ⊆ A ∧
      (∀ V ∈ C, V.card < s → V ⊆ B) ∧
      ∀ X : Finset (Fin (m + 1)), (∀ V ∈ C, V ⊆ X ∨ X ⊆ V) → X.card = s → B ⊆ X := by
    by_cases hs : s = 1
    · refine ⟨∅, by simp [hs], Finset.empty_subset _, fun V hV h => ?_, fun _ _ _ => Finset.empty_subset _⟩
      have := (hrange V hV).1
      omega
    · obtain ⟨B, hB, hBc⟩ := hin (s - 1) (by omega) (by omega) (by omega)
      refine ⟨B, hBc, flag_sub hC hB hA (by omega), fun V hV h => flag_sub hC hV hB (by omega),
        fun X hX hXc => ?_⟩
      rcases hX B hB with h | h
      · exact h
      · have := Finset.card_le_card h
        omega
  have hAB : (A \ B).card = 2 := by
    rw [Finset.card_sdiff_of_subset hBA, hAc, hBc]
    omega
  obtain ⟨u, v, huv, hABuv⟩ := Finset.card_eq_two.1 hAB
  have hu : u ∈ A ∧ u ∉ B := Finset.mem_sdiff.1 (by rw [hABuv]; simp)
  have hv : v ∈ A ∧ v ∉ B := Finset.mem_sdiff.1 (by rw [hABuv]; simp)
  -- a set of the missing cardinality between `B` and `A` extends the flag
  have hgood : ∀ X : Finset (Fin (m + 1)), B ⊆ X → X ⊆ A → X.card = s → X ∉ C ∧ IsFlag (insert X C) := by
    intro X hBX' hXA hXc
    refine ⟨fun hX => hsimg (Finset.mem_image.2 ⟨X, hX, hXc⟩), flag_insert hC
      (Finset.card_pos.1 (by omega)) fun V hV => ?_⟩
    have hVs : V.card ≠ s := fun h => hsimg (Finset.mem_image.2 ⟨V, hV, h⟩)
    rcases Nat.lt_or_gt_of_ne hVs with h | h
    · exact Or.inl ((hBsub V hV h).trans hBX')
    · exact Or.inr (hXA.trans (hAsup V hV h))
  have hcardins : ∀ w, w ∉ B → (insert w B).card = s := fun w hw => by
    rw [Finset.card_insert_of_notMem hw, hBc]
    omega
  obtain ⟨h1C, h1F⟩ := hgood (insert u B) (Finset.subset_insert _ _)
    (Finset.insert_subset hu.1 hBA) (hcardins u hu.2)
  obtain ⟨h2C, h2F⟩ := hgood (insert v B) (Finset.subset_insert _ _)
    (Finset.insert_subset hv.1 hBA) (hcardins v hv.2)
  refine ⟨insert u B, insert v B, ?_, h1C, h2C, h1F, h2F, ?_⟩
  · intro h
    have : u ∈ insert v B := h ▸ Finset.mem_insert_self u B
    rcases Finset.mem_insert.1 this with h' | h'
    · exact huv h'
    · exact hu.2 h'
  · intro X hXC hXF
    have hcomp : ∀ V ∈ C, V ⊆ X ∨ X ⊆ V := fun V hV =>
      hXF.2.2 V (Finset.mem_insert_of_mem hV) X (Finset.mem_insert_self _ _)
    have hXimg : X.card ∉ img := by
      intro h
      obtain ⟨V, hV, hVc⟩ := Finset.mem_image.1 h
      rcases hcomp V hV with h' | h'
      · exact hXC (Finset.eq_of_subset_of_card_le h' hVc.ge ▸ hV)
      · exact hXC ((Finset.eq_of_subset_of_card_le h' hVc.le).symm ▸ hV)
    have hXne : X.Nonempty := hXF.2.1 X (Finset.mem_insert_self _ _)
    have hXc : X.card = s := huniq _ hXne.card_pos (by simpa using Finset.card_le_univ X) hXimg
    have hBX' := hBX X hcomp hXc
    have hXA : X ⊆ A := by
      rcases hcomp A hA with h | h
      · have := Finset.card_le_card h
        omega
      · exact h
    have hXB : (X \ B).card = 1 := by
      rw [Finset.card_sdiff_of_subset hBX', hXc, hBc]
      omega
    obtain ⟨w, hw⟩ := Finset.card_eq_one.1 hXB
    have hwX : w ∈ X \ B := by rw [hw]; exact Finset.mem_singleton_self w
    have hXeq : X = insert w B := by
      ext y
      constructor
      · intro hy
        by_cases hyB : y ∈ B
        · exact Finset.mem_insert_of_mem hyB
        · have : y ∈ X \ B := Finset.mem_sdiff.2 ⟨hy, hyB⟩
          rw [hw] at this
          rw [Finset.mem_singleton.1 this]
          exact Finset.mem_insert_self _ _
      · intro hy
        rcases Finset.mem_insert.1 hy with rfl | hy
        · exact (Finset.mem_sdiff.1 hwX).1
        · exact hBX' hy
    have hwAB : w ∈ A \ B := Finset.mem_sdiff.2 ⟨hXA (Finset.mem_sdiff.1 hwX).1, (Finset.mem_sdiff.1 hwX).2⟩
    rw [hABuv] at hwAB
    rcases Finset.mem_insert.1 hwAB with rfl | hw'
    · exact Or.inl hXeq
    · rw [Finset.mem_singleton.1 hw'] at hXeq
      exact Or.inr hXeq

/-- Engelking 7.3.App.thm2. Let `m ≥ 1`. In the barycentric subdivision of an `m`-simplex `S`, an `(m-1)`-simplex `T`
that is not contained in any `(m-1)`-dimensional face of `S` is a face of exactly two `m`-simplexes of the subdivision. -/
theorem barycentricSubdivision_face_two_of_not_subset_facet {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) (hm : 1 ≤ m) (T : Set (Fin n → ℝ))
    (hT : IsBarycentricSubdivisionSimplex (simplexSpan a) T) (hTdim : IsSimplexOfDim (m - 1) T)
    (hnot : ¬ ∃ F : Set (Fin n → ℝ), IsFaceOf F (simplexSpan a) ∧ IsSimplexOfDim (m - 1) F ∧ T ⊆ F) :
    ∃ R₁ R₂ : Set (Fin n → ℝ), R₁ ≠ R₂ ∧
      (IsBarycentricSubdivisionSimplex (simplexSpan a) R₁ ∧ IsSimplexOfDim m R₁ ∧ IsFaceOf T R₁) ∧
      (IsBarycentricSubdivisionSimplex (simplexSpan a) R₂ ∧ IsSimplexOfDim m R₂ ∧ IsFaceOf T R₂) ∧
      ∀ R : Set (Fin n → ℝ), IsBarycentricSubdivisionSimplex (simplexSpan a) R → IsSimplexOfDim m R →
        IsFaceOf T R → R = R₁ ∨ R = R₂ := by
  classical
  obtain ⟨m0, rfl⟩ : ∃ m0, m = m0 + 1 := ⟨m - 1, by omega⟩
  simp only [Nat.add_sub_cancel] at hTdim hnot
  obtain ⟨C, hC, rfl⟩ := (mem_P_iff ha T).1 hT
  have hCcard : C.card = m0 + 1 := (dim_iff ha hC m0).1 hTdim
  -- the chain of `T` starts with `S` itself, since `T` lies in no facet
  have huniv : Finset.univ ∈ C := by
    by_contra hu
    obtain ⟨M, hM, hmax⟩ := C.exists_max_image Finset.card hC.1
    have hMne : M ≠ Finset.univ := fun h => hu (h ▸ hM)
    obtain ⟨j, hj⟩ : ∃ j, j ∉ M := by
      by_contra h
      push Not at h
      exact hMne (Finset.eq_univ_iff_forall.2 h)
    apply hnot
    refine ⟨simplexSpan (a ∘ j.succAbove),
      ⟨m0 + 1, a, ha, rfl, m0, j.succAbove, Fin.succAbove_right_injective, rfl⟩,
      ⟨a ∘ j.succAbove, linIndep_comp ha Fin.succAbove_right_injective, rfl⟩, ?_⟩
    rw [simplexSpan_eq_convexHull, Set.range_comp, Fin.range_succAbove]
    refine convexHull_min ?_ (convex_convexHull ℝ _)
    rintro _ ⟨V, hV, rfl⟩
    refine convexHull_mono (Set.image_mono ?_) (bc_mem_hull a (hC.2.1 V hV))
    intro l hl hlj
    apply hj
    rw [← Set.mem_singleton_iff.1 hlj]
    exact flag_sub hC hV hM (hmax V hV) hl
  obtain ⟨X₁, X₂, h12, h1C, h2C, h1F, h2F, huniq⟩ := two_extensions C hC huniv hCcard
  have hR : ∀ X, X ∉ C → IsFlag (insert X C) →
      IsBarycentricSubdivisionSimplex (simplexSpan a) (hullOf a (insert X C)) ∧
      IsSimplexOfDim (m0 + 1) (hullOf a (insert X C)) ∧ IsFaceOf (hullOf a C) (hullOf a (insert X C)) :=
    fun X hX hF => ⟨(mem_P_iff ha _).2 ⟨_, hF, rfl⟩,
      (dim_iff ha hF _).2 (by rw [Finset.card_insert_of_notMem hX, hCcard]),
      sub_face ha hF (Finset.subset_insert _ _) hC.1⟩
  refine ⟨hullOf a (insert X₁ C), hullOf a (insert X₂ C), ?_, hR X₁ h1C h1F, hR X₂ h2C h2F, ?_⟩
  · intro h
    have h' := hullOf_inj ha h1F h2F h
    have hx : X₁ ∈ insert X₂ C := h' ▸ Finset.mem_insert_self X₁ C
    rcases Finset.mem_insert.1 hx with h'' | h''
    · exact h12 h''
    · exact h1C h''
  · intro R hRP hRdim hTR
    obtain ⟨D, hD, rfl⟩ := (mem_P_iff ha R).1 hRP
    have hDcard : D.card = m0 + 1 + 1 := (dim_iff ha hD _).1 hRdim
    obtain ⟨C', hC'sub, hC'ne, hCC'⟩ := face_sub ha hD hTR
    have hCeq : C = C' := hullOf_inj ha hC (flag_mono hD hC'sub hC'ne) hCC'
    rw [← hCeq] at hC'sub
    have hdiff : (D \ C).card = 1 := by
      rw [Finset.card_sdiff_of_subset hC'sub, hDcard, hCcard]
      omega
    obtain ⟨X, hX⟩ := Finset.card_eq_one.1 hdiff
    have hXD : X ∈ D \ C := hX ▸ Finset.mem_singleton_self X
    have hDeq : D = insert X C := by
      ext V
      constructor
      · intro hV
        by_cases hVC : V ∈ C
        · exact Finset.mem_insert_of_mem hVC
        · have : V ∈ D \ C := Finset.mem_sdiff.2 ⟨hV, hVC⟩
          rw [hX, Finset.mem_singleton] at this
          rw [this]
          exact Finset.mem_insert_self _ _
      · intro hV
        rcases Finset.mem_insert.1 hV with hVX | hV'
        · rw [hVX]; exact (Finset.mem_sdiff.1 hXD).1
        · exact hC'sub hV'
    rw [hDeq] at hD ⊢
    rcases huniq X (Finset.mem_sdiff.1 hXD).2 hD with h | h
    · rw [h]; exact Or.inl rfl
    · rw [h]; exact Or.inr rfl

end Engelking

end I7_3_App_thm2

section I7_3_App_ineq_13

open Set Topology
namespace Engelking

/-- The Euclidean distance is the distance of the corresponding points of `EuclideanSpace ℝ (Fin n)`. -/
private lemma euclideanDist_eq_dist_toLp_I7_3_App_ineq_13 {n : ℕ} (x y : Fin n → ℝ) :
    euclideanDist x y = dist (WithLp.toLp 2 x : EuclideanSpace ℝ (Fin n)) (WithLp.toLp 2 y) := by
  rw [EuclideanSpace.dist_eq]
  unfold euclideanDist
  congr 1
  simp [Real.dist_eq, sq_abs]

/-- Engelking 7.3.App.ineq-13. For a simplex spanned by linearly independent vertices `a₀, …, a_m` in `ℝⁿ`,
a point `x` with barycentric coordinates `λ₀, …, λ_m` and an arbitrary point `y` of `ℝⁿ`, the Euclidean
distance from `x` to `y` is at most the largest of the Euclidean distances from the vertices to `y`. -/
theorem euclideanDist_le_sup_vertices_of_barycentricCoordsOf {n m : ℕ}
    (a : Fin (m + 1) → (Fin n → ℝ)) (ha : IsLinIndepPoints a)
    (x : Fin n → ℝ) (lam : Fin (m + 1) → ℝ) (hlam : IsBarycentricCoordsOf a x lam)
    (y : Fin n → ℝ) :
    euclideanDist x y ≤ Finset.univ.sup' Finset.univ_nonempty (fun j => euclideanDist (a j) y) := by
  -- Linear independence is not needed for this estimate.
  have _ha := ha
  set M : ℝ := Finset.univ.sup' Finset.univ_nonempty (fun j => euclideanDist (a j) y) with hM
  have hx : (WithLp.toLp 2 x : EuclideanSpace ℝ (Fin n)) = ∑ j, lam j • WithLp.toLp 2 (a j) := by
    rw [hlam.2.2]
    simp
  have hY : (WithLp.toLp 2 y : EuclideanSpace ℝ (Fin n)) = ∑ j, lam j • WithLp.toLp 2 y := by
    rw [← Finset.sum_smul, hlam.1, one_smul]
  have key : (WithLp.toLp 2 x : EuclideanSpace ℝ (Fin n)) - WithLp.toLp 2 y
      = ∑ j, lam j • (WithLp.toLp 2 (a j) - WithLp.toLp 2 y) := by
    rw [hx]
    simp only [smul_sub, Finset.sum_sub_distrib]
    rw [← hY]
  have hle : ∀ j, euclideanDist (a j) y ≤ M := fun j =>
    Finset.le_sup' (fun j => euclideanDist (a j) y) (Finset.mem_univ j)
  rw [euclideanDist_eq_dist_toLp_I7_3_App_ineq_13, dist_eq_norm, key]
  calc ‖∑ j, lam j • (WithLp.toLp 2 (a j) - WithLp.toLp 2 y)‖
      ≤ ∑ j, ‖lam j • (WithLp.toLp 2 (a j) - WithLp.toLp 2 y)‖ := norm_sum_le _ _
    _ = ∑ j, lam j * ‖WithLp.toLp 2 (a j) - WithLp.toLp 2 y‖ := by
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [norm_smul, Real.norm_of_nonneg (hlam.2.1 j)]
    _ ≤ ∑ j, lam j * M := by
        refine Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left ?_ (hlam.2.1 j)
        rw [← dist_eq_norm, ← euclideanDist_eq_dist_toLp_I7_3_App_ineq_13]
        exact hle j
    _ = M := by rw [← Finset.sum_mul, hlam.1, one_mul]

end Engelking

end I7_3_App_ineq_13

section I7_3_App_lemma1

open Set Topology
namespace Engelking

/-- The Euclidean distance is the distance of the `L²` space `EuclideanSpace` after the canonical identification. -/
private theorem euclideanDist_eq_dist_toLp_I7_3_App_lemma1 {n : ℕ} (x y : Fin n → ℝ) :
    euclideanDist x y = dist (WithLp.toLp 2 x : EuclideanSpace ℝ (Fin n)) (WithLp.toLp 2 y) := by
  rw [EuclideanSpace.dist_eq, euclideanDist]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  simp [Real.dist_eq, sq_abs]

/-- The Euclidean distance is symmetric. -/
private theorem euclideanDist_comm' {n : ℕ} (x y : Fin n → ℝ) :
    euclideanDist x y = euclideanDist y x := by
  rw [euclideanDist_eq_dist_toLp_I7_3_App_lemma1, euclideanDist_eq_dist_toLp_I7_3_App_lemma1, dist_comm]

/-- Every vertex `a j` lies in the simplex it spans. -/
private theorem vertex_mem_simplexSpan {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (j : Fin (m + 1)) :
    a j ∈ simplexSpan a :=
  ⟨fun k => if k = j then 1 else 0, by simp, fun k => by by_cases h : k = j <;> simp [h],
    by simp [ite_smul]⟩

/-- A point of the simplex is no farther from `y` than the farthest vertex (the book's inequality (13)). -/
private theorem euclideanDist_le_of_mem_simplexSpan {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    {x : Fin n → ℝ} (hx : x ∈ simplexSpan a) (y : Fin n → ℝ) (R : ℝ)
    (h : ∀ j, euclideanDist (a j) y ≤ R) : euclideanDist x y ≤ R := by
  obtain ⟨t, ht1, ht0, rfl⟩ := hx
  rw [euclideanDist_eq_dist_toLp_I7_3_App_lemma1]
  have hmem : ∀ j ∈ (Finset.univ : Finset (Fin (m + 1))),
      (WithLp.toLp 2 (a j) : EuclideanSpace ℝ (Fin n)) ∈
        Metric.closedBall (WithLp.toLp 2 y : EuclideanSpace ℝ (Fin n)) R := by
    intro j _
    rw [Metric.mem_closedBall, ← euclideanDist_eq_dist_toLp_I7_3_App_lemma1]
    exact h j
  have hc := (convex_closedBall (WithLp.toLp 2 y : EuclideanSpace ℝ (Fin n)) R).sum_mem
    (z := fun j => (WithLp.toLp 2 (a j) : EuclideanSpace ℝ (Fin n)))
    (fun j _ => ht0 j) ht1 hmem
  have hsum : ∑ j, t j • (WithLp.toLp 2 (a j) : EuclideanSpace ℝ (Fin n)) =
      WithLp.toLp 2 (∑ j, t j • a j) := by
    simp [WithLp.toLp_sum]
  rw [Metric.mem_closedBall, hsum] at hc
  exact hc

/-- Engelking 7.3.App.lemma1. For linearly independent vertices `a₀, …, a_m` in `ℝⁿ`, the diameter of the
simplex `a₀a₁…a_m` (with respect to the Euclidean distance) equals the diameter of the set of its vertices. -/
theorem diamWith_euclideanDist_simplexSpan_eq_diamWith_range {n m : ℕ}
    (a : Fin (m + 1) → (Fin n → ℝ)) (ha : IsLinIndepPoints a) :
    diamWith euclideanDist (simplexSpan a) = diamWith euclideanDist (Set.range a) := by
  -- the argument does not need the linear independence of the vertices
  have _unused := ha
  have hbdd_range : BddAbove ((fun p : (Fin n → ℝ) × (Fin n → ℝ) => euclideanDist p.1 p.2) ''
      (Set.range a ×ˢ Set.range a)) :=
    (((Set.finite_range a).prod (Set.finite_range a)).image _).bddAbove
  -- every vertex pair is at most the diameter of the vertex set
  have hE : ∀ i j, euclideanDist (a i) (a j) ≤ diamWith euclideanDist (Set.range a) := fun i j =>
    le_csSup hbdd_range ⟨(a i, a j), ⟨mem_range_self i, mem_range_self j⟩, rfl⟩
  -- every pair of points of the simplex is at most the diameter of the vertex set
  have hkey : ∀ x ∈ simplexSpan a, ∀ y ∈ simplexSpan a,
      euclideanDist x y ≤ diamWith euclideanDist (Set.range a) := by
    intro x hx y hy
    refine euclideanDist_le_of_mem_simplexSpan a hx y _ fun j => ?_
    rw [euclideanDist_comm']
    refine le_trans (euclideanDist_le_of_mem_simplexSpan a hy (a j) _ fun i => ?_) le_rfl
    exact hE i j
  have hD_bdd : BddAbove ((fun p : (Fin n → ℝ) × (Fin n → ℝ) => euclideanDist p.1 p.2) ''
      (simplexSpan a ×ˢ simplexSpan a)) := by
    refine ⟨diamWith euclideanDist (Set.range a), ?_⟩
    rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩
    exact hkey _ hp1 _ hp2
  apply le_antisymm
  · unfold diamWith
    refine csSup_le ⟨euclideanDist (a 0) (a 0), ⟨(a 0, a 0),
      ⟨vertex_mem_simplexSpan a 0, vertex_mem_simplexSpan a 0⟩, rfl⟩⟩ ?_
    rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩
    exact hkey _ hp1 _ hp2
  · unfold diamWith
    refine csSup_le ⟨euclideanDist (a 0) (a 0), ⟨(a 0, a 0),
      ⟨mem_range_self 0, mem_range_self 0⟩, rfl⟩⟩ ?_
    rintro _ ⟨⟨x, y⟩, ⟨⟨i, rfl⟩, ⟨j, rfl⟩⟩, rfl⟩
    exact le_csSup hD_bdd ⟨(a i, a j), ⟨vertex_mem_simplexSpan a i, vertex_mem_simplexSpan a j⟩, rfl⟩

end Engelking

end I7_3_App_lemma1

section I7_3_App_lemma2

open Set Topology
namespace Engelking

/-! Helper lemmas (all private). -/

/-- The Euclidean distance is the distance of the corresponding points of `EuclideanSpace`. -/
private theorem lemma2_euclid_eq_dist {n : ℕ} (x y : Fin n → ℝ) :
    euclideanDist x y = dist (WithLp.toLp 2 x : EuclideanSpace ℝ (Fin n)) (WithLp.toLp 2 y) := by
  rw [EuclideanSpace.dist_eq, euclideanDist]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  simp [Real.dist_eq, sq_abs]

private theorem lemma2_euclid_comm {n : ℕ} (x y : Fin n → ℝ) :
    euclideanDist x y = euclideanDist y x := by
  rw [lemma2_euclid_eq_dist, lemma2_euclid_eq_dist, dist_comm]

private theorem lemma2_euclid_self {n : ℕ} (x : Fin n → ℝ) : euclideanDist x x = 0 := by
  unfold euclideanDist
  simp

private theorem lemma2_euclid_nonneg {n : ℕ} (x y : Fin n → ℝ) : 0 ≤ euclideanDist x y := by
  unfold euclideanDist
  exact Real.sqrt_nonneg _

private theorem lemma2_diam_nonneg {n : ℕ} (A : Set (Fin n → ℝ)) : 0 ≤ diamWith euclideanDist A := by
  unfold diamWith
  apply Real.sSup_nonneg
  rintro _ ⟨p, _, rfl⟩
  exact lemma2_euclid_nonneg _ _

/-- Every vertex `a j` lies in the simplex it spans. -/
private theorem lemma2_vertex_mem {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (j : Fin (m + 1)) :
    a j ∈ simplexSpan a :=
  ⟨fun k => if k = j then 1 else 0, by simp, fun k => by by_cases h : k = j <;> simp [h],
    by simp [ite_smul]⟩

/-- A point of a simplex is within `R` of `y` when all vertices are (convexity). -/
private theorem lemma2_dist_le_of_mem {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    {x : Fin n → ℝ} (hx : x ∈ simplexSpan a) (y : Fin n → ℝ) (R : ℝ)
    (h : ∀ j, euclideanDist (a j) y ≤ R) : euclideanDist x y ≤ R := by
  obtain ⟨t, ht1, ht0, rfl⟩ := hx
  rw [lemma2_euclid_eq_dist]
  have hmem : ∀ j ∈ (Finset.univ : Finset (Fin (m + 1))),
      (WithLp.toLp 2 (a j) : EuclideanSpace ℝ (Fin n)) ∈
        Metric.closedBall (WithLp.toLp 2 y : EuclideanSpace ℝ (Fin n)) R := by
    intro j _
    rw [Metric.mem_closedBall, ← lemma2_euclid_eq_dist]
    exact h j
  have hc := (convex_closedBall (WithLp.toLp 2 y : EuclideanSpace ℝ (Fin n)) R).sum_mem
    (z := fun j => (WithLp.toLp 2 (a j) : EuclideanSpace ℝ (Fin n)))
    (fun j _ => ht0 j) ht1 hmem
  have hsum : ∑ j, t j • (WithLp.toLp 2 (a j) : EuclideanSpace ℝ (Fin n)) =
      WithLp.toLp 2 (∑ j, t j • a j) := by
    simp [WithLp.toLp_sum]
  rw [Metric.mem_closedBall, hsum] at hc
  exact hc

/-- Pairwise bound on the vertices of a simplex gives the same bound on all of its points. -/
private theorem lemma2_dist_le_of_pairs {n m : ℕ} (b : Fin (m + 1) → (Fin n → ℝ)) (M : ℝ)
    (hb : ∀ i j, euclideanDist (b i) (b j) ≤ M) {x y : Fin n → ℝ} (hx : x ∈ simplexSpan b)
    (hy : y ∈ simplexSpan b) : euclideanDist x y ≤ M := by
  have h1 : ∀ j, euclideanDist (b j) y ≤ M := fun j => by
    rw [lemma2_euclid_comm (b j) y]
    exact lemma2_dist_le_of_mem b hy (b j) M (fun i => hb i j)
  exact lemma2_dist_le_of_mem b hx y M h1

/-- The distance of two points of a simplex is at most its diameter. -/
private theorem lemma2_dist_le_diam {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) {x y : Fin n → ℝ}
    (hx : x ∈ simplexSpan a) (hy : y ∈ simplexSpan a) :
    euclideanDist x y ≤ diamWith euclideanDist (simplexSpan a) := by
  have hM : ∀ i j, euclideanDist (a i) (a j) ≤ ∑ i', ∑ j', euclideanDist (a i') (a j') := by
    intro i j
    calc euclideanDist (a i) (a j)
        ≤ ∑ j', euclideanDist (a i) (a j') :=
          Finset.single_le_sum (f := fun j' => euclideanDist (a i) (a j'))
            (fun j' _ => lemma2_euclid_nonneg _ _) (Finset.mem_univ j)
      _ ≤ ∑ i', ∑ j', euclideanDist (a i') (a j') :=
          Finset.single_le_sum (f := fun i' => ∑ j', euclideanDist (a i') (a j'))
            (fun i' _ => Finset.sum_nonneg fun j' _ => lemma2_euclid_nonneg _ _) (Finset.mem_univ i)
  have hbdd : BddAbove ((fun p : (Fin n → ℝ) × (Fin n → ℝ) => euclideanDist p.1 p.2) ''
      (simplexSpan a ×ˢ simplexSpan a)) := by
    refine ⟨∑ i', ∑ j', euclideanDist (a i') (a j'), ?_⟩
    rintro _ ⟨⟨x', y'⟩, ⟨hx', hy'⟩, rfl⟩
    exact lemma2_dist_le_of_pairs a _ hM hx' hy'
  unfold diamWith
  exact le_csSup hbdd ⟨(x, y), ⟨hx, hy⟩, rfl⟩

/-- A simplex whose vertices are pairwise within `M` has diameter at most `M`. -/
private theorem lemma2_diam_le {n m : ℕ} (b : Fin (m + 1) → (Fin n → ℝ)) (M : ℝ) (hM : 0 ≤ M)
    (hb : ∀ i j, euclideanDist (b i) (b j) ≤ M) :
    diamWith euclideanDist (simplexSpan b) ≤ M := by
  unfold diamWith
  refine Real.sSup_le ?_ hM
  rintro _ ⟨⟨x, y⟩, ⟨hx, hy⟩, rfl⟩
  exact lemma2_dist_le_of_pairs b M hb hx hy

/-- If `x` is a convex combination of the vertices `w t` with weights `1/(d+1)`, then the distance from
`w s` to `x` is at most `d/(d+1)` times a bound `δ` for the distances from `w s` to the other vertices. -/
private theorem lemma2_bary_dist {n d : ℕ} (w : Fin (d + 1) → (Fin n → ℝ)) (s : Fin (d + 1)) (δ : ℝ)
    (hδ : ∀ t, euclideanDist (w t) (w s) ≤ δ) :
    euclideanDist (w s) (barycenterOf w) ≤ ((d : ℝ) / ((d : ℝ) + 1)) * δ := by
  have hsum : ∑ _t : Fin (d + 1), ((d : ℝ) + 1)⁻¹ = 1 := by
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    push_cast
    exact mul_inv_cancel₀ (by positivity)
  have hlam0 : 0 ≤ ((d : ℝ) + 1)⁻¹ := by positivity
  have hb : (WithLp.toLp 2 (barycenterOf w) : EuclideanSpace ℝ (Fin n)) =
      ∑ t, ((d : ℝ) + 1)⁻¹ • WithLp.toLp 2 (w t) := by
    simp [barycenterOf, WithLp.toLp_sum]
  have key : (WithLp.toLp 2 (barycenterOf w) : EuclideanSpace ℝ (Fin n))
      - WithLp.toLp 2 (w s)
      = ∑ t, ((d : ℝ) + 1)⁻¹ • (WithLp.toLp 2 (w t) - WithLp.toLp 2 (w s)) := by
    rw [hb]
    simp only [smul_sub, Finset.sum_sub_distrib, ← Finset.sum_smul, hsum, one_smul]
  rw [lemma2_euclid_eq_dist, dist_comm, dist_eq_norm, key]
  calc ‖∑ t, ((d : ℝ) + 1)⁻¹ • (WithLp.toLp 2 (w t) - WithLp.toLp 2 (w s))‖
      ≤ ∑ t, ‖((d : ℝ) + 1)⁻¹ • (WithLp.toLp 2 (w t) - WithLp.toLp 2 (w s))‖ := norm_sum_le _ _
    _ = ∑ t, ((d : ℝ) + 1)⁻¹ * euclideanDist (w t) (w s) :=
        Finset.sum_congr rfl fun t _ => by
          rw [norm_smul, Real.norm_of_nonneg hlam0, lemma2_euclid_eq_dist, dist_eq_norm]
    _ = ∑ t ∈ Finset.univ.erase s, ((d : ℝ) + 1)⁻¹ * euclideanDist (w t) (w s) := by
        rw [← Finset.add_sum_erase Finset.univ (fun t => ((d : ℝ) + 1)⁻¹ * euclideanDist (w t) (w s))
          (Finset.mem_univ s), lemma2_euclid_self, mul_zero, zero_add]
    _ ≤ ∑ _t ∈ Finset.univ.erase s, ((d : ℝ) + 1)⁻¹ * δ :=
        Finset.sum_le_sum fun t _ => mul_le_mul_of_nonneg_left (hδ t) hlam0
    _ = ((d : ℝ) / ((d : ℝ) + 1)) * δ := by
        rw [Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ s), Finset.card_univ,
          Fintype.card_fin, Nat.add_sub_cancel, nsmul_eq_mul, div_eq_mul_inv]
        ring

/-- The barycentre of a simplex lies in it. -/
private theorem lemma2_bary_mem {n g : ℕ} (w : Fin (g + 1) → (Fin n → ℝ)) :
    barycenterOf w ∈ simplexSpan w := by
  refine ⟨fun _ => ((g : ℝ) + 1)⁻¹, ?_, fun _ => by positivity, rfl⟩
  show ∑ _j : Fin (g + 1), ((g : ℝ) + 1)⁻¹ = 1
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  push_cast
  exact mul_inv_cancel₀ (by positivity)

private theorem lemma2_exists_pos {k : ℕ} (u : Fin (k + 1) → ℝ) (hu : ∑ i, u i = 1) :
    ∃ i, 0 < u i := by
  by_contra hneg
  have : ∑ i, u i ≤ 0 := Finset.sum_nonpos fun i _ =>
    le_of_not_gt fun h => hneg ⟨i, h⟩
  linarith

/-- Extreme-point property of a simplex: if a vertex `c j` of a linearly independent family is a convex
combination of points `x r` of the simplex, then every `x r` with positive weight equals `c j`. -/
private theorem lemma2_vertex_of_convex {n m k : ℕ} (c : Fin (m + 1) → (Fin n → ℝ))
    (hc : IsLinIndepPoints c) (j : Fin (m + 1)) (x : Fin (k + 1) → (Fin n → ℝ))
    (u : Fin (k + 1) → ℝ) (hu0 : ∀ r, 0 ≤ u r) (hu1 : ∑ r, u r = 1)
    (hx : ∀ r, x r ∈ simplexSpan c) (hcj : c j = ∑ r, u r • x r) :
    ∀ r, 0 < u r → x r = c j := by
  have hx' : ∀ r, ∃ t : Fin (m + 1) → ℝ, ∑ i, t i = 1 ∧ (∀ i, 0 ≤ t i) ∧
      x r = ∑ i, t i • c i := fun r => hx r
  choose t ht using hx'
  have e1 : ∑ i, (∑ r, u r * t r i) • c i = ∑ r, u r • x r := by
    simp only [Finset.sum_smul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun r _ => ?_
    rw [(ht r).2.2, Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [mul_smul]
  have e2 : ∑ i, (if i = j then (1 : ℝ) else 0) • c i = c j := by
    simp
  have s1 : ∑ i, ∑ r, u r * t r i = 1 := by
    rw [Finset.sum_comm, ← hu1]
    refine Finset.sum_congr rfl fun r _ => ?_
    rw [← Finset.mul_sum, (ht r).1, mul_one]
  have h1 : ∑ i, ((∑ r, u r * t r i) - (if i = j then (1 : ℝ) else 0)) • c i = 0 := by
    simp only [sub_smul, Finset.sum_sub_distrib]
    rw [e1, e2, ← hcj, sub_self]
  have h2 : ∑ i, ((∑ r, u r * t r i) - (if i = j then (1 : ℝ) else 0)) = 0 := by
    rw [Finset.sum_sub_distrib, s1]
    simp
  have hcoef : ∀ i, ∑ r, u r * t r i = if i = j then 1 else 0 := fun i =>
    sub_eq_zero.1 (hc (fun i => (∑ r, u r * t r i) - (if i = j then (1 : ℝ) else 0)) h1 h2 i)
  have hle1 : ∀ r', t r' j ≤ 1 := fun r' => by
    calc t r' j ≤ ∑ i, t r' i := Finset.single_le_sum (fun i _ => (ht r').2.1 i) (Finset.mem_univ j)
      _ = 1 := (ht r').1
  have hjj : ∑ r', u r' * t r' j = 1 := by
    have := hcoef j
    simpa using this
  have hsum0 : ∑ r', u r' * (1 - t r' j) = 0 := by
    simp only [mul_sub, mul_one, Finset.sum_sub_distrib, hjj, hu1, sub_self]
  intro r hr
  have hterm : u r * (1 - t r j) = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg
      (fun r' _ => mul_nonneg (hu0 r') (by linarith [hle1 r']))).1 hsum0 r (Finset.mem_univ r)
  have hrj : t r j = 1 := by
    have h0 : 1 - t r j = 0 := (mul_eq_zero.1 hterm).resolve_left hr.ne'
    linarith
  have hrest : ∑ i ∈ Finset.univ.erase j, t r i = 0 := by
    have h3 := Finset.add_sum_erase Finset.univ (t r) (Finset.mem_univ j)
    rw [(ht r).1, hrj] at h3
    linarith
  have hz : ∀ i ∈ Finset.univ.erase j, t r i = 0 := fun i hi =>
    (Finset.sum_eq_zero_iff_of_nonneg (fun i' _ => (ht r).2.1 i')).1 hrest i hi
  have hzero_sum : ∑ i ∈ Finset.univ.erase j, t r i • c i = 0 :=
    Finset.sum_eq_zero fun i hi => by rw [hz i hi, zero_smul]
  have hsplit : ∑ i, t r i • c i = t r j • c j + ∑ i ∈ Finset.univ.erase j, t r i • c i :=
    (Finset.add_sum_erase Finset.univ (fun i => t r i • c i) (Finset.mem_univ j)).symm
  rw [(ht r).2.2, hsplit, hzero_sum, add_zero, hrj, one_smul]

/-- The vertices of a face of a simplex `c` form a subfamily of `c`: a face lies in its simplex. -/
private theorem lemma2_comp_subset {n m k : ℕ} (c : Fin (m + 1) → (Fin n → ℝ))
    (e : Fin (k + 1) → Fin (m + 1)) :
    simplexSpan (c ∘ e) ⊆ simplexSpan c := by
  rintro x ⟨t, ht1, ht0, rfl⟩
  refine ⟨fun j => ∑ r, if e r = j then t r else 0, ?_, ?_, ?_⟩
  · rw [Finset.sum_comm]
    simpa using ht1
  · intro j
    exact Finset.sum_nonneg fun r _ => by
      by_cases h : e r = j <;> simp [h, ht0]
  · simp only [Finset.sum_smul, ite_smul, zero_smul]
    rw [Finset.sum_comm]
    simp [Finset.sum_ite_eq]

private theorem lemma2_face_subset {n : ℕ} {G S : Set (Fin n → ℝ)} (hG : IsFaceOf G S) : G ⊆ S := by
  obtain ⟨_, c, _, hSc, _, e, _, hGc⟩ := hG
  rw [hGc, hSc]
  exact lemma2_comp_subset c e

/-- A linearly independent family inside an `m`-simplex has at most `m + 1` members. -/
private theorem lemma2_card_le {n m d : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (w : Fin (d + 1) → (Fin n → ℝ)) (hw : IsLinIndepPoints w) (hwS : ∀ t, w t ∈ simplexSpan a) :
    d ≤ m := by
  have haff : AffineIndependent ℝ w := (isLinIndepPoints_iff_affineIndependent w).1 hw
  have h1 : d ≤ Module.finrank ℝ (vectorSpan ℝ (Set.range w)) :=
    (affineIndependent_iff_le_finrank_vectorSpan ℝ w (n := d) (Fintype.card_fin _)).1 haff
  have hmem : ∀ t, w t ∈ affineSpan ℝ (Set.range a) := fun t =>
    convexHull_subset_affineSpan (𝕜 := ℝ) (Set.range a)
      (by rw [← simplexSpan_eq_convexHull]; exact hwS t)
  have hle : affineSpan ℝ (Set.range w) ≤ affineSpan ℝ (Set.range a) :=
    affineSpan_le.2 (by rintro _ ⟨t, rfl⟩; exact hmem t)
  have hdir := AffineSubspace.direction_le hle
  rw [direction_affineSpan, direction_affineSpan] at hdir
  have h2 := Submodule.finrank_mono hdir
  have h3 : Module.finrank ℝ (vectorSpan ℝ (Set.range a)) ≤ m :=
    finrank_vectorSpan_range_le ℝ a (Fintype.card_fin _)
  omega

/-- The pairwise estimate for two faces `G ⊆ H` of the simplex with barycentres `p`, `q`. -/
private theorem lemma2_pair {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    {G H : Set (Fin n → ℝ)} (hGH : G ⊆ H) (hHS : H ⊆ simplexSpan a) (hG : IsFaceOf G (simplexSpan a))
    {p q : Fin n → ℝ} (hp : IsBarycenterOfSimplex G p) (hq : IsBarycenterOfSimplex H q) :
    euclideanDist p q ≤ ((m : ℝ) / ((m : ℝ) + 1)) * diamWith euclideanDist (simplexSpan a) := by
  obtain ⟨g, wG, hwG, hGeq, rfl⟩ := hp
  obtain ⟨d, wH, hwH, hHeq, rfl⟩ := hq
  obtain ⟨_, c, hc, hSc, _, e, _, hGc⟩ := hG
  have hwGmem : ∀ r, wG r ∈ G := fun r => by rw [hGeq]; exact lemma2_vertex_mem wG r
  have hwHmem : ∀ t, wH t ∈ H := fun t => by rw [hHeq]; exact lemma2_vertex_mem wH t
  have hwHc : ∀ t, wH t ∈ simplexSpan c := fun t => by
    rw [← hSc]; exact hHS (hwHmem t)
  -- every vertex of the smaller face is a vertex of the larger one
  have hvert : ∀ r, ∃ s, wG r = wH s := by
    intro r
    have hmem : wG r ∈ simplexSpan (c ∘ e) := by rw [← hGc]; exact hwGmem r
    obtain ⟨u, hu1, hu0, hue⟩ := hmem
    have hx : ∀ s, (c ∘ e) s ∈ simplexSpan wG := fun s => by
      rw [← hGeq, hGc]; exact lemma2_vertex_mem (c ∘ e) s
    obtain ⟨s0, hs0⟩ := lemma2_exists_pos u hu1
    have hcs0 : c (e s0) = wG r :=
      lemma2_vertex_of_convex wG hwG r (c ∘ e) u hu0 hu1 hx hue s0 hs0
    have hG0 : c (e s0) ∈ G := by rw [hGc]; exact lemma2_vertex_mem (c ∘ e) s0
    have hH0 : c (e s0) ∈ simplexSpan wH := by rw [← hHeq]; exact hGH hG0
    obtain ⟨v, hv1, hv0, hve⟩ := hH0
    obtain ⟨t0, ht0⟩ := lemma2_exists_pos v hv1
    have hwt : wH t0 = c (e s0) :=
      lemma2_vertex_of_convex c hc (e s0) wH v hv0 hv1 hwHc hve t0 ht0
    exact ⟨t0, by rw [hwt, hcs0]⟩
  set δ := diamWith euclideanDist (simplexSpan a) with hδdef
  have hδ0 : 0 ≤ δ := lemma2_diam_nonneg _
  have hdm : d ≤ m := lemma2_card_le a wH hwH (fun t => hHS (hwHmem t))
  have hfrac : (d : ℝ) / ((d : ℝ) + 1) ≤ (m : ℝ) / ((m : ℝ) + 1) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have : (d : ℝ) ≤ m := by exact_mod_cast hdm
    nlinarith
  refine lemma2_dist_le_of_mem wG (lemma2_bary_mem wG) (barycenterOf wH)
    (((m : ℝ) / ((m : ℝ) + 1)) * δ) ?_
  intro r
  obtain ⟨s, hs⟩ := hvert r
  rw [hs]
  have hδs : ∀ t, euclideanDist (wH t) (wH s) ≤ δ := fun t =>
    lemma2_dist_le_diam a (hHS (hwHmem t)) (hHS (hwHmem s))
  calc euclideanDist (wH s) (barycenterOf wH) ≤ ((d : ℝ) / ((d : ℝ) + 1)) * δ :=
        lemma2_bary_dist wH s δ hδs
    _ ≤ ((m : ℝ) / ((m : ℝ) + 1)) * δ := mul_le_mul_of_nonneg_right hfrac hδ0

/-! Main result. -/

/-- Engelking 7.3.App.lemma2. The mesh of the barycentric subdivision of an `m`-dimensional simplex `S` (with
linearly independent vertices `a₀, …, a_m` in `ℝⁿ`) is at most `m / (m + 1)` times the Euclidean diameter of `S`.
The barycentric subdivision is the stage-one family `barycentricIterate S 1`. -/
theorem simplicialMesh_barycentricIterate_one_le_of_isLinIndepPoints {n m : ℕ}
    (a : Fin (m + 1) → (Fin n → ℝ)) (ha : IsLinIndepPoints a) :
    simplicialMesh (barycentricIterate (simplexSpan a) 1) ≤
      ((m : ℝ) / ((m : ℝ) + 1)) * diamWith euclideanDist (simplexSpan a) := by
  -- the argument uses only the faces' own witnesses, so this hypothesis is not needed
  have _ha := ha
  have hM0 : 0 ≤ ((m : ℝ) / ((m : ℝ) + 1)) * diamWith euclideanDist (simplexSpan a) :=
    mul_nonneg (by positivity) (lemma2_diam_nonneg _)
  unfold simplicialMesh
  refine Real.sSup_le ?_ hM0
  rintro _ ⟨T, hT, rfl⟩
  obtain ⟨R, hR, hRT⟩ := hT
  have hRS : R = simplexSpan a := by simpa [barycentricIterate] using hR
  subst hRS
  obtain ⟨k, F, b, hF, hFlt, hFb, hTb⟩ := hRT
  show diamWith euclideanDist T ≤ _
  rw [hTb]
  refine lemma2_diam_le b _ hM0 ?_
  intro i j
  rcases lt_trichotomy i j with hij | rfl | hij
  · rw [lemma2_euclid_comm]
    exact lemma2_pair a (hFlt i j hij).subset (lemma2_face_subset (hF i)) (hF j) (hFb j) (hFb i)
  · rw [lemma2_euclid_self]
    exact hM0
  · exact lemma2_pair a (hFlt j i hij).subset (lemma2_face_subset (hF j)) (hF i) (hFb i) (hFb j)

end Engelking

end I7_3_App_lemma2
