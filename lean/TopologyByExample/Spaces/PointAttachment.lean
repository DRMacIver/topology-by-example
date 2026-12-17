/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Connectedness
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Attaching countably many pointed spaces

Joining copies of a space at a single point of a central copy or along a
convergent sequence gives examples with different convergence properties.
The projections onto individual copies jointly separate points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Filter TopologicalSpace

namespace TopologyByExample.PointAttachment

/-- A pointed space with a sequence converging to the distinguished point. -/
structure Seed where
  /-- The underlying space. -/
  carrier : Type
  [top : TopologicalSpace carrier]
  [sec : SecondCountableTopology carrier]
  [t1 : T1Space carrier]
  [reg : CompletelyRegularSpace carrier]
  [conn : PreconnectedSpace carrier]
  [loc : LocallyConnectedSpace carrier]
  [sigma : SigmaCompactSpace carrier]
  [nt : Nontrivial carrier]
  [disp : HasCountableDispersionSet carrier]
  /-- The common point for a bouquet. -/
  origin : carrier
  /-- The attachment points for a comb. -/
  seq : ℕ → carrier
  /-- None of them is the limit. -/
  ne : ∀ n, seq n ≠ origin
  /-- The attachment points converge to the distinguished point. -/
  lim : Tendsto seq atTop (𝓝 origin)

attribute [instance] Seed.top Seed.sec Seed.t1 Seed.reg Seed.conn Seed.loc Seed.sigma Seed.nt
  Seed.disp

variable {seed : Seed}

/-- Attach one copy to the spine at each prescribed point. -/
inductive Space (m : ℕ → seed.carrier)
  | spine (x : seed.carrier)
  | branch (n : ℕ) (t : seed.carrier) (ht : t ≠ seed.origin)

open Space
variable {m : ℕ → seed.carrier}

/-- The inclusion of an attached copy. -/
def hair (m : ℕ → seed.carrier) (n : ℕ) (t : seed.carrier) : Space m := by
  classical
  exact if h : t = seed.origin then spine (m n) else branch n t h

@[simp] theorem hair_o (n : ℕ) : hair m n seed.origin = spine (m n) := by simp [hair]

theorem hair_ne {n : ℕ} {t : seed.carrier} (h : t ≠ seed.origin) :
    hair m n t = branch n t h := by simp [hair,h]

/-- The inclusions of the spine and attached copies. -/
def piece (m : ℕ → seed.carrier) : Option ℕ → seed.carrier → Space m
  | none => spine
  | some n => hair m n

/-- The quotient map from the disjoint union. -/
def q (m : ℕ → seed.carrier) (p : Σ _ : Option ℕ, seed.carrier) := piece m p.1 p.2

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
def core : Space m → seed.carrier
  | spine x => x
  | branch n _ _ => m n

@[simp] theorem core_hair (n : ℕ) (t : seed.carrier) : core (hair m n t) = m n := by
  by_cases h : t = seed.origin
  · simp [h,core]
  · rw [hair_ne h]
    rfl

theorem continuous_core : Continuous (core (m := m)) := by
  refine continuous_iff.mpr ⟨continuous_id,fun n ↦ ?_⟩
  simp only [Function.comp_def,core_hair]
  exact continuous_const

/-- The retraction onto one attached copy. -/
def coord (i : ℕ) : Space m → seed.carrier
  | spine _ => seed.origin
  | branch n t _ => if i = n then t else seed.origin

@[simp] theorem coord_hair (i n : ℕ) (t : seed.carrier) :
    coord i (hair m n t) = if i = n then t else seed.origin := by
  by_cases h : t = seed.origin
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
      (show IsEmbedding (id : seed.carrier → seed.carrier) from IsEmbedding.id)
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
instance : PreconnectedSpace (Space m) := by
  constructor
  apply isPreconnected_of_forall (spine seed.origin)
  have hs : IsPreconnected (range (spine (m := m))) :=
    isPreconnected_range (continuous_piece none)
  rintro (t | ⟨n,t,ht⟩) _
  · exact ⟨_, subset_univ _, mem_range_self _, mem_range_self _, hs⟩
  · have hh : IsPreconnected (range (hair m n)) := isPreconnected_range (continuous_piece (some n))
    exact ⟨range spine ∪ range (hair m n), subset_univ _,
      Or.inl (mem_range_self _), Or.inr ⟨t, hair_ne ht⟩,
      hs.union' ⟨_, mem_range_self _, seed.origin, hair_o n⟩ hh⟩

instance : LocallyConnectedSpace (Space m) := by
  have : LocallyConnectedSpace (Σ _ : Option ℕ, seed.carrier) := by
    apply locallyConnectedSpace_iff_connected_subsets.mpr
    rintro ⟨i,t⟩ W hW
    obtain ⟨U,hU,hp,k⟩ := locallyConnectedSpace_iff_connected_subsets.mp
      (inferInstance : LocallyConnectedSpace seed.carrier) t _
        ((continuous_sigmaMk (i := i)).continuousAt.preimage_mem_nhds hW)
    exact ⟨_, isOpenMap_sigmaMk.image_mem_nhds hU,
      hp.image _ continuous_sigmaMk.continuousOn, image_subset_iff.mpr k⟩
  exact (quotient (m := m)).isCoinducing.locallyConnectedSpace

instance [h : TotallyPathDisconnectedSpace seed.carrier] :
    TotallyPathDisconnectedSpace (Space m) := by
  constructor
  intro x y p
  have hc := h.eq_of_joined _ _ (p.map continuous_core)
  have hi (n : ℕ) := h.eq_of_joined _ _ (p.map (continuous_coord n))
  cases x with
  | spine t =>
    cases y with
    | spine s => exact congrArg spine hc
    | branch j s hs => exact (hs (by simpa [coord] using (hi j).symm)).elim
  | branch i t ht =>
    cases y with
    | spine s => exact (ht (by simpa [coord] using hi i)).elim
    | branch j s hs =>
      by_cases hij : i = j
      · subst j
        have e : t = s := by simpa [coord] using hi i
        subst t
        rfl
      · exact (ht (by simpa [coord,hij] using hi i)).elim

instance [LocallyPathConnectedSpace seed.carrier] : LocallyPathConnectedSpace (Space m) :=
  quotient.locallyPathConnectedSpace

instance : SigmaCompactSpace (Space m) := by
  rw [← isSigmaCompact_univ_iff,pieces]
  exact isSigmaCompact_iUnion _ fun i ↦ isSigmaCompact_range (continuous_piece i)

instance : HereditarilyLindelofSpace (Space m) := by
  apply HereditarilyLindelofSpace.of_forall_isOpen
  intro A _
  have h := (HereditarilyLindelofSpace.isLindelof (q m ⁻¹' A)).image (quotient (m := m)).continuous
  rwa [image_preimage_eq _ quotient.surjective] at h

theorem meagre (h : IsMeagre (univ : Set seed.carrier)) : IsMeagre (univ : Set (Space m)) := by
  rw [pieces]
  apply isMeagre_iUnion
  intro i
  simpa using (embedding_piece (m := m) i).isInducing.isMeagre_image
    h

private theorem joined_origin [PathPreconnectedSpace seed.carrier] (z : Space m) :
    Joined (spine seed.origin) z := by
  have h (x : seed.carrier) : Joined (spine (m := m) seed.origin) (spine x) :=
    (PathPreconnectedSpace.joined seed.origin x).map (continuous_piece none)
  cases z with
  | spine t => exact h t
  | branch n t ht =>
    refine (h (m n)).trans ?_
    simpa only [piece,hair_o,hair_ne ht] using
      (PathPreconnectedSpace.joined seed.origin t).map (continuous_piece (m := m) (some n))

instance [PathPreconnectedSpace seed.carrier] : PathConnectedSpace (Space m) :=
  ⟨inferInstance,fun x y ↦ (joined_origin x).symm.trans (joined_origin y)⟩


instance : CompletelyRegularSpace (Space m) := by
  rw [completelyRegularSpace_iff_isOpen]
  intro z U hU hz
  have hH (n : ℕ) : IsOpen (hair m n ⁻¹' U) := open_iff.mp hU (some n)
  cases z with
  | spine x =>
    obtain ⟨g,hg,hg0,hg1⟩ := CompletelyRegularSpace.completely_regular_isOpen
      x _ (open_iff.mp hU none) hz
    have aux (n : ℕ) : ∃ f : seed.carrier → unitInterval, Continuous f ∧ f seed.origin = g (m n) ∧
        EqOn f 1 (hair m n ⁻¹' U)ᶜ := by
      by_cases h : hair m n seed.origin ∈ U
      · obtain ⟨p,hp,hp0,hp1⟩ := CompletelyRegularSpace.completely_regular_isOpen
          seed.origin _ (hH n) h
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
        by_cases ht : t = seed.origin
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
    have hx : t ∈ (hair m n ⁻¹' U) ∩ ({seed.origin}ᶜ : Set seed.carrier) :=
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
  obtain ⟨D,hD,hd⟩ := HasCountableDispersionSet.exists_set (X := seed.carrier)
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
    let V : Set (Space m) := coord n ⁻¹' {seed.origin}ᶜ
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
        have hs : s ≠ seed.origin := fun e ↦ hA hy (Or.inl ⟨n,by simp [e]⟩)
        exact Or.inl (by simp [coord_hair,hs])
      · exact Or.inr he
    · simp [coord,ht]


/-- Copies attached along a convergent sequence. -/
abbrev Comb (s : Seed) := Space s.seq

/-- Copies attached at a single point. -/
abbrev Bouquet (s : Seed) := Space (fun _ ↦ s.origin)

private theorem hair_approx (m : ℕ → seed.carrier) (n : ℕ) :
    Tendsto (fun j ↦ hair m n (seed.seq j)) atTop (𝓝 (spine (m n))) := by
  simpa only [Function.comp_def,piece,hair_o] using
    ((continuous_piece (m := m) (some n)).tendsto seed.origin).comp seed.lim

theorem comb_not_frechet : ¬ FrechetUrysohnSpace (Comb seed) := by
  intro h
  let A : Set (Comb seed) := (range spine)ᶜ
  have hm (n : ℕ) : spine (seed.seq n) ∈ closure A := by
    apply isClosed_closure.mem_of_tendsto (hair_approx seed.seq n)
    apply Eventually.of_forall
    intro j
    apply subset_closure
    rintro ⟨x,e⟩
    rw [hair_ne (seed.ne j)] at e
    cases e
  have h0 : spine seed.origin ∈ closure A :=
    isClosed_closure.mem_of_tendsto
      (((continuous_piece (m := seed.seq) none).tendsto seed.origin).comp seed.lim)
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
        (isOpen_compl_singleton.mem_nhds (show
          core (m := seed.seq) (spine seed.origin) ∈ {seed.seq n}ᶜ
          from (seed.ne n).symm))
      obtain ⟨k,hk⟩ := eventually_atTop.1 hev
      have hi : piece seed.seq (some n) ⁻¹' range u ⊆ piece seed.seq (some n) ⁻¹' (u '' Iio k) := by
        rintro t ⟨j,hj⟩
        refine ⟨j,lt_of_not_ge (fun h ↦ hk j h ?_),hj⟩
        simp [hj,piece]
      exact (((finite_Iio k).image _).preimage
        (embedding_piece _).injective.injOn |>.subset hi).isClosed
  obtain ⟨n,hn⟩ := hc.mem_of_tendsto ht (Eventually.of_forall fun _ ↦ mem_range_self _)
  exact hu n ⟨seed.origin,hn.symm⟩

theorem bouquet_not_first : ¬ FirstCountableTopology (Bouquet seed) := by
  intro h
  let a : Bouquet seed := spine seed.origin
  obtain ⟨B,hB⟩ := (𝓝 a).exists_antitone_basis
  have aux (n : ℕ) : ∃ j, hair (fun _ ↦ seed.origin) n (seed.seq j) ∈ B n :=
    ((hair_approx (fun _ ↦ seed.origin) n).eventually
      (hB.toHasBasis.eventually_iff.mpr ⟨n,trivial,fun _ h ↦ h⟩)).exists
  choose j hj using aux
  let u := fun n ↦ hair (fun _ ↦ seed.origin) n (seed.seq (j n))
  have hc : IsClosed (range u) := by
    apply closed_iff.mpr
    intro i
    cases i with
    | none =>
      have he : spine ⁻¹' range u = ∅ := by
        apply eq_empty_of_forall_notMem
        rintro t ⟨n,e⟩
        simp [u,hair_ne (seed.ne _)] at e
      rw [piece,he]
      exact isClosed_empty
    | some n =>
      have hi : piece (fun _ ↦ seed.origin) (some n) ⁻¹' range u ⊆ {seed.seq (j n)} := by
        rintro t ⟨k,hk⟩
        have e := congrArg (coord k) hk
        simp only [piece,u,coord_hair,ite_true] at e
        by_cases hkn : k = n
        · subst k
          simpa using e.symm
        · exact (seed.ne _ (by simpa [hkn] using e)).elim
      exact ((finite_singleton _).subset hi).isClosed
  have ha : a ∉ range u := by
    rintro ⟨n,e⟩
    simp [u,hair_ne (seed.ne _),a] at e
  obtain ⟨n,_,hn⟩ := hB.toHasBasis.mem_iff.mp (hc.isOpen_compl.mem_nhds ha)
  exact hn (hj n) (mem_range_self n)

private theorem piece_ne_o {i j : Option ℕ} {x y : seed.carrier}
    (h : piece (fun _ ↦ seed.origin) i x = piece (fun _ ↦ seed.origin) j y) (hx : x ≠ seed.origin) :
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

private theorem closed_q : IsClosedMap (q (fun _ ↦ seed.origin)) := by
  intro A hA
  apply closed_iff.mpr
  intro i
  let B := Sigma.mk i ⁻¹' A
  let C := piece (fun _ ↦ seed.origin) i ⁻¹' (q (fun _ ↦ seed.origin) '' A)
  have hB : IsClosed B := hA.preimage continuous_sigmaMk
  have hsub : B ⊆ C := fun x hx ↦ ⟨⟨i,x⟩,hx,rfl⟩
  have hcd : C ⊆ B ∪ {seed.origin} := by
    rintro x ⟨⟨j,y⟩,hy,h⟩
    by_cases hx : x = seed.origin
    · exact Or.inr hx
    · obtain ⟨rfl,rfl⟩ := piece_ne_o (j := j) (y := y) h.symm hx
      exact Or.inl hy
  change IsClosed C
  by_cases ho : seed.origin ∈ C
  · rw [hcd.antisymm (union_subset hsub (singleton_subset_iff.mpr ho))]
    exact hB.union isClosed_singleton
  · rw [(show C ⊆ B from fun x hx ↦ (hcd hx).resolve_right
      (fun he ↦ ho (he ▸ hx))).antisymm hsub]
    exact hB

theorem bouquet_frechet : FrechetUrysohnSpace (Bouquet seed) := by
  constructor
  intro A
  let p := q (fun _ ↦ seed.origin)
  have h : A ⊆ p '' closure (p ⁻¹' A) := by
    intro x hx
    obtain ⟨t,rfl⟩ := quotient.surjective x
    exact ⟨t,subset_closure hx,rfl⟩
  intro x hx
  obtain ⟨t,ht,rfl⟩ := closure_minimal h (closed_q _ isClosed_closure) hx
  obtain ⟨u,hu,ht⟩ := mem_closure_iff_seq_limit.mp ht
  exact ⟨p ∘ u,hu,(quotient.continuous.tendsto t).comp ht⟩

end TopologyByExample.PointAttachment
