/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalGrid
public import TopologyByExample.Spaces.WeakComb

/-!
# Countable attachments of rational grids

Joining a sequence of grids to a central grid at a single point or along a
convergent sequence gives two meagre examples with different convergence properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Filter TopologicalSpace

namespace TopologyByExample.GridAttachment

local notation "G" => RationalGrid.Space false

/-- The horizontal axis of a rational grid. -/
def axis (t : ℝ) : G := ⟨(t,0),Or.inl (Or.inr ⟨0,Rat.cast_zero⟩)⟩

/-- The origin. -/
def o : G := axis 0

theorem continuous_axis : Continuous axis := by unfold axis; fun_prop

theorem axis_ne {t : ℝ} (h : t ≠ 0) : axis t ≠ o := fun e ↦
  h (congrArg (fun z : G ↦ z.val.1) e)

/-- Attach one grid to the central grid at each prescribed point. -/
inductive Space (m : ℕ → G)
  | spine (x : G)
  | branch (n : ℕ) (t : G) (ht : t ≠ o)

open Space
variable {m : ℕ → G}

/-- The inclusion of an attached grid. -/
def hair (m : ℕ → G) (n : ℕ) (t : G) : Space m := by
  classical
  exact if h : t = o then spine (m n) else branch n t h

@[simp] theorem hair_o (n : ℕ) : hair m n o = spine (m n) := by simp [hair]

theorem hair_ne {n : ℕ} {t : G} (h : t ≠ o) : hair m n t = branch n t h := by simp [hair,h]

/-- The inclusions of the spine and attached grids. -/
def piece (m : ℕ → G) : Option ℕ → G → Space m
  | none => spine
  | some n => hair m n

/-- The quotient map from the disjoint union. -/
def q (m : ℕ → G) (p : Σ _ : Option ℕ, G) := piece m p.1 p.2

instance : TopologicalSpace (Space m) := .coinduced (q m) inferInstance

theorem quotient : IsQuotientMap (q m) := by
  refine ⟨⟨rfl⟩,?_⟩
  intro x
  cases x with
  | spine t => exact ⟨⟨none,t⟩,rfl⟩
  | branch n t h => exact ⟨⟨some n,t⟩,hair_ne h⟩

theorem open_iff {A : Set (Space m)} :
    IsOpen A ↔ ∀ i, IsOpen (piece m i ⁻¹' A) := by
  change IsOpen (q m ⁻¹' A) ↔ _
  rw [isOpen_sigma_iff]
  rfl

theorem closed_iff {A : Set (Space m)} :
    IsClosed A ↔ ∀ i, IsClosed (piece m i ⁻¹' A) := by
  simp only [← isOpen_compl_iff,open_iff,preimage_compl]

theorem continuous_iff {Y : Type*} [TopologicalSpace Y] {f : Space m → Y} :
    Continuous f ↔ Continuous (f ∘ spine) ∧ ∀ n, Continuous (f ∘ hair m n) := by
  rw [quotient.continuous_iff,continuous_sigma_iff]
  exact ⟨fun h ↦ ⟨h none,fun n ↦ h (some n)⟩,fun h i ↦ by
    cases i with
    | none => exact h.1
    | some n => exact h.2 n⟩

theorem continuous_piece (i : Option ℕ) : Continuous (piece m i) :=
  continuous_def.mpr fun _ h ↦ open_iff.mp h i

/-- The retraction onto the spine. -/
def core : Space m → G
  | spine x => x
  | branch n _ _ => m n

@[simp] theorem core_hair (n : ℕ) (t : G) : core (hair m n t) = m n := by
  by_cases h : t = o
  · simp [h,core]
  · rw [hair_ne h]
    rfl

theorem continuous_core : Continuous (core (m := m)) := by
  refine continuous_iff.mpr ⟨continuous_id,fun n ↦ ?_⟩
  simp only [Function.comp_def,core_hair]
  exact continuous_const

/-- The retraction onto one attached grid. -/
def coord (i : ℕ) : Space m → G
  | spine _ => o
  | branch n t _ => if i = n then t else o

@[simp] theorem coord_hair (i n : ℕ) (t : G) :
    coord i (hair m n t) = if i = n then t else o := by
  by_cases h : t = o
  · simp [h,coord]
  · rw [hair_ne h]
    rfl

theorem continuous_coord (i : ℕ) : Continuous (coord (m := m) i) := by
  refine continuous_iff.mpr ⟨continuous_const,fun n ↦ ?_⟩
  by_cases h : i = n
  · simp only [Function.comp_def,coord_hair,h,ite_true]
    exact continuous_id
  · simp only [Function.comp_def,coord_hair,h,ite_false]
    exact continuous_const

theorem embedding_piece (i : Option ℕ) : IsEmbedding (piece m i) := by
  cases i with
  | none =>
    exact IsEmbedding.of_comp (continuous_piece none) continuous_core
      (show IsEmbedding (id : G → G) from IsEmbedding.id)
  | some n =>
    apply IsEmbedding.of_comp (continuous_piece (some n)) (continuous_coord n)
    have e : coord n ∘ piece m (some n) = id := by ext1; simp [piece]
    rw [e]
    exact IsEmbedding.id

theorem pieces : (univ : Set (Space m)) = ⋃ i, range (piece m i) := by
  symm
  apply eq_univ_of_forall
  intro z
  obtain ⟨⟨i,t⟩,rfl⟩ := quotient.surjective z
  exact mem_iUnion.mpr ⟨i,t,rfl⟩

instance : T1Space (Space m) := by
  constructor
  intro z
  apply closed_iff.mpr
  intro i
  exact ((finite_singleton z).preimage (embedding_piece i).injective.injOn).isClosed

instance : Nontrivial (Space m) := (embedding_piece none).injective.nontrivial

instance : SequentialSpace (Space m) := quotient.sequentialSpace
instance : LocallyPathConnectedSpace (Space m) := quotient.locallyPathConnectedSpace

instance : SigmaCompactSpace (Space m) := by
  rw [← isSigmaCompact_univ_iff,pieces]
  exact isSigmaCompact_iUnion _ fun i ↦ isSigmaCompact_range (continuous_piece i)

instance : HereditarilyLindelofSpace (Space m) := by
  apply HereditarilyLindelofSpace.of_forall_isOpen
  intro A _
  have h := (HereditarilyLindelofSpace.isLindelof (q m ⁻¹' A)).image (quotient (m := m)).continuous
  rwa [image_preimage_eq _ quotient.surjective] at h

theorem meagre : IsMeagre (univ : Set (Space m)) := by
  rw [pieces]
  apply isMeagre_iUnion
  intro i
  simpa using (embedding_piece (m := m) i).isInducing.isMeagre_image
    (RationalGrid.meagre false)

private theorem joined_origin (z : Space m) : Joined (spine o) z := by
  have h (x : G) : Joined (spine (m := m) o) (spine x) :=
    (PathPreconnectedSpace.joined o x).map (continuous_piece none)
  cases z with
  | spine t => exact h t
  | branch n t ht =>
    refine (h (m n)).trans ?_
    simpa only [piece,hair_o,hair_ne ht] using
      (PathPreconnectedSpace.joined o t).map (continuous_piece (m := m) (some n))

instance : PathConnectedSpace (Space m) :=
  ⟨inferInstance,fun x y ↦ (joined_origin x).symm.trans (joined_origin y)⟩


instance : CompletelyRegularSpace (Space m) := by
  rw [completelyRegularSpace_iff_isOpen]
  intro z U hU hz
  have hH (n : ℕ) : IsOpen (hair m n ⁻¹' U) := open_iff.mp hU (some n)
  cases z with
  | spine x =>
    obtain ⟨g,hg,hg0,hg1⟩ := CompletelyRegularSpace.completely_regular_isOpen
      x _ (open_iff.mp hU none) hz
    have aux (n : ℕ) : ∃ f : G → unitInterval, Continuous f ∧ f o = g (m n) ∧
        EqOn f 1 (hair m n ⁻¹' U)ᶜ := by
      by_cases h : hair m n o ∈ U
      · obtain ⟨p,hp,hp0,hp1⟩ := CompletelyRegularSpace.completely_regular_isOpen
          o _ (hH n) h
        refine ⟨fun t ↦ max (g (m n)) (p t),continuous_const.max hp,?_,?_⟩
        · change max _ _ = g (m n)
          rw [hp0,max_eq_left (show (0 : unitInterval) ≤ g (m n) from bot_le)]
        · intro t ht
          change max _ _ = (1 : unitInterval)
          rw [show p t = 1 from hp1 ht,max_eq_right (show g (m n) ≤ 1 from le_top)]
      · rw [hair_o] at h
        exact ⟨1,continuous_const,(hg1 h).symm,fun _ _ ↦ rfl⟩
    choose f hf hf0 hf1 using aux
    let F : Space m → unitInterval
      | spine t => g t
      | branch n t _ => f n t
    refine ⟨F,continuous_iff.mpr ⟨hg,fun n ↦ ?_⟩,hg0,?_⟩
    · have e : F ∘ hair m n = f n := by
        ext1 t
        by_cases ht : t = o
        · simp [ht,F,hf0]
        · rw [Function.comp_apply,hair_ne ht]
      rw [e]
      exact hf n
    · intro y hy
      cases y with
      | spine t => exact hg1 hy
      | branch n t ht =>
        exact hf1 n (show hair m n t ∉ U from (hair_ne ht).symm ▸ hy)
  | branch n t ht =>
    have hx : t ∈ (hair m n ⁻¹' U) ∩ ({o}ᶜ : Set G) :=
      ⟨by rwa [mem_preimage,hair_ne ht],ht⟩
    obtain ⟨p,hp,hp0,hp1⟩ := CompletelyRegularSpace.completely_regular_isOpen t _
      ((hH n).inter isOpen_compl_singleton) hx
    refine ⟨p ∘ coord n,hp.comp (continuous_coord n),by simpa [coord] using hp0,?_⟩
    intro y hy
    apply hp1
    rintro ⟨h,k⟩
    cases y with
    | spine => exact k rfl
    | branch i s hs =>
      by_cases hn : n = i
      · subst i
        change hair m n (coord n (branch n s hs)) ∈ U at h
        simp only [coord,ite_true,hair_ne hs] at h
        exact hy h
      · exact k (by simp [coord,hn])

theorem closed_hair (n : ℕ) : IsClosed (range (hair m n)) := by
  have h : range (hair m n) = {x | hair m n (coord n x) = x} := by
    ext x
    constructor
    · rintro ⟨t,rfl⟩
      simp
    · exact fun e ↦ ⟨_,e⟩
  rw [h]
  exact isClosed_eq ((continuous_piece (some n)).comp (continuous_coord n)) continuous_id

instance : HasCountableDispersionSet (Space m) := by
  obtain ⟨D,hD,hd⟩ := HasCountableDispersionSet.exists_set (X := G)
  let C := range (fun n ↦ spine (m := m) (m n)) ∪ ⋃ i, piece m i '' D
  refine ⟨C,(countable_range _).union (countable_iUnion fun _ ↦ hD.image _),?_⟩
  intro A hA hp
  have aux (i : Option ℕ) (h : A ⊆ range (piece m i)) : A.Subsingleton := by
    have he := image_preimage_eq_of_subset h
    have hs := hd (piece m i ⁻¹' A)
      (fun x hx hxd ↦ hA hx (Or.inr (mem_iUnion.mpr ⟨i,mem_image_of_mem _ hxd⟩)))
      ((embedding_piece i).isInducing.isPreconnected_image.mp (he.symm ▸ hp))
    exact he ▸ hs.image _
  by_cases h : A ⊆ range spine
  · exact aux none h
  obtain ⟨z,hz,hne⟩ := not_subset.mp h
  cases z with
  | spine x => exact (hne (mem_range_self x)).elim
  | branch n t ht =>
    let V : Set (Space m) := coord n ⁻¹' {o}ᶜ
    have hsub : V ⊆ range (hair m n) := by
      intro y hy
      cases y with
      | spine => exact (hy rfl).elim
      | branch j s hs =>
        by_cases hj : n = j
        · subst j
          exact ⟨s,hair_ne hs⟩
        · exact (hy (by simp [coord,hj])).elim
    apply aux (some n)
    refine Subset.trans (hp.subset_left_of_subset_union
      (isOpen_compl_singleton.preimage (continuous_coord n)) (closed_hair n).isOpen_compl
      (disjoint_compl_right.mono_left hsub) ?_ ⟨_,hz,?_⟩) hsub
    · intro y hy
      by_cases he : y ∈ range (hair m n)
      · obtain ⟨s,rfl⟩ := he
        have hs : s ≠ o := fun e ↦ hA hy (Or.inl ⟨n,by simp [e]⟩)
        exact Or.inl (by simp [coord_hair,hs])
      · exact Or.inr he
    · simp [coord,ht]


/-- A sequence of distinct points approaching the origin. -/
def marks (n : ℕ) : G := axis (WeakComb.mark n)

theorem marks_ne (n : ℕ) : marks n ≠ o := axis_ne (WeakComb.mark_pos n).ne'

theorem marks_tendsto : Tendsto marks atTop (𝓝 o) :=
  (continuous_axis.tendsto 0).comp (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))

/-- Grids attached at the terms of a convergent sequence. -/
abbrev Comb := Space marks

/-- Grids attached at a single point. -/
abbrev Bouquet := Space (fun _ ↦ o)

private theorem hair_approx (m : ℕ → G) (n : ℕ) :
    Tendsto (fun j ↦ hair m n (marks j)) atTop (𝓝 (spine (m n))) := by
  simpa only [Function.comp_def,piece,hair_o] using
    ((continuous_piece (m := m) (some n)).tendsto o).comp marks_tendsto

theorem comb_not_frechet : ¬ FrechetUrysohnSpace Comb := by
  intro h
  let A : Set Comb := (range spine)ᶜ
  have hm (n : ℕ) : spine (marks n) ∈ closure A := by
    apply isClosed_closure.mem_of_tendsto (hair_approx marks n)
    apply Eventually.of_forall
    intro j
    apply subset_closure
    rintro ⟨x,e⟩
    rw [hair_ne (marks_ne j)] at e
    cases e
  have h0 : spine o ∈ closure A :=
    isClosed_closure.mem_of_tendsto
      (((continuous_piece (m := marks) none).tendsto o).comp marks_tendsto)
      (Eventually.of_forall hm)
  obtain ⟨u,hu,ht⟩ := mem_closure_iff_seq_limit.mp h0
  have hc : IsClosed (range u) := by
    apply closed_iff.mpr
    intro i
    cases i with
    | none =>
      have he : spine ⁻¹' range u = ∅ := eq_empty_of_forall_notMem
        fun x ⟨n,h⟩ ↦ hu n ⟨x,h.symm⟩
      rw [piece,he]
      exact isClosed_empty
    | some n =>
      have hev := ((continuous_core.tendsto _).comp ht).eventually
        (isOpen_compl_singleton.mem_nhds (show core (m := marks) (spine o) ∈ {marks n}ᶜ
          from (marks_ne n).symm))
      obtain ⟨k,hk⟩ := eventually_atTop.1 hev
      have hi : piece marks (some n) ⁻¹' range u ⊆ piece marks (some n) ⁻¹' (u '' Iio k) := by
        rintro t ⟨j,hj⟩
        refine ⟨j,lt_of_not_ge (fun h ↦ hk j h ?_),hj⟩
        simp [hj,piece]
      exact (((finite_Iio k).image _).preimage
        (embedding_piece _).injective.injOn |>.subset hi).isClosed
  obtain ⟨n,hn⟩ := hc.mem_of_tendsto ht (Eventually.of_forall fun _ ↦ mem_range_self _)
  exact hu n ⟨o,hn.symm⟩

theorem bouquet_not_first : ¬ FirstCountableTopology Bouquet := by
  intro h
  let a : Bouquet := spine o
  obtain ⟨B,hB⟩ := (𝓝 a).exists_antitone_basis
  have aux (n : ℕ) : ∃ j, hair (fun _ ↦ o) n (marks j) ∈ B n :=
    ((hair_approx (fun _ ↦ o) n).eventually
      (hB.toHasBasis.eventually_iff.mpr ⟨n,trivial,fun _ h ↦ h⟩)).exists
  choose j hj using aux
  let u := fun n ↦ hair (fun _ ↦ o) n (marks (j n))
  have hc : IsClosed (range u) := by
    apply closed_iff.mpr
    intro i
    cases i with
    | none =>
      have he : spine ⁻¹' range u = ∅ := by
        apply eq_empty_of_forall_notMem
        rintro t ⟨n,e⟩
        simp [u,hair_ne (marks_ne _)] at e
      rw [piece,he]
      exact isClosed_empty
    | some n =>
      have hi : piece (fun _ ↦ o) (some n) ⁻¹' range u ⊆ {marks (j n)} := by
        rintro t ⟨k,hk⟩
        have e := congrArg (coord k) hk
        simp only [piece,u,coord_hair,ite_true] at e
        by_cases hkn : k = n
        · subst k
          simpa using e.symm
        · exact (marks_ne _ (by simpa [hkn] using e)).elim
      exact ((finite_singleton _).subset hi).isClosed
  have ha : a ∉ range u := by
    rintro ⟨n,e⟩
    simp [u,hair_ne (marks_ne _),a] at e
  obtain ⟨n,_,hn⟩ := hB.toHasBasis.mem_iff.mp (hc.isOpen_compl.mem_nhds ha)
  exact hn (hj n) (mem_range_self n)

private theorem piece_ne_o {i j : Option ℕ} {x y : G}
    (h : piece (fun _ ↦ o) i x = piece (fun _ ↦ o) j y) (hx : x ≠ o) :
    i = j ∧ x = y := by
  cases i with
  | none =>
    cases j with
    | none => exact ⟨rfl,spine.inj h⟩
    | some n =>
      have e := congrArg core h
      exact (hx (by simp only [piece,core_hair] at e; exact e)).elim
  | some n =>
    have e := congrArg (coord n) h
    cases j with
    | none => exact (hx (by simp only [piece,coord_hair,ite_true] at e; exact e)).elim
    | some k =>
      by_cases hnk : n = k
      · subst k
        exact ⟨rfl,(embedding_piece (some n)).injective h⟩
      · exact (hx (by simpa [piece,hnk] using e)).elim

private theorem closed_q : IsClosedMap (q (fun _ ↦ o)) := by
  intro A hA
  apply closed_iff.mpr
  intro i
  let B := Sigma.mk i ⁻¹' A
  let C := piece (fun _ ↦ o) i ⁻¹' (q (fun _ ↦ o) '' A)
  have hB : IsClosed B := hA.preimage continuous_sigmaMk
  have hsub : B ⊆ C := fun x hx ↦ ⟨⟨i,x⟩,hx,rfl⟩
  have hcd : C ⊆ B ∪ {o} := by
    rintro x ⟨⟨j,y⟩,hy,h⟩
    by_cases hx : x = o
    · exact Or.inr hx
    · obtain ⟨rfl,rfl⟩ := piece_ne_o (j := j) (y := y) h.symm hx
      exact Or.inl hy
  change IsClosed C
  by_cases ho : o ∈ C
  · rw [hcd.antisymm (union_subset hsub (singleton_subset_iff.mpr ho))]
    exact hB.union isClosed_singleton
  · rw [(show C ⊆ B from fun x hx ↦ (hcd hx).resolve_right
      (fun he ↦ ho (he ▸ hx))).antisymm hsub]
    exact hB

theorem bouquet_frechet : FrechetUrysohnSpace Bouquet := by
  constructor
  intro A
  let p := q (fun _ ↦ o)
  have h : A ⊆ p '' closure (p ⁻¹' A) := by
    intro x hx
    obtain ⟨t,rfl⟩ := quotient.surjective x
    exact ⟨t,subset_closure hx,rfl⟩
  intro x hx
  obtain ⟨t,ht,rfl⟩ := closure_minimal h (closed_q _ isClosed_closure) hx
  obtain ⟨u,hu,ht⟩ := mem_closure_iff_seq_limit.mp ht
  exact ⟨p ∘ u,hu,(quotient.continuous.tendsto t).comp ht⟩

end TopologyByExample.GridAttachment
