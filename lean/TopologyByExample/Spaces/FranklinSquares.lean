/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch9LuzinCompactS
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.ContinuumFan
public import TopologyByExample.Spaces.LabelledOmegaOne
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.OmegaAxes
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Spaces.SparseTwin045
public import TopologyByExample.Theorems.SequentialProduct
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.FactorTransfers

/-!
# Lexicographic squares over Franklin's compactum

A point of Franklin's compactum supplies a set of active coordinates.
A second parameter singles out at most one of them to vary separately.
This gives a compact sequential union of squares with no nonconstant paths.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.FranklinCompact

namespace TopologyByExample.FranklinSquares

/-- The coordinate continuum. -/
abbrev H := LexicographicHilbertCube

/-- Coordinates indexed by the natural numbers and the almost disjoint family. -/
abbrev J := ℕ ⊕ ↥madFamily

/-- Active supports in Franklin's compactum. -/
def support : J → Set Space
  | .inl n => OnePoint.some '' {Psi.nat n}
  | .inr A => OnePoint.some '' nhdSet A ∅

theorem clopen_support (i : J) : IsClopen (support i) := by
  have h (S : Set Psi) (ho : IsOpen S) (hc : IsCompact S) :
      IsClopen (OnePoint.some '' S) :=
    ⟨(hc.image OnePoint.isOpenEmbedding_coe.continuous).isClosed,
      OnePoint.isOpenEmbedding_coe.isOpenMap _ ho⟩
  cases i with
  | inl n => exact h _ (isOpen_singleton_nat n) isCompact_singleton
  | inr A => exact h _ (isOpen_nhdSet A finite_empty) (isCompact_nhdSet A ∅)

@[simp] theorem inf_mem (i : J) : OnePoint.infty ∉ support i := by
  cases i <;> exact fun ⟨y, _, e⟩ ↦ OnePoint.coe_ne_infty y e

/-- The marker can select a member of the family or leave every value unchanged. -/
def markers : Set Space := {x | ∀ n, x ∉ support (.inl n)}

theorem closed_markers : IsClosed markers := by
  unfold markers
  simp only [ofPred_forall]
  exact isClosed_iInter fun n ↦ (clopen_support (.inl n)).isOpen.isClosed_compl

instance : CompactSpace markers := isCompact_iff_compactSpace.mp closed_markers.isCompact

instance : SequentialSpace markers := by
  have := FranklinCompact.sequentialSpace
  exact PointExtension.sequential_closed closed_markers.isClosedEmbedding_subtypeVal

/-- A specified exceptional coordinate. -/
def pin (A : ↥madFamily) : markers :=
  ⟨OnePoint.some (.mad A), fun n ↦ by simp [support]⟩

/-- No exceptional coordinate. -/
def clear : markers := ⟨OnePoint.infty, fun _ ↦ inf_mem _⟩

theorem casesF (x : Space) : x = OnePoint.infty ∨
    (∃ n, x = OnePoint.some (.nat n)) ∨ (∃ A, x = OnePoint.some (.mad A)) := by
  induction x using OnePoint.rec with
  | infty => exact Or.inl rfl
  | coe u => cases u <;> simp

theorem casesM (m : markers) : m = clear ∨ ∃ A, m = pin A := by
  rcases casesF m.val with e | ⟨n, e⟩ | ⟨A, e⟩
  · exact Or.inl (Subtype.ext e)
  · exact (m.property n (by rw [e]; exact ⟨_, rfl, rfl⟩)).elim
  exact Or.inr ⟨A, Subtype.ext e⟩

@[simp] theorem pin_mem (A B : ↥madFamily) :
    (pin A).val ∈ support (.inr B) ↔ A = B := by
  simp [pin, support, OnePoint.coe_injective.mem_set_image, nhdSet, eq_comm]

theorem open_pin (A : ↥madFamily) : IsOpen ({pin A} : Set markers) := by
  have h : (Subtype.val : markers → Space) ⁻¹' support (.inr A) = {pin A} := by
    ext m
    rcases casesM m with rfl | ⟨B, rfl⟩
    · simp [clear, pin, Subtype.ext_iff]
    simp [pin, support, OnePoint.coe_injective.mem_set_image, nhdSet, eq_comm, Subtype.ext_iff]
  rw [← h]
  exact (clopen_support _).isOpen.preimage continuous_subtypeVal

/-- Sheet, exceptional coordinate, and the two values. -/
abbrev Param := Space × markers × H × H

open Classical in
/-- The active coordinates share a value, with at most one exception. -/
def page (x : Space) (m : markers) (t b : H) (i : J) : H :=
  if x ∈ support i then if m.val ∈ support i then b else t else ⊥

/-- Evaluation of the parameters. -/
def eval (q : Param) : J → H := page q.1 q.2.1 q.2.2.1 q.2.2.2

theorem cont : Continuous eval := by
  classical
  apply continuous_pi
  intro i
  unfold eval page
  refine Continuous.if ?_ (Continuous.if ?_ (by fun_prop) (by fun_prop)) continuous_const
  · intro x hx
    exact (((clopen_support i).preimage (continuous_fst (Y := ↥markers × H × H))).frontier_eq
      ▸ hx : x ∈ (∅ : Set Param)).elim
  · intro x hx
    have he : IsClopen {q : Param | q.2.1.val ∈ support i} :=
      (clopen_support i).preimage (continuous_subtypeVal.comp
        (continuous_fst.comp continuous_snd))
    rw [he.frontier_eq] at hx
    exact hx.elim
/-- All squares, with their subspace topology. -/
def K := range eval

/-- The quotient onto the union of squares. -/
abbrev π : Param → ↥K := Set.rangeFactorization eval

theorem contπ : Continuous π := cont.subtype_mk _

instance : CompactSpace K := isCompact_iff_compactSpace.mp (isCompact_range cont)

theorem quot : IsQuotientMap π :=
  contπ.isClosedMap.isQuotientMap contπ rangeFactorization_surjective

instance : SequentialSpace K := by
  have := FranklinCompact.sequentialSpace
  have : SequentialSpace (H × H) := inferInstance
  have : SequentialSpace (↥markers × H × H) := sequential_prod_locallyCompact_left
  have : SequentialSpace Param := sequential_prod_locallyCompact_left
  exact quot.sequentialSpace

instance : TotallyPathDisconnectedSpace K := by
  constructor
  intro x y h
  apply Subtype.ext
  funext i
  exact TotallyPathDisconnectedSpace.eq_of_joined _ _
    (h.map ((continuous_apply i).comp continuous_subtypeVal))


/-- The vertices with all active entries maximal recover the compactum. -/
def vertex (x : Space) : ↥K := π (x, clear, ⊤, ⊤)

private theorem inj : Function.Injective vertex := by
  have test (x : Space) (i : J) : (vertex x).val i = ⊤ ↔ x ∈ support i := by
    change page _ _ _ _ _ = _ ↔ _
    simp [page, bot_ne_top]
  intro x y h
  have e (i : J) : x ∈ support i ↔ y ∈ support i := by rw [← test, ← test, h]
  rcases casesF x with rfl | ⟨n,rfl⟩ | ⟨A,rfl⟩ <;>
    rcases casesF y with rfl | ⟨m,rfl⟩ | ⟨B,rfl⟩
  · rfl
  · simpa [support] using e (.inl m)
  · simpa [support, OnePoint.coe_injective.mem_set_image, nhdSet] using e (.inr B)
  · simpa [support] using e (.inl n)
  · simpa [support, eq_comm] using e (.inl n)
  · simpa [support] using e (.inl n)
  · simpa [support, OnePoint.coe_injective.mem_set_image, nhdSet] using e (.inr A)
  · simpa [support] using e (.inl m)
  · simpa [support, OnePoint.coe_injective.mem_set_image, nhdSet, eq_comm] using e (.inr A)

private theorem emb : IsClosedEmbedding vertex :=
  (contπ.comp (show Continuous (fun x : Space ↦ (x, clear, (⊤ : H), (⊤ : H))) by
    fun_prop)).isClosedEmbedding inj

instance : Nontrivial ↥K := by
  have := FranklinCompact.nontrivial
  exact inj.nontrivial

/-- The vertices witness failure of the Fréchet–Urysohn property. -/
theorem notFU : ¬FrechetUrysohnSpace ↥K :=
  fun _ ↦ not_frechetUrysohnSpace emb.isInducing.frechetUrysohnSpace

/-- The vertices witness failure of complete normality. -/
theorem notCN : ¬CompletelyNormalSpace ↥K :=
  fun _ ↦ not_completelyNormalSpace emb.isInducing.completelyNormalSpace

open Cardinal hiding univ

/-- A bound by the cardinality of the parameter space. -/
theorem card : #K ≤ 𝔠 := by
  have hm : #markers ≤ 𝔠 := (mk_le_of_injective (Subtype.val_injective (p := (· ∈ markers)))).trans
    cardinalityAtMostContinuum
  have prod {A B : Type} (a : #A ≤ 𝔠) (b : #B ≤ 𝔠) : #(A × B) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' a b).trans_eq continuum_mul_self
  have h : #H = 𝔠 := LexicographicHilbertCube.cardinality_continuum
  exact (mk_le_of_surjective quot.surjective).trans
    (prod cardinalityAtMostContinuum (prod hm (prod h.le h.le)))

/-- Each possible exceptional coordinate has an open set detecting its use. -/
theorem not_ccc :
    ¬∀ S : Set (Set ↥K), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  classical
  intro hccc
  choose n hn using fun A : ↥madFamily ↦
    (isMaximalAlmostDisjoint_madFamily.infinite_members A.val A.property).nonempty
  let U (A : ↥madFamily) :=
    {x : ↥K | ⊥ < x.val (.inl (n A)) ∧ x.val (.inl (n A)) < x.val (.inr A)}
  have hc (i : J) : Continuous (fun x : ↥K ↦ x.val i) :=
    (continuous_apply (A := fun _ : J ↦ H) i).comp continuous_subtypeVal
  have ho (A : ↥madFamily) : IsOpen (U A) :=
    (isOpen_lt (continuous_const (y := (⊥ : H))) (hc (.inl (n A)))).inter
      (isOpen_lt (hc (.inl (n A))) (hc (.inr A)))
  have hne (A : ↥madFamily) : (U A).Nonempty := by
    obtain ⟨t, ht, hu⟩ := exists_between (bot_lt_top : (⊥ : H) < ⊤)
    refine ⟨π (OnePoint.some (.nat (n A)), pin A, t, ⊤), ?_⟩
    change ⊥ < page _ _ _ _ _ ∧ page _ _ _ _ _ < page _ _ _ _ _
    simp [page, pin, support, OnePoint.coe_injective.mem_set_image, nhdSet, hn A, ht, hu]
  have unique (q : Param) {A : ↥madFamily} (ha : π q ∈ U A) : q.2.1.val ∈ support (.inr A) := by
    by_contra e
    obtain ⟨hp, hh⟩ := ha
    change ⊥ < page _ _ _ _ _ at hp
    change page _ _ _ _ _ < page _ _ _ _ _ at hh
    have hx : q.1 ∈ support (.inl (n A)) := by
      by_contra he
      simp [page, he] at hp
    simp only [page, ite_eq_left hx, ite_eq_right (q.2.1.property (n A)), ite_eq_right e] at hh
    split at hh <;> simp at hh
  have eq {x : ↥K} {A B : ↥madFamily} (ha : x ∈ U A) (hb : x ∈ U B) : A = B := by
    obtain ⟨q, rfl⟩ := quot.surjective x
    have ha' := unique q ha
    have hb' := unique q hb
    rcases casesM q.2.1 with e | ⟨C, e⟩
    · rw [e] at ha'
      exact (inf_mem _ ha').elim
    rw [e, pin_mem] at ha' hb'
    exact ha'.symm.trans hb'
  have hc : (range U).Countable := by
    apply hccc
    · rintro _ ⟨A, rfl⟩
      exact ⟨ho A, hne A⟩
    · rintro _ ⟨A, rfl⟩ _ ⟨B, rfl⟩ h
      exact disjoint_left.mpr fun _ ha hb ↦ h (congrArg U (eq ha hb))
  have hi : Function.Injective U := by
    intro A B h
    obtain ⟨x, hx⟩ := hne A
    exact eq hx (h ▸ hx)
  have hh := hc.preimage_of_injOn hi.injOn
  rw [preimage_range] at hh
  have hl := mk_le_aleph0_iff.mpr (countable_univ_iff.mp hh)
  rw [mk_madFamily] at hl
  exact aleph0_lt_continuum.not_ge hl


open Filter

/-- Every square contains the point with all entries minimal. -/
theorem base (x : Space) (m : markers) :
    π (x,m,⊥,⊥) = π (OnePoint.infty,clear,⊥,⊥) := by
  apply Subtype.ext
  funext i
  change page _ _ _ _ _ = page _ _ _ _ _
  simp [page]

instance : PreconnectedSpace ↥K := by
  let z := π (OnePoint.infty,clear,⊥,⊥)
  suffices connectedComponent z = univ by
    exact preconnectedSpace_iff_univ.mpr (this ▸ isPreconnected_connectedComponent)
  apply eq_univ_of_forall
  intro y
  obtain ⟨⟨x,m,t,b⟩, rfl⟩ := quot.surjective y
  have hc : Continuous (fun p : H × H ↦ π (x,m,p)) := contπ.comp (by fun_prop)
  exact (isPreconnected_range hc).subset_connectedComponent
    ⟨(⊥,⊥), base x m⟩ (mem_range_self (t,b))

section
variable {U : Set ↥K} {p : ↥K}

/-- Local connectedness in a parameter gives nearby values in the same component. -/
private theorem near {T : Type} [TopologicalSpace T] [LocallyConnectedSpace T]
    (hu : IsOpen U) {g : T → ↥K} (hg : Continuous g) {t : T}
    (h : g t ∈ connectedComponentIn U p) :
    ∀ᶠ s in 𝓝 t, g s ∈ connectedComponentIn U p := by
  have ht : t ∈ g ⁻¹' U := connectedComponentIn_subset U p (a := g t) h
  filter_upwards [connectedComponentIn_mem_nhds ((hu.preimage hg).mem_nhds ht)] with s hs
  rw [connectedComponentIn_eq h]
  exact (isPreconnected_connectedComponentIn.image _ hg.continuousOn).subset_connectedComponentIn
    (mem_image_of_mem _ (mem_connectedComponentIn ht))
    (image_subset_iff.mpr (connectedComponentIn_subset _ _)) (mem_image_of_mem _ hs)

/-- A whole parameter fibre stays in the component if it stays in the open set
and one of its values is already in that component. -/
private theorem tube {T : Type} [TopologicalSpace T] [CompactSpace T] [PreconnectedSpace T]
    (hu : IsOpen U) {g : Param × T → ↥K} (hg : Continuous g) {q : Param}
    (h : ∀ s, g (q, s) ∈ connectedComponentIn U p)
    (h' : ∀ᶠ z in 𝓝 q, ∃ s, g (z, s) ∈ connectedComponentIn U p) :
    ∀ᶠ z in 𝓝 q, ∀ s, g (z,s) ∈ connectedComponentIn U p := by
  obtain ⟨a,b,ha,_,hqa,hb,hs⟩ := generalized_tube_lemma (isCompact_singleton (x := q))
    (isCompact_univ (X := T)) (hu.preimage hg) (by
      rintro ⟨x,t⟩ ⟨hx,_⟩
      obtain rfl := mem_singleton_iff.mp hx
      exact connectedComponentIn_subset U p (a := g (x,t)) (h t))
  filter_upwards [ha.mem_nhds (hqa (mem_singleton q)), h'] with z hz hz' s
  obtain ⟨t, ht⟩ := hz'
  rw [connectedComponentIn_eq ht]
  have hg' : Continuous (fun r : T ↦ g (z,r)) := hg.comp (continuous_const.prodMk continuous_id)
  exact (isPreconnected_range hg').subset_connectedComponentIn (mem_range_self t)
      (range_subset_iff.mpr fun r ↦ hs (show (z,r) ∈ a ×ˢ b from ⟨hz, hb trivial⟩))
      (mem_range_self s)

private theorem same (x : Space) (m m' : markers) (t : H) :
    π (x,m,t,t) = π (x,m',t,t) := by
  apply Subtype.ext
  funext i
  change page _ _ _ _ _ = page _ _ _ _ _
  simp [page]

private theorem axis (A : ↥madFamily) (x : Space) (hx : x ∈ support (.inr A))
    (t b : H) : π (x,pin A,⊥,b) = π ((pin A).val,pin A,t,b) := by
  apply Subtype.ext
  funext i
  change page _ _ _ _ _ = page _ _ _ _ _
  by_cases hi : (pin A).val ∈ support i
  · have hxi : x ∈ support i := by
      rcases i with n | B
      · exact ((pin A).property n hi).elim
      obtain rfl := (pin_mem _ _).mp hi
      exact hx
    simp [page, hi, hxi]
  simp [page, hi]

private theorem pinned (hu : IsOpen U) (A : ↥madFamily) (t b : H)
    (h : π ((pin A).val, pin A, t, b) ∈ connectedComponentIn U p) :
    ∀ᶠ z in 𝓝 (((pin A).val,pin A,t,b) : Param), π z ∈ connectedComponentIn U p := by
  let q : Param := ((pin A).val,pin A,t,b)
  let g (w : Param × H) := π (w.1.1,pin A,w.2,w.1.2.2.2)
  have hg : Continuous g := contπ.comp (by fun_prop)
  have hm := (pin_mem A A).mpr rfl
  have ht : ∀ s, g (q,s) ∈ connectedComponentIn U p := by
    intro s
    change π ((pin A).val,pin A,s,b) ∈ _
    rwa [← axis A _ hm s b, axis A _ hm t b]
  have hh : ∀ᶠ z in 𝓝 q, ∃ s, g (z,s) ∈ connectedComponentIn U p := by
    have hc : Continuous (fun r : H ↦ π ((pin A).val,pin A,t,r)) := contπ.comp (by fun_prop)
    have hz : Continuous (fun z : Param ↦ z.2.2.2) := by fun_prop
    filter_upwards [(hz.tendsto q).eventually (near hu hc h),
      (continuous_fst.tendsto q).eventually
        (eventually_mem_set.mpr ((clopen_support _).isOpen.mem_nhds hm))] with z hz' hx
    refine ⟨⊥, ?_⟩
    change π (z.1,pin A,⊥,z.2.2.2) ∈ _
    rwa [axis A _ hx t _]
  have hc : Continuous (fun z : Param ↦ z.2.1) := by fun_prop
  filter_upwards [tube hu hg ht hh, (hc.tendsto q).eventually
    (eventually_mem_set.mpr ((open_pin A).mem_nhds (mem_singleton _)))] with z hz hm'
  obtain ⟨x,m,r,s⟩ := z
  change m = pin A at hm'
  subst m
  exact hz r

private theorem reset (hu : IsOpen U) {q : Param}
    (h : ∀ b, π (q.1, q.2.1, q.2.2.1, b) ∈ connectedComponentIn U p)
    (h' : ∀ᶠ z in 𝓝 q, π (z.1, z.2.1, z.2.2.1, z.2.2.1) ∈ connectedComponentIn U p) :
    ∀ᶠ z in 𝓝 q, π z ∈ connectedComponentIn U p := by
  let g (w : Param × H) := π (w.1.1,w.1.2.1,w.1.2.2.1,w.2)
  have hg : Continuous g := contπ.comp (by fun_prop)
  filter_upwards [tube hu hg (q := q) h (h'.mono fun z hz ↦ ⟨z.2.2.1,hz⟩)] with z hz
  exact hz z.2.2.2

end

private theorem inactive {x : Space} {m : markers}
    (hn : ∀ i, x ∈ support i → m.val ∉ support i) (t b b' : H) :
    π (x,m,t,b) = π (x,m,t,b') := by
  apply Subtype.ext
  funext i
  change page _ _ _ _ _ = page _ _ _ _ _
  by_cases h : x ∈ support i
  · simp [page,h,hn i h]
  simp [page,h]

instance : LocallyConnectedSpace ↥K := by
  refine locallyConnectedSpace_iff_connectedComponentIn_open.mpr fun U hu p _ ↦
    quot.isOpen_preimage.mp (isOpen_iff_mem_nhds.mpr ?_)
  rintro ⟨x,m,t,b⟩ h
  change π (x,m,t,b) ∈ connectedComponentIn U p at h
  change ∀ᶠ z in 𝓝 ((x,m,t,b) : Param), π z ∈ connectedComponentIn U p
  rcases casesF x with rfl | ⟨n, rfl⟩ | ⟨A, rfl⟩
  · let g (w : Param × (H × H)) := π (w.1.1,w.1.2.1,w.2)
    let q : Param := (OnePoint.infty,m,t,b)
    have hg : Continuous g := contπ.comp (by fun_prop)
    have e (y : H × H) : g (q,y) = π (OnePoint.infty,clear,⊥,⊥) := by
      apply Subtype.ext
      funext i
      change page OnePoint.infty m y.1 y.2 i = page OnePoint.infty clear ⊥ ⊥ i
      simp [page]
    have hz : π (OnePoint.infty,clear,⊥,⊥) ∈ connectedComponentIn U p := by
      rwa [← e (t,b)]
    have ht : ∀ y, g (q,y) ∈ connectedComponentIn U p := fun y ↦ (e y).symm ▸ hz
    have hh : ∀ᶠ z in 𝓝 q, ∃ y, g (z,y) ∈ connectedComponentIn U p :=
      Eventually.of_forall fun z ↦ ⟨(⊥,⊥), by
        change π (z.1,z.2.1,⊥,⊥) ∈ _
        rwa [base]⟩
    filter_upwards [tube hu hg ht hh] with z hz'
    exact hz' z.2.2
  · let x : Space := OnePoint.some (.nat n)
    let q : Param := (x,m,t,b)
    have hx : ∀ᶠ z in 𝓝 q, z.1 = x := by
      have he : support (.inl n) = {x} := by simp [support,x]
      exact (continuous_fst.tendsto q).eventually
        (eventually_mem_set.mpr ((he ▸ (clopen_support (.inl n)).isOpen :
          IsOpen {x}).mem_nhds (mem_singleton x)))
    rcases casesM m with rfl | ⟨A,rfl⟩
    · refine reset hu (fun r ↦ ?_) ?_
      · exact (inactive (m := clear) (fun i _ ↦ inf_mem i) t r b).symm ▸ h
      have hd : π (x,clear,t,t) ∈ connectedComponentIn U p :=
        (inactive (m := clear) (fun i _ ↦ inf_mem i) t t b).symm ▸ h
      have hc : Continuous (fun s : H ↦ π (x,clear,s,s)) := contπ.comp (by fun_prop)
      have hf : Continuous (fun z : Param ↦ z.2.2.1) := by fun_prop
      filter_upwards [hx, (hf.tendsto q).eventually (near hu hc hd)] with z hz hs
      rwa [hz, same _ _ clear]
    · have hc : Continuous (fun s : H × H ↦ π (x,pin A,s)) := contπ.comp (by fun_prop)
      have hf : Continuous (fun z : Param ↦ z.2.2) := by fun_prop
      have hm : Continuous (fun z : Param ↦ z.2.1) := by fun_prop
      filter_upwards [hx, (hf.tendsto q).eventually (near hu hc h),
        (hm.tendsto q).eventually (eventually_mem_set.mpr
          ((open_pin A).mem_nhds (mem_singleton _)))] with z hz hs hm'
      change z.2.1 = pin A at hm'
      change π (z.1,z.2.1,z.2.2) ∈ _
      rwa [hz,hm']
  · by_cases he : m = pin A
    · subst m
      exact pinned hu A t b h
    have hn : ∀ i, (pin A).val ∈ support i → m.val ∉ support i := by
      rintro (n|B) hi
      · exact (m.property n)
      obtain rfl := (pin_mem A B).mp hi
      rcases casesM m with rfl | ⟨C,rfl⟩
      · exact inf_mem _
      exact fun hc ↦ he (congrArg pin ((pin_mem _ _).mp hc))
    refine reset hu (fun r ↦ (inactive hn t r b).symm ▸ h) ?_
    have hd : π ((pin A).val,pin A,t,t) ∈ connectedComponentIn U p := by
      rwa [same _ _ m, inactive hn t t b]
    have hf : Continuous (fun z : Param ↦ (z.1,pin A,z.2.2.1,z.2.2.1)) := by fun_prop
    filter_upwards [(hf.tendsto ((pin A).val,m,t,b)).eventually (pinned hu A t t hd)] with z hz
    rwa [same _ _ (pin A)]

end TopologyByExample.FranklinSquares
