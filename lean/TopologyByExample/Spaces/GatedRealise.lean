/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GatedAmbient
public import TopologyByExample.Spaces.GatedSuccessor
public import TopologyByExample.Spaces.UnitInterval

/-!
# Open sets of parameters at successor stages

An independent new parameter block allows the dense parametrisation to
be lifted to the next stage without losing its density property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.Gated.Iteration

variable {P : Set OmegaOne} {f : Rule}

/-- Every nonempty open set is reached on an open set of parameters. -/
def Rich {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (g : X → Y) : Prop :=
  ∀ U : Set Y, IsOpen U → U.Nonempty → (interior (g ⁻¹' U)).Nonempty

theorem Rich.comp {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {g : X → Y} {h : Y → Z} (hh : Rich h) (hg : Rich g) : Rich (h ∘ g) :=
  fun U ho hn ↦ (hg _ isOpen_interior (hh U ho hn)).mono
    (interior_mono (preimage_mono (f := g) (interior_subset (s := h ⁻¹' U))))

theorem Rich.dense {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {g : X → Y} (hg : Rich g) : DenseRange g := by
  intro y
  apply mem_closure_iff.mpr
  intro U ho hn
  obtain ⟨x,hx⟩ := hg U ho ⟨_,hn⟩
  exact ⟨g x,(interior_subset hx : x ∈ g ⁻¹' U),mem_range_self x⟩

theorem append_rich {X : Type} [TopologicalSpace X] (g : A → X)
    (hg : Rich g) (i : OmegaOne) (ind : ∀ x, g (cut (Iio i) x) = g x) :
    Rich (fun p : A ↦ (g p, p.2 i)) := by
  classical
  rintro U ho ⟨⟨x,t⟩,h⟩
  obtain ⟨V,hv,W,hw,sub⟩ := mem_prod_iff.mp (show U ∈ 𝓝 x ×ˢ 𝓝 t by
    rw [← nhds_prod_eq]; exact ho.mem_nhds h)
  obtain ⟨p,hp⟩ := hg _ isOpen_interior ⟨x,mem_interior_iff_mem_nhds.mpr hv⟩
  let q : A := (p.1, Function.update p.2 i t)
  let replace (z : A) : A := (z.1, Function.update z.2 i (p.2 i))
  have hc : Continuous replace := by
    refine continuous_fst.prodMk (continuous_pi fun j ↦ ?_)
    by_cases e : j = i
    · subst j; simp [continuous_const]
    simpa [Function.update_of_ne e, Function.comp_def] using
      (continuous_apply j (A := fun _ : OmegaOne ↦ Block)).comp (continuous_snd (X := Block))
  have eq : replace q = p := by simp [replace,q]
  have he (z : A) : g (replace z) = g z := by
    rw [← ind (replace z), ← ind z]
    congr 1
    refine Prod.ext rfl (funext fun j ↦ ?_)
    by_cases e : j = i
    · subst j; simp [cut]
    simp [cut,replace,e]
  have ht : q.2 i = t := by simp [q]
  refine ⟨q, mem_interior_iff_mem_nhds.mpr ?_⟩
  have hm := (hc.tendsto q) (isOpen_interior.mem_nhds (eq.symm ▸ hp :
    replace q ∈ interior (g ⁻¹' interior V)))
  have hn := ((continuous_apply i (A := fun _ : OmegaOne ↦ Block)).comp
    (continuous_snd (X := Block))).tendsto q
  filter_upwards [hm, hn (show W ∈ 𝓝 (q.2 i) by rw [ht]; exact hw)] with z hz hz'
  exact sub ⟨interior_subset (show g z ∈ interior V by
    rw [← he]; exact (interior_subset hz : replace z ∈ g ⁻¹' interior V)), hz'⟩

/-- Putting a parametrisation into fixed coordinates. -/
theorem realise {X : Type} [TopologicalSpace X] [CompactSpace X]
    {e : X → A} (hc : Continuous e) (hi : Function.Injective e)
    {u : A → X} (hu : Rich u) (he : ∀ x, e (u x) = (param f P x).val) :
    ∃ H : X ≃ₜ K f P, (∀ p, (H p).val = e p) ∧ Rich (param f P) := by
  have eq : range e = K f P := by
    refine Subset.antisymm ?_ (closure_minimal (by rintro _ ⟨x,rfl⟩; exact ⟨_,he x⟩)
      (isCompact_range hc).isClosed)
    rintro _ ⟨p,rfl⟩
    have h := image_closure_subset_closure_image hc (mem_image_of_mem e (hu.dense p))
    refine closure_mono ?_ h
    rintro _ ⟨_,⟨x,rfl⟩,rfl⟩
    exact ⟨x,(he x).symm⟩
  let H := (hc.isClosedEmbedding hi).isEmbedding.toHomeomorph.trans (Homeomorph.setCongr eq)
  refine ⟨H,fun _ ↦ rfl, ?_⟩
  have heq : param f P = H ∘ u := funext fun x ↦ Subtype.ext (he x).symm
  rw [heq]
  exact fun U ho hn ↦ hu _ (ho.preimage H.continuous) (hn.preimage H.surjective)

theorem emptyGood (f : Rule) : Good f ∅ := by
  let : LocallyPathConnectedSpace I := UnitInterval.locallyPathConnectedSpace
  let e (p : Block) : A := (p, 0)
  have hu : Rich (Prod.fst : A → Block) := by
    rintro U ho ⟨x,hx⟩
    exact ⟨(x, 0), mem_interior_iff_mem_nhds.mpr
      ((ho.preimage continuous_fst).mem_nhds (show (x, 0) ∈ (Prod.fst : A → Block) ⁻¹' U from hx))⟩
  obtain ⟨H,hH,hd⟩ := realise (f := f) (P := ∅) (e := e)
    (continuous_id.prodMk continuous_const) (fun _ _ h ↦ congrArg Prod.fst h)
    hu (fun x ↦ by ext <;> simp [e,param,cut])
  refine ⟨H.surjective.connectedSpace H.continuous,
    H.symm.isOpenEmbedding.locallyConnectedSpace, fun i h ↦ (h (mem_Iic.mpr le_rfl)).elim,
    ?_, ?_, hd⟩
  · intro x
    have heq : restrict f (empty_subset ∅) ⁻¹' {x} = {x} := by
      ext p
      rw [mem_preimage, show restrict f (empty_subset ∅) p = p from Subtype.ext (fixed f p)]
    rw [heq]
    exact isPreconnected_singleton
  · intro M hM
    let eM : ↥((fun p : K f ∅ ↦ p.val.1) ⁻¹' M) ≃ₜ M :=
      H.symm.subtype (p := fun p : K f ∅ ↦ p.val.1 ∈ M) (q := fun b : Block ↦ b ∈ M)
        fun p ↦ by
          have hp := hH (H.symm p)
          rw [H.apply_symm_apply] at hp
          simp [hp, e]
    exact eM.isOpenEmbedding.locallyConnectedSpace

/-- The previous blocks as a function of the parameters. -/
def prior (f : Rule) (i : OmegaOne) (x : A) : A := (param f (Iio i) x).val

/-- Earlier blocks ignore later parameters. -/
def Causal (f : Rule) : Prop := ∀ i x, prior f i (cut (Iio i) x) = prior f i x

/-- The stage obtained from the closure of the current parametrisation. -/
def bundle (g : A → A) (h : ConnectedSpace ↥(closure (range g)) ∧
    LocallyConnectedSpace ↥(closure (range g))) : Stage where
  carrier := ↥(closure (range g))
  comp := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  conn := h.1
  loc := h.2
  sep := fun i ↦ ⟨fun x ↦ exists_sep.choose i x.val,
    (exists_sep.choose i).continuous.comp continuous_subtypeVal⟩
  inj := fun _ _ e ↦ Subtype.ext (exists_sep.choose_spec e)

/-- Choose a monotone extension with parameters at each stage. -/
def extend (X : Stage) : Σ Y : Stage, Σ b : Step X Y, Param b :=
  ⟨_, _, Classical.choice (nextStage X).choose_spec.choose_spec⟩

/-- The next block is determined by the previous parametrisation and independent inputs. -/
def generate (g : A → A) : A → Block → Block := by
  classical
  exact if h : ConnectedSpace ↥(closure (range g)) ∧ LocallyConnectedSpace ↥(closure (range g))
    then fun x t i ↦ (extend (bundle g h)).1.sep i
      ((extend (bundle g h)).2.2.lift (⟨g x,subset_closure (mem_range_self x)⟩,t))
    else fun _ _ ↦ 0

/-- Construct one generator for each countable ordinal. -/
theorem recursion :
    ∃ f : Rule, Causal f ∧ ∀ i x, f i x = generate (prior f i) (cut (Iio i) x) (x.2 i) := by
  classical
  let F (i : OmegaOne) (r : ∀ j, j < i → A → Block) (x : A) :=
    generate (fun p ↦ (p.1, fun j ↦ if h : j < i then r j h p else 0))
      (cut (Iio i) x) (x.2 i)
  let f := wellFounded_lt.fix (C := fun _ : OmegaOne ↦ A → Block) F
  have he (i : OmegaOne) (x : A) :
      f i x = generate (prior f i) (cut (Iio i) x) (x.2 i) := by
    have eq : f i = F i (fun j _ ↦ f j) := wellFounded_lt.fix_eq _ _
    rw [eq]
    unfold F
    congr 2
    funext p
    refine Prod.ext rfl (funext fun j ↦ ?_)
    by_cases e : j < i <;> simp [prior,param,cut,e]
  refine ⟨f,?_,he⟩
  intro i x
  refine Prod.ext rfl (funext fun j ↦ ?_)
  by_cases e : j < i
  · have h : f j (cut (Iio i) x) = f j x := by
      rw [he,he j x,cut_cut (Iio_subset_Iio e.le)]
      simp [cut,e]
    simpa [prior,param,cut,e] using h
  simp [prior,param,cut,e]

/-- At stage i, every converging sequence is eventually fixed on all previous blocks. -/
def Stops (f : Rule) (i : OmegaOne) : Prop :=
  ∀ (v : ℕ → K f (Iic i)) (p : K f (Iic i)), Tendsto v atTop (𝓝 p) →
    ∀ᶠ n in atTop, cut (Iio i) (v n).val = cut (Iio i) p.val

/-- Binary colourings of a subsequence extend whenever projection to the
previous stage separates the terms. -/
def Colours (f : Rule) (i : OmegaOne) : Prop :=
  ∀ v : ℕ → K f (Iic i), Function.Injective (fun n ↦ cut (Iio i) (v n).val) →
    ∃ k : ℕ → ℕ, Function.Injective k ∧ ∀ S : Set ℕ, ∃ g : C(K f (Iic i), I),
      ∀ n, (n ∈ S → g (v (k n)) = 1) ∧ (n ∉ S → g (v (k n)) = 0)

/-- The compact stage from the successor construction is exactly the closure
of the next parametrised prefix. -/
theorem successor (i : OmegaOne) (h : Good f (Iio i))
    (ind : Causal f)
    (eq : ∀ x, f i x = generate (prior f i) (cut (Iio i) x) (x.2 i)) :
    Good f (Iic i) ∧ Stops f i ∧ Colours f i := by
  classical
  let X := bundle (prior f i) ⟨h.conn,h.loc⟩
  let Y := (extend X).1
  let b : Step X Y := (extend X).2.1
  let L : Param b := (extend X).2.2
  let old : Y → K f (Iio i) := b.f
  let z (y : Y) (k : ℝ) := Y.sep k y
  let e (y : Y) : A := ((old y).val.1, Function.update (old y).val.2 i (z y))
  have hc : Continuous e := by
    have c : Continuous (fun y ↦ (old y).val) := continuous_subtypeVal.comp b.f.continuous
    refine c.fst.prodMk (continuous_pi fun j ↦ ?_)
    by_cases hj : j = i
    · subst j
      simp only [Function.update_self]
      exact continuous_pi fun k ↦ (Y.sep k).continuous
    simp only [Function.update_of_ne hj]
    exact (continuous_apply j).comp c.snd
  have hi : Function.Injective e := by
    intro p q hp
    have he := congrArg (fun x : A ↦ x.2 i) hp
    apply Y.inj
    simpa [e,z] using he
  let u (p : A) := L.lift (param f (Iio i) p, p.2 i)
  have hu : Rich u := Rich.comp (show Rich L.lift from L.dense)
    (append_rich (param f (Iio i)) h.dense i (fun x ↦ Subtype.ext (ind i x)))
  have hu' (p : A) : z (u p) = f i p := by
    rw [eq]
    have hp : param f (Iio i) (cut (Iio i) p) = param f (Iio i) p :=
      Subtype.ext (ind i p)
    unfold generate
    rw [dite_eq_left (show ConnectedSpace ↥(closure (range (prior f i))) ∧
        LocallyConnectedSpace ↥(closure (range (prior f i))) from ⟨h.conn,h.loc⟩)]
    change z (u p) = z (L.lift (param f (Iio i) (cut (Iio i) p), p.2 i))
    rw [hp]
  have he (p : A) : e (u p) = (param f (Iic i) p).val := by
    have hold : old (u p) = param f (Iio i) p := L.proj _
    unfold e
    rw [hold,hu']
    refine Prod.ext rfl (funext fun j ↦ ?_)
    rcases lt_trichotomy j i with hj | rfl | hj
    · simp [Function.update_of_ne hj.ne,param,cut,hj,hj.le]
    · simp [param,cut]
    simp [Function.update_of_ne hj.ne',param,cut,hj.not_ge,hj.not_gt]
  obtain ⟨H,hH,hd⟩ := realise hc hi hu he
  have key (y : Y) : cut (Iio i) (H y).val = (old y).val := by
    rw [hH]
    conv_rhs => rw [← fixed f (old y)]
    refine Prod.ext rfl (funext fun j ↦ ?_)
    by_cases hj : j = i
    · subst j; simp [cut]
    simp [cut,e,hj]
  have key' (p : K f (Iic i)) : cut (Iio i) p.val = (old (H.symm p)).val := by
    simpa using key (H.symm p)
  refine ⟨⟨H.surjective.connectedSpace H.continuous, H.symm.isOpenEmbedding.locallyConnectedSpace,
    ?_, ?_, ?_, hd⟩, ?_, ?_⟩
  · intro j hj x
    rcases lt_or_eq_of_le (show j ≤ i from hj (mem_Iic.mpr le_rfl)) with lt | rfl
    · have sub : Iic j ⊆ Iio i := Iic_subset_Iio.mpr lt
      let T := restrict f sub ⁻¹' {x}
      have ht : IsPreconnected T := h.mono j sub x
      have hc' := isPreconnected_preimage_of_connectedFibers b.f.continuous.isClosedMap
        b.mono ht (by rw [range_eq_univ.mpr b.onto]; exact subset_univ _)
      have heq : restrict f hj ⁻¹' {x} = H.symm ⁻¹' (old ⁻¹' T) := by
        ext p
        change restrict f hj p = x ↔ restrict f sub (old (H.symm p)) = x
        have ha : restrict f hj p = restrict f sub (old (H.symm p)) :=
          Subtype.ext ((cut_cut sub _).symm.trans (congrArg (cut (Iic j)) (key' p)))
        rw [ha]
      rw [heq]
      exact H.symm.isInducing.isPreconnected_image.mp (by
        rw [image_preimage_eq _ H.symm.surjective]; exact hc')
    have heq : restrict f hj ⁻¹' {x} = {x} := by
      ext p
      rw [mem_preimage, show restrict f hj p = p from Subtype.ext (fixed f p)]
    rw [heq]
    exact isPreconnected_singleton
  · intro x
    let T := restrict f (empty_subset (Iio i)) ⁻¹' {x}
    have ht : IsPreconnected T := h.mono_empty x
    have hc' := isPreconnected_preimage_of_connectedFibers b.f.continuous.isClosedMap
      b.mono ht (by rw [range_eq_univ.mpr b.onto]; exact subset_univ _)
    have heq : restrict f (empty_subset (Iic i)) ⁻¹' {x} = H.symm ⁻¹' (old ⁻¹' T) := by
      ext p
      change restrict f (empty_subset (Iic i)) p = x ↔
        restrict f (empty_subset (Iio i)) (old (H.symm p)) = x
      have ha : restrict f (empty_subset (Iic i)) p =
          restrict f (empty_subset (Iio i)) (old (H.symm p)) :=
        Subtype.ext ((cut_cut (empty_subset (Iio i)) _).symm.trans
          (congrArg (cut ∅) (key' p)))
      rw [ha]
    rw [heq]
    exact H.symm.isInducing.isPreconnected_image.mp (by
      rw [image_preimage_eq _ H.symm.surjective]; exact hc')
  · intro M hM
    let S : Set (K f (Iio i)) := (fun q : K f (Iio i) ↦ q.val.1) ⁻¹' M
    have hlocY : LocallyConnectedSpace ↥(old ⁻¹' S) :=
      b.loc_preimage S (h.loc_preimage M hM)
    let eM : ↥((fun p : K f (Iic i) ↦ p.val.1) ⁻¹' M) ≃ₜ ↥(old ⁻¹' S) :=
      H.symm.subtype (p := fun p : K f (Iic i) ↦ p.val.1 ∈ M)
        (q := fun y : Y ↦ y ∈ old ⁻¹' S) fun p ↦ by
          have hp := hH (H.symm p)
          rw [H.apply_symm_apply] at hp
          change p.val.1 ∈ M ↔ (old (H.symm p)).val.1 ∈ M
          rw [hp]
    exact eM.isOpenEmbedding.locallyConnectedSpace
  · intro v p hv
    filter_upwards [b.kill _ _ ((H.symm.continuous.tendsto p).comp hv)] with n hn
    rw [key',key']
    exact congrArg (fun x : K f (Iio i) ↦ x.val) hn
  intro v hv
  have hinj : Function.Injective (fun n ↦ b.f (H.symm (v n))) := by
    intro n m he
    apply hv
    simp only [key']
    exact congrArg (fun x : K f (Iio i) ↦ x.val) he
  obtain ⟨k,hk,hc⟩ := b.colour (H.symm ∘ v) hinj
  refine ⟨k,hk,fun S ↦ ?_⟩
  obtain ⟨g,hg⟩ := hc S
  exact ⟨g.comp H.symm.toContinuousMap,hg⟩

/-- The full space and the two sequence properties of its resolutions. -/
theorem allStages :
    ∃ f : Rule, Good f univ ∧ ∀ i, Stops f i ∧ Colours f i := by
  obtain ⟨g,ind,eq⟩ := recursion
  have h (i : OmegaOne) : Good g (Iic i) ∧ Stops g i ∧ Colours g i := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      refine successor i ?_ ind (eq i)
      rcases (Iio i).eq_empty_or_nonempty with e | he
      · rw [e]; exact emptyGood _
      let : Nonempty (Iio i) := he.to_subtype
      exact limitGood g (fun _ _ e hl ↦ lt_of_le_of_lt e hl) fun j hj ↦ (ih j hj).1
  exact ⟨g,limitGood g (fun _ _ _ _ ↦ trivial) (fun i _ ↦ (h i).1), fun i ↦ (h i).2⟩

end TopologyByExample.Gated.Iteration
