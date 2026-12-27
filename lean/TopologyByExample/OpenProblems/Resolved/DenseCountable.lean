/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02

/-!
# Countable dense homogeneous spaces with countable π-weight are Hausdorff

Let `X` be a space with a countable π-base in which any two countable dense sets are carried to each
other by a self-homeomorphism. No separation axiom is assumed. Then `X` is Hausdorff.

The set of isolated points is closed and open, so one may assume that there are none. By comparing
suitable countable dense sets one shows in turn that points are nowhere dense, that nonempty open
sets are uncountable, and that no nonempty open set is irreducible. Call two points *close* if any
neighbourhoods of them meet, let `E x` be the interior of the set of points close to `x`, and let
`Pre x` be the set of all `y` with `x ∈ E y`. Then `Pre x` is nowhere dense, so there is a countable
dense set `D` for which every `D ∩ Pre d`, `d ∈ D`, is finite. If two different points are close,
some `Pre x` is infinite, and another countable dense set does not have this property.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.DenseCountable

variable {X : Type*} [TopologicalSpace X]

/-- A sequence of nonempty open sets that refines every nonempty open set. -/
structure BaseSeq (P : ℕ → Set X) : Prop where
  /-- The members are open. -/
  isOpen : ∀ n, IsOpen (P n)
  /-- The members are nonempty. -/
  nonempty : ∀ n, (P n).Nonempty
  /-- Every nonempty open set contains a member. -/
  refine : ∀ U : Set X, IsOpen U → U.Nonempty → ∃ n, P n ⊆ U

private theorem exists_baseSeq [Nonempty X] [h : CountablePiWeight X] :
    ∃ P : ℕ → Set X, BaseSeq P := by
  obtain ⟨B, ⟨h1, h2⟩, h3⟩ := h.out
  have hne : B.Nonempty := by
    obtain ⟨b, hb, -⟩ := h2 univ isOpen_univ univ_nonempty
    exact ⟨b, hb⟩
  obtain ⟨P, rfl⟩ := h3.exists_eq_range hne
  refine ⟨P, fun n ↦ (h1 _ ⟨n, rfl⟩).1, fun n ↦ (h1 _ ⟨n, rfl⟩).2, fun U hU hn ↦ ?_⟩
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := h2 U hU hn
  exact ⟨n, hn⟩

variable {P : ℕ → Set X}

private theorem BaseSeq.dense (hP : BaseSeq P) {D : Set X} (h : ∀ n, (P n ∩ D).Nonempty) :
    Dense D := by
  rw [dense_iff_inter_open]
  intro U hU hn
  obtain ⟨n, hn⟩ := hP.refine U hU hn
  exact (h n).mono (inter_subset_inter_left _ hn)

private theorem BaseSeq.exists_dense_subset (hP : BaseSeq P) {A : Set X} (hA : Dense A) :
    ∃ D ⊆ A, D.Countable ∧ Dense D := by
  choose d hd using fun n ↦ hA.inter_open_nonempty _ (hP.isOpen n) (hP.nonempty n)
  exact ⟨range d, by rintro _ ⟨n, rfl⟩; exact (hd n).2, countable_range d,
    hP.dense fun n ↦ ⟨d n, (hd n).1, n, rfl⟩⟩

/-- A nonempty invariant set has nonempty interior. -/
private theorem BaseSeq.interior_nonempty [hC : CountableDenseHomogeneousSpace X] (hP : BaseSeq P)
    {A : Set X} (hA : ∀ (h : X ≃ₜ X) x, x ∈ A → h x ∈ A) (hn : A.Nonempty) :
    (interior A).Nonempty := by
  by_contra! hi
  obtain ⟨D, hD, hc, hd⟩ := hP.exists_dense_subset (interior_eq_empty_iff_dense_compl.mp hi)
  obtain ⟨a, ha⟩ := hn
  obtain ⟨h, hh⟩ := hC.out (insert a D) D (hc.insert a) (hd.mono (subset_insert _ _)) hc hd
  exact hD (hh ▸ mem_image_of_mem h (mem_insert a D)) (hA h a ha)

/-- Recursive choice of a dense sequence avoiding nowhere dense sets given by earlier terms. -/
private theorem BaseSeq.exists_seq (hP : BaseSeq P) {A : Set X} (hA : Dense A) (R : X → Set X)
    (hR : ∀ x ∈ A, IsNowhereDense (R x)) (φ : ℕ → ℕ) :
    ∃ d : ℕ → X, (∀ n, d n ∈ P (φ n) ∧ d n ∈ A) ∧ ∀ i n, i < n → d n ∉ R (d i) := by
  classical
  have key : ∀ n (F : Finset A), ∃ x : A, x.val ∈ P n ∧ ∀ y ∈ F, x.val ∉ R y := by
    intro n F
    have h : IsNowhereDense (⋃ y ∈ F, R y) := by
      induction F using Finset.induction_on with
      | empty => simp
      | insert a F _ ih =>
        rw [Finset.set_biUnion_insert]
        exact (hR a a.property).union ih
    have h2 : Dense (closure (⋃ y ∈ F, R y))ᶜ := interior_eq_empty_iff_dense_compl.mp h
    obtain ⟨x, ⟨hx1, hx2⟩, hx3⟩ := hA.inter_open_nonempty _
      ((hP.isOpen n).inter isClosed_closure.isOpen_compl)
      (h2.inter_open_nonempty _ (hP.isOpen n) (hP.nonempty n))
    refine ⟨⟨x, hx3⟩, hx1, fun y hy hxy ↦ hx2 (subset_closure ?_)⟩
    exact mem_biUnion hy hxy
  choose g hg1 hg2 using key
  let s : ℕ → Finset A := fun n ↦ Nat.rec ∅ (fun n F ↦ insert (g (φ n) F) F) n
  have hs : ∀ n, s (n + 1) = insert (g (φ n) (s n)) (s n) := fun n ↦ rfl
  have hm : Monotone s := monotone_nat_of_le_succ fun n ↦ hs n ▸ Finset.subset_insert _ _
  refine ⟨fun n ↦ g (φ n) (s n), fun n ↦ ⟨hg1 _ _, Subtype.prop _⟩, fun i n hin ↦ hg2 _ _ _ ?_⟩
  exact hm hin (hs i ▸ Finset.mem_insert_self _ _)

/-! ### Open sets -/

/-- Two countable dense sets cannot be distinguished by an invariant property. -/
private theorem transfer [hC : CountableDenseHomogeneousSpace X]
    (Φ : Set X → Prop) (hΦ : ∀ (h : X ≃ₜ X) D, Φ D → Φ (h '' D))
    {D E : Set X} (hD : D.Countable) (hD' : Dense D) (hE : E.Countable) (hE' : Dense E)
    (h : Φ D) : Φ E := by
  obtain ⟨f, hf⟩ := hC.out D E hD hD' hE hE'
  exact hf ▸ hΦ f D h

private theorem isNowhereDense_singleton [hC : CountableDenseHomogeneousSpace X]
    (hP : BaseSeq P) (hX : ∀ x : X, ¬IsOpen {x}) (t : X) :
    IsNowhereDense {t} := by
  rw [IsNowhereDense]
  by_contra! hQ
  set Q := interior (closure {t}) with hQd
  obtain ⟨D, -, hc, hd⟩ := hP.exists_dense_subset dense_univ
  have h2 : ∀ n, ∃ x ∈ P n, ∃ y ∈ P n, x ≠ y := by
    intro n
    by_contra! h
    obtain ⟨x, hx⟩ := hP.nonempty n
    refine hX x ?_
    convert hP.isOpen n
    exact (Subsingleton.eq_singleton_of_mem (fun a ha b hb ↦ h a ha b hb) hx).symm
  choose a ha b hb hab using h2
  have := transfer (fun D ↦ ∃ U, IsOpen U ∧ U.Nonempty ∧ (D ∩ U).Subsingleton) ?_
    (D := insert t (D \ Q)) (E := range a ∪ range b) ((hc.mono sdiff_subset).insert t) ?_
    ((countable_range a).union (countable_range b)) ?_ ⟨Q, isOpen_interior, hQ, ?_⟩
  · obtain ⟨U, hU, hn, hs⟩ := this
    obtain ⟨n, hn⟩ := hP.refine U hU hn
    exact hab n (hs ⟨Or.inl ⟨n, rfl⟩, hn (ha n)⟩ ⟨Or.inr ⟨n, rfl⟩, hn (hb n)⟩)
  · rintro h D ⟨U, hU, hn, hs⟩
    refine ⟨h '' U, h.isOpenMap _ hU, hn.image h, ?_⟩
    rw [← image_inter h.injective]
    exact hs.image h
  · rw [dense_iff_inter_open]
    intro U hU hn
    by_cases hUQ : (U ∩ Q).Nonempty
    · obtain ⟨x, hx, hxQ⟩ := hUQ
      obtain ⟨_, hy, rfl⟩ := mem_closure_iff.mp (interior_subset hxQ) U hU hx
      exact ⟨_, hy, mem_insert _ _⟩
    · obtain ⟨x, hx, hxD⟩ := hd.inter_open_nonempty U hU hn
      exact ⟨x, hx, Or.inr ⟨hxD, fun h ↦ hUQ ⟨x, hx, h⟩⟩⟩
  · exact hP.dense fun n ↦ ⟨a n, ha n, Or.inl ⟨n, rfl⟩⟩
  · rintro x ⟨hx | hx, hxQ⟩ y ⟨hy | hy, hyQ⟩
    · exact hx.trans hy.symm
    · exact absurd hyQ hy.2
    · exact absurd hxQ hx.2
    · exact absurd hxQ hx.2

private theorem not_countable [hC : CountableDenseHomogeneousSpace X]
    (hP : BaseSeq P) (hX : ∀ x : X, ¬IsOpen {x}) {Q : Set X}
    (hQ : IsOpen Q) (hn : Q.Nonempty) : ¬Q.Countable := by
  intro hcQ
  obtain ⟨D, -, hc, hd⟩ := hP.exists_dense_subset dense_univ
  obtain ⟨d, hd1, hd2⟩ := hP.exists_seq dense_univ (fun x ↦ {x})
    (fun x _ ↦ isNowhereDense_singleton hP hX x) (· / 2)
  have hne : ∀ i j, i ≠ j → d i ≠ d j := by
    intro i j hij h
    rcases hij.lt_or_gt with h' | h'
    · exact hd2 _ _ h' h.symm
    · exact hd2 _ _ h' h
  have := transfer (fun D ↦ ∃ U, IsOpen U ∧ U.Nonempty ∧ U ⊆ D) ?_
    (D := D ∪ Q) (E := range fun n ↦ d (2 * n)) (hc.union hcQ) (hd.mono subset_union_left)
    (countable_range _) ?_ ⟨Q, hQ, hn, subset_union_right⟩
  · obtain ⟨U, hU, hn, hs⟩ := this
    obtain ⟨n, hn⟩ := hP.refine U hU hn
    have h := (hd1 (2 * n + 1)).1
    rw [show (2 * n + 1) / 2 = n by omega] at h
    obtain ⟨m, hm⟩ := hs (hn h)
    exact hne _ _ (by omega) hm
  · rintro h D ⟨U, hU, hn, hs⟩
    exact ⟨h '' U, h.isOpenMap _ hU, hn.image h, image_mono hs⟩
  · refine hP.dense fun n ↦ ⟨d (2 * n), ?_, n, rfl⟩
    have h := (hd1 (2 * n)).1
    rwa [show 2 * n / 2 = n by omega] at h

/-- Any two nonempty open subsets meet. -/
private def Irred (Q : Set X) : Prop :=
  ∀ U V : Set X, IsOpen U → IsOpen V → U ⊆ Q → V ⊆ Q → U.Nonempty → V.Nonempty → (U ∩ V).Nonempty

private theorem Irred.image {Q : Set X} (hQ : Irred Q) (h : X ≃ₜ X) : Irred (h '' Q) := by
  intro U V hU hV hUQ hVQ hUn hVn
  obtain ⟨x, hx, hx'⟩ := hQ (h ⁻¹' U) (h ⁻¹' V) (hU.preimage h.continuous)
    (hV.preimage h.continuous) (by rw [← h.preimage_image Q]; exact preimage_mono hUQ)
    (by rw [← h.preimage_image Q]; exact preimage_mono hVQ) (hUn.preimage h.surjective)
    (hVn.preimage h.surjective)
  exact ⟨h x, hx, hx'⟩

private theorem exists_decided (hP : BaseSeq P) (n : ℕ) (U : Set X) (hU : IsOpen U)
    (hn : U.Nonempty) : ∃ V ⊆ U, IsOpen V ∧ V.Nonempty ∧ ∀ i < n, V ⊆ P i ∨ V ∩ P i = ∅ := by
  induction n with
  | zero => exact ⟨U, subset_rfl, hU, hn, by simp⟩
  | succ n ih =>
    obtain ⟨V, hVU, hV, hVn, h⟩ := ih
    by_cases hi : V ∩ P n = ∅
    · refine ⟨V, hVU, hV, hVn, fun i hi' ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi' with h' | rfl
      · exact h i h'
      · exact Or.inr hi
    · refine ⟨V ∩ P n, inter_subset_left.trans hVU, hV.inter (hP.isOpen n),
        ne_empty_iff_nonempty.mp hi, fun i hi' ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi' with h' | rfl
      · rcases h i h' with h | h
        · exact Or.inl (inter_subset_left.trans h)
        · refine Or.inr (subset_empty_iff.mp ?_)
          rw [← h]
          exact inter_subset_inter_left _ inter_subset_left
      · exact Or.inl inter_subset_right

private theorem finite_sdiff [hC : CountableDenseHomogeneousSpace X]
    (hP : BaseSeq P) {Q O : Set X} (hQo : IsOpen Q) (hQ : Irred Q)
    (hO : IsOpen O) (hn : O.Nonempty) (hOQ : O ⊆ Q) : (Q \ O).Finite := by
  by_contra hinf
  obtain ⟨T, hT, hTc, hTi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  choose V hVP hV hVn hVd using fun n ↦ exists_decided hP n (P n) (hP.isOpen n) (hP.nonempty n)
  choose d hd using hVn
  have hdd : Dense (range d) := hP.dense fun n ↦ ⟨d n, hVP n (hd n), n, rfl⟩
  have := transfer (fun D ↦ ∀ Q O : Set X, IsOpen Q → Irred Q → IsOpen O → O.Nonempty → O ⊆ Q →
    ((D ∩ Q) \ O).Finite) ?_ (D := range d) (E := range d ∪ T) (countable_range d) hdd
    ((countable_range d).union hTc) (hdd.mono subset_union_left) ?_
  · exact hTi ((this Q O hQo hQ hO hn hOQ).subset fun x hx ↦
      ⟨⟨Or.inr hx, (hT hx).1⟩, (hT hx).2⟩)
  · intro h D hD Q O hQo hQ hO hn hOQ
    have := (hD (h ⁻¹' Q) (h ⁻¹' O) (hQo.preimage h.continuous)
      (by rw [← h.image_symm]; exact hQ.image h.symm)
      (hO.preimage h.continuous) (hn.preimage h.surjective) (preimage_mono hOQ)).image h
    refine this.subset ?_
    rintro _ ⟨⟨⟨x, hx, rfl⟩, hxQ⟩, hxO⟩
    exact ⟨x, ⟨⟨hx, hxQ⟩, hxO⟩, rfl⟩
  · intro Q O hQo hQ hO hn hOQ
    obtain ⟨k, hk⟩ := hP.refine O hO hn
    refine ((finite_Iic k).image d).subset ?_
    rintro _ ⟨⟨⟨n, rfl⟩, hnQ⟩, hnO⟩
    refine ⟨n, ?_, rfl⟩
    by_contra hnk
    rcases hVd n k (not_le.mp hnk) with h | h
    · exact hnO (hk (h (hd n)))
    · obtain ⟨x, hx, hx'⟩ := hQ (V n ∩ Q) (P k) ((hV n).inter hQo) (hP.isOpen k) inter_subset_right
        (hk.trans hOQ) ⟨d n, hd n, hnQ⟩ (hP.nonempty k)
      exact notMem_empty x (h ▸ ⟨hx.1, hx'⟩)

private theorem not_irred [hC : CountableDenseHomogeneousSpace X]
    (hP : BaseSeq P) (hX : ∀ x : X, ¬IsOpen {x}) {Q : Set X}
    (hQo : IsOpen Q) (hn : Q.Nonempty) : ¬Irred Q := by
  intro hQ
  refine not_countable hP hX hQo hn ?_
  have h : Q ⊆ ⋃ n ∈ {n | P n ⊆ Q}, Q \ P n := by
    intro t ht
    by_contra h
    simp only [mem_iUnion, not_exists, mem_ofPred_eq] at h
    have h1 := isNowhereDense_singleton hP hX t
    refine notMem_empty t (h1 ▸ interior_maximal ?_ hQo ht)
    intro x hx
    rw [mem_closure_iff]
    intro U hU hxU
    obtain ⟨n, hn⟩ := hP.refine (U ∩ Q) (hU.inter hQo) ⟨x, hxU, hx⟩
    by_contra hc
    exact h n (hn.trans inter_subset_right) ⟨ht, fun htn ↦ hc ⟨t, (hn htn).1, rfl⟩⟩
  exact ((to_countable _).biUnion fun n hn ↦ (finite_sdiff hP hQo hQ (hP.isOpen n) (hP.nonempty n)
    hn).countable).mono h

/-! ### Close points -/

/-- Any neighbourhoods of the two points meet. -/
private def Close (x y : X) : Prop :=
  ∀ U V : Set X, IsOpen U → IsOpen V → x ∈ U → y ∈ V → (U ∩ V).Nonempty

private theorem Close.symm {x y : X} (h : Close x y) : Close y x := fun U V hU hV hx hy ↦
  inter_comm V U ▸ h V U hV hU hy hx

private theorem Close.map {x y : X} (h : Close x y) (f : X ≃ₜ X) : Close (f x) (f y) := by
  intro U V hU hV hx hy
  obtain ⟨z, hz, hz'⟩ := h _ _ (hU.preimage f.continuous) (hV.preimage f.continuous) hx hy
  exact ⟨f z, hz, hz'⟩

/-- The interior of the set of points close to `x`. -/
private def E (x : X) : Set X := interior {y | Close x y}

private theorem isClosed_close (x : X) : IsClosed {y | Close x y} := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  simp only [mem_compl_iff, mem_ofPred_eq, Close, not_forall] at hy
  obtain ⟨U, V, hU, hV, hx, hy, h⟩ := hy
  exact ⟨V, fun z hz hc ↦ h (hc U V hU hV hx hz), hV, hy⟩

private theorem map_mem_E {x y : X} (h : y ∈ E x) (f : X ≃ₜ X) : f y ∈ E (f x) := by
  obtain ⟨U, hU, hUo, hy⟩ := mem_interior.mp h
  refine mem_interior.mpr ⟨f '' U, ?_, f.isOpenMap _ hUo, mem_image_of_mem f hy⟩
  rintro _ ⟨z, hz, rfl⟩
  exact (hU hz).map f

private theorem map_mem_E_iff {x y : X} (f : X ≃ₜ X) : f y ∈ E (f x) ↔ y ∈ E x :=
  ⟨fun h ↦ by simpa using map_mem_E h f.symm, fun h ↦ map_mem_E h f⟩

/-- The set of points `y` with `x ∈ E y`. -/
private def Pre (x : X) : Set X := {y | x ∈ E y}

private theorem pre_map (x : X) (f : X ≃ₜ X) : Pre (f x) = f '' Pre x := by
  ext y
  obtain ⟨y, rfl⟩ := f.surjective y
  rw [f.injective.mem_set_image]
  exact map_mem_E_iff f

private theorem meets {y : X} {W O : Set X} (hW : IsOpen W) (hy : y ∈ W) (hO : IsOpen O)
    (hn : O.Nonempty) (hOE : O ⊆ E y) : (W ∩ O).Nonempty := by
  obtain ⟨z, hz⟩ := hn
  exact (interior_subset (hOE hz)) W O hW hO hy hz

private theorem isNowhereDense_pre [hC : CountableDenseHomogeneousSpace X]
    (hP : BaseSeq P) (hX : ∀ x : X, ¬IsOpen {x}) (x : X) :
    IsNowhereDense (Pre x) := by
  rw [IsNowhereDense]
  by_contra! hW
  refine not_irred hP hX isOpen_interior hW ?_
  intro U V hU hV hUW hVW ⟨u, hu⟩ ⟨v, hv⟩
  obtain ⟨y, hyU, hy⟩ := mem_closure_iff.mp (interior_subset (hUW hu)) U hU hu
  obtain ⟨z, hzV, hz⟩ := mem_closure_iff.mp (interior_subset (hVW hv)) V hV hv
  have h1 : (U ∩ (E y ∩ E z)).Nonempty :=
    meets hU hyU (isOpen_interior.inter isOpen_interior) ⟨x, hy, hz⟩ inter_subset_left
  obtain ⟨w, hwV, hwU, -⟩ := meets hV hzV (hU.inter (isOpen_interior.inter isOpen_interior)) h1
    (inter_subset_right.trans inter_subset_right)
  exact ⟨w, hwU, hwV⟩

private theorem exists_interior [hC : CountableDenseHomogeneousSpace X]
    (hP : BaseSeq P) {a b : X} (hab : a ≠ b) (hc : Close a b) :
    (interior {x : X | (E x).Nonempty}).Nonempty := by
  by_contra! hi
  obtain ⟨d, hd1, hd2⟩ := hP.exists_seq (interior_eq_empty_iff_dense_compl.mp hi)
    (fun x ↦ {y | Close x y}) (fun x hx ↦ by
      rw [IsNowhereDense, (isClosed_close x).closure_eq]
      exact not_nonempty_iff_eq_empty.mp hx) id
  have hdd : Dense (range d) := hP.dense fun n ↦ ⟨d n, (hd1 n).1, n, rfl⟩
  have := transfer (fun D ↦ ∀ x ∈ D, ∀ y ∈ D, Close x y → x = y) ?_ (countable_range d) hdd
    (E := insert a (insert b (range d))) (((countable_range d).insert b).insert a)
    (hdd.mono ((subset_insert _ _).trans (subset_insert _ _))) ?_
  · exact hab (this a (by simp) b (by simp) hc)
  · rintro h D hD _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hxy
    rw [hD x hx y hy (by simpa using hxy.map h.symm)]
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    rcases lt_trichotomy i j with h | rfl | h
    · exact absurd hij (hd2 i j h)
    · rfl
    · exact absurd hij.symm (hd2 j i h)

private theorem exists_infinite [hC : CountableDenseHomogeneousSpace X]
    (hP : BaseSeq P) (hX : ∀ x : X, ¬IsOpen {x}) {a b : X}
    (hab : a ≠ b) (hc : Close a b) : ∃ x : X, (Pre x).Infinite := by
  by_contra! hf
  obtain ⟨p, hp⟩ := exists_interior hP hab hc
  let A : Set X := {x | x ∈ interior {x : X | (E x).Nonempty} ∧ (Pre x).ncard = (Pre p).ncard}
  have hA : (interior A).Nonempty := by
    refine hP.interior_nonempty ?_ ⟨p, hp, rfl⟩
    rintro h x ⟨hx, hx'⟩
    constructor
    · obtain ⟨U, hU, hUo, hxU⟩ := mem_interior.mp hx
      refine mem_interior.mpr ⟨h '' U, ?_, h.isOpenMap _ hUo, mem_image_of_mem h hxU⟩
      rintro _ ⟨z, hz, rfl⟩
      obtain ⟨w, hw⟩ := hU hz
      exact ⟨h w, map_mem_E hw h⟩
    · rw [pre_map, ncard_image_of_injective _ h.injective, hx']
  have key : ∀ y ∈ interior A, ∃ x ∈ interior A, Pre x = Pre y ∧ y ∈ Pre y ∧ x ∉ Pre y := by
    intro y hy
    have hV : IsOpen (interior A ∩ ⋂ z ∈ Pre y, E z) :=
      isOpen_interior.inter ((hf y).isOpen_biInter fun z _ ↦ isOpen_interior)
    have hEy : (E y).Nonempty := interior_subset (interior_subset hy).1
    have hn := meets hV (y := y) ⟨hy, mem_iInter₂.mpr fun z hz ↦ hz⟩ isOpen_interior hEy subset_rfl
    have hinf : ¬(interior A ∩ (⋂ z ∈ Pre y, E z) ∩ E y).Finite := fun h ↦
      not_countable hP hX (hV.inter isOpen_interior) hn h.countable
    obtain ⟨x, ⟨⟨hx1, hx2⟩, hx3⟩, hx⟩ := (not_finite.mp hinf).exists_notMem_finite (hf y)
    have hsub : insert y (Pre y) ⊆ Pre x := by
      rintro z (rfl | hz)
      · exact hx3
      · exact mem_iInter₂.mp hx2 z hz
    have heq : Pre y = Pre x := eq_of_subset_of_ncard_le ((subset_insert _ _).trans hsub)
      ((interior_subset hx1).2.trans (interior_subset hy).2.symm).le (hf x)
    exact ⟨x, hx1, heq.symm, heq ▸ hsub (mem_insert _ _), hx⟩
  obtain ⟨y, hy⟩ := hA
  obtain ⟨x, hx, h1, -, h2⟩ := key y hy
  obtain ⟨-, -, -, h3, -⟩ := key x hx
  exact h2 (h1 ▸ h3)

private theorem t2_of_crowded [hC : CountableDenseHomogeneousSpace X]
    (hP : BaseSeq P) (hX : ∀ x : X, ¬IsOpen {x}) : T2Space X := by
  by_contra hT
  have h : ∃ a b : X, a ≠ b ∧ Close a b := by
    by_contra! h
    refine hT ⟨fun a b hab ↦ ?_⟩
    have := h a b hab
    simp only [Close, not_forall] at this
    obtain ⟨U, V, hU, hV, ha, hb, hUV⟩ := this
    exact ⟨U, V, hU, hV, ha, hb, disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp hUV)⟩
  obtain ⟨a, b, hab, hc⟩ := h
  obtain ⟨x, hx⟩ := exists_infinite hP hX hab hc
  obtain ⟨T, hT, hTc, hTi⟩ := Set.Infinite.exists_subset_countable_infinite hx
  obtain ⟨d, hd1, hd2⟩ := hP.exists_seq dense_univ Pre
    (fun x _ ↦ isNowhereDense_pre hP hX x) id
  have hdd : Dense (range d) := hP.dense fun n ↦ ⟨d n, (hd1 n).1, n, rfl⟩
  have := transfer (fun D ↦ ∀ x ∈ D, (Pre x ∩ D).Finite) ?_ (countable_range d) hdd
    (E := insert x (range d ∪ T)) (((countable_range d).union hTc).insert x)
    (hdd.mono (subset_union_left.trans (subset_insert _ _))) ?_
  · exact hTi ((this x (mem_insert _ _)).subset fun y hy ↦ ⟨hT hy, Or.inr (Or.inr hy)⟩)
  · rintro h D hD _ ⟨x, hx, rfl⟩
    rw [pre_map, ← image_inter h.injective]
    exact (hD x hx).image h
  · rintro _ ⟨i, rfl⟩
    refine ((finite_Iic i).image d).subset ?_
    rintro _ ⟨hj, j, rfl⟩
    exact ⟨j, not_lt.mp fun h ↦ hd2 i j h hj, rfl⟩

/-! ### Isolated points -/

/-- A countable dense homogeneous space with countable π-weight is Hausdorff. -/
theorem t2Space [hC : CountableDenseHomogeneousSpace X] [hW : CountablePiWeight X] :
    T2Space X := by
  cases isEmpty_or_nonempty X
  · infer_instance
  obtain ⟨P, hP⟩ := exists_baseSeq (X := X)
  let I : Set X := {x | IsOpen {x}}
  have hIh : ∀ (h : X ≃ₜ X) x, x ∈ I → h x ∈ I := fun h x hx ↦ by
    have := h.isOpenMap _ hx
    rwa [image_singleton] at this
  have hIo : IsOpen I := by
    rw [← biUnion_of_singleton I]
    exact isOpen_biUnion fun x hx ↦ hx
  have hId : ∀ D : Set X, Dense D → I ⊆ D := fun D hD x hx ↦ by
    obtain ⟨_, rfl, h⟩ := hD.inter_open_nonempty {x} hx ⟨x, rfl⟩
    exact h
  have hIc : IsClosed I := by
    refine closure_subset_iff_isClosed.mp ?_
    by_contra h
    obtain ⟨x, hx, hx'⟩ := not_subset.mp h
    have hinv : ∀ (h : X ≃ₜ X) x, x ∈ closure I \ I → h x ∈ closure I \ I := fun h x hx ↦
      ⟨map_mem_closure h.continuous hx.1 fun z hz ↦ hIh h z hz,
        fun h' ↦ hx.2 (by simpa using hIh h.symm _ h')⟩
    obtain ⟨y, hy⟩ := hP.interior_nonempty hinv ⟨x, hx, hx'⟩
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (interior_subset hy).1 _ isOpen_interior hy
    exact (interior_subset hz).2 hz'
  have hY : IsOpen Iᶜ := hIc.isOpen_compl
  have hemb : IsOpenEmbedding (Subtype.val : ↥Iᶜ → X) := hY.isOpenEmbedding_subtypeVal
  have hT : T2Space ↥Iᶜ := by
    cases isEmpty_or_nonempty ↥Iᶜ
    · infer_instance
    have h1 : CountableDenseHomogeneousSpace ↥Iᶜ := by
      have hd : ∀ D : Set ↥Iᶜ, Dense D → Dense (I ∪ Subtype.val '' D) := by
        intro D hD
        rw [dense_iff_inter_open]
        rintro U hU ⟨x, hx⟩
        by_cases hxI : x ∈ I
        · exact ⟨x, hx, Or.inl hxI⟩
        · obtain ⟨y, hy, hyD⟩ := hD.inter_open_nonempty _ (hU.preimage continuous_subtypeVal)
            ⟨⟨x, hxI⟩, hx⟩
          exact ⟨y, hy, Or.inr (mem_image_of_mem _ hyD)⟩
      have hcI : I.Countable := by
        obtain ⟨D, -, hc, hd⟩ := hP.exists_dense_subset dense_univ
        exact hc.mono (hId D hd)
      refine ⟨fun D₁ D₂ h1 h1' h2 h2' ↦ ?_⟩
      obtain ⟨h, hh⟩ := hC.out _ _ (hcI.union (h1.image _)) (hd _ h1') (hcI.union (h2.image _))
        (hd _ h2')
      have hiff : ∀ x, x ∈ Iᶜ ↔ h x ∈ Iᶜ := fun x ↦
        not_congr ⟨hIh h x, fun h' ↦ by simpa using hIh h.symm _ h'⟩
      refine ⟨h.subtype hiff, ?_⟩
      ext ⟨y, hy⟩
      have h3 := Set.ext_iff.mp hh y
      constructor
      · rintro ⟨x, hx, hxy⟩
        have hxy : h x = y := congrArg Subtype.val hxy
        rcases h3.mp ⟨x, Or.inr (mem_image_of_mem _ hx), hxy⟩ with h | ⟨z, hz, rfl⟩
        · exact absurd h hy
        · exact hz
      · intro hyD
        obtain ⟨x, hx | ⟨x, hx, rfl⟩, hxy⟩ := h3.mpr (Or.inr ⟨_, hyD, rfl⟩)
        · exact absurd (hxy ▸ hIh h x hx) hy
        · exact ⟨x, hx, Subtype.ext hxy⟩
    have h2 : ∃ P : ℕ → Set ↥Iᶜ, BaseSeq P := by
      have hw : ∃ B : Set (Set ↥Iᶜ), Cardinals.IsPiBase B ∧ B.Countable := by
        refine ⟨(fun n ↦ Subtype.val ⁻¹' P n) '' {n | P n ⊆ Iᶜ}, ⟨?_, ?_⟩,
          (to_countable _).image _⟩
        · rintro _ ⟨n, hn, rfl⟩
          obtain ⟨x, hx⟩ := hP.nonempty n
          exact ⟨(hP.isOpen n).preimage continuous_subtypeVal, ⟨x, hn hx⟩, hx⟩
        · intro V hV hn
          obtain ⟨n, hn⟩ := hP.refine _ (hemb.isOpenMap V hV) (hn.image _)
          refine ⟨_, ⟨n, hn.trans (Subtype.coe_image_subset _ _), rfl⟩, fun x hx ↦ ?_⟩
          exact Subtype.val_injective.mem_set_image.mp (hn hx)
      have : CountablePiWeight ↥Iᶜ := ⟨hw⟩
      exact exists_baseSeq
    obtain ⟨P', hP'⟩ := h2
    refine t2_of_crowded hP' fun x hx ↦ x.property ?_
    have := hemb.isOpenMap _ hx
    rwa [image_singleton] at this
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hx : x ∈ I
  · by_cases hy : y ∈ I
    · exact ⟨{x}, {y}, hx, hy, rfl, rfl, by simpa using hxy⟩
    · exact ⟨I, Iᶜ, hIo, hY, hx, hy, disjoint_compl_right⟩
  · by_cases hy : y ∈ I
    · exact ⟨Iᶜ, I, hY, hIo, hx, hy, disjoint_compl_left⟩
    · obtain ⟨U, V, hU, hV, h1, h2, h3⟩ := t2_separation
        (x := (⟨x, hx⟩ : ↥Iᶜ)) (y := ⟨y, hy⟩) (fun h ↦ hxy (congrArg Subtype.val h))
      exact ⟨_, _, hemb.isOpenMap U hU, hemb.isOpenMap V hV, mem_image_of_mem _ h1,
        mem_image_of_mem _ h2, disjoint_image_of_injective Subtype.val_injective h3⟩

/-- TBE-OP-11373: there is no such space. -/
theorem not_op11373 : ¬FrontierMined.RankedTriple0537 := by
  rintro ⟨X, _, h1, h2, h3⟩
  exact h3 t2Space

end TopologyByExample.OpenProblems.Resolved.DenseCountable
