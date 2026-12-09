/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
TBE-OP-3702: the product of two CFC Hausdorff spaces is CFC (Osipov 2013).

Route: CFC ⇔ H-closed (cover form) ∧ c-semiregular; both are preserved by binary products.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3702

/-- H-closed, in the finite-dense-subcover form. -/
def HClosed (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (ι : Type) (U : ι → Set X), (∀ i, IsOpen (U i)) → (∀ x, ∃ i, x ∈ U i) →
    ∃ s : Finset ι, Dense (⋃ i ∈ s, U i)

/-- c-semiregular: compact sets have arbitrarily small regular open neighbourhoods. -/
def CSR (X : Type) [TopologicalSpace X] : Prop :=
  ∀ K O : Set X, IsCompact K → IsOpen O → K ⊆ O →
    ∃ W, IsOpen W ∧ K ⊆ W ∧ interior (closure W) ⊆ O

/-- The map part of CFC. -/
def CfcMaps (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] (f : X → Y),
      T2Space Y → Continuous f → (∀ y : Y, IsCompact (f ⁻¹' {y})) → IsClosedMap f

variable {X : Type} [TopologicalSpace X]

set_option linter.unusedSectionVars false

/-! ### H-closed and c-semiregular imply CFC -/

theorem cfcMaps_of (hH : HClosed X) (hC : CSR X) : CfcMaps X := by
  intro Y _ f hY hf hfib F hF
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  have hKF : f ⁻¹' {y} ⊆ Fᶜ := by
    intro x hx hxF
    exact hy ⟨x, hxF, hx⟩
  obtain ⟨W, hWo, hKW, hWF⟩ := hC _ _ (hfib y) hF.isOpen_compl hKF
  have hsep : ∀ z : Y, ∃ A B : Set Y, IsOpen A ∧ IsOpen B ∧ y ∈ B ∧ Disjoint A B ∧
      (z ≠ y → z ∈ A) := by
    intro z
    by_cases hz : z = y
    · exact ⟨∅, univ, isOpen_empty, isOpen_univ, mem_univ _, Set.empty_disjoint _,
        fun h => (h hz).elim⟩
    · obtain ⟨A, B, hA, hB, hzA, hyB, hAB⟩ := t2_separation hz
      exact ⟨A, B, hA, hB, hyB, hAB, fun _ => hzA⟩
  choose A B hA hB hyB hAB hzA using hsep
  obtain ⟨s, hs⟩ := hH X (fun x => interior (closure W) ∪ f ⁻¹' A (f x))
    (fun x => isOpen_interior.union ((hA _).preimage hf)) (by
      intro x
      refine ⟨x, ?_⟩
      by_cases hx : f x = y
      · exact Or.inl (hWo.subset_interior_closure (hKW hx))
      · exact Or.inr (hzA _ hx))
  have hFD : F ⊆ closure (⋃ x ∈ s, f ⁻¹' A (f x)) := by
    have hO' : IsOpen (closure W)ᶜ := isClosed_closure.isOpen_compl
    have h1 : (closure W)ᶜ ⊆ closure (⋃ x ∈ s, f ⁻¹' A (f x)) := by
      refine (hs.open_subset_closure_inter hO').trans (closure_mono ?_)
      rintro z ⟨hz1, hz2⟩
      simp only [mem_iUnion] at hz2
      obtain ⟨x, hx, hz | hz⟩ := hz2
      · exact (hz1 (interior_subset hz)).elim
      · exact mem_iUnion₂.2 ⟨x, hx, hz⟩
    intro z hz
    have : z ∈ closure (closure W)ᶜ := by
      rw [closure_compl]
      intro hzV
      exact hWF hzV hz
    exact closure_minimal h1 isClosed_closure this
  have hNo : IsOpen (⋂ x ∈ s, B (f x)) := isOpen_biInter_finset fun x _ => hB _
  have hdis : Disjoint (⋂ x ∈ s, B (f x)) (⋃ x ∈ s, A (f x)) := by
    rw [disjoint_iUnion₂_right]
    intro x hx
    exact (hAB _).symm.mono_left (biInter_subset_of_mem hx)
  refine ⟨⋂ x ∈ s, B (f x), ?_, hNo, mem_iInter₂.2 fun x _ => hyB _⟩
  intro p hN hp
  obtain ⟨z, hzF, rfl⟩ := hp
  have h2 : f z ∈ closure (⋃ x ∈ s, A (f x)) := by
    have := image_closure_subset_closure_image hf ⟨z, hFD hzF, rfl⟩
    refine closure_mono ?_ this
    rintro _ ⟨w, hw, rfl⟩
    simp only [mem_iUnion, mem_preimage] at hw ⊢
    exact hw
  exact Set.disjoint_left.1 (hdis.closure_right hNo) hN h2

/-! ### Products -/

theorem hClosed_prod {X₁ X₂ : Type} [TopologicalSpace X₁] [TopologicalSpace X₂]
    (h₁ : HClosed X₁) (h₂ : HClosed X₂) : HClosed (X₁ × X₂) := by
  intro ι U hUo hcov
  have hbox : ∀ x : X₁, ∀ y : X₂, ∃ i, ∃ A : Set X₁, ∃ B : Set X₂,
      IsOpen A ∧ IsOpen B ∧ x ∈ A ∧ y ∈ B ∧ A ×ˢ B ⊆ U i := by
    intro x y
    obtain ⟨i, hi⟩ := hcov (x, y)
    obtain ⟨A, B, hA, hB, hxA, hyB, hAB⟩ := isOpen_prod_iff.1 (hUo i) x y hi
    exact ⟨i, A, B, hA, hB, hxA, hyB, hAB⟩
  choose I A B hA hB hxA hyB hAB using hbox
  have ht : ∀ x : X₁, ∃ t : Finset X₂, Dense (⋃ y ∈ t, B x y) := fun x =>
    h₂ X₂ (B x) (hB x) (fun y => ⟨y, hyB x y⟩)
  choose t ht using ht
  obtain ⟨s, hs⟩ := h₁ X₁ (fun x => ⋂ y ∈ t x, A x y)
    (fun x => isOpen_biInter_finset fun y _ => hA x y)
    (fun x => ⟨x, mem_iInter₂.2 fun y _ => hxA x y⟩)
  classical
  refine ⟨s.biUnion fun x => (t x).image (I x), ?_⟩
  rw [dense_iff_inter_open]
  rintro O hO ⟨⟨a, b⟩, hab⟩
  obtain ⟨P, Q, hP, hQ, haP, hbQ, hPQ⟩ := isOpen_prod_iff.1 hO a b hab
  obtain ⟨a', ha'P, ha'C⟩ := hs.inter_open_nonempty P hP ⟨a, haP⟩
  simp only [mem_iUnion] at ha'C
  obtain ⟨x, hx, ha'x⟩ := ha'C
  obtain ⟨b', hb'Q, hb'B⟩ := (ht x).inter_open_nonempty Q hQ ⟨b, hbQ⟩
  simp only [mem_iUnion] at hb'B
  obtain ⟨y, hy, hb'y⟩ := hb'B
  refine ⟨(a', b'), hPQ ⟨ha'P, hb'Q⟩, ?_⟩
  simp only [mem_iUnion, Finset.mem_biUnion, Finset.mem_image]
  exact ⟨I x y, ⟨x, hx, y, hy, rfl⟩, hAB x y ⟨mem_iInter₂.1 ha'x y hy, hb'y⟩⟩

theorem csr_prod {X₁ X₂ : Type} [TopologicalSpace X₁] [TopologicalSpace X₂]
    [T2Space X₁] [T2Space X₂] (h₁ : CSR X₁) (h₂ : CSR X₂) : CSR (X₁ × X₂) := by
  intro G U hG hU hGU
  have hG1 : IsCompact (Prod.fst '' G) := hG.image continuous_fst
  have hG2 : IsCompact (Prod.snd '' G) := hG.image continuous_snd
  have hF : IsCompact ((Prod.fst '' G) ×ˢ (Prod.snd '' G)) := hG1.prod hG2
  have hFU : IsCompact ((Prod.fst '' G) ×ˢ (Prod.snd '' G) ∩ Uᶜ) :=
    hF.inter_right hU.isClosed_compl
  have hdisj : Disjoint G ((Prod.fst '' G) ×ˢ (Prod.snd '' G) ∩ Uᶜ) :=
    Set.disjoint_left.2 fun z hz h => h.2 (hGU hz)
  obtain ⟨V₀, V', hV₀, hV', hGV₀, hFV', hVV'⟩ :=
    SeparatedNhds.of_isCompact_isCompact hG hFU hdisj
  have hVo : IsOpen (V₀ ∩ U) := hV₀.inter hU
  have hGV : G ⊆ V₀ ∩ U := fun z hz => ⟨hGV₀ hz, hGU hz⟩
  have hclV : Disjoint (closure (V₀ ∩ U)) ((Prod.fst '' G) ×ˢ (Prod.snd '' G) ∩ Uᶜ) :=
    ((hVV'.symm.closure_right hV').symm.mono_left (closure_mono inter_subset_left)).mono_right
      hFV'
  have hS : IsClosed (closure (V₀ ∩ U) ∩ Uᶜ) := isClosed_closure.inter hU.isClosed_compl
  have hFS : (Prod.fst '' G) ×ˢ (Prod.snd '' G) ⊆ (closure (V₀ ∩ U) ∩ Uᶜ)ᶜ :=
    fun z hzF hzS => Set.disjoint_left.1 hclV hzS.1 ⟨hzF, hzS.2⟩
  obtain ⟨U₁, U₂, hU₁, hU₂, hGU₁, hGU₂, hU₁₂⟩ :=
    generalized_tube_lemma hG1 hG2 hS.isOpen_compl hFS
  obtain ⟨W₁, hW₁, hGW₁, hW₁U⟩ := h₁ _ _ hG1 hU₁ hGU₁
  obtain ⟨W₂, hW₂, hGW₂, hW₂U⟩ := h₂ _ _ hG2 hU₂ hGU₂
  refine ⟨(V₀ ∩ U) ∩ W₁ ×ˢ W₂, hVo.inter (hW₁.prod hW₂),
    fun z hz => ⟨hGV hz, hGW₁ ⟨z, hz, rfl⟩, hGW₂ ⟨z, hz, rfl⟩⟩, ?_⟩
  intro z hz
  have hz1 : z ∈ closure (V₀ ∩ U) := closure_mono inter_subset_left (interior_subset hz)
  have hz2 : z ∈ interior (closure (W₁ ×ˢ W₂)) :=
    interior_mono (closure_mono inter_subset_right) hz
  rw [closure_prod_eq, interior_prod_eq] at hz2
  have hz3 : z ∈ (closure (V₀ ∩ U) ∩ Uᶜ)ᶜ := hU₁₂ ⟨hW₁U hz2.1, hW₂U hz2.2⟩
  by_contra hzU
  exact hz3 ⟨hz1, hzU⟩

/-! ### CFC implies H-closed: the one-point extension -/

section Ext

variable {ι : Type} (U : ι → Set X)

/-- `X` with one extra point. -/
def Ext (_U : ι → Set X) : Type := Option X

/-- The embedding. -/
def emb (x : X) : Ext U := some x

/-- The extra point. -/
def extNone : Ext U := (none : Option X)

instance extTop : TopologicalSpace (Ext U) where
  IsOpen A := IsOpen (emb U ⁻¹' A) ∧
    (extNone U ∈ A → ∃ s : Finset ι, (closure (⋃ i ∈ s, U i))ᶜ ⊆ emb U ⁻¹' A)
  isOpen_univ := ⟨isOpen_univ, fun _ => ⟨∅, fun _ _ => trivial⟩⟩
  isOpen_inter A B hA hB := ⟨hA.1.inter hB.1, fun h => by
    classical
    obtain ⟨s, hs⟩ := hA.2 h.1
    obtain ⟨t, ht⟩ := hB.2 h.2
    refine ⟨s ∪ t, fun z hz => ⟨hs ?_, ht ?_⟩⟩
    · refine fun hz' => hz (closure_mono ?_ hz')
      intro w hw
      simp only [mem_iUnion] at hw ⊢
      obtain ⟨i, hi, h⟩ := hw
      exact ⟨i, Finset.mem_union_left _ hi, h⟩
    · refine fun hz' => hz (closure_mono ?_ hz')
      intro w hw
      simp only [mem_iUnion] at hw ⊢
      obtain ⟨i, hi, h⟩ := hw
      exact ⟨i, Finset.mem_union_right _ hi, h⟩⟩
  isOpen_sUnion S hS := ⟨by
      rw [preimage_sUnion]; exact isOpen_biUnion fun A hA => (hS A hA).1,
    fun h => by
      obtain ⟨A, hAS, hA⟩ := h
      obtain ⟨s, hs⟩ := (hS A hAS).2 hA
      exact ⟨s, hs.trans (preimage_mono (subset_sUnion_of_mem hAS))⟩⟩

theorem isOpen_ext_iff {A : Set (Ext U)} : IsOpen A ↔ (IsOpen (emb U ⁻¹' A) ∧
    (extNone U ∈ A → ∃ s : Finset ι, (closure (⋃ i ∈ s, U i))ᶜ ⊆ emb U ⁻¹' A)) := Iff.rfl

/-- Lift a set of `X`, deciding membership of the extra point by `b`. -/
def lift (S : Set X) (b : Prop) : Set (Ext U) := {p | Option.elim (p : Option X) b (· ∈ S)}

omit [TopologicalSpace X] in
theorem lift_disjoint {S T : Set X} {b c : Prop} (h : Disjoint S T) (hb : ¬ (b ∧ c)) :
    Disjoint (lift U S b) (lift U T c) := by
  rw [Set.disjoint_left]
  intro p hp hq
  match p, hp, hq with
  | none, hp, hq => exact hb ⟨hp, hq⟩
  | some x, hp, hq => exact Set.disjoint_left.1 h hp hq

theorem ext_t2 [T2Space X] (hUo : ∀ i, IsOpen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i) :
    T2Space (Ext U) := by
  have key : ∀ x : X, ∃ u v : Set (Ext U), IsOpen u ∧ IsOpen v ∧ emb U x ∈ u ∧
      extNone U ∈ v ∧ Disjoint u v := by
    intro x
    obtain ⟨i, hi⟩ := hcov x
    refine ⟨lift U (U i) False, lift U (closure (U i))ᶜ True,
      (isOpen_ext_iff U).2 ⟨hUo i, fun h => h.elim⟩,
      (isOpen_ext_iff U).2 ⟨isClosed_closure.isOpen_compl, fun _ => ⟨{i}, ?_⟩⟩, hi, trivial,
      lift_disjoint U (Set.disjoint_left.2 fun z hz h => h (subset_closure hz))
        (fun h => h.1)⟩
    change (closure (⋃ j ∈ ({i} : Finset ι), U j))ᶜ ⊆ (closure (U i))ᶜ
    simp
  refine ⟨fun a b hab => ?_⟩
  match a, b, hab with
  | none, none, hab => exact (hab rfl).elim
  | none, some b, _ =>
    obtain ⟨u, v, hu, hv, hbu, hav, huv⟩ := key b
    exact ⟨v, u, hv, hu, hav, hbu, huv.symm⟩
  | some a, none, _ => exact key a
  | some a, some b, hab =>
    have hab' : a ≠ b := fun h => hab (h ▸ rfl)
    obtain ⟨u, v, hu, hv, hau, hbv, huv⟩ := t2_separation hab'
    exact ⟨lift U u False, lift U v False, (isOpen_ext_iff U).2 ⟨hu, False.elim⟩,
      (isOpen_ext_iff U).2 ⟨hv, False.elim⟩, hau, hbv, lift_disjoint U huv (fun h => h.1)⟩

end Ext

theorem hClosed_of_cfcMaps [T2Space X] (h : CfcMaps X) : HClosed X := by
  intro ι U hUo hcov
  by_contra hnot
  push Not at hnot
  have := ext_t2 U hUo hcov
  have hcont : Continuous (emb U) := continuous_def.2 fun A hA => ((isOpen_ext_iff U).1 hA).1
  have hfib : ∀ p, IsCompact (emb U ⁻¹' {p}) := fun p =>
    Set.Subsingleton.isCompact (fun x hx y hy => Option.some_injective _ (hx.trans hy.symm))
  have hcl := h (Ext U) (emb U) inferInstance hcont hfib univ isClosed_univ
  have ho := (isOpen_ext_iff U).1 hcl.isOpen_compl
  obtain ⟨s, hs⟩ := ho.2 (by
    rintro ⟨x, -, hx⟩
    exact Option.some_ne_none x hx)
  apply hnot s
  refine dense_iff_closure_eq.2 (eq_univ_of_forall fun x => ?_)
  by_contra hx
  exact hs hx ⟨x, mem_univ _, rfl⟩

/-! ### CFC implies c-semiregular: collapsing a compact set -/

section Collapse

/-- Collapse `K` to a point. -/
def cs (K : Set X) : Setoid X where
  r x y := x = y ∨ (x ∈ K ∧ y ∈ K)
  iseqv := {
    refl := fun _ => Or.inl rfl
    symm := fun h => h.elim (fun h => Or.inl h.symm) (fun h => Or.inr ⟨h.2, h.1⟩)
    trans := fun {x y z} h1 h2 => by
      rcases h1 with rfl | ⟨hx, hy⟩
      · exact h2
      · rcases h2 with rfl | ⟨_, hz⟩
        · exact Or.inr ⟨hx, hy⟩
        · exact Or.inr ⟨hx, hz⟩ }

/-- The collapsed space. -/
def Collapse (K : Set X) : Type := Quotient (cs K)

/-- The collapsing map. -/
def cq (K : Set X) (x : X) : Collapse K := Quotient.mk (cs K) x

omit [TopologicalSpace X] in
theorem cq_eq {K : Set X} {x y : X} : cq K x = cq K y ↔ x = y ∨ (x ∈ K ∧ y ∈ K) :=
  Quotient.eq (r := cs K)

omit [TopologicalSpace X] in
theorem cq_surj (K : Set X) : Function.Surjective (cq K) := Quotient.mk_surjective

/-- `S` contains a regular open neighbourhood of `K`. -/
def Good (K S : Set X) : Prop := ∃ W, IsOpen W ∧ K ⊆ W ∧ interior (closure W) ⊆ S

instance collapseTop (K : Set X) : TopologicalSpace (Collapse K) where
  IsOpen A := IsOpen (cq K ⁻¹' A) ∧ ∀ k ∈ K, cq K k ∈ A → Good K (cq K ⁻¹' A)
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ => ⟨univ, isOpen_univ, subset_univ _,
    fun _ _ => trivial⟩⟩
  isOpen_inter A B hA hB := ⟨hA.1.inter hB.1, fun k hk h => by
    obtain ⟨W₁, h1, h1K, h1A⟩ := hA.2 k hk h.1
    obtain ⟨W₂, h2, h2K, h2B⟩ := hB.2 k hk h.2
    exact ⟨W₁ ∩ W₂, h1.inter h2, subset_inter h1K h2K, fun z hz =>
      ⟨h1A (interior_mono (closure_mono inter_subset_left) hz),
        h2B (interior_mono (closure_mono inter_subset_right) hz)⟩⟩⟩
  isOpen_sUnion S hS := ⟨by
      rw [preimage_sUnion]; exact isOpen_biUnion fun A hA => (hS A hA).1,
    fun k hk h => by
      obtain ⟨A, hAS, hA⟩ := h
      obtain ⟨W, hW, hKW, hWA⟩ := (hS A hAS).2 k hk hA
      exact ⟨W, hW, hKW, hWA.trans (preimage_mono (subset_sUnion_of_mem hAS))⟩⟩

theorem isOpen_collapse_iff {K : Set X} {A : Set (Collapse K)} :
    IsOpen A ↔ (IsOpen (cq K ⁻¹' A) ∧ ∀ k ∈ K, cq K k ∈ A → Good K (cq K ⁻¹' A)) := Iff.rfl

omit [TopologicalSpace X] in
theorem cq_preimage_image {K S : Set X} (hsat : ∀ x ∈ S, x ∈ K → K ⊆ S) :
    cq K ⁻¹' (cq K '' S) = S := by
  ext x
  constructor
  · rintro ⟨y, hy, hxy⟩
    rcases cq_eq.1 hxy with rfl | ⟨hyK, hxK⟩
    · exact hy
    · exact hsat y hy hyK hxK
  · intro hx
    exact ⟨x, hx, rfl⟩

theorem isOpen_cq_image {K S : Set X} (hS : IsOpen S) (hsat : ∀ x ∈ S, x ∈ K → K ⊆ S)
    (hgood : (∃ k ∈ K, k ∈ S) → Good K S) : IsOpen (cq K '' S) := by
  refine isOpen_collapse_iff.2 ⟨by rw [cq_preimage_image hsat]; exact hS, fun k hk h => ?_⟩
  have hkS : k ∈ S := by rw [← cq_preimage_image hsat]; exact h
  rw [cq_preimage_image hsat]
  exact hgood ⟨k, hk, hkS⟩

omit [TopologicalSpace X] in
theorem disjoint_cq_image {K S T : Set X} (hT : ∀ x ∈ T, x ∈ K → K ⊆ T)
    (h : Disjoint S T) : Disjoint (cq K '' S) (cq K '' T) := by
  rw [Set.disjoint_left]
  rintro _ ⟨x, hx, rfl⟩ hxT
  have : x ∈ T := by rw [← cq_preimage_image hT]; exact hxT
  exact Set.disjoint_left.1 h hx this

theorem collapse_t2 [T2Space X] {K : Set X} (hK : IsCompact K) : T2Space (Collapse K) := by
  have hKc : IsClosed K := hK.isClosed
  have key : ∀ a b, a ∉ K → b ∈ K → ∃ u v : Set (Collapse K), IsOpen u ∧ IsOpen v ∧
      cq K a ∈ u ∧ cq K b ∈ v ∧ Disjoint u v := by
    intro a b ha hb
    obtain ⟨A, B, hA, hB, haA, hKB, hAB⟩ :=
      SeparatedNhds.of_isCompact_isCompact isCompact_singleton hK (disjoint_singleton_left.2 ha)
    have hAK : ∀ x ∈ A, x ∉ K := fun x hx hxK => Set.disjoint_left.1 hAB hx (hKB hxK)
    have hKV : K ⊆ interior (closure B) := hKB.trans hB.subset_interior_closure
    refine ⟨cq K '' A, cq K '' interior (closure B),
      isOpen_cq_image hA (fun x hx hxK => (hAK x hx hxK).elim)
        (fun ⟨k, hk, hkA⟩ => (hAK k hkA hk).elim),
      isOpen_cq_image isOpen_interior (fun _ _ _ => hKV) (fun _ => ⟨B, hB, hKB, subset_rfl⟩),
      ⟨a, haA rfl, rfl⟩, ⟨b, hKV hb, rfl⟩,
      disjoint_cq_image (fun _ _ _ => hKV) ((hAB.closure_right hA).mono_right interior_subset)⟩
  refine ⟨fun p q hpq => ?_⟩
  obtain ⟨a, rfl⟩ := cq_surj K p
  obtain ⟨b, rfl⟩ := cq_surj K q
  by_cases ha : a ∈ K <;> by_cases hb : b ∈ K
  · exact (hpq (cq_eq.2 (Or.inr ⟨ha, hb⟩))).elim
  · obtain ⟨u, v, hu, hv, hbu, hav, huv⟩ := key b a hb ha
    exact ⟨v, u, hv, hu, hav, hbu, huv.symm⟩
  · exact key a b ha hb
  · have hab : a ≠ b := fun h => hpq (h ▸ rfl)
    obtain ⟨u, v, hu, hv, hau, hbv, huv⟩ := t2_separation hab
    have hsu : ∀ x ∈ u ∩ Kᶜ, x ∈ K → K ⊆ u ∩ Kᶜ := fun x hx hxK => (hx.2 hxK).elim
    have hsv : ∀ x ∈ v ∩ Kᶜ, x ∈ K → K ⊆ v ∩ Kᶜ := fun x hx hxK => (hx.2 hxK).elim
    exact ⟨cq K '' (u ∩ Kᶜ), cq K '' (v ∩ Kᶜ),
      isOpen_cq_image (hu.inter hKc.isOpen_compl) hsu (fun ⟨k, hk, hkS⟩ => (hkS.2 hk).elim),
      isOpen_cq_image (hv.inter hKc.isOpen_compl) hsv (fun ⟨k, hk, hkS⟩ => (hkS.2 hk).elim),
      ⟨a, ⟨hau, ha⟩, rfl⟩, ⟨b, ⟨hbv, hb⟩, rfl⟩,
      disjoint_cq_image hsv (huv.mono inter_subset_left inter_subset_left)⟩

end Collapse

theorem csr_of_cfcMaps [T2Space X] (h : CfcMaps X) : CSR X := by
  intro K O hK hO hKO
  by_contra hnot
  rcases K.eq_empty_or_nonempty with rfl | ⟨k, hk⟩
  · exact hnot ⟨∅, isOpen_empty, subset_rfl, by simp⟩
  have := collapse_t2 hK
  have hcont : Continuous (cq K) :=
    continuous_def.2 fun A hA => (isOpen_collapse_iff.1 hA).1
  have hfib : ∀ p, IsCompact (cq K ⁻¹' {p}) := by
    intro p
    obtain ⟨x, rfl⟩ := cq_surj K p
    by_cases hx : x ∈ K
    · convert hK using 1
      ext y
      simp only [mem_preimage, mem_singleton_iff, cq_eq]
      constructor
      · rintro (rfl | ⟨hy, -⟩) <;> assumption
      · intro hy
        exact Or.inr ⟨hy, hx⟩
    · convert isCompact_singleton (x := x) using 1
      ext y
      simp only [mem_preimage, mem_singleton_iff, cq_eq]
      constructor
      · rintro (rfl | ⟨-, hxK⟩)
        · rfl
        · exact (hx hxK).elim
      · rintro rfl
        exact Or.inl rfl
  have hcl := h (Collapse K) (cq K) inferInstance hcont hfib Oᶜ hO.isClosed_compl
  have hsat : ∀ x ∈ Oᶜ, x ∈ K → K ⊆ Oᶜ := fun x hx hxK => (hx (hKO hxK)).elim
  have hopen := isOpen_collapse_iff.1 hcl.isOpen_compl
  have hpre : cq K ⁻¹' (cq K '' Oᶜ)ᶜ = O := by
    rw [preimage_compl, cq_preimage_image hsat, compl_compl]
  obtain ⟨W, hW, hKW, hWO⟩ := hopen.2 k hk (by
    rw [← mem_preimage, hpre]; exact hKO hk)
  rw [hpre] at hWO
  exact hnot ⟨W, hW, hKW, hWO⟩

theorem cfcMaps_prod {X₁ X₂ : Type} [TopologicalSpace X₁] [TopologicalSpace X₂]
    [T2Space X₁] [T2Space X₂] (h₁ : CfcMaps X₁) (h₂ : CfcMaps X₂) : CfcMaps (X₁ × X₂) :=
  cfcMaps_of (hClosed_prod (hClosed_of_cfcMaps h₁) (hClosed_of_cfcMaps h₂))
    (csr_prod (csr_of_cfcMaps h₁) (csr_of_cfcMaps h₂))

open TopologyByExample.OpenProblems.PearlTopologyProceedings1 in
/-- Verified resolution of TBE-OP-3702. -/
public theorem proved : PearlC50ProductOfCfcSpacesIsCfc := by
  intro X₁ X₂ _ _ h₁ h₂
  obtain ⟨t1, c1⟩ := h₁
  obtain ⟨t2, c2⟩ := h₂
  exact ⟨inferInstance, cfcMaps_prod c1 c2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3702
