/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import TopologyByExample.Theorems.BiconnectedBridge
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SparseTwin013

/-!
# A biconnected tree without a countable dispersion set

Every vertex has a family of punctured fans attached to it. One marked point
in each fan is identified with the corresponding global apex, and the other
marked points approach the vertex along a uniform ultrafilter. Deleting
countably many entire branches leaves an ultrafilter-large family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter
open TopologyByExample.BiconnectedBridge TopologyByExample.UniformUltrafilterOmegaOne

namespace TopologyByExample

/-- A tree with global apexes and a row for every choice of parent and apex. -/
inductive UniformBridgeTree where
  /-- Global apex. -/
  | apex (i : UniformUltrafilterOmegaOne)
  /-- Ordinary vertex in an attached punctured fan. -/
  | child (w : UniformBridgeTree) (i : UniformUltrafilterOmegaOne) (z : {z : Z // z ≠ q})

namespace UniformBridgeTree

/-- Index set of the apexes and of the rows at any given parent. -/
abbrev I := UniformUltrafilterOmegaOne

instance : Nontrivial UniformBridgeTree := by
  obtain ⟨i, _⟩ := ultra.nonempty_of_mem univ_mem
  exact ⟨apex i, child (apex i) i ⟨p, p_ne_q⟩, by simp⟩

/-- Map of the row at `w` with index `i`, identifying `q` with the apex. -/
def row (w : UniformBridgeTree) (i : I) (z : Z) : UniformBridgeTree := by
  classical
  exact if h : z = q then apex i else child w i ⟨z, h⟩

/-- The shared end of a row. -/
@[simp] theorem row_q (w : UniformBridgeTree) (i : I) : row w i q = apex i :=
  dite_eq_left rfl

/-- All other points in a row are children of its parent. -/
@[simp] theorem row_ne (w : UniformBridgeTree) (i : I) {z : Z} (hz : z ≠ q) :
    row w i z = child w i ⟨z, hz⟩ := dite_eq_right hz

/-- The apex map is injective. -/
theorem apex_injective : Function.Injective apex := fun _ _ e ↦ by cases e; rfl

/-- Index sets obtained by omitting a single element are large. -/
theorem large_ne (j : I) : {i | i ≠ j} ∈ ultra :=
  mem_ultra_of_countable_compl (by simp)

/-- A set is open when it has open traces on all rows and contains almost
all feet at each of its vertices. -/
instance : TopologicalSpace UniformBridgeTree where
  IsOpen U := (∀ w i, IsOpen (row w i ⁻¹' U)) ∧ ∀ w ∈ U, {i | row w i p ∈ U} ∈ ultra
  isOpen_univ := ⟨fun _ _ ↦ isOpen_univ, fun _ _ ↦ univ_mem⟩
  isOpen_inter _ _ h h' := ⟨fun w i ↦ (h.1 w i).inter (h'.1 w i),
    fun w hw ↦ ultra.inter_mem (h.2 w hw.1) (h'.2 w hw.2)⟩
  isOpen_sUnion S h := by
    refine ⟨fun w i ↦ ?_, fun w hw ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (h s hs).1 w i
    · obtain ⟨s, hs, hws⟩ := mem_sUnion.mp hw
      exact mem_of_superset ((h s hs).2 w hws) fun _ hi ↦ mem_sUnion.mpr ⟨s, hs, hi⟩

/-- Open sets tested on the pieces and along the ultrafilter. -/
theorem isOpen_iff {U : Set UniformBridgeTree} :
    IsOpen U ↔ (∀ w i, IsOpen (row w i ⁻¹' U)) ∧
      ∀ w ∈ U, {i | row w i p ∈ U} ∈ ultra := Iff.rfl

/-- Closed sets tested on the pieces and along the ultrafilter. -/
theorem isClosed_iff {F : Set UniformBridgeTree} :
    IsClosed F ↔ (∀ w i, IsClosed (row w i ⁻¹' F)) ∧
      ∀ w ∉ F, {i | row w i p ∉ F} ∈ ultra := by
  rw [← isOpen_compl_iff, isOpen_iff]
  simp only [preimage_compl, isOpen_compl_iff, mem_compl_iff]

/-- Inclusion of each punctured fan is continuous. -/
theorem continuous_row (w : UniformBridgeTree) (i : I) : Continuous (row w i) :=
  continuous_def.mpr fun _ h ↦ h.1 w i

/-- All sets of apexes are closed. -/
theorem isClosed_apex (D : Set I) : IsClosed (apex '' D) := by
  refine isClosed_iff.mpr ⟨fun w i ↦ ?_, fun w _ ↦ ?_⟩
  · apply Set.Finite.isClosed
    refine (Set.finite_singleton q).subset ?_
    rintro z ⟨j, -, e⟩
    by_contra hz
    rw [row_ne _ _ hz] at e
    cases e
  · refine mem_of_superset univ_mem ?_
    rintro i - ⟨j, -, e⟩
    rw [row_ne _ _ p_ne_q] at e
    cases e

instance : T1Space UniformBridgeTree where
  t1 x := by
    cases x with
    | apex j => simpa using isClosed_apex {j}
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
private theorem descendants {S : Set UniformBridgeTree}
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
    have hfq := KnasterKuratowski.mem_of_isClopen (hV.preimage hf) (a := p) (b := q) rfl hfp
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

instance : PreconnectedSpace UniformBridgeTree :=
  ⟨descendants (fun _ _ _ _ ↦ trivial) univ_mem⟩

/-- Index of the branch containing a vertex. -/
def root : UniformBridgeTree → I
  | apex i => i
  | child w _ _ => root w

/-- Removing countably many branches leaves a nondegenerate connected set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet UniformBridgeTree := by
  rintro ⟨D, hc, hd⟩
  let J := (root '' D)ᶜ
  let S := root ⁻¹' J
  have hJ : J ∈ ultra := mem_ultra_of_countable_compl (by simpa [J] using hc.image root)
  have hs : IsPreconnected S := descendants (fun _ h _ _ ↦ h) hJ
  have hsub : S ⊆ Dᶜ := fun _ hx h ↦ hx (mem_image_of_mem _ h)
  exact notMem_ultra_of_countable (Set.Subsingleton.countable
    (show J.Subsingleton from fun _ hi _ hj ↦ apex_injective (hd S hsub hs hi hj))) hJ

/-- Depth of a vertex. -/
def depth : UniformBridgeTree → ℕ
  | apex _ => 0
  | child w _ _ => depth w + 1

/-- Children inherit the parent's value on the rows missing their apex. -/
private def read {T : Type} (D : Set I) (a : I → T) (g : UniformBridgeTree → I → Z → T) :
    UniformBridgeTree → T := by
  classical
  exact fun x ↦ x.rec a (fun w i z r ↦ if i ∈ D then r else g w i z.val)

/-- Reading continuous labels on surviving rows is continuous off the removed apexes. -/
private theorem read_continuousOn {T : Type} [TopologicalSpace T] {D : Set I} (hD : D ∈ ultra)
    (a : I → T)
    (g : UniformBridgeTree → I → Z → T) (hg : ∀ w i, Continuous (g w i))
    (hq : ∀ w i, g w i q = a i) : ContinuousOn (read D a g) (apex '' D)ᶜ := by
  classical
  apply (continuousOn_open_iff (isClosed_apex D).isOpen_compl).mpr
  intro V hV
  apply isOpen_iff.mpr
  refine ⟨fun w i ↦ ?_, fun w hw ↦ ?_⟩
  · have he (z : Z) : row w i z ∈ (apex '' D)ᶜ ↔ z ≠ q ∨ i ∉ D := by
      by_cases hz : z = q
      · simp [hz, apex_injective.mem_set_image]
      rw [row_ne _ _ hz]
      simp [hz]
    by_cases hi : i ∈ D
    · have hpre : row w i ⁻¹' ((apex '' D)ᶜ ∩ read D a g ⁻¹' V) =
          if read D a g w ∈ V then {q}ᶜ else ∅ := by
        ext z
        rw [mem_preimage, mem_inter_iff, he]
        by_cases hz : z = q
        · simp [hi, hz]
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
        · simp [hz, hi, hq, read]
        rw [row_ne _ _ hz]
        simp [read, hi]
      rw [hpre]
      exact hV.preimage (hg w i)
  · refine mem_of_superset hD fun i hi ↦ ?_
    change row w i p ∈ (apex '' D)ᶜ ∩ read D a g ⁻¹' V
    rw [row_ne _ _ p_ne_q]
    exact ⟨by simp, by simpa only [mem_preimage, read, ite_eq_left hi] using hw.2⟩

/-- Label each point by a surviving apex, retaining the original labels at all apexes. -/
theorem apexLabel {D : Set I} (hD : D ∈ ultra) {i₀ : I} (h0 : i₀ ∉ D)
    {X : Type} [TopologicalSpace X] (a : I → X) :
    ∃ f : UniformBridgeTree → X, (∀ i, f (apex i) = a i) ∧
      ContinuousOn f (apex '' D)ᶜ ∧ MapsTo f (apex '' D)ᶜ (a '' Dᶜ) := by
  classical
  let g (i : I) := if i ∈ D then a i₀ else a i
  let r := read D g (fun _ i _ ↦ g i)
  have hr : ContinuousOn r (apex '' D)ᶜ :=
    read_continuousOn hD _ _ (fun _ _ ↦ continuous_const) (fun _ _ ↦ rfl)
  let f (x : UniformBridgeTree) := if h : x ∈ apex '' D then a h.choose else r x
  refine ⟨f, fun i ↦ ?_, ?_, ?_⟩
  · dsimp only [f]
    split
    · rename_i h
      exact congrArg a (apex_injective h.choose_spec.2)
    · rename_i h
      exact ite_eq_right (fun hi ↦ h ⟨i, hi, rfl⟩)
  · apply hr.congr
    intro x hx
    exact dite_eq_right hx
  · intro x hx
    simp only [f, dite_eq_right (show x ∉ apex '' D from hx)]
    have hg (i : I) : g i ∈ a '' Dᶜ := by
      unfold g
      split
      · exact ⟨i₀, h0, rfl⟩
      · rename_i h
        exact ⟨i, h, rfl⟩
    clear hx
    induction x with
    | apex i => exact hg i
    | child w i z ih =>
      change (if i ∈ D then r w else g i) ∈ a '' Dᶜ
      split
      · exact ih
      · exact hg i

/-- If large sets of apexes have been removed, the remaining space is totally disconnected. -/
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
    | child w i z => simp [depth] at hd
    | apex k =>
      let a (i : I) := if i = j then p else q
      let f := read D a (fun _ i _ ↦ a i)
      have hcont := read_continuousOn hD a (fun _ i _ ↦ a i)
        (fun _ _ ↦ continuous_const) (fun _ _ ↦ rfl)
      have he : a j = a k := (hc.image f (hcont.mono hsub)).subsingleton
        (mem_image_of_mem f hx) (mem_image_of_mem f hy)
      by_contra hn
      have hk : k ≠ j := fun h ↦ hn (congrArg apex h.symm)
      simp [a, hk, p_ne_q] at he
  | child v j u =>
    let D' := D ∩ {i | i ≠ j}
    have hD' : D' ∈ ultra := ultra.inter_mem hD (large_ne j)
    let g (w : UniformBridgeTree) (i : I) (z : Z) := if w = v ∧ i = j then z else q
    let f := read D' (fun _ ↦ q) g
    have hcont : ContinuousOn f (apex '' D')ᶜ := by
      refine read_continuousOn hD' _ _ ?_ (fun _ _ ↦ by simp [g])
      intro w i
      by_cases h : w = v ∧ i = j
      · simp only [g, ite_eq_left h]
        exact continuous_id
      · simpa only [g, ite_eq_right h] using (continuous_const : Continuous (fun _ : Z ↦ q))
    have step (w : UniformBridgeTree) (i : I) (z : {z : Z // z ≠ q}) :
        f (child w i z) = if i ∈ D' then f w else g w i z.val := by
      by_cases h : i ∈ D' <;> simp [f, read, h]
    have hsmall (w : UniformBridgeTree) (h : depth w ≤ depth v) : f w = q := by
      induction w with
      | apex _ => rfl
      | child w i z ih =>
        have hlt : depth w < depth v := h
        have hw : w ≠ v := fun he ↦ (lt_irrefl _) (he ▸ hlt)
        rw [step]
        simp [g, hw, ih hlt.le]
    have hsub' : C ⊆ (apex '' D')ᶜ :=
      hsub.trans (compl_subset_compl.mpr (image_mono inter_subset_left))
    have he : f y = u.val := by
      have he' : f y = f (child v j u) := (hc.image f (hcont.mono hsub')).subsingleton
        (mem_image_of_mem f hy) (mem_image_of_mem f hx)
      rw [he', step]
      simp [D', g]
    cases y with
    | apex _ => exact (u.property he.symm).elim
    | child w i z =>
      rw [step, hsmall w (Nat.le_of_succ_le_succ hd)] at he
      by_cases h : w = v ∧ i = j
      · obtain ⟨rfl, rfl⟩ := h
        have hz : z = u := Subtype.ext (by simpa [g, D'] using he)
        rw [hz]
      · exact (u.property (by simpa [g, h] using he.symm)).elim

/-- Every nondegenerate connected subset contains almost all apexes. -/
theorem large_apex {C : Set UniformBridgeTree} (hc : IsPreconnected C) (hn : ¬C.Subsingleton) :
    {i | apex i ∈ C} ∈ ultra := by
  by_contra h
  have hD := (ultra.mem_or_compl_mem {i | apex i ∈ C}).resolve_left h
  apply hn
  apply isTotallyDisconnected_compl_apex hD C _ hc
  rintro _ ha ⟨i, hi, rfl⟩
  exact hi ha

/-- The tree is biconnected. -/
instance : BiconnectedSpace UniformBridgeTree where
  partition_subsingleton S T hS hT hd _ := by
    by_contra! h
    obtain ⟨i, hi, hi'⟩ := ultra.nonempty_of_mem (ultra.inter_mem
      (large_apex hS h.1.not_subsingleton) (large_apex hT h.2.not_subsingleton))
    exact disjoint_left.mp hd hi hi'

/-- All subsets of the set of apexes are closed. -/
theorem closed_subset_apex {s : Set UniformBridgeTree} (hs : s ⊆ range apex) : IsClosed s :=
  image_preimage_eq_of_subset hs ▸ isClosed_apex (apex ⁻¹' s)

/-- The apexes form an uncountable closed discrete set. -/
theorem not_countableExtent :
    ¬∀ s : Set UniformBridgeTree, ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro h
  have hd : IsDiscrete (range apex) := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun s hs ↦ ⟨s, closed_subset_apex hs, inter_eq_left.mpr hs⟩
  have hc := countableExtent_iff.mp h _ (closed_subset_apex subset_rfl) hd
  exact notMem_ultra_of_countable (by
    simpa only [preimage_range] using hc.preimage apex_injective) univ_mem

/-- Within each row the parameter is unique. -/
theorem row_injective (w : UniformBridgeTree) (i : I) : Function.Injective (row w i) := by
  intro x y e
  by_cases hx : x = q <;> by_cases hy : y = q
  · exact hx.trans hy.symm
  · rw [hx, row_q, row_ne _ _ hy] at e; cases e
  · rw [hy, row_q, row_ne _ _ hx] at e; cases e
  rw [row_ne _ _ hx, row_ne _ _ hy] at e
  exact congrArg Subtype.val (child.inj e).2.2

/-- Each punctured fan contributes nontrivial convergent sequences. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace UniformBridgeTree := by
  intro h
  obtain ⟨i, _⟩ := ultra.nonempty_of_mem univ_mem
  let f := row (apex i) i
  have : SequentiallyDiscreteSpace Z := by
    refine ⟨fun u x hu ↦ ?_⟩
    have hfu : Tendsto (f ∘ u) atTop (𝓝 (f x)) := ((continuous_row _ _).tendsto x).comp hu
    filter_upwards [h.eventually_eq_of_tendsto (f ∘ u) (f x) hfu] with n hn
    exact row_injective _ _ hn
  exact KnasterKuratowski.not_discreteTopology_params SequentiallyDiscreteSpace.discreteTopology

end UniformBridgeTree

end TopologyByExample
