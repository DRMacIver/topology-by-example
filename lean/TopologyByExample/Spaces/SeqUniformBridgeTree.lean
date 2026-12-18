/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeqDispersionFamily
public import TopologyByExample.Spaces.ErdosNormSplit
public import TopologyByExample.Spaces.ErdosRim
public import TopologyByExample.Spaces.CohenModifiedPlank
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.LeafBundle027
public import TopologyByExample.Spaces.ScatteredOmegaOneInterval
public import TopologyByExample.Spaces.ScatteredOmegaOneNatTail
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import TopologyByExample.Theorems.CrookedPlaneRefinement
public import TopologyByExample.Theorems.LeafBundle005
public import TopologyByExample.Theorems.LeafBundle006
public import TopologyByExample.Theorems.LindelofCharacterBound
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle014
public import TopologyByExample.Theorems.TinyBundle018
public import TopologyByExample.Theorems.TinyBundle027
public import TopologyByExample.Theorems.TinyBundle029
public import TopologyByExample.Theorems.TinyBundle031
public import TopologyByExample.Theorems.PortProduct
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.KnasterDowkerBouquet
public import TopologyByExample.Theorems.LeafBundle031
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle012
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin002
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Theorems.TinyBundle045
public import Mathlib.Topology.TietzeExtension

/-!
# Sequentially discrete uniform bridge trees

Replacing the punctured-fan fibre of `UniformBridgeTree` by the sequentially discrete space
`ErdosNormSplit.Space` (with its pair of clopen-inseparable points `p ≠ q`) produces a
paracompact Hausdorff (hence fully normal), non-Lindelöf, sequentially discrete, biconnected
space without a countable dispersion set:

* `Tree` (Row `7949`): meagre, cardinality at most `2^𝔠`.
* `Rich` (Row `7951`): obtained by gluing `ErdosRim.Space` along its countable closed discrete
  rim to countably many global apexes of `Tree`; second category, cardinality at most `2^𝔠`.
* `BigMeagre` (Row `7745`) and `BigBaire` (Row `7747`): shared-port products (`PortProduct.Space`)
  of `Tree` and `Rich` over their closed discrete apex sets with `DiscreteSpace (Set (Set ℝ))`,
  raising cardinality above `2^𝔠` while preserving all other target properties.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ
open TopologyByExample.UniformUltrafilterOmegaOne TopologyByExample.SeqDispersionFamily

namespace TopologyByExample.SeqUniformBridgeTree

/-! ### Section 1: The sequentially discrete fibre `Z` and `Tree` (Row `7949`) -/

/-- The sequentially discrete fibre space with two clopen-inseparable points. -/
abbrev Z : Type := ErdosNormSplit.Space

/-- First distinguished point of `Z`. -/
def p : Z := ErdosNormSplit.Space.exists_shared_pair.choose

/-- Second distinguished point of `Z`. -/
def q : Z := ErdosNormSplit.Space.exists_shared_pair.choose_spec.choose

theorem p_ne_q : p ≠ q := ErdosNormSplit.Space.exists_shared_pair.choose_spec.choose_spec.1

theorem mem_of_isClopen {A : Set Z} (hA : IsClopen A) (hp : p ∈ A) : q ∈ A :=
  ErdosNormSplit.Space.exists_shared_pair.choose_spec.choose_spec.2 hA hp

/-- Index set of the global apexes. -/
abbrev I : Type := UniformUltrafilterOmegaOne

/-- A fixed base ordinal in `OmegaOne`. -/
def o₀ : OmegaOne := (ultra.nonempty_of_mem univ_mem).choose.1

/-- The `n`-th apex index used to attach `ErdosRim.Space`. -/
def rimIdx (n : ℕ) : I := (o₀, n)

/-- The sequentially discrete uniform bridge tree. -/
inductive Tree : Type
  | apex (i : I)
  | child (w : Tree) (i : I) (z : {z : Z // z ≠ q})

namespace Tree

instance : Nonempty Tree := ⟨apex (rimIdx 0)⟩

instance : Nontrivial Tree :=
  ⟨⟨apex (rimIdx 0), child (apex (rimIdx 0)) (rimIdx 0) ⟨p, p_ne_q⟩, by simp⟩⟩

/-- Map of the row at parent `w` with apex index `i`, identifying `q` with `apex i`. -/
def row (w : Tree) (i : I) (z : Z) : Tree := by
  classical
  exact if h : z = q then apex i else child w i ⟨z, h⟩

@[simp] theorem row_q (w : Tree) (i : I) : row w i q = apex i := dite_eq_left rfl

@[simp] theorem row_ne (w : Tree) (i : I) {z : Z} (hz : z ≠ q) :
    row w i z = child w i ⟨z, hz⟩ := dite_eq_right hz

theorem apex_injective : Function.Injective apex := fun _ _ e ↦ by cases e; rfl

theorem large_ne (j : I) : {i : I | i ≠ j} ∈ ultra :=
  mem_ultra_of_countable_compl (by simp only [ne_eq, compl_ne_eq_singleton, countable_singleton])

instance : TopologicalSpace Tree where
  IsOpen U := (∀ w i, IsOpen (row w i ⁻¹' U)) ∧ ∀ w ∈ U, {i | row w i p ∈ U} ∈ ultra
  isOpen_univ := ⟨fun _ _ ↦ isOpen_univ, fun _ _ ↦ univ_mem⟩
  isOpen_inter _ _ h h' := ⟨fun w i ↦ (h.1 w i).inter (h'.1 w i),
    fun w hw ↦ ultra.inter_mem (h.2 w hw.1) (h'.2 w hw.2)⟩
  isOpen_sUnion S h := by
    refine ⟨fun w i ↦ ?_, fun w hw ↦ ?_⟩
    · rw [preimage_sUnion]; exact isOpen_biUnion fun s hs ↦ (h s hs).1 w i
    · obtain ⟨s, hs, hws⟩ := mem_sUnion.mp hw
      exact mem_of_superset ((h s hs).2 w hws) fun _ hi ↦ mem_sUnion.mpr ⟨s, hs, hi⟩

theorem isOpen_iff {U : Set Tree} :
    IsOpen U ↔ (∀ w i, IsOpen (row w i ⁻¹' U)) ∧ ∀ w ∈ U, {i | row w i p ∈ U} ∈ ultra := Iff.rfl

theorem isClosed_iff {F : Set Tree} :
    IsClosed F ↔ (∀ w i, IsClosed (row w i ⁻¹' F)) ∧
      ∀ w ∉ F, {i | row w i p ∉ F} ∈ ultra := by
  rw [← isOpen_compl_iff, isOpen_iff]
  simp only [preimage_compl, isOpen_compl_iff, mem_compl_iff]

theorem continuous_row (w : Tree) (i : I) : Continuous (row w i) :=
  continuous_def.mpr fun _ h ↦ h.1 w i

theorem row_injective (w : Tree) (i : I) : Function.Injective (row w i) := by
  intro x y e
  by_cases hx : x = q <;> by_cases hy : y = q
  · exact hx.trans hy.symm
  · rw [hx, row_q, row_ne _ _ hy] at e; cases e
  · rw [hy, row_q, row_ne _ _ hx] at e; cases e
  rw [row_ne _ _ hx, row_ne _ _ hy] at e
  exact congrArg Subtype.val (child.inj e).2.2

theorem row_match {v w : Tree} {j i : I} {y z : Z}
    (hy : y ≠ q) (he : row v j y = row w i z) : v = w ∧ j = i ∧ y = z := by
  rw [row_ne _ _ hy] at he
  by_cases hz : z = q
  · rw [hz, row_q] at he; cases he
  rw [row_ne _ _ hz] at he
  obtain ⟨hv, hj, h⟩ := child.inj he
  exact ⟨hv, hj, congrArg Subtype.val h⟩

theorem isClosedEmbedding_row (w : Tree) (i : I) : IsClosedEmbedding (row w i) := by
  refine .of_continuous_injective_isClosedMap (continuous_row w i) (row_injective w i) fun F hF ↦ ?_
  rw [isClosed_iff]
  refine ⟨fun v j ↦ ?_, fun v _ ↦ ?_⟩
  · by_cases h : v = w ∧ j = i
    · obtain ⟨rfl, rfl⟩ := h
      rwa [preimage_image_eq _ (row_injective v j)]
    · have hsub : row v j ⁻¹' (row w i '' F) ⊆ {q} := by
        rintro z ⟨y, _, hy⟩
        by_contra hzq
        obtain ⟨hv, hj, _⟩ := row_match hzq hy.symm
        exact h ⟨hv, hj⟩
      exact ((Set.finite_singleton q).subset hsub).isClosed
  · refine mem_of_superset (large_ne i) fun j hj hmem ↦ ?_
    obtain ⟨y, _, hy⟩ := hmem
    exact hj (row_match p_ne_q hy.symm).2.1

theorem isClosed_apex (D : Set I) : IsClosed (apex '' D) := by
  refine isClosed_iff.mpr ⟨fun w i ↦ ?_, fun w _ ↦ ?_⟩
  · apply Set.Finite.isClosed
    refine (Set.finite_singleton q).subset ?_
    rintro z ⟨j, -, e⟩
    by_contra hz
    rw [row_ne _ _ hz] at e; cases e
  · refine mem_of_superset univ_mem ?_
    rintro i - ⟨j, -, e⟩
    rw [row_ne _ _ p_ne_q] at e; cases e

theorem closed_subset_apex {s : Set Tree} (hs : s ⊆ range apex) : IsClosed s :=
  image_preimage_eq_of_subset hs ▸ isClosed_apex (apex ⁻¹' s)

instance : T1Space Tree where
  t1 x := by
    cases x with
    | apex j => simpa only [image_singleton] using isClosed_apex { j }
    | child v j z =>
      refine isClosed_iff.mpr ⟨fun w i ↦ ?_, fun w _ ↦ ?_⟩
      · apply Set.Finite.isClosed
        refine (Set.finite_singleton z.val).subset ?_
        intro y e
        change row w i y = child v j z at e
        by_cases h : y = q
        · rw [h, row_q] at e; cases e
        rw [row_ne _ _ h] at e
        exact congrArg Subtype.val (child.inj e).2.2
      · refine mem_of_superset (large_ne j) fun i hi e ↦ ?_
        change row w i p = child v j z at e
        rw [row_ne _ _ p_ne_q] at e
        exact hi (child.inj e).2.1

/-- Retaining descendants and almost all apexes suffices for connectedness. -/
private theorem descendants {S : Set Tree}
    (hs : ∀ w ∈ S, ∀ i z, child w i z ∈ S)
    (ha : {i | apex i ∈ S} ∈ ultra) : IsPreconnected S := by
  rw [isPreconnected_iff_preconnectedSpace]
  have visit {V : Set S} (hV : IsClopen V) (w : S) (hw : w ∈ V) :
      {i | ∃ hi : apex i ∈ S, (⟨apex i, hi⟩ : S) ∈ V} ∈ ultra := by
    obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp hV.isOpen
    have hwO : w.val ∈ O := show w ∈ Subtype.val ⁻¹' O by rwa [he]
    refine mem_of_superset (ultra.inter_mem ha (hO.2 w.val hwO)) ?_
    rintro i ⟨hi, hp⟩
    have hsub (z : Z) : row w.val i z ∈ S := by
      by_cases h : z = q
      · rwa [h, row_q]
      rw [row_ne _ _ h]
      exact hs w.val w.property _ _
    let f (z : Z) : S := ⟨row w.val i z, hsub z⟩
    have hf : Continuous f := (continuous_row _ _).subtype_mk _
    have hfp : f p ∈ V := by rw [← he]; exact hp
    have hfq := mem_of_isClopen (hV.preimage hf) hfp
    have e : f q = ⟨apex i, hi⟩ := Subtype.ext (row_q _ _)
    exact ⟨hi, e ▸ hfq⟩
  apply preconnectedSpace_iff_clopen.mpr
  intro V hV
  by_contra! hn
  obtain ⟨x, hx⟩ := hn.1
  obtain ⟨y, hy⟩ := Set.nonempty_compl.mpr hn.2
  obtain ⟨i, ⟨_, hi⟩, ⟨_, hi'⟩⟩ := ultra.nonempty_of_mem
    (ultra.inter_mem (visit hV x hx) (visit hV.compl y hy))
  exact hi' hi

instance : PreconnectedSpace Tree := ⟨descendants (fun _ _ _ _ ↦ trivial) univ_mem⟩
instance : ConnectedSpace Tree := ConnectedSpace.mk inferInstance

/-- Root apex of a vertex. -/
def root : Tree → I
  | apex i => i
  | child w _ _ => root w

theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Tree := by
  rintro ⟨D, hc, hd⟩
  let J := (root '' D)ᶜ
  let S := root ⁻¹' J
  have hJ : J ∈ ultra := mem_ultra_of_countable_compl (by simpa [J] using hc.image root)
  have hs : IsPreconnected S := descendants (fun _ h _ _ ↦ h) hJ
  have hsub : S ⊆ Dᶜ := fun _ hx h ↦ hx (mem_image_of_mem _ h)
  exact notMem_ultra_of_countable (Set.Subsingleton.countable
    (show J.Subsingleton from fun _ hi _ hj ↦ apex_injective (hd S hsub hs hi hj))) hJ

/-- Depth of a vertex in `Tree`. -/
def depth : Tree → ℕ
  | apex _ => 0
  | child w _ _ => depth w + 1

/-- Children inherit the parent's value on rows whose apex is removed. -/
def read {T : Type} (D : Set I) (a : I → T) (g : Tree → I → Z → T) : Tree → T := by
  classical
  exact fun x ↦ x.rec a (fun w i z r ↦ if i ∈ D then r else g w i z.val)

theorem read_continuousOn {T : Type} [TopologicalSpace T] {D : Set I} (hD : D ∈ ultra)
    (a : I → T) (g : Tree → I → Z → T) (hg : ∀ w i, Continuous (g w i))
    (hq : ∀ w i, g w i q = a i) : ContinuousOn (read D a g) (apex '' D)ᶜ := by
  classical
  apply (continuousOn_open_iff (isClosed_apex D).isOpen_compl).mpr
  intro V hV
  apply isOpen_iff.mpr
  refine ⟨fun w i ↦ ?_, fun w hw ↦ ?_⟩
  · have he (z : Z) : row w i z ∈ (apex '' D)ᶜ ↔ z ≠ q ∨ i ∉ D := by
      by_cases hz : z = q
      · simp only [hz, row_q, mem_compl_iff, apex_injective.mem_set_image, ne_eq,
          not_true_eq_false, false_or]
      rw [row_ne _ _ hz]; simp only [ne_eq, mem_compl_iff, mem_image, reduceCtorEq, and_false,
          exists_const, not_false_eq_true, hz, true_or]
    by_cases hi : i ∈ D
    · have hpre : row w i ⁻¹' ((apex '' D)ᶜ ∩ read D a g ⁻¹' V) =
          if read D a g w ∈ V then {q}ᶜ else ∅ := by
        ext z
        rw [mem_preimage, mem_inter_iff, he]
        by_cases hz : z = q
        · simp only [hz, ne_eq, not_true_eq_false, hi, or_self, row_q, mem_preimage, false_and,
            mem_ite_empty_right, mem_compl_iff, mem_singleton_iff, and_false]
        rw [row_ne _ _ hz]
        split <;> simp_all [read]
      rw [hpre]
      split
      · exact isOpen_compl_singleton
      · exact isOpen_empty
    · have hpre : row w i ⁻¹' ((apex '' D)ᶜ ∩ read D a g ⁻¹' V) = g w i ⁻¹' V := by
        ext z
        rw [mem_preimage, mem_inter_iff, he]
        by_cases hz : z = q
        · simp only [hz, ne_eq, not_true_eq_false, hi, not_false_eq_true, or_true, row_q,
            mem_preimage, read, true_and, hq]
        rw [row_ne _ _ hz]
        simp only [ne_eq, hi, not_false_eq_true, or_true, mem_preimage, read, ↓reduceIte, true_and]
      rw [hpre]
      exact hV.preimage (hg w i)
  · refine mem_of_superset hD fun i hi ↦ ?_
    change row w i p ∈ (apex '' D)ᶜ ∩ read D a g ⁻¹' V
    rw [row_ne _ _ p_ne_q]
    exact ⟨by simp, by simpa only [mem_preimage, read, ite_eq_left hi] using hw.2⟩

theorem isTotallyDisconnected_compl_apex {D : Set I} (hD : D ∈ ultra) :
    IsTotallyDisconnected (apex '' D)ᶜ := by
  classical
  intro C hsub hc
  suffices ∀ x ∈ C, ∀ y ∈ C, depth y ≤ depth x → x = y by
    intro x hx y hy
    rcases le_total (depth y) (depth x) with h | h
    · exact this x hx y hy h
    · exact (this y hy x hx h).symm
  intro x hx y hy hd
  cases x with
  | apex j =>
    cases y with
    | child _ _ _ => simp only [depth, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, one_ne_zero,
        and_false] at hd
    | apex k =>
      let a (i : I) := if i = j then p else q
      let f := read D a (fun _ i _ ↦ a i)
      have hcont := read_continuousOn hD a (fun _ i _ ↦ a i)
        (fun _ _ ↦ continuous_const) (fun _ _ ↦ rfl)
      have he : a j = a k := (hc.image f (hcont.mono hsub)).subsingleton
        (mem_image_of_mem f hx) (mem_image_of_mem f hy)
      by_contra hn
      have hk : k ≠ j := fun h ↦ hn (congrArg apex h.symm)
      simp only [↓reduceIte, hk, p_ne_q, a] at he
  | child v j u =>
    let D' := D ∩ {i | i ≠ j}
    have hD' : D' ∈ ultra := ultra.inter_mem hD (large_ne j)
    let g (w : Tree) (i : I) (z : Z) := if w = v ∧ i = j then z else q
    let f := read D' (fun _ ↦ q) g
    have hcont : ContinuousOn f (apex '' D')ᶜ := by
      refine read_continuousOn hD' _ _ ?_ (fun _ _ ↦ by simp only [ite_self, g])
      intro w i
      by_cases h : w = v ∧ i = j
      · simp only [g, ite_eq_left h]; exact continuous_id
      · simpa only [g, ite_eq_right h] using (continuous_const : Continuous (fun _ : Z ↦ q))
    have step (w : Tree) (i : I) (z : {z : Z // z ≠ q}) :
        f (child w i z) = if i ∈ D' then f w else g w i z.val := by
      by_cases h : i ∈ D' <;> simp [f, read, h]
    have hsmall (w : Tree) (h : depth w ≤ depth v) : f w = q := by
      induction w with
      | apex _ => rfl
      | child w i z ih =>
        have hlt : depth w < depth v := h
        have hw : w ≠ v := fun he ↦ (lt_irrefl _) (he ▸ hlt)
        rw [step]; simp only [ih hlt.le, ne_eq, hw, false_and, ↓reduceIte, ite_self, g]
    have hsub' : C ⊆ (apex '' D')ᶜ :=
      hsub.trans (compl_subset_compl.mpr (image_mono inter_subset_left))
    have he : f y = u.val := by
      have he' : f y = f (child v j u) := (hc.image f (hcont.mono hsub')).subsingleton
        (mem_image_of_mem f hy) (mem_image_of_mem f hx)
      rw [he', step]; simp only [ne_eq, mem_inter_iff, mem_ofPred_eq, not_true_eq_false, and_false,
          ↓reduceIte, and_self, D', g]
    cases y with
    | apex _ => exact (u.property he.symm).elim
    | child w i z =>
      rw [step, hsmall w (Nat.le_of_succ_le_succ hd)] at he
      by_cases h : w = v ∧ i = j
      · obtain ⟨rfl, rfl⟩ := h
        have hz : z = u := Subtype.ext (by simpa [g, D'] using he)
        rw [hz]
      · exact (u.property (by simpa only [ne_eq, h, ↓reduceIte, ite_self, g] using he.symm)).elim

theorem large_apex {C : Set Tree} (hc : IsPreconnected C) (hn : ¬ C.Subsingleton) :
    {i | apex i ∈ C} ∈ ultra := by
  by_contra h
  have hD := (ultra.mem_or_compl_mem {i | apex i ∈ C}).resolve_left h
  apply hn
  apply isTotallyDisconnected_compl_apex hD C _ hc
  rintro _ ha ⟨i, hi, rfl⟩
  exact hi ha

instance : BiconnectedSpace Tree where
  partition_subsingleton S T hS hT hd _ := by
    by_contra! h
    obtain ⟨i, hi, hi'⟩ := ultra.nonempty_of_mem (ultra.inter_mem
      (large_apex hS h.1.not_subsingleton) (large_apex hT h.2.not_subsingleton))
    exact disjoint_left.mp hd hi hi'

/-! #### Collectionwise normality and paracompactness of `Tree` -/

section Separation

variable {ι : Type} {F : ι → Set Tree}

private abbrev Colour (F : ι → Set Tree) (x : Tree) :=
  {c : Set ι // c.Subsingleton ∧ ∀ j, x ∈ F j → j ∈ c}

private def initial (hd : IsDiscreteFamily F) (x : Tree) : Colour F x :=
  ⟨{j | x ∈ F j}, fun _ hi _ hj ↦ by
    by_contra hn; exact disjoint_left.mp (hd.pairwiseDisjoint hn) hi hj, fun _ h ↦ h⟩

private theorem colour_row (hc : ∀ j, IsClosed (F j)) (hd : IsDiscreteFamily F)
    (w : Tree) (i : I) (c : Colour F w) :
    ∃ f : ∀ z : Z, Colour F (row w i z),
      (∀ j, IsOpen {z | j ∈ (f z).val}) ∧
      (f q).val = (initial hd (apex i)).val ∧
      ((∀ j, row w i p ∈ F j → j ∈ c.val) → c.val ⊆ (f p).val) := by
  classical
  let R := row w i
  let E (j : ι) := R ⁻¹' F j
  let S := ∀ j, R p ∈ F j → j ∈ c.val
  let H (j : ι) := E j ∪ {z | z = p ∧ S ∧ j ∈ c.val}
  have hpair : Pairwise (fun j k ↦ Disjoint (H j) (H k)) := by
    intro j k hjk
    apply disjoint_left.mpr
    rintro z (hj | ⟨rfl, hs, hj⟩) (hk | ⟨hz, hs', hk⟩)
    · exact disjoint_left.mp (hd.pairwiseDisjoint hjk) hj hk
    · subst z; exact hjk (c.property.1 (hs' j hj) hk)
    · exact hjk (c.property.1 hj (hs k hk))
    · exact hjk (c.property.1 hj hk)
  have hclosed (J : Set ι) : IsClosed (⋃ j ∈ J, H j) := by
    have he : (⋃ j ∈ J, H j) =
        (R ⁻¹' ⋃ j ∈ J, F j) ∪ {z | z = p ∧ S ∧ ∃ j ∈ J, j ∈ c.val} := by
      ext z; simp only [mem_iUnion, mem_union, mem_preimage, mem_ofPred, H, E]; grind
    rw [he]
    refine ((hd.isClosed_biUnion hc J).preimage (continuous_row w i)).union ?_
    apply Set.Finite.isClosed
    exact (Set.finite_singleton p).subset fun _ h ↦ h.1
  have hH := isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion hpair hclosed
  have : CollectionwiseNormalSpace Z := collectionwiseNormalSpace_of_paracompactSpace
  obtain ⟨U, hUo, hHU, hUd⟩ := CollectionwiseNormalSpace.disjoint_open_expansion H
    (fun j ↦ by simpa only [mem_singleton_iff, iUnion_iUnion_eq_left] using hclosed { j }) hH
  let V (j : ι) := if apex i ∈ F j then U j else U j \ {q}
  have hVU (j) : V j ⊆ U j := by unfold V; split; exacts [subset_rfl, sdiff_subset]
  have hsub (j) : H j ⊆ V j := by
    intro z hz
    unfold V; split
    · exact hHU _ hz
    rename_i hn
    refine ⟨hHU _ hz, ?_⟩
    rintro rfl
    rcases hz with h | h
    · exact hn (by change row w i q ∈ F j at h; rwa [row_q] at h)
    · exact p_ne_q h.1.symm
  let f (z : Z) : Colour F (R z) :=
    ⟨{j | z ∈ V j}, fun j hj k hk ↦ by
      by_contra h; exact disjoint_left.mp (hUd h) (hVU j hj) (hVU k hk),
      fun j hj ↦ hsub j (Or.inl hj)⟩
  refine ⟨f, fun j ↦ ?_, ?_, fun hs j hj ↦ hsub j (Or.inr ⟨rfl, hs, hj⟩)⟩
  · change IsOpen (V j); unfold V; split
    · exact hUo j
    · exact (hUo j).sdiff isClosed_singleton
  · ext j
    change q ∈ V j ↔ apex i ∈ F j
    constructor
    · intro h; by_contra hn; simp only [hn, ↓reduceIte, Set.mem_sdiff, mem_singleton_iff,
        not_true_eq_false, and_false, V] at h
    · intro h; exact hsub j (Or.inl (show row w i q ∈ F j by rwa [row_q]))

instance : CollectionwiseNormalSpace Tree where
  expand S hc hd := by
    classical
    let H := fun j : S ↦ j.val
    have hc' (j : S) : IsClosed (H j) := hc _ j.property
    choose g hg hq hp using colour_row hc' hd
    let f (x : Tree) : Colour H x :=
      x.rec (motive := fun w ↦ Colour H w) (fun i ↦ initial hd (apex i))
        (fun w i z c ↦ ⟨(g w i c z.val).val, (g w i c z.val).property.1,
          fun j h ↦ (g w i c z.val).property.2 j (by rwa [row_ne _ _ z.property])⟩)
    have hstep (w : Tree) (i : I) (z : Z) :
        (f (row w i z)).val = (g w i (f w) z).val := by
      by_cases hz : z = q
      · subst z
        exact (congrArg (fun x ↦ (f x).val) (row_q w i)).trans (hq w i (f w)).symm
      exact congrArg (fun x ↦ (f x).val) (row_ne w i hz)
    refine ⟨fun j ↦ {x | j ∈ (f x).val}, fun j ↦ ?_, fun j x hx ↦ (f x).property.2 j hx,
      fun j k hjk ↦ disjoint_left.mpr fun x hj hk ↦ hjk ((f x).property.1 hj hk)⟩
    apply isOpen_iff.mpr
    refine ⟨fun w i ↦ ?_, fun w hw ↦ ?_⟩
    · convert hg w i (f w) j using 1
      ext z; simp only [mem_preimage, mem_ofPred, hstep]
    · let J := (f w).valᶜ
      have hn : w ∉ ⋃ k ∈ J, H k := by
        intro h; obtain ⟨k, hk, hkw⟩ := mem_iUnion₂.mp h
        exact hk ((f w).property.2 k hkw)
      refine mem_of_superset ((isClosed_iff.mp (hd.isClosed_biUnion hc' J)).2 w hn) fun i hi ↦ ?_
      change j ∈ (f (row w i p)).val
      rw [hstep]
      refine hp w i (f w) ?_ hw
      intro k hk; by_contra hn'; exact hi (mem_iUnion₂.mpr ⟨k, hn', hk⟩)

end Separation

instance : NormalSpace Tree := inferInstance
instance : RegularSpace Tree := inferInstance
instance : T2Space Tree := inferInstance

/-- Discrete closed family helper on `Tree`. -/
private theorem isDiscreteFamily_of_pieces {n : ℕ} {J : Set (Tree × I)}
    (hJ : ∀ a ∈ J, a.2.2 = n) (K : Tree × I → Set Z)
    (hKcl : ∀ a ∈ J, IsClosed (K a)) (hKq : ∀ a ∈ J, q ∉ K a) :
    IsDiscreteFamily (fun a : J ↦ row a.val.1 a.val.2 '' K a.val) := by
  refine isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion ?_ ?_
  · rintro ⟨⟨v, j⟩, hv⟩ ⟨⟨w, i⟩, hw⟩ hne
    rw [Set.disjoint_left]
    rintro _ ⟨y, hy, rfl⟩ ⟨z, hz, he⟩
    obtain ⟨hvw, hji, _⟩ := row_match (fun e ↦ hKq _ hw (e ▸ hz)) he
    exact hne (Subtype.ext (Prod.ext hvw.symm hji.symm))
  · intro S
    let H := ⋃ a ∈ S, row a.val.1 a.val.2 '' K a.val
    have hmem (w : Tree) (i : I) (z : Z) :
        row w i z ∈ H ↔ ∃ h : (w, i) ∈ J, (⟨(w, i), h⟩ : J) ∈ S ∧ z ∈ K (w, i) := by
      constructor
      · intro h
        obtain ⟨⟨⟨v, j⟩, hv⟩, hS, y, hy, he⟩ := mem_iUnion₂.mp h
        obtain ⟨rfl, rfl, rfl⟩ := row_match (fun e ↦ hKq _ hv (e ▸ hy)) he
        exact ⟨hv, hS, hy⟩
      · rintro ⟨hv, hS, hz⟩
        exact mem_iUnion₂.mpr ⟨⟨(w, i), hv⟩, hS, z, hz, rfl⟩
    change IsClosed H
    rw [isClosed_iff]
    refine ⟨fun w i ↦ ?_, fun w _ ↦ ?_⟩
    · by_cases h : ∃ hv : (w, i) ∈ J, (⟨(w, i), hv⟩ : J) ∈ S
      · obtain ⟨hv, hS⟩ := h
        have heq : row w i ⁻¹' H = K (w, i) := by
          ext z; simp only [mem_preimage, hmem, hS, true_and, hv, exists_const]
        rw [heq]; exact hKcl _ hv
      · have heq : row w i ⁻¹' H = ∅ := eq_empty_of_forall_notMem fun z hz ↦ by
          obtain ⟨hv, hS, _⟩ := (hmem w i z).mp hz; exact h ⟨hv, hS⟩
        rw [heq]; exact isClosed_empty
    · refine mem_of_superset (tail_mem_ultra (n + 1)) fun i hi hm ↦ ?_
      obtain ⟨hv, _, _⟩ := (hmem w i p).mp hm
      have h1 : i.2 = n := hJ (w, i) hv
      have h2 : n + 1 ≤ i.2 := hi
      omega

/-- `Tree` is paracompact: expand the apexes into one discrete open layer, then use Lindelöfness
of the remaining closed subset of each row `Z` grouped by `(i.2, m) : ℕ × ℕ` to build a
`σ`-locally-finite open refinement. -/
instance : ParacompactSpace Tree := by
  apply paracompactSpace_of_sigma_locallyFinite
  intro U ho hU
  have hapex_cov : ∀ i : I, ∃ u ∈ U, apex i ∈ u := fun i ↦
    mem_sUnion.mp (hU.symm ▸ mem_univ (apex i))
  choose uApex huApex hmemApex using hapex_cov
  have hdiscApex : IsDiscreteFamily (fun i : I ↦ ({apex i} : Set Tree)) := by
    refine isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion
      (fun i j hij ↦ disjoint_singleton.mpr fun e ↦ hij (apex_injective e)) fun S ↦ ?_
    refine closed_subset_apex ?_
    rintro _ h
    obtain ⟨i, -, rfl⟩ := mem_iUnion₂.mp h
    exact mem_range_self i
  obtain ⟨W, hWo, hsubW, hWu, hWdisc⟩ := CollectionwiseNormalSpace.discrete_open_expansion
    (fun i : I ↦ ({apex i} : Set Tree)) uApex (fun _ ↦ isClosed_singleton) hdiscApex
    (fun i ↦ ho _ (huApex i)) (fun i _ hx ↦ by rw [mem_singleton_iff.mp hx]; exact hmemApex i)
  -- On each row `(w, i)`, `K₀ w i := (row w i ⁻¹' W i)ᶜ` is closed in Lindelöf regular `Z`,
  -- misses `q`, and is covered by countably many closed sets `F w i m`.
  have hrow_cov : ∀ (w : Tree) (i : I), ∃ (F : ℕ → Set Z) (uF : ℕ → Set Tree),
      (∀ m, IsClosed (F m)) ∧ (∀ m, q ∉ F m) ∧ (∀ m, uF m ∈ U) ∧
      (∀ m, row w i '' F m ⊆ uF m) ∧ (row w i ⁻¹' W i)ᶜ ⊆ ⋃ m, F m := by
    intro w i
    let K₀ : Set Z := (row w i ⁻¹' W i)ᶜ
    have hK₀_cl : IsClosed K₀ := ((hWo i).preimage (continuous_row w i)).isClosed_compl
    have hK₀_lind : IsLindelof K₀ := hK₀_cl.isLindelof
    have hq_notK₀ : q ∉ K₀ := fun hq ↦ hq (by rw [mem_preimage, row_q]; exact hsubW i rfl)
    have hpt : ∀ z : K₀, ∃ (u : Set Tree) (V : Set Z), u ∈ U ∧ IsOpen V ∧ z.val ∈ V ∧
        closure V ⊆ row w i ⁻¹' u ∧ q ∉ closure V := fun z ↦ by
      obtain ⟨u, hu, hzu⟩ := mem_sUnion.mp (hU.symm ▸ mem_univ (row w i z.val))
      have hopen : IsOpen ((row w i ⁻¹' u) \ {q}) :=
        ((ho u hu).preimage (continuous_row w i)).sdiff isClosed_singleton
      have hz_mem : z.val ∈ (row w i ⁻¹' u) \ {q} :=
        ⟨hzu, fun hq ↦ hq_notK₀ (hq ▸ z.property)⟩
      obtain ⟨K, hKnhds, hKcl, hKsub⟩ := exists_mem_nhds_isClosed_subset (hopen.mem_nhds hz_mem)
      obtain ⟨V, hVK, hVo, hzV⟩ := mem_nhds_iff.mp hKnhds
      have hVcl : closure V ⊆ (row w i ⁻¹' u) \ {q} := (closure_minimal hVK hKcl).trans hKsub
      exact ⟨u, V, hu, hVo, hzV, hVcl.trans sdiff_subset, fun hq ↦ (hVcl hq).2 rfl⟩
    choose uz Vz huz hVzo hzVz hVzcl hVzq using hpt
    obtain ⟨S, hScnt, hScov⟩ := hK₀_lind.elim_countable_subcover Vz hVzo
      (fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩, hzVz ⟨z, hz⟩⟩)
    rcases S.eq_empty_or_nonempty with hSemp | hSne
    · obtain ⟨u₀, hu₀, _⟩ := mem_sUnion.mp (hU.symm ▸ mem_univ (apex i))
      refine ⟨fun _ ↦ ∅, fun _ ↦ u₀, fun _ ↦ isClosed_empty, fun _ h ↦ h,
        fun _ ↦ hu₀, fun _ ↦ by simp only [image_empty, empty_subset], ?_⟩
      intro z hz
      have := hScov hz
      simp only [hSemp, mem_empty_iff_false, iUnion_of_empty, iUnion_empty] at this
    · obtain ⟨f, hf⟩ := hScnt.exists_eq_range hSne
      refine ⟨fun m ↦ closure (Vz (f m)), fun m ↦ uz (f m), fun _ ↦ isClosed_closure,
        fun m ↦ hVzq (f m), fun m ↦ huz (f m),
        fun m ↦ image_subset_iff.mpr (hVzcl (f m)), ?_⟩
      intro z hz
      obtain ⟨s, hsS, hzs⟩ := mem_iUnion₂.mp (hScov hz)
      rw [hf] at hsS
      obtain ⟨m, rfl⟩ := hsS
      exact mem_iUnion.mpr ⟨m, subset_closure hzs⟩
  choose F uF hFcl hFq huF hFsub hFcov using hrow_cov
  have hlayer : ∀ p : ℕ × ℕ, ∃ R : Set (Set Tree), (∀ r ∈ R, IsOpen r) ∧
      LocallyFinite (fun r : R ↦ r.val) ∧ (∀ r ∈ R, ∃ u ∈ U, r ⊆ u) ∧
      ∀ (w : Tree) (i : I), i.2 = p.1 → row w i '' F w i p.2 ⊆ ⋃₀ R := by
    rintro ⟨n, m⟩
    let J : Set (Tree × I) := {a | a.2.2 = n}
    have hdisc : IsDiscreteFamily (fun a : J ↦ row a.val.1 a.val.2 '' F a.val.1 a.val.2 m) :=
      isDiscreteFamily_of_pieces (fun _ h ↦ h) (fun a ↦ F a.1 a.2 m)
        (fun a _ ↦ hFcl a.1 a.2 m) (fun a _ ↦ hFq a.1 a.2 m)
    obtain ⟨V, hVo, hFV, hVu, hVdisc⟩ := CollectionwiseNormalSpace.discrete_open_expansion
      (fun a : J ↦ row a.val.1 a.val.2 '' F a.val.1 a.val.2 m)
      (fun a : J ↦ uF a.val.1 a.val.2 m)
      (fun a ↦ (isClosedEmbedding_row a.val.1 a.val.2).isClosedMap _ (hFcl a.val.1 a.val.2 m))
      hdisc (fun a ↦ ho _ (huF a.val.1 a.val.2 m)) (fun a ↦ hFsub a.val.1 a.val.2 m)
    refine ⟨range V, ?_, hVdisc.locallyFinite.on_range, ?_, ?_⟩
    · rintro _ ⟨a, rfl⟩; exact hVo a
    · rintro _ ⟨a, rfl⟩; exact ⟨uF a.val.1 a.val.2 m, huF a.val.1 a.val.2 m, hVu a⟩
    · intro w i hi x hx
      exact mem_sUnion.mpr ⟨V ⟨(w, i), hi⟩, mem_range_self _, hFV ⟨(w, i), hi⟩ hx⟩
  choose Rnm hRnmo hRnmlf hRnmsub hRnmcov using hlayer
  let fam : ℕ → Set (Set Tree)
    | 0 => range W
    | k + 1 => Rnm (Nat.unpair k)
  refine ⟨fam, fun k r hr ↦ ?_, ?_, fun k ↦ ?_, fun k r hr ↦ ?_⟩
  · cases k with
    | zero => obtain ⟨i, rfl⟩ := hr; exact hWo i
    | succ k => exact hRnmo (Nat.unpair k) r hr
  · apply eq_univ_of_forall
    intro x
    cases x with
    | apex i =>
      exact mem_iUnion.mpr ⟨0, mem_sUnion.mpr ⟨W i, mem_range_self i, hsubW i rfl⟩⟩
    | child w i z =>
      by_cases hW : child w i z ∈ W i
      · exact mem_iUnion.mpr ⟨0, mem_sUnion.mpr ⟨W i, mem_range_self i, hW⟩⟩
      · have hzK : z.val ∈ (row w i ⁻¹' W i)ᶜ := by
          change row w i z.val ∉ W i; rw [row_ne _ _ z.property]; exact hW
        obtain ⟨m, hm⟩ := mem_iUnion.mp (hFcov w i hzK)
        refine mem_iUnion.mpr ⟨Nat.pair i.2 m + 1, ?_⟩
        simp only [fam, Nat.unpair_pair]
        exact hRnmcov (i.2, m) w i rfl ⟨z.val, hm, row_ne w i z.property⟩
  · cases k with
    | zero => exact hWdisc.locallyFinite.on_range
    | succ k => exact hRnmlf (Nat.unpair k)
  · cases k with
    | zero => obtain ⟨i, rfl⟩ := hr; exact ⟨uApex i, huApex i, hWu i⟩
    | succ k => exact hRnmsub (Nat.unpair k) r hr

/-- `Tree` is sequentially discrete: any sequence hitting some row infinitely often is eventually
constant by sequential discreteness of `Z`, while any sequence hitting every row only finitely
often forms a closed discrete set (since `ultra` misses every countable index set). -/
instance : SequentiallyDiscreteSpace Tree where
  eventually_eq_of_tendsto u x hu := by
    by_contra hnot
    rw [Filter.not_eventually] at hnot
    have hex : ∀ N : ℕ, ∃ k ≥ N, u k ≠ x := fun N ↦ (frequently_atTop.mp hnot) N
    choose f hfge hfne using hex
    let φ : ℕ → ℕ := Nat.rec (f 0) fun _ prev ↦ f (prev + 1)
    have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun n ↦
      Nat.lt_of_succ_le (hfge (φ n + 1))
    have hφ_ne : ∀ j, u (φ j) ≠ x := fun j ↦ by
      cases j with
      | zero => exact hfne 0
      | succ n => exact hfne (φ n + 1)
    let v : ℕ → Tree := u ∘ φ
    have hv : Tendsto v atTop (𝓝 x) := hu.comp hφ_mono.tendsto_atTop
    by_cases hrow : ∃ (w : Tree) (i : I), ∃ᶠ j in atTop, v j ∈ range (row w i)
    · obtain ⟨w, i, hfreq⟩ := hrow
      have hex2 : ∀ N : ℕ, ∃ j ≥ N, v j ∈ range (row w i) := fun N ↦ (frequently_atTop.mp hfreq) N
      choose g hgge hgmem using hex2
      let ψ : ℕ → ℕ := Nat.rec (g 0) fun _ prev ↦ g (prev + 1)
      have hψ_mono : StrictMono ψ := strictMono_nat_of_lt_succ fun n ↦
        Nat.lt_of_succ_le (hgge (ψ n + 1))
      have hψ_mem : ∀ k, v (ψ k) ∈ range (row w i) := fun k ↦ by
        cases k with
        | zero => exact hgmem 0
        | succ n => exact hgmem (ψ n + 1)
      choose z hz using hψ_mem
      have hx_row : x ∈ range (row w i) :=
        (isClosedEmbedding_row w i).isClosed_range.mem_of_tendsto (hv.comp hψ_mono.tendsto_atTop)
          (Eventually.of_forall fun k ↦ ⟨z k, hz k⟩)
      obtain ⟨zx, rfl⟩ := hx_row
      have hz_tend : Tendsto z atTop (𝓝 zx) := by
        rw [(isClosedEmbedding_row w i).isEmbedding.tendsto_nhds_iff]
        exact (hv.comp hψ_mono.tendsto_atTop).congr fun k ↦ (hz k).symm
      obtain ⟨k, hk⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto z zx hz_tend).exists
      exact hφ_ne (ψ k) (show v (ψ k) = row w i zx by rw [← hz k, hk])
    · push Not at hrow
      have hF_closed : IsClosed (range v) := by
        rw [isClosed_iff]
        refine ⟨fun w i ↦ ?_, fun w _ ↦ ?_⟩
        · obtain ⟨N, hN⟩ := eventually_atTop.mp (hrow w i)
          have hfin : (row w i ⁻¹' range v).Finite := by
            refine ((Finset.range N).finite_toSet.image v).preimage (row_injective w i).injOn
              |>.subset fun z ⟨j, hj⟩ ↦ ⟨j, Finset.mem_range.mpr ?_, hj⟩
            by_contra hge
            exact hN j (not_lt.mp hge) ⟨z, hj.symm⟩
          exact hfin.isClosed
        · have hcnt : {i : I | row w i p ∈ range v}.Countable := by
            have hinj : Function.Injective (fun i : I ↦ row w i p) :=
              fun _ _ he ↦ (row_match p_ne_q he).2.1
            exact (countable_range v).preimage hinj
          have hmem : ({i : I | row w i p ∈ range v})ᶜ ∈ ultra :=
            mem_ultra_of_countable_compl (by simpa only [compl_compl] using hcnt)
          exact hmem
      have hx_notF : x ∉ range v := by rintro ⟨j, hj⟩; exact hφ_ne j hj
      obtain ⟨K, hK⟩ := eventually_atTop.mp (hv (hF_closed.isOpen_compl.mem_nhds hx_notF))
      exact hK K le_rfl (mem_range_self K)

theorem not_lindelofSpace : ¬ LindelofSpace Tree := by
  intro hL
  have hcl : IsClosed (range apex) := closed_subset_apex Subset.rfl
  have hlind : IsLindelof (range apex) := hcl.isLindelof
  have hcnt : (range apex).Countable := by
    have hcov : range apex ⊆ ⋃ x : range apex, ({x.val} ∪ (range apex)ᶜ) := fun y hy ↦
      mem_iUnion.mpr ⟨⟨y, hy⟩, Or.inl rfl⟩
    have ho : ∀ x : range apex, IsOpen ({x.val} ∪ (range apex)ᶜ) := fun x ↦ by
      have heq : ({x.val} ∪ (range apex)ᶜ) = (range apex \ {x.val})ᶜ := by
        ext y; by_cases hy : y ∈ range apex <;> by_cases hxy : y = x.val <;> simp [hy, hxy]
      rw [heq]; exact (closed_subset_apex sdiff_subset).isOpen_compl
    obtain ⟨S, hScnt, hScov⟩ := hlind.elim_countable_subcover _ ho hcov
    refine (hScnt.image Subtype.val).mono fun y hy ↦ ?_
    obtain ⟨x, hxS, hxy⟩ := mem_iUnion₂.mp (hScov hy)
    rcases hxy with rfl | hnot
    · exact ⟨x, hxS, rfl⟩
    · exact (hnot hy).elim
  exact notMem_ultra_of_countable
    (by simpa only [preimage_range] using hcnt.preimage apex_injective) univ_mem

theorem isMeagre_univ : IsMeagre (Set.univ : Set Tree) := by
  have huniv : (Set.univ : Set Tree) = ⋃ n : ℕ, {x : Tree | depth x ≤ n} := by
    ext x; simp only [mem_univ, mem_iUnion, mem_ofPred_eq, true_iff]; exact ⟨depth x, le_rfl⟩
  rw [huniv]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  have hcl : IsClosed {x : Tree | depth x ≤ n} := by
    rw [isClosed_iff]
    refine ⟨fun w i ↦ ?_, fun w hw ↦ ?_⟩
    · by_cases h : depth w < n
      · have heq : row w i ⁻¹' {x : Tree | depth x ≤ n} = Set.univ := by
          ext z; by_cases hz : z = q
          · simp only [preimage_ofPred_eq, hz, mem_ofPred_eq, row_q, depth, zero_le, mem_univ]
          · rw [mem_preimage, row_ne _ _ hz]; simp [depth]; omega
        rw [heq]; exact isClosed_univ
      · have heq : row w i ⁻¹' {x : Tree | depth x ≤ n} = {q} := by
          ext z; by_cases hz : z = q
          · simp only [preimage_ofPred_eq, hz, mem_ofPred_eq, row_q, depth, zero_le,
              mem_singleton_iff]
          · rw [mem_preimage, row_ne _ _ hz]; simp [depth, hz]; omega
        rw [heq]; exact isClosed_singleton
    · refine mem_of_superset univ_mem fun i _ hmem ↦ ?_
      change depth (row w i p) ≤ n at hmem
      rw [row_ne _ _ p_ne_q] at hmem
      change ¬ depth w ≤ n at hw
      simp only [depth] at hmem; omega
  rw [hcl.isNowhereDense_iff]
  refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
  have hopen : IsOpen (interior {x : Tree | depth x ≤ n}) := isOpen_interior
  have hstep : ∀ k : ℕ, ∀ w ∈ interior {x : Tree | depth x ≤ n},
      ∃ y ∈ interior {x : Tree | depth x ≤ n}, depth w + k ≤ depth y := by
    intro k
    induction k with
    | zero => intro w hw; exact ⟨w, hw, le_rfl⟩
    | succ k ih =>
      intro w hw
      obtain ⟨i, hi⟩ := ultra.nonempty_of_mem ((isOpen_iff.mp hopen).2 w hw)
      obtain ⟨y, hy, hdy⟩ := ih (row w i p) hi
      rw [row_ne _ _ p_ne_q] at hdy
      exact ⟨y, hy, by simp only [depth] at hdy; omega⟩
  obtain ⟨y, hy, hdy⟩ := hstep (n + 1) x hx
  have hle : depth y ≤ n := interior_subset hy
  omega

theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set Tree) :=
  not_not.mpr isMeagre_univ

theorem containsBetaNat : ContainsBetaNat Tree := by
  obtain ⟨e, he⟩ := ErdosNormSplit.Space.containsBetaNat.out
  exact ⟨⟨_, (isClosedEmbedding_row (apex (rimIdx 0)) (rimIdx 0)).isEmbedding.comp he⟩⟩

theorem card_le : CardinalityAtMostTwoToContinuum Tree := by
  have hinf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
  have hI : #I ≤ 2 ^ 𝔠 := by
    have h1 : #(OmegaOne × ℕ) ≤ 2 ^ 𝔠 := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
      have hOeq : #OmegaOne = ℵ₁ := by
        change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
        rw [Cardinal.mk_toType, Ordinal.card_omega]
      have hO : #OmegaOne ≤ 2 ^ 𝔠 := by
        rw [hOeq, ← Cardinal.succ_aleph0]
        exact (Order.succ_le_of_lt Cardinal.aleph0_lt_continuum).trans (Cardinal.cantor 𝔠).le
      exact (mul_le_mul' hO hinf).trans_eq (Cardinal.mul_eq_self hinf)
    exact h1
  have hZ : #{z : Z // z ≠ q} ≤ 2 ^ 𝔠 :=
    (Cardinal.mk_le_of_injective Subtype.val_injective).trans ErdosNormSplit.Space.card_le
  have hdepth : ∀ n : ℕ, #{x : Tree // depth x ≤ n} ≤ 2 ^ 𝔠 := by
    intro n
    induction n with
    | zero =>
      let f : I → {x : Tree // depth x ≤ 0} := fun i ↦ ⟨apex i, le_rfl⟩
      have hf : Function.Surjective f := fun ⟨x, hx⟩ ↦ by
        cases x with
        | apex i => exact ⟨i, rfl⟩
        | child _ _ _ => simp only [depth, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, one_ne_zero,
            and_false] at hx
      exact (Cardinal.mk_le_of_surjective hf).trans hI
    | succ n ih =>
      let f : {x : Tree // depth x ≤ n} ⊕
          ({x : Tree // depth x ≤ n} × I × {z : Z // z ≠ q}) → {x : Tree // depth x ≤ n + 1}
        | Sum.inl w => ⟨w.val, Nat.le_succ_of_le w.property⟩
        | Sum.inr (w, i, z) => ⟨child w.val i z, Nat.succ_le_succ w.property⟩
      have hf : Function.Surjective f := fun ⟨x, hx⟩ ↦ by
        cases x with
        | apex i => exact ⟨Sum.inl ⟨apex i, Nat.zero_le n⟩, rfl⟩
        | child w i z =>
          exact ⟨Sum.inr (⟨w, Nat.le_of_succ_le_succ hx⟩, i, z), rfl⟩
      refine (Cardinal.mk_le_of_surjective hf).trans ?_
      simp only [Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.lift_id]
      have hprod : #{x : Tree // depth x ≤ n} * (#I * #{z : Z // z ≠ q}) ≤ 2 ^ 𝔠 :=
        (mul_le_mul' ih ((mul_le_mul' hI hZ).trans_eq (Cardinal.mul_eq_self hinf))).trans_eq
          (Cardinal.mul_eq_self hinf)
      exact (add_le_add ih hprod).trans_eq (Cardinal.add_eq_self hinf)
  let g : (n : ℕ) × {x : Tree // depth x ≤ n} → Tree := fun s ↦ s.2.val
  have hg : Function.Surjective g := fun x ↦ ⟨⟨depth x, ⟨x, le_rfl⟩⟩, rfl⟩
  refine (Cardinal.mk_le_of_surjective hg).trans ?_
  rw [Cardinal.mk_sigma]
  calc Cardinal.sum (fun n : ℕ ↦ #{x : Tree // depth x ≤ n})
      ≤ Cardinal.sum (fun _ : ℕ ↦ (2 : Cardinal.{0}) ^ 𝔠) := Cardinal.sum_le_sum _ _ hdepth
    _ = ℵ₀ * 2 ^ 𝔠 := by simp only [sum_const, lift_eq_id, mk_eq_aleph0, id_eq]
    _ = 2 ^ 𝔠 := Cardinal.mul_eq_right hinf hinf Cardinal.aleph0_ne_zero

end Tree

/-! ### Section 2: Second-category decoration `Rich` (Row `7951`) -/

/-- The second-category uniform bridge tree obtained by gluing `ErdosRim.Space` along its
countable closed discrete rim to the apexes `apex (rimIdx n)` of `Tree`. -/
inductive Rich : Type
  | tree (x : Tree)
  | rimOff (e : ErdosRim.E)

namespace Rich

/-- Inclusion of `Tree` into `Rich`. -/
def inl : Tree → Rich := Rich.tree

/-- Inclusion of `ErdosRim.Space` into `Rich`, identifying `inr n` with `apex (rimIdx n)`. -/
def inr : ErdosRim.Space → Rich
  | .inl e => Rich.rimOff e
  | .inr n => Rich.tree (Tree.apex (rimIdx n))

theorem inl_injective : Function.Injective inl := fun _ _ h ↦ by cases h; rfl

theorem inr_injective : Function.Injective inr := by
  rintro (e₁ | n₁) (e₂ | n₂) h
  · cases h; rfl
  · cases h
  · cases h
  · have := Tree.apex_injective (inl_injective h)
    exact congrArg ErdosRim.Space.inr (congrArg Prod.snd this)

theorem rimOff_injective : Function.Injective Rich.rimOff := fun _ _ h ↦ by cases h; rfl

/-- Pushout (quotient) topology on `Rich`. -/
instance : TopologicalSpace Rich where
  IsOpen U := IsOpen (inl ⁻¹' U) ∧ IsOpen (inr ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, isOpen_univ⟩
  isOpen_inter _ _ hU hV := ⟨hU.1.inter hV.1, hU.2.inter hV.2⟩
  isOpen_sUnion _ h := ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun U hU ↦ (h U hU).1,
    by rw [preimage_sUnion]; exact isOpen_biUnion fun U hU ↦ (h U hU).2⟩

theorem isOpen_iff {U : Set Rich} : IsOpen U ↔ IsOpen (inl ⁻¹' U) ∧ IsOpen (inr ⁻¹' U) := Iff.rfl

theorem isClosed_iff {F : Set Rich} : IsClosed F ↔ IsClosed (inl ⁻¹' F) ∧ IsClosed (inr ⁻¹' F) := by
  rw [← isOpen_compl_iff, isOpen_iff, preimage_compl, preimage_compl,
    isOpen_compl_iff, isOpen_compl_iff]

theorem continuous_inl : Continuous inl := continuous_def.mpr fun _ h ↦ h.1
theorem continuous_inr : Continuous inr := continuous_def.mpr fun _ h ↦ h.2

/-- Every subset of `ErdosRim.rim` is closed in `ErdosRim.Space`. -/
private theorem isClosed_subset_rim {S : Set ErdosRim.Space} (hS : S ⊆ ErdosRim.rim) :
    IsClosed S := by
  rw [← isOpen_compl_iff, ErdosRim.isOpen_iff]
  refine ⟨?_, fun n _ ↦ ⟨0, 1, ∅, one_pos, ErdosRim.isTameAt_empty n, fun y _ _ _ hmem ↦ ?_⟩⟩
  · have hpre : ErdosRim.Space.inl ⁻¹' Sᶜ = Set.univ := by
      ext e; simp only [mem_preimage, mem_compl_iff, mem_univ, iff_true]
      intro h; obtain ⟨n, hn⟩ := hS h; cases hn
    rw [hpre]; exact isOpen_univ
  · obtain ⟨m, hm⟩ := hS hmem; cases hm

theorem isClosedEmbedding_inl : IsClosedEmbedding inl := by
  refine .of_continuous_injective_isClosedMap continuous_inl inl_injective fun F hF ↦ ?_
  rw [isClosed_iff]
  refine ⟨by rwa [preimage_image_eq _ inl_injective], isClosed_subset_rim ?_⟩
  rintro (e | n) ⟨x, _, hx⟩
  · cases hx
  · exact mem_range_self n

theorem isClosedEmbedding_inr : IsClosedEmbedding inr := by
  refine .of_continuous_injective_isClosedMap continuous_inr inr_injective fun F hF ↦ ?_
  rw [isClosed_iff]
  refine ⟨Tree.closed_subset_apex ?_, by rwa [preimage_image_eq _ inr_injective]⟩
  rintro x ⟨y, _, hy⟩
  cases y with
  | inl e => cases hy
  | inr n => exact ⟨rimIdx n, inl_injective hy⟩

theorem isOpenEmbedding_rimOff : IsOpenEmbedding Rich.rimOff := by
  refine .of_continuous_injective_isOpenMap
    (continuous_inr.comp ErdosRim.isOpenEmbedding_inl.continuous) rimOff_injective fun U hU ↦ ?_
  rw [isOpen_iff]
  refine ⟨?_, ?_⟩
  · have hpre : inl ⁻¹' (Rich.rimOff '' U) = ∅ := eq_empty_of_forall_notMem fun x ⟨e, _, he⟩ ↦ by
      cases he
    rw [hpre]; exact isOpen_empty
  · have hpre : inr ⁻¹' (Rich.rimOff '' U) = ErdosRim.Space.inl '' U := by
      ext y; cases y with
      | inl e =>
        simp only [mem_preimage, mem_image, inr]
        exact ⟨fun ⟨e', he', h⟩ ↦ ⟨e', he', congrArg ErdosRim.Space.inl (rimOff_injective h)⟩,
          fun ⟨e', he', h⟩ ↦ ⟨e', he', congrArg Rich.rimOff (ErdosRim.Space.inl_injective h)⟩⟩
      | inr n =>
        simp only [mem_preimage, mem_image, inr]
        constructor
        · rintro ⟨_, _, h⟩; cases h
        · rintro ⟨_, _, h⟩; cases h
    rw [hpre]; exact ErdosRim.isOpenEmbedding_inl.isOpenMap U hU

instance : Nonempty Rich := ⟨inl (Tree.apex (rimIdx 0))⟩

instance : Nontrivial Rich :=
  ⟨⟨inl (Tree.apex (rimIdx 0)), inl (Tree.apex (rimIdx 1)), fun h ↦ by
    have := congrArg Prod.snd (Tree.apex_injective (inl_injective h))
    simp only [rimIdx, zero_ne_one] at this⟩⟩

instance : T1Space Rich where
  t1 z := by
    rw [isClosed_iff]
    cases z with
    | tree x =>
      exact ⟨by
        have h : inl ⁻¹' {Rich.tree x} = {x} := by ext y; exact inl_injective.eq_iff
        rw [h]; exact isClosed_singleton,
        isClosed_subset_rim fun y hy ↦ by
          cases y with
          | inl e => cases hy
          | inr n => exact mem_range_self n⟩
    | rimOff e =>
      exact ⟨by
        have h : inl ⁻¹' {Rich.rimOff e} = ∅ := eq_empty_of_forall_notMem fun _ hx ↦ by cases hx
        rw [h]; exact isClosed_empty, by
        have h : inr ⁻¹' {Rich.rimOff e} = {ErdosRim.Space.inl e} := by
          ext y; cases y with
          | inl e' => simp only [mem_preimage, inr, mem_singleton_iff, rimOff_injective.eq_iff,
              ErdosRim.Space.inl.injEq]
          | inr n => simp only [mem_preimage, inr, mem_singleton_iff, reduceCtorEq]
        rw [h]; exact isClosed_singleton⟩

instance : NormalSpace Rich := ⟨fun A B hA hB hAB ↦ by
  obtain ⟨fT, hfTA, hfTB, _⟩ := exists_continuous_zero_one_of_isClosed
    (hA.preimage continuous_inl) (hB.preimage continuous_inl) (hAB.preimage inl)
  let AR : Set ErdosRim.Space := inr ⁻¹' A
  let BR : Set ErdosRim.Space := inr ⁻¹' B
  let K : Set ErdosRim.Space := ErdosRim.rim ∪ AR ∪ BR
  have hAR : IsClosed AR := hA.preimage continuous_inr
  have hBR : IsClosed BR := hB.preimage continuous_inr
  have hK : IsClosed K := (ErdosRim.isClosed_rim.union hAR).union hBR
  classical
  let raw : ErdosRim.Space → ℝ
    | .inr n => fT (Tree.apex (rimIdx n))
    | .inl e => if ErdosRim.Space.inl e ∈ AR then 0 else 1
  have hraw_A : ∀ y ∈ AR, raw y = 0 := fun y hy ↦ by
    cases y with
    | inl e => simp only [hy, ↓reduceIte, raw]
    | inr n => exact hfTA hy
  have hraw_B : ∀ y ∈ BR, raw y = 1 := fun y hy ↦ by
    cases y with
    | inl e =>
      have hnotA : ErdosRim.Space.inl e ∉ AR := fun ha ↦ Set.disjoint_left.mp hAB ha hy
      simp only [hnotA, ↓reduceIte, raw]
    | inr n => exact hfTB hy
  have hcont_K : Continuous (fun y : K ↦ raw y.val) := by
    have h1 : ContinuousOn raw ErdosRim.rim := by
      refine continuousOn_iff_continuous_domRestrict.mpr ?_
      rw [continuous_def]
      intro V _
      rw [isOpen_induced_iff]
      refine ⟨(ErdosRim.rim \ {y ∈ ErdosRim.rim | raw y ∈ V})ᶜ,
        (isClosed_subset_rim sdiff_subset).isOpen_compl, ?_⟩
      ext ⟨y, hy⟩
      constructor
      · intro h; by_contra hnot; exact h ⟨hy, fun h' ↦ hnot h'.2⟩
      · intro hv h; exact h.2 ⟨hy, hv⟩
    have h2 : ContinuousOn raw AR := continuousOn_const.congr fun y hy ↦ hraw_A y hy
    have h3 : ContinuousOn raw BR := continuousOn_const.congr fun y hy ↦ hraw_B y hy
    exact continuousOn_iff_continuous_domRestrict.mp
      ((h1.union_of_isClosed h2 ErdosRim.isClosed_rim hAR).union_of_isClosed
        h3 (ErdosRim.isClosed_rim.union hAR) hBR)
  obtain ⟨fR, hfR⟩ := ContinuousMap.exists_restrict_eq hK ⟨fun y : K ↦ raw y.val, hcont_K⟩
  have hfR_rim : ∀ n : ℕ, fR (ErdosRim.Space.inr n) = fT (Tree.apex (rimIdx n)) := fun n ↦ by
    have := congrArg (fun φ : C(K, ℝ) ↦ φ ⟨.inr n, Or.inl (Or.inl (mem_range_self n))⟩) hfR
    simpa only [ContinuousMap.restrict_apply, ContinuousMap.coe_mk, raw] using this
  have hfR_A : ∀ y ∈ AR, fR y = 0 := fun y hy ↦ by
    have := congrArg (fun φ : C(K, ℝ) ↦ φ ⟨y, Or.inl (Or.inr hy)⟩) hfR
    simpa only [ContinuousMap.restrict_apply, ContinuousMap.coe_mk, hraw_A y hy] using this
  have hfR_B : ∀ y ∈ BR, fR y = 1 := fun y hy ↦ by
    have := congrArg (fun φ : C(K, ℝ) ↦ φ ⟨y, Or.inr hy⟩) hfR
    simpa only [ContinuousMap.restrict_apply, ContinuousMap.coe_mk, hraw_B y hy] using this
  let f : Rich → ℝ
    | .tree x => fT x
    | .rimOff e => fR (.inl e)
  have hf_cont : Continuous f := by
    refine continuous_def.mpr fun W hW ↦ isOpen_iff.mpr ⟨?_, ?_⟩
    · exact hW.preimage fT.continuous
    · have hcomp : f ∘ inr = fR := by
        funext y; cases y with
        | inl e => rfl
        | inr n => exact (hfR_rim n).symm
      rw [← preimage_comp, hcomp]; exact hW.preimage fR.continuous
  refine ⟨f ⁻¹' Iio (1 / 2), f ⁻¹' Ioi (1 / 2), isOpen_Iio.preimage hf_cont,
    isOpen_Ioi.preimage hf_cont, ?_, ?_, ?_⟩
  · rintro (x | e) hz
    · change fT x < 1 / 2; rw [hfTA hz]; norm_num
    · change fR (.inl e) < 1 / 2; rw [hfR_A _ hz]; norm_num
  · rintro (x | e) hz
    · change (1 / 2 : ℝ) < fT x; rw [hfTB hz]; norm_num
    · change (1 / 2 : ℝ) < fR (.inl e); rw [hfR_B _ hz]; norm_num
  · rw [Set.disjoint_left]
    intro z h1 h2; linarith [show f z < 1 / 2 from h1, show (1 / 2 : ℝ) < f z from h2]⟩

instance : RegularSpace Rich := inferInstance
instance : T2Space Rich := inferInstance

/-- Helper for `ParacompactSpace Rich`: expand a locally finite open cover of `Tree` into `Rich`
using disjoint open neighbourhoods `B n` around the glued rim points. -/
private theorem paracompact_tree_layer {ι : Type} {U : ι → Set Rich} (hUo : ∀ i, IsOpen (U i))
    (hUcov : ⋃ i, U i = Set.univ) :
    ∃ (β : Type) (V' : β → Set Rich) (iV : β → ι) (B : ℕ → Set ErdosRim.Space),
      (∀ b, IsOpen (V' b)) ∧ (∀ b, V' b ⊆ U (iV b)) ∧ LocallyFinite V' ∧
      (∀ n, IsOpen (B n)) ∧ (∀ n, ErdosRim.Space.inr n ∈ B n) ∧
      (∀ n m, ErdosRim.Space.inr m ∈ B n → m = n) ∧
      (∀ x : Tree, ∃ b, inl x ∈ V' b) ∧
      (∀ (e : ErdosRim.E) (n : ℕ), ErdosRim.Space.inl e ∈ B n → ∃ b, Rich.rimOff e ∈ V' b) := by
  classical
  obtain ⟨β, V, hVo, hVcov, hVlf, hVref⟩ := ParacompactSpace.locallyFinite_refinement ι
    (fun i ↦ inl ⁻¹' U i) (fun i ↦ (hUo i).preimage continuous_inl)
    (by rw [← preimage_iUnion, hUcov, preimage_univ])
  choose iV hiV using hVref
  have hdiscRim : IsDiscreteFamily (fun n : ℕ ↦ ({ErdosRim.Space.inr n} : Set ErdosRim.Space)) :=
    isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion
      (fun m n hmn ↦ disjoint_singleton.mpr fun e ↦ hmn (ErdosRim.Space.inr_injective e))
      fun S ↦ isClosed_subset_rim fun y hy ↦ by
        obtain ⟨n, -, rfl⟩ := mem_iUnion₂.mp hy; exact mem_range_self n
  have : CollectionwiseNormalSpace ErdosRim.Space := collectionwiseNormalSpace_of_paracompactSpace
  have hfin_rim : ∀ n : ℕ, {b : β | Tree.apex (rimIdx n) ∈ V b}.Finite := fun n ↦ by
    obtain ⟨G, hG, hGfin⟩ := hVlf (Tree.apex (rimIdx n))
    exact hGfin.subset fun b hb ↦ ⟨Tree.apex (rimIdx n), hb, mem_of_mem_nhds hG⟩
  let capU (n : ℕ) : Set ErdosRim.Space :=
    ⋂ b ∈ (hfin_rim n).toFinset, inr ⁻¹' U (iV b)
  have hcapUo (n : ℕ) : IsOpen (capU n) :=
    (hfin_rim n).toFinset.finite_toSet.isOpen_biInter fun b _ ↦ (hUo (iV b)).preimage continuous_inr
  have hcapU_mem (n : ℕ) : ErdosRim.Space.inr n ∈ capU n := by
    refine mem_iInter₂.mpr fun b hb ↦ ?_
    have hmem : Tree.apex (rimIdx n) ∈ V b := (hfin_rim n).mem_toFinset.mp hb
    exact hiV b hmem
  obtain ⟨D, hDo, hsubD, hDcap, hDdisc⟩ := CollectionwiseNormalSpace.discrete_open_expansion
    (fun n : ℕ ↦ ({ErdosRim.Space.inr n} : Set ErdosRim.Space)) capU
    (fun _ ↦ isClosed_singleton) hdiscRim hcapUo
    (fun n _ hy ↦ (mem_singleton_iff.mp hy) ▸ hcapU_mem n)
  have hB_ex : ∀ n : ℕ, ∃ B : Set ErdosRim.Space, IsOpen B ∧ ErdosRim.Space.inr n ∈ B ∧
      closure B ⊆ D n := fun n ↦ by
    obtain ⟨K, hKnhds, hKcl, hKsub⟩ :=
      exists_mem_nhds_isClosed_subset ((hDo n).mem_nhds (hsubD n rfl))
    obtain ⟨B, hBK, hBo, hnB⟩ := mem_nhds_iff.mp hKnhds
    exact ⟨B, hBo, hnB, (closure_minimal hBK hKcl).trans hKsub⟩
  choose B hBo hBn hBcl using hB_ex
  have hBdisj : Pairwise fun m n ↦ Disjoint (B m) (B n) := fun m n hmn ↦
    (hDdisc.pairwiseDisjoint hmn).mono (subset_closure.trans (hBcl m))
      (subset_closure.trans (hBcl n))
  have hB_rim : ∀ n m, ErdosRim.Space.inr m ∈ B n → m = n := fun n m hm ↦ by
    by_contra hne
    exact Set.disjoint_left.mp (hBdisj hne) (hBn m) hm
  let V' (b : β) : Set Rich :=
    inl '' V b ∪ ⋃ (n : ℕ) (_ : Tree.apex (rimIdx n) ∈ V b), inr '' B n
  have hV'o (b : β) : IsOpen (V' b) := by
    rw [isOpen_iff]
    refine ⟨?_, ?_⟩
    · have hpre : inl ⁻¹' V' b = V b := by
        ext x; constructor
        · rintro (⟨y, hy, he⟩ | hmem)
          · exact (inl_injective he) ▸ hy
          · obtain ⟨_, ⟨n, rfl⟩, _, ⟨hn, rfl⟩, y, hyB, he⟩ := hmem
            cases y with
            | inl e => cases he
            | inr m =>
              obtain rfl := hB_rim n m hyB
              exact (inl_injective he) ▸ hn
        · exact fun hx ↦ Or.inl ⟨x, hx, rfl⟩
      rw [hpre]; exact hVo b
    · have hpre : inr ⁻¹' V' b = ⋃ (n : ℕ) (_ : Tree.apex (rimIdx n) ∈ V b), B n := by
        ext y; constructor
        · rintro (⟨x, hx, he⟩ | hmem)
          · cases y with
            | inl e => cases he
            | inr n =>
              have hxn : x = Tree.apex (rimIdx n) := inl_injective he
              exact mem_iUnion₂.mpr ⟨n, hxn ▸ hx, hBn n⟩
          · obtain ⟨_, ⟨n, rfl⟩, _, ⟨hn, rfl⟩, z, hzB, he⟩ := hmem
            exact mem_iUnion₂.mpr ⟨n, hn, (inr_injective he) ▸ hzB⟩
        · intro hy
          obtain ⟨n, hn, hyB⟩ := mem_iUnion₂.mp hy
          exact Or.inr (mem_iUnion₂.mpr ⟨n, hn, ⟨y, hyB, rfl⟩⟩)
      rw [hpre]; exact isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ hBo n
  have hV'sub (b : β) : V' b ⊆ U (iV b) := by
    rintro _ (⟨x, hx, rfl⟩ | hmem)
    · exact hiV b hx
    · obtain ⟨_, ⟨n, rfl⟩, _, ⟨hn, rfl⟩, y, hyB, rfl⟩ := hmem
      have hyD : y ∈ D n := hBcl n (subset_closure hyB)
      exact mem_iInter₂.mp (hDcap n hyD) b ((hfin_rim n).mem_toFinset.mpr hn)
  have hV'lf : LocallyFinite V' := fun z ↦ by
    cases z with
    | rimOff e =>
      obtain ⟨G, hGnhds, hGfin⟩ := hDdisc.locallyFinite (ErdosRim.Space.inl e)
      obtain ⟨G₀, hG₀sub, hG₀o, heG₀⟩ := mem_nhds_iff.mp hGnhds
      let W₀ : Set Rich := Rich.rimOff '' (ErdosRim.Space.inl ⁻¹' G₀)
      refine ⟨W₀, (isOpenEmbedding_rimOff.isOpenMap _
          (hG₀o.preimage ErdosRim.isOpenEmbedding_inl.continuous)).mem_nhds ⟨e, heG₀, rfl⟩, ?_⟩
      refine (hGfin.biUnion fun n _ ↦ hfin_rim n).subset fun b ⟨w, hwV', hwW₀⟩ ↦ ?_
      obtain ⟨e', he'G₀, rfl⟩ := hwW₀
      rcases hwV' with ⟨_, _, he⟩ | hmem
      · cases he
      · obtain ⟨_, ⟨n, rfl⟩, _, ⟨hn, rfl⟩, y, hyB, he⟩ := hmem
        cases y with
        | inr _ => cases he
        | inl e'' =>
          obtain rfl := rimOff_injective he
          exact mem_biUnion ⟨ErdosRim.Space.inl e'', hBcl n (subset_closure hyB), hG₀sub he'G₀⟩ hn
    | tree x =>
      obtain ⟨G, hGnhds, hGfin⟩ := hVlf x
      obtain ⟨G₀, hG₀sub, hG₀o, hxG₀⟩ := mem_nhds_iff.mp hGnhds
      let W₀ : Set Rich := inl '' G₀ ∪ ⋃ (n : ℕ) (_ : Tree.apex (rimIdx n) ∈ G₀), inr '' B n
      have hW₀o : IsOpen W₀ := by
        rw [isOpen_iff]
        refine ⟨?_, ?_⟩
        · have hpre : inl ⁻¹' W₀ = G₀ := by
            ext y; constructor
            · rintro (⟨z, hz, he⟩ | hmem)
              · exact (inl_injective he) ▸ hz
              · obtain ⟨_, ⟨n, rfl⟩, _, ⟨hn, rfl⟩, z, hzB, he⟩ := hmem
                cases z with
                | inl _ => cases he
                | inr m => obtain rfl := hB_rim n m hzB; exact (inl_injective he) ▸ hn
            · exact fun hy ↦ Or.inl ⟨y, hy, rfl⟩
          rw [hpre]; exact hG₀o
        · have hpre : inr ⁻¹' W₀ = ⋃ (n : ℕ) (_ : Tree.apex (rimIdx n) ∈ G₀), B n := by
            ext y; constructor
            · rintro (⟨z, hz, he⟩ | hmem)
              · cases y with
                | inl _ => cases he
                | inr n => exact mem_iUnion₂.mpr ⟨n, (inl_injective he) ▸ hz, hBn n⟩
              · obtain ⟨_, ⟨n, rfl⟩, _, ⟨hn, rfl⟩, z, hzB, he⟩ := hmem
                exact mem_iUnion₂.mpr ⟨n, hn, (inr_injective he) ▸ hzB⟩
            · intro hy; obtain ⟨n, hn, hyB⟩ := mem_iUnion₂.mp hy
              exact Or.inr (mem_iUnion₂.mpr ⟨n, hn, ⟨y, hyB, rfl⟩⟩)
          rw [hpre]; exact isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ hBo n
      refine ⟨W₀, hW₀o.mem_nhds (Or.inl ⟨x, hxG₀, rfl⟩), hGfin.subset fun b ⟨w, hwV', hwW₀⟩ ↦ ?_⟩
      cases w with
      | tree y =>
        have hyG : y ∈ G₀ := by
          rcases hwW₀ with ⟨z, hz, he⟩ | hmem
          · exact (inl_injective he) ▸ hz
          · obtain ⟨_, ⟨n, rfl⟩, _, ⟨hn, rfl⟩, z, hzB, he⟩ := hmem
            cases z with
            | inl _ => cases he
            | inr m => obtain rfl := hB_rim n m hzB; exact (inl_injective he) ▸ hn
        have hyV : y ∈ V b := by
          rcases hwV' with ⟨z, hz, he⟩ | hmem
          · exact (inl_injective he) ▸ hz
          · obtain ⟨_, ⟨n, rfl⟩, _, ⟨hn, rfl⟩, z, hzB, he⟩ := hmem
            cases z with
            | inl _ => cases he
            | inr m => obtain rfl := hB_rim n m hzB; exact (inl_injective he) ▸ hn
        exact ⟨y, hyV, hG₀sub hyG⟩
      | rimOff e =>
        rcases hwW₀ with ⟨_, _, he⟩ | hmemW
        · cases he
        rcases hwV' with ⟨_, _, he⟩ | hmemV
        · cases he
        obtain ⟨_, ⟨n₁, rfl⟩, _, ⟨hn₁, rfl⟩, y₁, hy₁B, he₁⟩ := hmemW
        obtain ⟨_, ⟨n₂, rfl⟩, _, ⟨hn₂, rfl⟩, y₂, hy₂B, he₂⟩ := hmemV
        have hy12 : y₁ = y₂ := inr_injective (he₁.trans he₂.symm)
        have hn12 : n₁ = n₂ := by
          by_contra hne
          exact Set.disjoint_left.mp (hBdisj hne) hy₁B (hy12 ▸ hy₂B)
        exact ⟨Tree.apex (rimIdx n₁), hn12 ▸ hn₂, hG₀sub hn₁⟩
  refine ⟨β, V', iV, B, hV'o, hV'sub, hV'lf, hBo, hBn, hB_rim, ?_, ?_⟩
  · intro x
    obtain ⟨b, hb⟩ := mem_iUnion.mp (hVcov.symm ▸ mem_univ x)
    exact ⟨b, Or.inl ⟨x, hb, rfl⟩⟩
  · intro e n heB
    obtain ⟨b, hb⟩ := mem_iUnion.mp (hVcov.symm ▸ mem_univ (Tree.apex (rimIdx n)))
    exact ⟨b, Or.inr (mem_iUnion₂.mpr ⟨n, hb, ⟨.inl e, heB, rfl⟩⟩)⟩

instance : ParacompactSpace Rich := by
  classical
  constructor
  intro ι U hUo hUcov
  obtain ⟨β, V', iV, B, hV'o, hV'sub, hV'lf, hBo, hBn, hB_rim, hcovT, hcovB⟩ :=
    paracompact_tree_layer hUo hUcov
  let K_rem : Set ErdosRim.Space := (⋃ n : ℕ, B n)ᶜ
  have hK_sub : K_rem ⊆ ErdosRim.rimᶜ := fun y hy ⟨n, hn⟩ ↦ hy (mem_iUnion.mpr ⟨n, hn ▸ hBn n⟩)
  let U_R : Option ι → Set ErdosRim.Space
    | none => ⋃ n : ℕ, B n
    | some i => (inr ⁻¹' U i) ∩ ErdosRim.rimᶜ
  have hURo : ∀ a, IsOpen (U_R a) := by
    rintro (_ | i)
    · exact isOpen_iUnion hBo
    · exact ((hUo i).preimage continuous_inr).inter ErdosRim.isClosed_rim.isOpen_compl
  have hURcov : ⋃ a, U_R a = Set.univ := by
    apply eq_univ_of_forall; intro y
    by_cases hy : y ∈ ⋃ n : ℕ, B n
    · exact mem_iUnion.mpr ⟨none, hy⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov.symm ▸ mem_univ (inr y))
      exact mem_iUnion.mpr ⟨some i, hi, hK_sub hy⟩
  obtain ⟨γ, W_R, hWRo, hWRcov, hWRlf, hWRref⟩ :=
    ParacompactSpace.locallyFinite_refinement (Option ι) U_R hURo hURcov
  let γ_act := {c : γ // ∃ i : ι, W_R c ⊆ U_R (some i)}
  choose iW hiW using show ∀ c : γ_act, ∃ i : ι, W_R c.val ⊆ U_R (some i) from fun c ↦ c.property
  let W' (c : γ_act) : Set Rich := Rich.rimOff '' (ErdosRim.Space.inl ⁻¹' W_R c.val)
  have hW'o (c : γ_act) : IsOpen (W' c) := isOpenEmbedding_rimOff.isOpenMap _
    ((hWRo c.val).preimage ErdosRim.isOpenEmbedding_inl.continuous)
  have hW'sub (c : γ_act) : W' c ⊆ U (iW c) := by
    rintro _ ⟨e, he, rfl⟩
    exact (hiW c he).1
  have hW'lf : LocallyFinite W' := fun z ↦ by
    cases z with
    | rimOff e =>
      obtain ⟨G, hGnhds, hGfin⟩ := hWRlf (ErdosRim.Space.inl e)
      obtain ⟨G₀, hG₀sub, hG₀o, heG₀⟩ := mem_nhds_iff.mp hGnhds
      refine ⟨Rich.rimOff '' (ErdosRim.Space.inl ⁻¹' G₀),
        (isOpenEmbedding_rimOff.isOpenMap _
          (hG₀o.preimage ErdosRim.isOpenEmbedding_inl.continuous)).mem_nhds ⟨e, heG₀, rfl⟩, ?_⟩
      refine (hGfin.preimage Subtype.val_injective.injOn).subset fun c ⟨w, hwW', hwG⟩ ↦ ?_
      obtain ⟨e₁, he₁, rfl⟩ := hwW'
      obtain ⟨e₂, he₂, heq⟩ := hwG
      obtain rfl := rimOff_injective heq
      exact ⟨ErdosRim.Space.inl e₂, he₁, hG₀sub he₂⟩
    | tree x =>
      by_cases hx : ∃ n : ℕ, x = Tree.apex (rimIdx n)
      · obtain ⟨n, rfl⟩ := hx
        obtain ⟨G, hGnhds, hGfin⟩ := hWRlf (ErdosRim.Space.inr n)
        obtain ⟨G₀, hG₀sub, hG₀o, hnG₀⟩ := mem_nhds_iff.mp hGnhds
        let G₁ := G₀ ∩ B n
        have hG₁o : IsOpen G₁ := hG₀o.inter (hBo n)
        have hnG₁ : ErdosRim.Space.inr n ∈ G₁ := ⟨hnG₀, hBn n⟩
        let otherRim : Set Tree := {y | ∃ m : ℕ, m ≠ n ∧ y = Tree.apex (rimIdx m)}
        have hother_cl : IsClosed otherRim :=
          Tree.closed_subset_apex fun y ⟨m, _, hy⟩ ↦ ⟨(rimIdx m), hy.symm⟩
        let Nb : Set Rich := inl '' otherRimᶜ ∪ inr '' G₁
        have hNbo : IsOpen Nb := by
          rw [isOpen_iff]
          refine ⟨?_, ?_⟩
          · have hpre : inl ⁻¹' Nb = otherRimᶜ := by
              ext y; constructor
              · rintro (⟨z, hz, he⟩ | ⟨z, hz, he⟩)
                · exact (inl_injective he) ▸ hz
                · cases z with
                  | inl _ => cases he
                  | inr m =>
                    obtain rfl := hB_rim n m hz.2
                    rintro ⟨k, hkn, heq⟩
                    have h1 : Tree.apex (rimIdx m) = Tree.apex (rimIdx k) :=
                      (inl_injective he).trans heq
                    exact hkn (congrArg Prod.snd (Tree.apex_injective h1)).symm
              · exact fun hy ↦ Or.inl ⟨y, hy, rfl⟩
            rw [hpre]; exact hother_cl.isOpen_compl
          · have hpre : inr ⁻¹' Nb = G₁ := by
              ext y; cases y with
              | inl e =>
                simp only [Nb, mem_preimage, mem_union, mem_image, inr]
                constructor
                · rintro (⟨_, _, h⟩ | ⟨z, hz, he⟩)
                  · cases h
                  · exact (inr_injective (show inr z = inr (.inl e) from he)) ▸ hz
                · exact fun hy ↦ Or.inr ⟨.inl e, hy, rfl⟩
              | inr m =>
                simp only [Nb, mem_preimage, mem_union, mem_image, inr]
                constructor
                · rintro (⟨z, hz, he⟩ | ⟨z, hz, he⟩)
                  · by_cases hmn : m = n
                    · subst hmn; exact hnG₁
                    · exact (hz ⟨m, hmn, inl_injective he⟩).elim
                  · exact (inr_injective (show inr z = inr (.inr m) from he)) ▸ hz
                · exact fun hm ↦ Or.inr ⟨.inr m, hm, rfl⟩
            rw [hpre]; exact hG₁o
        have hxNb : inl (Tree.apex (rimIdx n)) ∈ Nb := Or.inr ⟨.inr n, hnG₁, rfl⟩
        refine ⟨Nb, hNbo.mem_nhds hxNb, ?_⟩
        refine (hGfin.preimage Subtype.val_injective.injOn).subset fun c ⟨w, hwW', hwNb⟩ ↦ ?_
        obtain ⟨e, he, rfl⟩ := hwW'
        rcases hwNb with ⟨_, _, h⟩ | ⟨y, hy, h⟩
        · cases h
        · cases y with
          | inr _ => cases h
          | inl e' =>
            obtain rfl := rimOff_injective h
            exact ⟨ErdosRim.Space.inl e', he, hG₀sub hy.1⟩
      · let allRim : Set Tree := {y | ∃ n : ℕ, y = Tree.apex (rimIdx n)}
        have hall_cl : IsClosed allRim :=
          Tree.closed_subset_apex fun y ⟨n, hy⟩ ↦ ⟨(rimIdx n), hy.symm⟩
        let Nb : Set Rich := inl '' allRimᶜ
        have hNbo : IsOpen Nb := by
          rw [isOpen_iff]
          refine ⟨?_, ?_⟩
          · rw [preimage_image_eq _ inl_injective]; exact hall_cl.isOpen_compl
          · have hpre : inr ⁻¹' Nb = ∅ := eq_empty_of_forall_notMem fun y ⟨z, hz, he⟩ ↦ by
              cases y with
              | inl _ => cases he
              | inr n => exact hz ⟨n, inl_injective he⟩
            rw [hpre]; exact isOpen_empty
        have hxNb : inl x ∈ Nb := ⟨x, hx, rfl⟩
        refine ⟨Nb, hNbo.mem_nhds hxNb, ?_⟩
        have hemp : {c : γ_act | (W' c ∩ Nb).Nonempty} = ∅ :=
          eq_empty_of_forall_notMem fun c ⟨w, ⟨_, _, hw1⟩, ⟨_, _, hw2⟩⟩ ↦ by
            have := hw1.trans hw2.symm; cases this
        rw [hemp]; exact finite_empty
  have hSumLf : LocallyFinite (Sum.elim V' W') := fun z ↦ by
    obtain ⟨G₁, h1, hf1⟩ := hV'lf z
    obtain ⟨G₂, h2, hf2⟩ := hW'lf z
    refine ⟨G₁ ∩ G₂, inter_mem h1 h2, ((hf1.image Sum.inl).union (hf2.image Sum.inr)).subset ?_⟩
    rintro (b | c) ⟨w, hw, hw1, hw2⟩
    · exact Or.inl ⟨b, ⟨w, hw, hw1⟩, rfl⟩
    · exact Or.inr ⟨c, ⟨w, hw, hw2⟩, rfl⟩
  refine ⟨β ⊕ γ_act, Sum.elim V' W', fun a ↦ by cases a <;> simp [hV'o, hW'o], ?_,
    hSumLf, fun a ↦ by
      cases a with
      | inl b => exact ⟨iV b, hV'sub b⟩
      | inr c => exact ⟨iW c, hW'sub c⟩⟩
  apply eq_univ_of_forall; intro z
  cases z with
  | tree x =>
    obtain ⟨b, hb⟩ := hcovT x
    exact mem_iUnion.mpr ⟨Sum.inl b, hb⟩
  | rimOff e =>
    by_cases heB : ErdosRim.Space.inl e ∈ ⋃ n : ℕ, B n
    · obtain ⟨n, hn⟩ := mem_iUnion.mp heB
      obtain ⟨b, hb⟩ := hcovB e n hn
      exact mem_iUnion.mpr ⟨Sum.inl b, hb⟩
    · obtain ⟨c, hc⟩ := mem_iUnion.mp (hWRcov.symm ▸ mem_univ (ErdosRim.Space.inl e))
      obtain ⟨a, ha⟩ := hWRref c
      cases a with
      | none => exact (heB (ha hc)).elim
      | some i => exact mem_iUnion.mpr ⟨Sum.inr ⟨c, i, ha⟩, ⟨e, hc, rfl⟩⟩

instance : SequentiallyDiscreteSpace Rich where
  eventually_eq_of_tendsto u z hu := by
    by_contra hnot
    rw [Filter.not_eventually] at hnot
    have hex : ∀ N : ℕ, ∃ k ≥ N, u k ≠ z := fun N ↦ (frequently_atTop.mp hnot) N
    choose f hfge hfne using hex
    let φ : ℕ → ℕ := Nat.rec (f 0) fun _ prev ↦ f (prev + 1)
    have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun n ↦
      Nat.lt_of_succ_le (hfge (φ n + 1))
    have hφ_ne : ∀ j, u (φ j) ≠ z := fun j ↦ by
      cases j with
      | zero => exact hfne 0
      | succ n => exact hfne (φ n + 1)
    let v : ℕ → Rich := u ∘ φ
    have hv : Tendsto v atTop (𝓝 z) := hu.comp hφ_mono.tendsto_atTop
    by_cases hT : ∃ᶠ j in atTop, v j ∈ range inl
    · have hex2 : ∀ N : ℕ, ∃ j ≥ N, v j ∈ range inl := fun N ↦ (frequently_atTop.mp hT) N
      choose g hgge hgmem using hex2
      let ψ : ℕ → ℕ := Nat.rec (g 0) fun _ prev ↦ g (prev + 1)
      have hψ_mono : StrictMono ψ := strictMono_nat_of_lt_succ fun n ↦
        Nat.lt_of_succ_le (hgge (ψ n + 1))
      have hψ_mem : ∀ k, v (ψ k) ∈ range inl := fun k ↦ by
        cases k with
        | zero => exact hgmem 0
        | succ n => exact hgmem (ψ n + 1)
      choose x hx using hψ_mem
      have hzT : z ∈ range inl := isClosedEmbedding_inl.isClosed_range.mem_of_tendsto
        (hv.comp hψ_mono.tendsto_atTop) (Eventually.of_forall fun k ↦ ⟨x k, hx k⟩)
      obtain ⟨zx, rfl⟩ := hzT
      have hx_tend : Tendsto x atTop (𝓝 zx) := by
        rw [isClosedEmbedding_inl.isEmbedding.tendsto_nhds_iff]
        exact (hv.comp hψ_mono.tendsto_atTop).congr fun k ↦ (hx k).symm
      obtain ⟨k, hk⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto x zx hx_tend).exists
      exact hφ_ne (ψ k) (show v (ψ k) = inl zx by rw [← hx k, hk])
    · rw [Filter.not_frequently] at hT
      obtain ⟨N, hN⟩ := eventually_atTop.mp hT
      have hR : ∀ k, v (k + N) ∈ range inr := fun k ↦ by
        cases h : v (k + N) with
        | tree x => exact (hN (k + N) (by omega) ⟨x, h.symm⟩).elim
        | rimOff e => exact ⟨ErdosRim.Space.inl e, rfl⟩
      choose y hy using hR
      have hv' : Tendsto (fun k ↦ v (k + N)) atTop (𝓝 z) := hv.comp (tendsto_add_atTop_nat N)
      have hzR : z ∈ range inr := isClosedEmbedding_inr.isClosed_range.mem_of_tendsto hv'
        (Eventually.of_forall fun k ↦ ⟨y k, hy k⟩)
      obtain ⟨zy, rfl⟩ := hzR
      have hy_tend : Tendsto y atTop (𝓝 zy) := by
        rw [isClosedEmbedding_inr.isEmbedding.tendsto_nhds_iff]
        exact hv'.congr fun k ↦ (hy k).symm
      obtain ⟨k, hk⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto y zy hy_tend).exists
      exact hφ_ne (k + N) (show v (k + N) = inr zy by rw [← hy k, hk])

instance : PreconnectedSpace Rich := by
  rw [preconnectedSpace_iff_clopen]
  intro A hA
  by_cases hne : (A ∩ range inl).Nonempty
  · have hT_all : range inl ⊆ A := by
      have hpre : IsClopen (inl ⁻¹' A) := hA.preimage continuous_inl
      have hpre_ne : (inl ⁻¹' A).Nonempty := by
        obtain ⟨_, ha, x, rfl⟩ := hne; exact ⟨x, ha⟩
      have hu := (isClopen_iff.mp hpre).resolve_left hpre_ne.ne_empty
      rintro _ ⟨x, rfl⟩
      exact show inl x ∈ A from (hu.symm ▸ mem_univ x : x ∈ inl ⁻¹' A)
    refine Or.inr (eq_univ_of_forall fun z ↦ ?_)
    cases z with
    | tree x => exact hT_all (mem_range_self x)
    | rimOff e =>
      by_contra hnot
      have hcl : IsClopen (inr ⁻¹' Aᶜ) := hA.compl.preimage continuous_inr
      obtain ⟨y, hyA, n, rfl⟩ := ErdosRim.clopen_hits_rim hcl ⟨.inl e, hnot⟩
      exact hyA (hT_all (mem_range_self (Tree.apex (rimIdx n))))
  · refine Or.inl (eq_empty_of_forall_notMem fun z hz ↦ ?_)
    cases z with
    | tree x => exact hne ⟨inl x, hz, mem_range_self x⟩
    | rimOff e =>
      have hcl : IsClopen (inr ⁻¹' A) := hA.preimage continuous_inr
      obtain ⟨y, hyA, n, rfl⟩ := ErdosRim.clopen_hits_rim hcl ⟨.inl e, hz⟩
      exact hne ⟨inl (Tree.apex (rimIdx n)), hyA, mem_range_self _⟩

instance : ConnectedSpace Rich := ConnectedSpace.mk inferInstance

/-- Every nondegenerate connected subset of `Rich` contains an `ultra`-large set of apexes. -/
theorem large_apex {C : Set Rich} (hc : IsPreconnected C) (hn : ¬ C.Subsingleton) :
    {i : I | inl (Tree.apex i) ∈ C} ∈ ultra := by
  by_contra h
  let D : Set I := {i : I | inl (Tree.apex i) ∈ C}ᶜ
  have hD : D ∈ ultra := (ultra.mem_or_compl_mem {i : I | inl (Tree.apex i) ∈ C}).resolve_left h
  let D₁ : Set I := D \ range (fun n : ℕ ↦ rimIdx n)
  have hD₁ : D₁ ∈ ultra :=
    ultra.inter_mem hD (mem_ultra_of_countable_compl (s := (range (fun n : ℕ ↦ rimIdx n))ᶜ) (by
      simpa only [compl_compl] using countable_range (fun n : ℕ ↦ rimIdx n)))
  by_cases hC_rim : ∃ e : ErdosRim.E, Rich.rimOff e ∈ C
  · obtain ⟨e₀, he₀C⟩ := hC_rim
    classical
    let a : I → ErdosRim.Space := fun i ↦
      if i.1 = o₀ then ErdosRim.Space.inr i.2 else ErdosRim.Space.inr 0
    let fT : Tree → ErdosRim.Space := Tree.read D₁ a (fun _ i _ ↦ a i)
    have hfT_cont : ContinuousOn fT (Tree.apex '' D₁)ᶜ :=
      Tree.read_continuousOn hD₁ a (fun _ i _ ↦ a i) (fun _ _ ↦ continuous_const) (fun _ _ ↦ rfl)
    let f : Rich → ErdosRim.Space
      | .tree x => fT x
      | .rimOff e => ErdosRim.Space.inl e
    have hf_cont : ContinuousOn f (inl '' (Tree.apex '' D₁))ᶜ := by
      have ho : IsOpen (inl '' (Tree.apex '' D₁))ᶜ :=
        (isClosedEmbedding_inl.isClosedMap _ (Tree.isClosed_apex D₁)).isOpen_compl
      rw [continuousOn_open_iff ho]
      intro V hV
      rw [isOpen_iff]
      refine ⟨?_, ?_⟩
      · have hpre : inl ⁻¹' ((inl '' (Tree.apex '' D₁))ᶜ ∩ f ⁻¹' V) =
            (Tree.apex '' D₁)ᶜ ∩ fT ⁻¹' V := by
          ext x
          simp only [mem_preimage, mem_inter_iff, mem_compl_iff, mem_image]
          constructor
          · rintro ⟨h1, h2⟩
            refine ⟨?_, h2⟩
            rintro ⟨i, hi, rfl⟩
            exact h1 ⟨Tree.apex i, ⟨i, hi, rfl⟩, rfl⟩
          · rintro ⟨h1, h2⟩
            refine ⟨?_, h2⟩
            rintro ⟨_, ⟨i, hi, rfl⟩, hyx⟩
            exact h1 ⟨i, hi, inl_injective hyx⟩
        rw [hpre]
        exact (continuousOn_open_iff (Tree.isClosed_apex D₁).isOpen_compl).mp hfT_cont V hV
      · have hpre : inr ⁻¹' ((inl '' (Tree.apex '' D₁))ᶜ ∩ f ⁻¹' V) = V := by
          ext y; cases y with
          | inl e =>
            simp only [mem_preimage, mem_inter_iff, mem_compl_iff, mem_image, inr, f]
            exact ⟨fun h ↦ h.2, fun hv ↦ ⟨(by rintro ⟨_, _, he⟩; cases he), hv⟩⟩
          | inr n =>
            simp only [mem_preimage, mem_inter_iff, mem_compl_iff, mem_image, inr, f]
            have hnot : (rimIdx n) ∉ D₁ := fun hd ↦ hd.2 ⟨n, rfl⟩
            have hft : fT (Tree.apex (rimIdx n)) = ErdosRim.Space.inr n := by
              simp only [rimIdx, Tree.read, ↓reduceIte, fT, a]
            rw [hft]
            refine ⟨fun h ↦ h.2, fun hv ↦ ⟨?_, hv⟩⟩
            rintro ⟨_, ⟨i, hi, rfl⟩, heq⟩
            exact hnot ((Tree.apex_injective (inl_injective heq)) ▸ hi)
        rw [hpre]; exact hV
    have hCsub : C ⊆ (inl '' (Tree.apex '' D₁))ᶜ := by
      rintro _ hz ⟨_, ⟨i, hi, rfl⟩, rfl⟩
      exact hi.1 hz
    have hss : (f '' C).Subsingleton :=
      TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
        (hc.image f (hf_cont.mono hCsub))
    apply hn
    intro z₁ hz₁ z₂ hz₂
    have h1 : f z₁ = ErdosRim.Space.inl e₀ :=
      hss (mem_image_of_mem f hz₁) (mem_image_of_mem f he₀C)
    have h2 : f z₂ = ErdosRim.Space.inl e₀ :=
      hss (mem_image_of_mem f hz₂) (mem_image_of_mem f he₀C)
    have hfT_rim : ∀ x : Tree, fT x ∈ ErdosRim.rim := fun x ↦ by
      induction x with
      | apex i =>
        change a i ∈ ErdosRim.rim
        unfold a; split_ifs <;> exact mem_range_self _
      | child w i z ih =>
        by_cases hi : i ∈ D₁
        · simpa only [Tree.read, hi, ↓reduceIte, ne_eq, fT] using ih
        · have heq : fT (Tree.child w i z) = a i := by simp only [Tree.read, hi, ↓reduceIte, fT]
          rw [heq]; unfold a; split_ifs <;> exact mem_range_self _
    cases z₁ with
    | tree x =>
      obtain ⟨n, hn⟩ := hfT_rim x
      exact (by cases hn.trans h1 : False).elim
    | rimOff e₁ =>
      cases z₂ with
      | tree x =>
        obtain ⟨n, hn⟩ := hfT_rim x
        exact (by cases hn.trans h2 : False).elim
      | rimOff e₂ =>
        have he1 : e₁ = e₀ := ErdosRim.Space.inl_injective h1
        have he2 : e₂ = e₀ := ErdosRim.Space.inl_injective h2
        rw [he1, he2]
  · have hC_tree : C ⊆ range inl := fun z hz ↦ by
      cases z with
      | tree x => exact mem_range_self x
      | rimOff e => exact (hC_rim ⟨e, hz⟩).elim
    have hpre_conn : IsPreconnected (inl ⁻¹' C) := by
      rw [← isClosedEmbedding_inl.isEmbedding.isInducing.isPreconnected_image,
        image_preimage_eq_of_subset hC_tree]
      exact hc
    have hpre_sub : inl ⁻¹' C ⊆ (Tree.apex '' D₁)ᶜ := by
      rintro x hx ⟨i, hi, rfl⟩
      exact hi.1 hx
    have hss := Tree.isTotallyDisconnected_compl_apex hD₁ _ hpre_sub hpre_conn
    apply hn
    intro z₁ hz₁ z₂ hz₂
    obtain ⟨x₁, rfl⟩ := hC_tree hz₁
    obtain ⟨x₂, rfl⟩ := hC_tree hz₂
    exact congrArg inl (hss hz₁ hz₂)

instance : BiconnectedSpace Rich where
  partition_subsingleton S T hS hT hd _ := by
    by_contra! h
    obtain ⟨i, hi, hi'⟩ := ultra.nonempty_of_mem (ultra.inter_mem
      (large_apex hS h.1.not_subsingleton) (large_apex hT h.2.not_subsingleton))
    exact disjoint_left.mp hd hi hi'

theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Rich := by
  intro ⟨D, hDc, hDt⟩
  apply Tree.not_hasCountableDispersionSet
  refine ⟨inl ⁻¹' D, hDc.preimage inl_injective, ?_⟩
  intro A hA hAc
  have himg : inl '' A ⊆ Dᶜ := by rintro _ ⟨x, hx, rfl⟩ hxD; exact hA hx hxD
  have hss := hDt _ himg (hAc.image inl continuous_inl.continuousOn)
  intro x hx y hy
  exact inl_injective (hss (mem_image_of_mem inl hx) (mem_image_of_mem inl hy))

theorem not_lindelofSpace : ¬ LindelofSpace Rich := fun _ ↦
  Tree.not_lindelofSpace ⟨isClosedEmbedding_inl.isInducing.isLindelof_iff.mpr
    (by rw [image_univ]; exact isClosedEmbedding_inl.isClosed_range.isLindelof)⟩

theorem secondCategory : ¬ IsMeagre (Set.univ : Set Rich) := by
  intro hm
  have hme : IsMeagre (Set.univ : Set ErdosRim.E) :=
    hm.preimage_of_isOpenMap isOpenEmbedding_rimOff.continuous isOpenEmbedding_rimOff.isOpenMap
  have hmr : IsMeagre (ErdosRim.rimᶜ : Set ErdosRim.Space) := by
    have heq : (ErdosRim.rimᶜ : Set ErdosRim.Space) = ErdosRim.Space.inl '' Set.univ := by
      ext y; cases y with
      | inl e => simp only [ErdosRim.rim, mem_compl_iff, mem_range, reduceCtorEq, exists_const,
          not_false_eq_true, image_univ, ErdosRim.Space.inl.injEq, exists_eq]
      | inr n => simp only [ErdosRim.rim, mem_compl_iff, mem_range, ErdosRim.Space.inr.injEq,
          exists_eq, not_true_eq_false, image_univ, reduceCtorEq, exists_const]
    rw [heq]
    exact ErdosRim.isOpenEmbedding_inl.isInducing.isMeagre_image hme
  exact ErdosRim.not_isMeagre_compl_rim hmr

theorem containsBetaNat : ContainsBetaNat Rich := by
  obtain ⟨e, he⟩ := Tree.containsBetaNat.out
  exact ⟨⟨_, isClosedEmbedding_inl.isEmbedding.comp he⟩⟩

theorem card_le : CardinalityAtMostTwoToContinuum Rich := by
  let f : Tree ⊕ ErdosRim.Space → Rich := Sum.elim inl inr
  have hf : Function.Surjective f := fun z ↦ by
    cases z with
    | tree x => exact ⟨Sum.inl x, rfl⟩
    | rimOff e => exact ⟨Sum.inr (.inl e), rfl⟩
  have h1 : #Rich ≤ #(Tree ⊕ ErdosRim.Space) := Cardinal.mk_le_of_surjective hf
  simp only [Cardinal.mk_sum, Cardinal.lift_id] at h1
  have hR : #ErdosRim.Space ≤ 2 ^ 𝔠 := by
    let g : ErdosRim.E ⊕ ℕ → ErdosRim.Space := Sum.elim ErdosRim.Space.inl ErdosRim.Space.inr
    have hg : Function.Surjective g := fun y ↦ by
      cases y with
      | inl e => exact ⟨Sum.inl e, rfl⟩
      | inr n => exact ⟨Sum.inr n, rfl⟩
    have h2 := Cardinal.mk_le_of_surjective hg
    simp only [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.mk_nat] at h2
    have hinf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
      Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
    exact h2.trans ((add_le_add ErdosSplit.CompleteErdos.card_le hinf).trans_eq
      (Cardinal.add_eq_self hinf))
  have hinf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
  exact h1.trans ((add_le_add Tree.card_le hR).trans_eq (Cardinal.add_eq_self hinf))

theorem closed_subset_apex {s : Set Rich} (hs : s ⊆ range (inl ∘ Tree.apex)) : IsClosed s := by
  rw [isClosed_iff]
  refine ⟨Tree.closed_subset_apex ?_, isClosed_subset_rim ?_⟩
  · rintro x hx
    obtain ⟨i, hi⟩ := hs hx
    exact ⟨i, inl_injective hi⟩
  · rintro (e | n) hx
    · obtain ⟨i, hi⟩ := hs hx; cases hi
    · exact mem_range_self n

end Rich

/-! ### Section 3: Shared-port products over `DiscreteSpace (Set (Set ℝ))` (`7745`, `7747`) -/

section BigPort

variable {C : Type} [TopologicalSpace C]

/-- Discrete index type of cardinality `> 2^𝔠`. -/
abbrev BigIdx : Type := DiscreteSpace (Set (Set ℝ))

theorem not_card_le_bigIdx : ¬ (#BigIdx ≤ 2 ^ 𝔠) := by
  intro hle
  have h1 : 2 ^ 𝔠 < #(Set (Set ℝ)) := by
    have h2 : #(Set ℝ) = 2 ^ 𝔠 := by rw [Cardinal.mk_set, Cardinal.mk_real]
    rw [Cardinal.mk_set, h2]
    exact Cardinal.cantor (2 ^ 𝔠)
  have heq : #BigIdx = #(Set (Set ℝ)) :=
    Cardinal.mk_congr ⟨DiscreteSpace.val, DiscreteSpace.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [heq] at hle
  exact not_lt_of_ge hle h1

/-- Generic shared-port product over a closed discrete apex set `P = range apexMap` with
`BigIdx`. -/
theorem bigPort_t2 {P : Set C} [T2Space C] (hP : ∀ s ⊆ P, IsClosed s) :
    T2Space (PortProduct.Space P BigIdx) := by
  have hslice_open : ∀ x : BigIdx, IsOpen (PortProduct.copy P BigIdx x '' Pᶜ) := fun x ↦ by
    change IsOpen (PortProduct.glue P BigIdx ⁻¹' (PortProduct.copy P BigIdx x '' Pᶜ))
    have heq : PortProduct.glue P BigIdx ⁻¹' (PortProduct.copy P BigIdx x '' Pᶜ) = Pᶜ ×ˢ {x} := by
      ext ⟨y, x'⟩; constructor
      · rintro ⟨w, hw, he⟩
        cases PortProduct.inj P BigIdx (a := (w, x)) (b := (y, x')) hw he
        exact ⟨hw, rfl⟩
      · rintro ⟨hy, hx'⟩; have : x' = x := hx'; subst this; exact ⟨y, hy, rfl⟩
    rw [heq]; exact (hP P Subset.rfl).isOpen_compl.prod (isOpen_discrete {x})
  refine ⟨fun a b hab ↦ ?_⟩
  by_cases hproj : PortProduct.proj P BigIdx a = PortProduct.proj P BigIdx b
  · obtain ⟨⟨y₁, x₁⟩, rfl⟩ := PortProduct.surj P BigIdx a
    obtain ⟨⟨y₂, x₂⟩, rfl⟩ := PortProduct.surj P BigIdx b
    simp only [PortProduct.proj_glue] at hproj
    subst hproj
    have hy : y₁ ∉ P := fun hyP ↦
      hab ((PortProduct.shared P BigIdx hyP x₁).trans (PortProduct.shared P BigIdx hyP x₂).symm)
    have hne : x₁ ≠ x₂ := fun h ↦ hab (by subst h; rfl)
    refine ⟨PortProduct.copy P BigIdx x₁ '' Pᶜ, PortProduct.copy P BigIdx x₂ '' Pᶜ,
      hslice_open x₁, hslice_open x₂, ⟨y₁, hy, rfl⟩, ⟨y₁, hy, rfl⟩, ?_⟩
    rw [Set.disjoint_left]
    rintro _ ⟨w₁, hw₁, rfl⟩ ⟨w₂, hw₂, he⟩
    exact hne (congrArg Prod.snd
      (PortProduct.inj P BigIdx (a := (w₁, x₁)) (b := (w₂, x₂)) hw₁ he.symm))
  · obtain ⟨U, V, hUo, hVo, haU, hbV, hdisj⟩ := t2_separation hproj
    exact ⟨PortProduct.proj P BigIdx ⁻¹' U, PortProduct.proj P BigIdx ⁻¹' V,
      hUo.preimage (PortProduct.cont_proj P BigIdx), hVo.preimage (PortProduct.cont_proj P BigIdx),
      haU, hbV, hdisj.preimage _⟩

theorem bigPort_paracompact {P : Set C} [T2Space C] [ParacompactSpace C]
    (hP : ∀ s ⊆ P, IsClosed s) : ParacompactSpace (PortProduct.Space P BigIdx) := by
  classical
  have hP_cl : IsClosed P := hP P Subset.rfl
  have : NormalSpace C := normalSpace_of_paracompactSpace_of_t2Space
  let W₀ : Option P → Set C
    | none => Pᶜ
    | some p => (P \ {p.val})ᶜ
  have hW₀_open : ∀ a, IsOpen (W₀ a) := by
    rintro (_ | p)
    · exact hP_cl.isOpen_compl
    · exact (hP _ sdiff_subset).isOpen_compl
  have hW₀_cov : ⋃ a, W₀ a = Set.univ := by
    ext y; simp only [mem_iUnion, mem_univ, iff_true]
    by_cases hy : y ∈ P
    · exact ⟨some ⟨y, hy⟩, fun h ↦ h.2 rfl⟩
    · exact ⟨none, hy⟩
  obtain ⟨β, H, hHo, hHcov, hHlf, hHref⟩ :=
    ParacompactSpace.locallyFinite_refinement (Option P) W₀ hW₀_open hW₀_cov
  choose bp hbp using fun p : P ↦ mem_iUnion.mp (hHcov ▸ mem_univ p.val)
  have hbp_inj : Function.Injective bp := fun p₁ p₂ heq ↦ by
    obtain ⟨a, ha⟩ := hHref (bp p₁)
    cases a with
    | none => exact (ha (hbp p₁) p₁.property).elim
    | some q =>
      have h1 : p₁.val = q.val := by by_contra hne; exact ha (hbp p₁) ⟨p₁.property, hne⟩
      have h2 : p₂.val = q.val := by by_contra hne; exact ha (heq ▸ hbp p₂) ⟨p₂.property, hne⟩
      exact Subtype.ext (h1.trans h2.symm)
  have hslice_open : ∀ x : BigIdx, ∀ G : Set C, IsOpen G → G ⊆ Pᶜ →
      IsOpen (PortProduct.copy P BigIdx x '' G) := fun x G hGo hGsub ↦ by
    change IsOpen (PortProduct.glue P BigIdx ⁻¹' (PortProduct.copy P BigIdx x '' G))
    have heq : PortProduct.glue P BigIdx ⁻¹' (PortProduct.copy P BigIdx x '' G) = G ×ˢ {x} := by
      ext ⟨y, x'⟩; constructor
      · rintro ⟨w, hw, he⟩
        cases PortProduct.inj P BigIdx (a := (w, x)) (b := (y, x')) (hGsub hw) he
        exact ⟨hw, rfl⟩
      · rintro ⟨hy, hx'⟩; have : x' = x := hx'; subst this; exact ⟨y, hy, rfl⟩
    rw [heq]; exact hGo.prod (isOpen_discrete {x})
  constructor
  intro ι U hUo hUcov
  choose ip hip using fun p : P ↦
    mem_iUnion.mp (hUcov ▸ mem_univ (Sum.inl p : PortProduct.Space P BigIdx))
  let O_port : P → Set (PortProduct.Space P BigIdx) :=
    fun p ↦ U (ip p) ∩ PortProduct.proj P BigIdx ⁻¹' H (bp p)
  have hOp_open : ∀ p, IsOpen (O_port p) := fun p ↦
    (hUo (ip p)).inter ((hHo (bp p)).preimage (PortProduct.cont_proj P BigIdx))
  have hOp_lf : LocallyFinite O_port := fun z ↦ by
    obtain ⟨G, hGnhds, hGfin⟩ := hHlf (PortProduct.proj P BigIdx z)
    refine ⟨PortProduct.proj P BigIdx ⁻¹' G,
      (PortProduct.cont_proj P BigIdx).continuousAt.preimage_mem_nhds hGnhds, ?_⟩
    exact (hGfin.preimage hbp_inj.injOn).subset fun p ⟨w, hwO, hwG⟩ ↦
      ⟨PortProduct.proj P BigIdx w, hwO.2, hwG⟩
  let O : Set (PortProduct.Space P BigIdx) := ⋃ p : P, O_port p
  have hO_open : IsOpen O := isOpen_iUnion hOp_open
  have hP_in_O : ∀ p : P, (Sum.inl p : PortProduct.Space P BigIdx) ∈ O := fun p ↦
    mem_iUnion.mpr ⟨p, hip p, hbp p⟩
  have hWx_ex : ∀ x : BigIdx, ∃ W : Set C, IsOpen W ∧ P ⊆ W ∧
      closure W ⊆ PortProduct.copy P BigIdx x ⁻¹' O := fun x ↦ by
    have hpre_open : IsOpen (PortProduct.copy P BigIdx x ⁻¹' O) :=
      hO_open.preimage (PortProduct.cont_copy P BigIdx x)
    have hdisj : Disjoint P (PortProduct.copy P BigIdx x ⁻¹' O)ᶜ := by
      rw [disjoint_compl_right_iff_subset]
      intro y hy
      change PortProduct.copy P BigIdx x y ∈ O
      rw [PortProduct.shared P BigIdx hy x]
      exact hP_in_O ⟨y, hy⟩
    obtain ⟨W₁, W₂, hW₁o, hW₂o, hPW₁, hcW₂, hdisjW⟩ :=
      normal_separation hP_cl hpre_open.isClosed_compl hdisj
    exact ⟨W₁, hW₁o, hPW₁, (closure_minimal hdisjW.subset_compl_right hW₂o.isClosed_compl).trans
      (compl_subset_comm.mp hcW₂)⟩
  choose Wx hWxo hPWx hWxcl using hWx_ex
  let Wall : Set (PortProduct.Space P BigIdx) :=
    range Sum.inl ∪ ⋃ x : BigIdx, PortProduct.copy P BigIdx x '' (Wx x \ P)
  have hWall_open : IsOpen Wall := by
    change IsOpen (PortProduct.glue P BigIdx ⁻¹' Wall)
    have heq : PortProduct.glue P BigIdx ⁻¹' Wall = ⋃ x : BigIdx, Wx x ×ˢ {x} := by
      ext ⟨y, x⟩; constructor
      · rintro (⟨p, hp⟩ | hmem)
        · have hyP : y ∈ P := by
            have := congrArg (PortProduct.proj P BigIdx) hp
            simp only [PortProduct.proj_glue] at this; exact this ▸ p.property
          exact mem_iUnion.mpr ⟨x, hPWx x hyP, rfl⟩
        · obtain ⟨_, ⟨x', rfl⟩, w, hw, he⟩ := hmem
          cases PortProduct.inj P BigIdx (a := (w, x')) (b := (y, x)) hw.2 he
          exact mem_iUnion.mpr ⟨x, hw.1, rfl⟩
      · intro hmem
        obtain ⟨x', hyW, hx'⟩ := mem_iUnion.mp hmem
        have : x = x' := hx'; subst this
        by_cases hyP : y ∈ P
        · exact Or.inl ⟨⟨y, hyP⟩, (PortProduct.shared P BigIdx hyP x).symm⟩
        · exact Or.inr (mem_iUnion.mpr ⟨x, y, ⟨hyW, hyP⟩, rfl⟩)
    rw [heq]; exact isOpen_iUnion fun x ↦ (hWxo x).prod (isOpen_discrete {x})
  have hSliceRef : ∀ x : BigIdx, ∃ (γ : Type) (V : γ → Set C),
      (∀ j, IsOpen (V j)) ∧ (∀ j, V j ⊆ (closure (Wx x))ᶜ) ∧
      ((PortProduct.copy P BigIdx x ⁻¹' O)ᶜ ⊆ ⋃ j, V j) ∧
      LocallyFinite V ∧ ∀ j, ∃ i : ι, PortProduct.copy P BigIdx x '' V j ⊆ U i := fun x ↦ by
    let Ux : Option ι → Set C
      | none => PortProduct.copy P BigIdx x ⁻¹' O
      | some i => (PortProduct.copy P BigIdx x ⁻¹' U i) ∩ (closure (Wx x))ᶜ
    have hUxo : ∀ a, IsOpen (Ux a) := by
      rintro (_ | i)
      · exact hO_open.preimage (PortProduct.cont_copy P BigIdx x)
      · exact ((hUo i).preimage (PortProduct.cont_copy P BigIdx x)).inter
          isClosed_closure.isOpen_compl
    have hUxcov : ⋃ a, Ux a = Set.univ := by
      ext y; simp only [mem_iUnion, mem_univ, iff_true]
      by_cases hyO : PortProduct.copy P BigIdx x y ∈ O
      · exact ⟨none, hyO⟩
      · obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov ▸ mem_univ (PortProduct.copy P BigIdx x y))
        exact ⟨some i, hi, fun hcl ↦ hyO (hWxcl x hcl)⟩
    obtain ⟨γ₀, V₀, hV₀o, hV₀cov, hV₀lf, hV₀ref⟩ :=
      ParacompactSpace.locallyFinite_refinement (Option ι) Ux hUxo hUxcov
    let γ := {j : γ₀ // ∃ i : ι, V₀ j ⊆ Ux (some i)}
    refine ⟨γ, fun j ↦ V₀ j.val, fun j ↦ hV₀o j.val, fun j ↦ ?_, fun y hy ↦ ?_,
      hV₀lf.comp_injective Subtype.val_injective, fun j ↦ ?_⟩
    · obtain ⟨i, hi⟩ := j.property; exact hi.trans inter_subset_right
    · obtain ⟨j₀, hj₀⟩ := mem_iUnion.mp (hV₀cov ▸ mem_univ y)
      obtain ⟨a, ha⟩ := hV₀ref j₀
      cases a with
      | none => exact (hy (ha hj₀)).elim
      | some i => exact mem_iUnion.mpr ⟨⟨j₀, i, ha⟩, hj₀⟩
    · obtain ⟨i, hi⟩ := j.property
      exact ⟨i, by rintro _ ⟨w, hw, rfl⟩; exact (hi hw).1⟩
  choose γ V hVo hVdisj hVcov hVlf hVref using hSliceRef
  let Tidx := P ⊕ (Σ x : BigIdx, γ x)
  let R : Tidx → Set (PortProduct.Space P BigIdx)
    | .inl p => O_port p
    | .inr ⟨x, j⟩ => PortProduct.copy P BigIdx x '' V x j
  have hVsubP : ∀ x j, V x j ⊆ Pᶜ := fun x j y hy hyP ↦
    hVdisj x j hy (subset_closure (hPWx x hyP))
  refine ⟨Tidx, R, ?_, ?_, ?_, ?_⟩
  · rintro (p | ⟨x, j⟩)
    · exact hOp_open p
    · exact hslice_open x (V x j) (hVo x j) (hVsubP x j)
  · ext z; simp only [mem_iUnion, mem_univ, iff_true]
    by_cases hzO : z ∈ O
    · obtain ⟨p, hp⟩ := mem_iUnion.mp hzO; exact ⟨.inl p, hp⟩
    · obtain ⟨⟨y, x⟩, rfl⟩ := PortProduct.surj P BigIdx z
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hVcov x hzO)
      exact ⟨.inr ⟨x, j⟩, y, hj, rfl⟩
  · intro z
    obtain ⟨G₁, hG₁nhds, hG₁fin⟩ := hOp_lf z
    by_cases hzP : PortProduct.proj P BigIdx z ∈ P
    · have hzWall : z ∈ Wall := by
        obtain ⟨⟨y, x⟩, rfl⟩ := PortProduct.surj P BigIdx z
        simp only [PortProduct.proj_glue] at hzP
        exact Or.inl ⟨⟨y, hzP⟩, (PortProduct.shared P BigIdx hzP x).symm⟩
      refine ⟨G₁ ∩ Wall, inter_mem hG₁nhds (hWall_open.mem_nhds hzWall), ?_⟩
      refine (hG₁fin.image Sum.inl).subset ?_
      rintro (p | ⟨x, j⟩) ⟨w, hwR, hwG₁, hwWall⟩
      · exact ⟨p, ⟨w, hwR, hwG₁⟩, rfl⟩
      · obtain ⟨y, hyV, rfl⟩ := hwR
        rcases hwWall with ⟨p, hp⟩ | hmem
        · have hyP : y ∈ P := by
            have := congrArg (PortProduct.proj P BigIdx) hp
            simp only [PortProduct.proj_copy] at this; exact this ▸ p.property
          exact (hVsubP x j hyV hyP).elim
        · obtain ⟨x', y', ⟨hy'W, hy'P⟩, he⟩ := mem_iUnion.mp hmem
          cases PortProduct.inj P BigIdx (a := (y', x')) (b := (y, x)) hy'P he
          exact (hVdisj x j hyV (subset_closure hy'W)).elim
    · obtain ⟨⟨y, x⟩, rfl⟩ := PortProduct.surj P BigIdx z
      simp only [PortProduct.proj_glue] at hzP
      obtain ⟨G₂, hG₂nhds, hG₂fin⟩ := hVlf x y
      obtain ⟨G₂', hG₂'sub, hG₂'o, hyG₂'⟩ := mem_nhds_iff.mp hG₂nhds
      let S₂ : Set (PortProduct.Space P BigIdx) := PortProduct.copy P BigIdx x '' (G₂' ∩ Pᶜ)
      have hS₂o : IsOpen S₂ := hslice_open x (G₂' ∩ Pᶜ) (hG₂'o.inter hP_cl.isOpen_compl)
        inter_subset_right
      refine ⟨G₁ ∩ S₂, inter_mem hG₁nhds (hS₂o.mem_nhds ⟨y, ⟨hyG₂', hzP⟩, rfl⟩), ?_⟩
      refine ((hG₁fin.image Sum.inl).union
        (hG₂fin.image fun j ↦ (Sum.inr ⟨x, j⟩ : Tidx))).subset ?_
      rintro (p | ⟨x', j⟩) ⟨w, hwR, hwG₁, u, ⟨huG₂, huP⟩, rfl⟩
      · exact Or.inl ⟨p, ⟨_, hwR, hwG₁⟩, rfl⟩
      · obtain ⟨v, hvV, he⟩ := hwR
        cases PortProduct.inj P BigIdx (a := (v, x')) (b := (u, x)) (hVsubP x' j hvV) he
        exact Or.inr ⟨j, ⟨u, hvV, hG₂'sub huG₂⟩, rfl⟩
  · rintro (p | ⟨x, j⟩)
    · exact ⟨ip p, inter_subset_left⟩
    · exact hVref x j

theorem bigPort_seqDisc {P : Set C} [SequentiallyDiscreteSpace C] (hP : ∀ s ⊆ P, IsClosed s) :
    SequentiallyDiscreteSpace (PortProduct.Space P BigIdx) := by
  refine ⟨fun u z hu ↦ ?_⟩
  have hproj : Tendsto (fun n ↦ PortProduct.proj P BigIdx (u n)) atTop
      (𝓝 (PortProduct.proj P BigIdx z)) :=
    (PortProduct.cont_proj P BigIdx).continuousAt.tendsto.comp hu
  have hev_p := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hproj
  by_cases hzP : PortProduct.proj P BigIdx z ∈ P
  · filter_upwards [hev_p] with n hn
    obtain ⟨⟨y, x⟩, hyx⟩ := PortProduct.surj P BigIdx (u n)
    obtain ⟨⟨yz, xz⟩, hyz⟩ := PortProduct.surj P BigIdx z
    rw [← hyx] at hn ⊢
    rw [← hyz] at hn hzP ⊢
    simp only [PortProduct.proj_glue] at hn hzP
    rw [hn]
    exact (PortProduct.shared P BigIdx hzP x).trans (PortProduct.shared P BigIdx hzP xz).symm
  · obtain ⟨⟨yz, xz⟩, hyz⟩ := PortProduct.surj P BigIdx z
    rw [← hyz] at hzP ⊢
    simp only [PortProduct.proj_glue] at hzP
    have hslice_open : IsOpen (PortProduct.copy P BigIdx xz '' Pᶜ) := by
      change IsOpen (PortProduct.glue P BigIdx ⁻¹' (PortProduct.copy P BigIdx xz '' Pᶜ))
      have heq : PortProduct.glue P BigIdx ⁻¹' (PortProduct.copy P BigIdx xz '' Pᶜ) =
          Pᶜ ×ˢ {xz} := by
        ext ⟨y, x'⟩; constructor
        · rintro ⟨w, hw, he⟩
          cases PortProduct.inj P BigIdx (a := (w, xz)) (b := (y, x')) hw he
          exact ⟨hw, rfl⟩
        · rintro ⟨hy, hx'⟩; have : x' = xz := hx'; subst this; exact ⟨y, hy, rfl⟩
      rw [heq]; exact (hP P Subset.rfl).isOpen_compl.prod (isOpen_discrete {xz})
    have hev_s := (hyz ▸ hu) (hslice_open.mem_nhds ⟨yz, hzP, rfl⟩)
    filter_upwards [hev_p, hev_s] with n hn ⟨w, hw, hweq⟩
    have hwy : w = yz := by
      have := congrArg (PortProduct.proj P BigIdx) hweq
      rw [← hyz] at hn
      simpa only [PortProduct.proj_copy, PortProduct.proj_glue] using this.trans hn
    rw [← hweq, hwy]; rfl

theorem bigPort_connected {P : Set C} [PreconnectedSpace C] (hPne : P.Nonempty) :
    ConnectedSpace (PortProduct.Space P BigIdx) := by
  obtain ⟨y₀, hy₀⟩ := hPne
  have : PreconnectedSpace (PortProduct.Space P BigIdx) := by
    constructor
    have huniv : (Set.univ : Set (PortProduct.Space P BigIdx)) =
        ⋃ x : BigIdx, range (PortProduct.copy P BigIdx x) := by
      symm; apply eq_univ_of_forall; intro z
      obtain ⟨⟨y, x⟩, rfl⟩ := PortProduct.surj P BigIdx z
      exact mem_iUnion.mpr ⟨x, y, rfl⟩
    rw [huniv]
    refine isPreconnected_iUnion ⟨Sum.inl ⟨y₀, hy₀⟩, mem_iInter.mpr fun x ↦
      ⟨y₀, PortProduct.shared P BigIdx hy₀ x⟩⟩ fun x ↦
      isPreconnected_range (PortProduct.cont_copy P BigIdx x)
  exact ConnectedSpace.mk ⟨Sum.inl ⟨y₀, hy₀⟩⟩

theorem bigPort_biconnected {apexMap : I → C}
    [PreconnectedSpace (PortProduct.Space (range apexMap) BigIdx)]
    (hP : ∀ s ⊆ range apexMap, IsClosed s)
    (hlarge : ∀ S : Set C, IsPreconnected S → ¬ S.Subsingleton → {i : I | apexMap i ∈ S} ∈ ultra) :
    BiconnectedSpace (PortProduct.Space (range apexMap) BigIdx) := by
  let P := range apexMap
  have hslice_open : ∀ x : BigIdx, IsOpen (PortProduct.copy P BigIdx x '' Pᶜ) := fun x ↦ by
    change IsOpen (PortProduct.glue P BigIdx ⁻¹' (PortProduct.copy P BigIdx x '' Pᶜ))
    have heq : PortProduct.glue P BigIdx ⁻¹' (PortProduct.copy P BigIdx x '' Pᶜ) = Pᶜ ×ˢ {x} := by
      ext ⟨y, x'⟩; constructor
      · rintro ⟨w, hw, he⟩
        cases PortProduct.inj P BigIdx (a := (w, x)) (b := (y, x')) hw he
        exact ⟨hw, rfl⟩
      · rintro ⟨hy, hx'⟩; have : x' = x := hx'; subst this; exact ⟨y, hy, rfl⟩
    rw [heq]; exact (hP P Subset.rfl).isOpen_compl.prod (isOpen_discrete {x})
  have hlarge_prod : ∀ S : Set (PortProduct.Space P BigIdx),
      IsPreconnected S → ¬ S.Subsingleton →
      {i : I | (Sum.inl ⟨apexMap i, mem_range_self i⟩ : PortProduct.Space P BigIdx) ∈ S} ∈
        ultra := by
    intro S hSc hSns
    have hproj_ns : ¬ (PortProduct.proj P BigIdx '' S).Subsingleton := by
      intro hss
      apply hSns
      intro z₁ hz₁ z₂ hz₂
      obtain ⟨⟨y₁, x₁⟩, rfl⟩ := PortProduct.surj P BigIdx z₁
      obtain ⟨⟨y₂, x₂⟩, rfl⟩ := PortProduct.surj P BigIdx z₂
      have hy : y₁ = y₂ := by
        simpa only [PortProduct.proj_glue] using
          hss (mem_image_of_mem _ hz₁) (mem_image_of_mem _ hz₂)
      subst hy
      by_cases hyP : y₁ ∈ P
      · exact (PortProduct.shared P BigIdx hyP x₁).trans (PortProduct.shared P BigIdx hyP x₂).symm
      · by_contra hne
        have hx12 : x₁ ≠ x₂ := fun h ↦ hne (by subst h; rfl)
        let U := PortProduct.copy P BigIdx x₁ '' Pᶜ
        let V := ⋃ x ≠ x₁, PortProduct.copy P BigIdx x '' Pᶜ
        have hUo : IsOpen U := hslice_open x₁
        have hVo : IsOpen V := isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ hslice_open x
        have hSsub : S ⊆ U ∪ V := fun z hz ↦ by
          obtain ⟨⟨y, x⟩, rfl⟩ := PortProduct.surj P BigIdx z
          have hy' : y = y₁ := by
            simpa only [PortProduct.proj_glue] using
              hss (mem_image_of_mem _ hz) (mem_image_of_mem _ hz₁)
          subst hy'
          by_cases hx : x = x₁
          · subst hx; exact Or.inl ⟨y, hyP, rfl⟩
          · exact Or.inr (mem_iUnion₂.mpr ⟨x, hx, ⟨y, hyP, rfl⟩⟩)
        obtain ⟨z, _, hzU, hzV⟩ := hSc U V hUo hVo hSsub
          ⟨_, hz₁, ⟨y₁, hyP, rfl⟩⟩ ⟨_, hz₂, mem_iUnion₂.mpr ⟨x₂, hx12.symm, ⟨y₁, hyP, rfl⟩⟩⟩
        obtain ⟨w₁, hw₁, rfl⟩ := hzU
        obtain ⟨_, ⟨x', rfl⟩, _, ⟨hx'ne, rfl⟩, w₂, hw₂, heq⟩ := hzV
        exact hx'ne (congrArg Prod.snd
          (PortProduct.inj P BigIdx (a := (w₁, x₁)) (b := (w₂, x')) hw₁ heq.symm)).symm
    have hD := hlarge _ (hSc.image _ (PortProduct.cont_proj P BigIdx).continuousOn) hproj_ns
    refine mem_of_superset hD fun i ⟨z, hzS, hzproj⟩ ↦ ?_
    obtain ⟨⟨y, x⟩, rfl⟩ := PortProduct.surj P BigIdx z
    simp only [PortProduct.proj_glue] at hzproj
    subst hzproj
    have heq : PortProduct.glue P BigIdx (apexMap i, x) = Sum.inl ⟨apexMap i, mem_range_self i⟩ :=
      PortProduct.shared P BigIdx (mem_range_self i) x
    exact show Sum.inl ⟨apexMap i, mem_range_self i⟩ ∈ S from heq ▸ hzS
  refine ⟨fun S T hS hT hd _ ↦ ?_⟩
  by_contra! h
  obtain ⟨i, hi, hi'⟩ := ultra.nonempty_of_mem (ultra.inter_mem
    (hlarge_prod S hS h.1.not_subsingleton) (hlarge_prod T hT h.2.not_subsingleton))
  exact Set.disjoint_left.mp hd hi hi'

end BigPort

/-! #### Concrete instances `BigMeagre` (Row `7745`) and `BigBaire` (Row `7747`) -/

/-- Shared-port product of `Tree` with `DiscreteSpace (Set (Set ℝ))` (Row `7745`). -/
abbrev BigMeagre : Type := PortProduct.Space (range Tree.apex) BigIdx

/-- Shared-port product of `Rich` with `DiscreteSpace (Set (Set ℝ))` (Row `7747`). -/
abbrev BigBaire : Type := PortProduct.Space (range (Rich.inl ∘ Tree.apex)) BigIdx

namespace BigMeagre

instance : Nonempty BigMeagre := ⟨Sum.inl ⟨Tree.apex (rimIdx 0), mem_range_self _⟩⟩
instance : T2Space BigMeagre := bigPort_t2 fun _ hs ↦ Tree.closed_subset_apex hs
instance : ParacompactSpace BigMeagre := bigPort_paracompact fun _ hs ↦ Tree.closed_subset_apex hs
instance : SequentiallyDiscreteSpace BigMeagre :=
  bigPort_seqDisc fun _ hs ↦ Tree.closed_subset_apex hs
instance : ConnectedSpace BigMeagre := bigPort_connected ⟨Tree.apex (rimIdx 0), mem_range_self _⟩
instance : BiconnectedSpace BigMeagre :=
  bigPort_biconnected (fun _ hs ↦ Tree.closed_subset_apex hs)
    (fun _ hc hns ↦ Tree.large_apex hc hns)

theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet BigMeagre := by
  intro ⟨D, hDc, hDt⟩
  apply Tree.not_hasCountableDispersionSet
  let f : Tree → BigMeagre := PortProduct.copy (range Tree.apex) BigIdx ⟨∅⟩
  have hf_cont : Continuous f := PortProduct.cont_copy _ _ _
  have hf_inj : Function.Injective f := fun a b h ↦ by
    have := congrArg (PortProduct.proj (range Tree.apex) BigIdx) h
    simpa only [PortProduct.proj_copy, f] using this
  refine ⟨⟨f ⁻¹' D, hDc.preimage hf_inj, fun A hA hAc ↦ ?_⟩⟩
  have hss := hDt _ (by rintro _ ⟨x, hx, rfl⟩ hxD; exact hA hx hxD)
    (hAc.image f hf_cont.continuousOn)
  intro x hx y hy; exact hf_inj (hss (mem_image_of_mem f hx) (mem_image_of_mem f hy))

theorem not_lindelofSpace : ¬ LindelofSpace BigMeagre := by
  intro _
  apply Tree.not_lindelofSpace
  have h := isLindelof_univ.image (PortProduct.cont_proj (range Tree.apex) BigIdx)
  rw [image_univ] at h
  have hsurj : Function.Surjective (PortProduct.proj (range Tree.apex) BigIdx) := fun y ↦
    ⟨PortProduct.copy _ _ ⟨∅⟩ y, by simp only [PortProduct.proj_copy]⟩
  rw [hsurj.range_eq] at h
  exact ⟨h⟩

theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set BigMeagre) := by
  apply not_not.mpr
  have huniv : (Set.univ : Set BigMeagre) =
      ⋃ n : ℕ, PortProduct.proj (range Tree.apex) BigIdx ⁻¹' {x : Tree | Tree.depth x ≤ n} := by
    ext z
    simp only [mem_univ, mem_iUnion, mem_preimage, mem_ofPred_eq, true_iff]
    exact ⟨_, le_rfl⟩
  rw [huniv]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  have hclT : IsClosed {x : Tree | Tree.depth x ≤ n} := by
    rw [Tree.isClosed_iff]
    refine ⟨fun w i ↦ ?_, fun w hw ↦ ?_⟩
    · by_cases h : Tree.depth w < n
      · have heq : Tree.row w i ⁻¹' {x : Tree | Tree.depth x ≤ n} = Set.univ := by
          ext z; by_cases hz : z = q
          · simp only [preimage_ofPred_eq, hz, mem_ofPred_eq, Tree.row_q, Tree.depth, zero_le,
              mem_univ]
          · rw [mem_preimage, Tree.row_ne _ _ hz]; simp [Tree.depth]; omega
        rw [heq]; exact isClosed_univ
      · have heq : Tree.row w i ⁻¹' {x : Tree | Tree.depth x ≤ n} = {q} := by
          ext z; by_cases hz : z = q
          · simp only [preimage_ofPred_eq, hz, mem_ofPred_eq, Tree.row_q, Tree.depth, zero_le,
              mem_singleton_iff]
          · rw [mem_preimage, Tree.row_ne _ _ hz]; simp [Tree.depth, hz]; omega
        rw [heq]; exact isClosed_singleton
    · refine mem_of_superset univ_mem fun i _ hmem ↦ ?_
      change Tree.depth (Tree.row w i p) ≤ n at hmem
      rw [Tree.row_ne _ _ p_ne_q] at hmem
      change ¬ Tree.depth w ≤ n at hw
      simp only [Tree.depth] at hmem; omega
  have hcl : IsClosed
      (PortProduct.proj (range Tree.apex) BigIdx ⁻¹' {x : Tree | Tree.depth x ≤ n}) :=
    hclT.preimage (PortProduct.cont_proj _ _)
  rw [hcl.isNowhereDense_iff]
  refine eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_
  obtain ⟨⟨y, x⟩, rfl⟩ := PortProduct.surj (range Tree.apex) BigIdx z
  have hpre : IsOpen (PortProduct.copy (range Tree.apex) BigIdx x ⁻¹'
      interior (PortProduct.proj (range Tree.apex) BigIdx ⁻¹' {x : Tree | Tree.depth x ≤ n})) :=
    isOpen_interior.preimage (PortProduct.cont_copy _ _ x)
  have hy_mem : y ∈ PortProduct.copy (range Tree.apex) BigIdx x ⁻¹'
      interior (PortProduct.proj (range Tree.apex) BigIdx ⁻¹' {x : Tree | Tree.depth x ≤ n}) := hz
  have hsub : PortProduct.copy (range Tree.apex) BigIdx x ⁻¹'
      interior (PortProduct.proj (range Tree.apex) BigIdx ⁻¹' {x : Tree | Tree.depth x ≤ n}) ⊆
      {w : Tree | Tree.depth w ≤ n} := fun w hw ↦ by
    have := interior_subset hw
    simpa only [mem_ofPred_eq, ge_iff_le, preimage_ofPred_eq, PortProduct.proj_copy] using this
  have hstep : ∀ k : ℕ, ∀ w ∈ PortProduct.copy (range Tree.apex) BigIdx x ⁻¹'
      interior (PortProduct.proj (range Tree.apex) BigIdx ⁻¹' {x : Tree | Tree.depth x ≤ n}),
      ∃ w' ∈ PortProduct.copy (range Tree.apex) BigIdx x ⁻¹'
      interior (PortProduct.proj (range Tree.apex) BigIdx ⁻¹' {x : Tree | Tree.depth x ≤ n}),
      Tree.depth w + k ≤ Tree.depth w' := by
    intro k; induction k with
    | zero => intro w hw; exact ⟨w, hw, le_rfl⟩
    | succ k ih =>
      intro w hw
      obtain ⟨i, hi⟩ := ultra.nonempty_of_mem ((Tree.isOpen_iff.mp hpre).2 w hw)
      obtain ⟨w', hw', hdw⟩ := ih (Tree.row w i p) hi
      rw [Tree.row_ne _ _ p_ne_q] at hdw
      exact ⟨w', hw', by simp only [Tree.depth] at hdw; omega⟩
  obtain ⟨w', hw', hdw⟩ := hstep (n + 1) y hy_mem
  have hle : Tree.depth w' ≤ n := hsub hw'
  omega

theorem containsBetaNat : ContainsBetaNat BigMeagre := by
  obtain ⟨e, he⟩ := Tree.containsBetaNat.out
  have hce : IsEmbedding (PortProduct.copy (range Tree.apex) BigIdx ⟨∅⟩) := by
    refine ⟨isInducing_iff_nhds.mpr fun y ↦ le_antisymm
      ((PortProduct.cont_copy _ _ _).tendsto y).le_comap ?_, fun a b h ↦ by
        have := congrArg (PortProduct.proj (range Tree.apex) BigIdx) h; simpa using this⟩
    intro W hW
    exact mem_comap.mpr ⟨PortProduct.proj (range Tree.apex) BigIdx ⁻¹' W,
      (PortProduct.cont_proj _ _).continuousAt.preimage_mem_nhds
        (by simpa using hW), fun y hy ↦ by simpa using hy⟩
  exact ⟨⟨_, hce.comp he⟩⟩

theorem not_card_le : ¬ CardinalityAtMostTwoToContinuum BigMeagre := by
  intro hle
  let y₀ : Tree := Tree.child (Tree.apex (rimIdx 0)) (rimIdx 0) ⟨p, p_ne_q⟩
  have hy₀ : y₀ ∉ range Tree.apex := by
    rintro ⟨i, hi⟩; change Tree.apex i = Tree.child _ _ _ at hi; cases hi
  have hinj : Function.Injective (fun x : BigIdx ↦
      PortProduct.copy (range Tree.apex) BigIdx x y₀) := fun a b h ↦
    congrArg Prod.snd (PortProduct.inj _ BigIdx (a := (y₀, a)) (b := (y₀, b)) hy₀ h)
  exact not_card_le_bigIdx ((Cardinal.mk_le_of_injective hinj).trans hle)

end BigMeagre

namespace BigBaire

instance : Nonempty BigBaire := ⟨Sum.inl ⟨Rich.inl (Tree.apex (rimIdx 0)), mem_range_self _⟩⟩
instance : T2Space BigBaire := bigPort_t2 fun _ hs ↦ Rich.closed_subset_apex hs
instance : ParacompactSpace BigBaire := bigPort_paracompact fun _ hs ↦ Rich.closed_subset_apex hs
instance : SequentiallyDiscreteSpace BigBaire :=
  bigPort_seqDisc fun _ hs ↦ Rich.closed_subset_apex hs
instance : ConnectedSpace BigBaire :=
  bigPort_connected ⟨Rich.inl (Tree.apex (rimIdx 0)), mem_range_self _⟩
instance : BiconnectedSpace BigBaire :=
  bigPort_biconnected (fun _ hs ↦ Rich.closed_subset_apex hs)
    (fun _ hc hns ↦ Rich.large_apex hc hns)

theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet BigBaire := by
  intro ⟨D, hDc, hDt⟩
  apply Rich.not_hasCountableDispersionSet
  let f : Rich → BigBaire := PortProduct.copy (range (Rich.inl ∘ Tree.apex)) BigIdx ⟨∅⟩
  have hf_cont : Continuous f := PortProduct.cont_copy _ _ _
  have hf_inj : Function.Injective f := fun a b h ↦ by
    have := congrArg (PortProduct.proj (range (Rich.inl ∘ Tree.apex)) BigIdx) h
    simpa only [PortProduct.proj_copy, f] using this
  refine ⟨⟨f ⁻¹' D, hDc.preimage hf_inj, fun A hA hAc ↦ ?_⟩⟩
  have hss := hDt _ (by rintro _ ⟨x, hx, rfl⟩ hxD; exact hA hx hxD)
    (hAc.image f hf_cont.continuousOn)
  intro x hx y hy; exact hf_inj (hss (mem_image_of_mem f hx) (mem_image_of_mem f hy))

theorem not_lindelofSpace : ¬ LindelofSpace BigBaire := by
  intro _
  apply Rich.not_lindelofSpace
  have h := isLindelof_univ.image (PortProduct.cont_proj (range (Rich.inl ∘ Tree.apex)) BigIdx)
  rw [image_univ] at h
  have hsurj : Function.Surjective (PortProduct.proj (range (Rich.inl ∘ Tree.apex)) BigIdx) :=
    fun y ↦ ⟨PortProduct.copy _ _ ⟨∅⟩ y, by simp only [PortProduct.proj_copy]⟩
  rw [hsurj.range_eq] at h
  exact ⟨h⟩

theorem secondCategory : ¬ IsMeagre (Set.univ : Set BigBaire) := by
  intro hm
  let P := range (Rich.inl ∘ Tree.apex)
  let x₀ : BigIdx := ⟨∅⟩
  let g : ErdosRim.E → BigBaire := fun e ↦ PortProduct.copy P BigIdx x₀ (Rich.rimOff e)
  have hg_cont : Continuous g :=
    (PortProduct.cont_copy P BigIdx x₀).comp Rich.isOpenEmbedding_rimOff.continuous
  have hg_inj : Function.Injective g := fun e₁ e₂ h ↦ by
    have hnot : Rich.rimOff e₁ ∉ P := by rintro ⟨i, hi⟩; cases hi
    exact Rich.rimOff_injective (congrArg Prod.fst
      (PortProduct.inj P BigIdx (a := (Rich.rimOff e₁, x₀)) (b := (Rich.rimOff e₂, x₀)) hnot h))
  have hg_open : IsOpenMap g := fun U hU ↦ by
    change IsOpen (PortProduct.glue P BigIdx ⁻¹' (g '' U))
    have heq : PortProduct.glue P BigIdx ⁻¹' (g '' U) = (Rich.rimOff '' U) ×ˢ {x₀} := by
      ext ⟨y, x⟩; constructor
      · rintro ⟨e, he, hge⟩
        have hnot : Rich.rimOff e ∉ P := by rintro ⟨i, hi⟩; cases hi
        cases PortProduct.inj P BigIdx (a := (Rich.rimOff e, x₀)) (b := (y, x)) hnot hge
        exact ⟨⟨e, he, rfl⟩, rfl⟩
      · rintro ⟨⟨e, he, rfl⟩, hx⟩; have : x = x₀ := hx; subst this; exact ⟨e, he, rfl⟩
    rw [heq]; exact (Rich.isOpenEmbedding_rimOff.isOpenMap U hU).prod (isOpen_discrete {x₀})
  have hme : IsMeagre (Set.univ : Set ErdosRim.E) :=
    hm.preimage_of_isOpenMap hg_cont hg_open
  have hmr : IsMeagre (ErdosRim.rimᶜ : Set ErdosRim.Space) := by
    have heq : (ErdosRim.rimᶜ : Set ErdosRim.Space) = ErdosRim.Space.inl '' Set.univ := by
      ext y; cases y with
      | inl e => simp only [ErdosRim.rim, mem_compl_iff, mem_range, reduceCtorEq, exists_const,
          not_false_eq_true, image_univ, ErdosRim.Space.inl.injEq, exists_eq]
      | inr n => simp only [ErdosRim.rim, mem_compl_iff, mem_range, ErdosRim.Space.inr.injEq,
          exists_eq, not_true_eq_false, image_univ, reduceCtorEq, exists_const]
    rw [heq]
    exact ErdosRim.isOpenEmbedding_inl.isInducing.isMeagre_image hme
  exact ErdosRim.not_isMeagre_compl_rim hmr

theorem containsBetaNat : ContainsBetaNat BigBaire := by
  obtain ⟨e, he⟩ := Rich.containsBetaNat.out
  have hce : IsEmbedding
      (PortProduct.copy (range (Rich.inl ∘ Tree.apex)) BigIdx ⟨∅⟩) := by
    refine ⟨isInducing_iff_nhds.mpr fun y ↦ le_antisymm
      ((PortProduct.cont_copy _ _ _).tendsto y).le_comap ?_, fun a b h ↦ by
        have := congrArg (PortProduct.proj (range (Rich.inl ∘ Tree.apex)) BigIdx) h
        simpa only [PortProduct.proj_copy] using this⟩
    intro W hW
    exact mem_comap.mpr ⟨PortProduct.proj (range (Rich.inl ∘ Tree.apex)) BigIdx ⁻¹' W,
      (PortProduct.cont_proj _ _).continuousAt.preimage_mem_nhds
        (by simpa using hW), fun y hy ↦ by simpa using hy⟩
  exact ⟨⟨_, hce.comp he⟩⟩

theorem not_card_le : ¬ CardinalityAtMostTwoToContinuum BigBaire := by
  intro hle
  let y₀ : Rich := Rich.inl (Tree.child (Tree.apex (rimIdx 0)) (rimIdx 0) ⟨p, p_ne_q⟩)
  have hy₀ : y₀ ∉ range (Rich.inl ∘ Tree.apex) := by
    rintro ⟨i, hi⟩; have := Rich.inl_injective hi; cases this
  have hinj : Function.Injective (fun x : BigIdx ↦
      PortProduct.copy (range (Rich.inl ∘ Tree.apex)) BigIdx x y₀) := fun a b h ↦
    congrArg Prod.snd (PortProduct.inj _ BigIdx (a := (y₀, a)) (b := (y₀, b)) hy₀ h)
  exact not_card_le_bigIdx ((Cardinal.mk_le_of_injective hinj).trans hle)

end BigBaire

end TopologyByExample.SeqUniformBridgeTree
