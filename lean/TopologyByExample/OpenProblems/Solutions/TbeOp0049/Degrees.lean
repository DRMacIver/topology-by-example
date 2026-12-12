/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Local

/-!
# Local finite rank in each fixed degree

For a locally contractible compact Hausdorff space, singular cycles in a relatively
compact open subset of another open set have finitely many classes there in each
fixed degree over a finite field. We split a cycle over a pair of open sets after
subdivision. Their intersection then contributes an obstruction one degree lower,
which can take only finitely many values modulo boundaries in a larger intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder

open Set Function Convexity Topology

variable {R X : Type} [Field R] [TopologicalSpace X]

/-- Finitely many representatives suffice for the images of the cycles in one degree. -/
def FiniteClasses (R : Type) [Field R] (n : ℕ) (U V : Set X) : Prop :=
  ∃ S : Set (ConcreteChain R X n), S.Finite ∧ ∀ c : ConcreteChain R X n,
    Within U c → Cycle c →
      ∃ b : ConcreteChain R X (n + 1), Within V b ∧ c + concreteBoundary R X n b ∈ S

/-- Move to a larger supporting set. -/
theorem Within.mono {U V : Set X} {n : ℕ} {c : ConcreteChain R X n}
    (hc : Within U c) (h : U ⊆ V) : Within V c := fun t ht ↦ (hc t ht).trans h

/-- The zero chain is supported in every set. -/
theorem Within.zero (R : Type) [Field R] (U : Set X) (n : ℕ) :
    Within U (0 : ConcreteChain R X n) := by simp [Within, OnBasis]

/-- Changing signs preserves support. -/
theorem Within.neg {U : Set X} {n : ℕ} {c : ConcreteChain R X n}
    (hc : Within U c) : Within U (-c) := by
  simpa [Within] using OnBasis.smul (-1 : R) hc

/-- A chain from a subspace is supported in that subspace. -/
theorem inc_support (V : Set X) {n : ℕ} (b : ConcreteChain R V n) :
    Within V (concreteMapChain R (mvInclUToX V) n b) := by
  intro s hs
  classical
  obtain ⟨t, -, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hs)
  rintro _ ⟨y, rfl⟩
  exact (t y).property

/-- A cycle supported in an open set lifts to an actual cycle on that subspace. -/
theorem inc_lift {U : Set X} {n : ℕ} {c : ConcreteChain R X n}
    (hc : Within U c) (hz : Cycle c) :
    ∃ a : ConcreteChain R U n, concreteMapChain R (mvInclUToX U) n a = c ∧ Cycle a := by
  have h : c ∈ LinearMap.range (concreteMapChain R (mvInclUToX U) n) := by
    have he : c = ∑ s ∈ c.support, Finsupp.single s (c s) := c.sum_single.symm
    rw [he]
    refine Submodule.sum_mem _ fun s hs ↦ ?_
    let t : Sim U n := ⟨fun v ↦ ⟨s v, hc s hs (mem_range_self v)⟩,
      s.continuous.subtype_mk _⟩
    exact ⟨Finsupp.single t (c s), by rw [concreteMapChain_single]; rfl⟩
  obtain ⟨a, rfl⟩ := h
  refine ⟨a, rfl, ?_⟩
  cases n with
  | zero => trivial
  | succ n =>
    have hi : Injective (fun t : Sim U n ↦ (mvInclUToX U).comp t) := by
      intro s t h
      exact ContinuousMap.ext fun x ↦ Subtype.ext (congrArg (fun g ↦ g x) h)
    have hinj : Injective (concreteMapChain R (mvInclUToX U) n) :=
      Finsupp.mapDomain_injective hi
    apply hinj
    rw [map_zero, ← LinearMap.comp_apply, ← concreteBoundary_comp_mapChain]
    exact hz

/-- The singular boundary commutes with the pushforward of a chain. -/
theorem push_boundary {Y : Type} [TopologicalSpace Y] (f : C(Y, X))
    {n : ℕ} (c : ConcreteChain R Y (n + 1)) :
    concreteBoundary R X n (concreteMapChain R f (n + 1) c) =
      concreteMapChain R f n (concreteBoundary R Y n c) :=
  LinearMap.congr_fun (concreteBoundary_comp_mapChain R f n) c

/-- When the inclusion is nullhomotopic its image has finitely many homology classes
in any fixed degree over a finite field. -/
theorem finiteClasses_of_nullhomotopic (R : Type) [Field R] [Finite R] {U V : Set X}
    (i : C(U, V)) (hi : ∀ x, (i x : X) = x) (hn : i.Nullhomotopic) (n : ℕ) :
    FiniteClasses R n U V := by
  obtain ⟨p, hp⟩ := hn
  obtain ⟨H, h0, hs⟩ := concrete_homotopy R hp
  let z : Sim X n := ContinuousMap.const _ p.val
  refine ⟨range (Finsupp.single z), finite_range _, ?_⟩
  intro c hc hz
  obtain ⟨a, ha, hza⟩ := inc_lift hc hz
  have hcomp : concreteMapChain R (mvInclUToX V) n (concreteMapChain R i n a) = c := by
    rw [← LinearMap.comp_apply, ← concreteMapChain_comp,
      show (mvInclUToX V).comp i = mvInclUToX U from ContinuousMap.ext hi, ha]
  have hmap : concreteMapChain R i n a =
      concreteBoundary R V n (H n a) + concreteMapChain R (ContinuousMap.const U p) n a := by
    cases n with
    | zero => exact LinearMap.congr_fun h0 a
    | succ n =>
      change concreteBoundary R U n a = 0 at hza
      rw [hs]
      simp only [LinearMap.add_apply, LinearMap.comp_apply, hza, map_zero, zero_add]
  let b := concreteMapChain R (mvInclUToX V) (n + 1) (H n a)
  refine ⟨-b, (inc_support V _).neg, ?_⟩
  dsimp only [b]
  rw [← hcomp, hmap, map_add, map_neg, push_boundary,
    add_right_comm _ _ (-_), add_neg_cancel, zero_add, ← LinearMap.comp_apply,
    ← concreteMapChain_comp]
  generalize a = d
  induction d using Finsupp.induction_linear with
  | zero => exact ⟨0, by simp⟩
  | add u v hu hv =>
    obtain ⟨r, hr⟩ := hu
    obtain ⟨s, hs⟩ := hv
    exact ⟨r + s, by rw [map_add, Finsupp.single_add, hr, hs]⟩
  | single t r => exact ⟨r, by rw [concreteMapChain_single]; rfl⟩

private theorem split_small {n : ℕ} {A B : Set X} (c : ConcreteChain R X n)
    (hc : OnBasis (IsSmallSimplex A B) c) :
    ∃ a b, Within A a ∧ Within B b ∧ a + b = c := by
  classical
  let S := c.support.filter fun s : Sim X n ↦ range s ⊆ A
  let T := c.support.filter fun s : Sim X n ↦ ¬ range s ⊆ A
  refine ⟨∑ s ∈ S, Finsupp.single s (c s), ∑ s ∈ T, Finsupp.single s (c s), ?_, ?_, ?_⟩
  · refine OnBasis.sum fun s hs t ht ↦ ?_
    have : t = s := Finset.mem_singleton.mp (Finsupp.support_single_subset ht)
    subst t
    exact (Finset.mem_filter.mp hs).2
  · refine OnBasis.sum fun s hs t ht ↦ ?_
    have : t = s := Finset.mem_singleton.mp (Finsupp.support_single_subset ht)
    subst t
    obtain ⟨h, h'⟩ := Finset.mem_filter.mp hs
    exact (hc s h).resolve_left h'
  · unfold S T
    rw [Finset.sum_filter_add_sum_filter_not]
    exact c.sum_single

/-- Subdivide a cycle until it is small for a two-set cover, keeping the homology
within the original supporting set. -/
private theorem split_cycle {n : ℕ} {U A B : Set X} (ha : IsOpen A) (hb : IsOpen B)
    (hab : closure U ⊆ A ∪ B) (c : ConcreteChain R X n) (hc : Within U c) (hz : Cycle c) :
    ∃ a b y, Within A a ∧ Within B b ∧ Within U y ∧
      a + b = c + concreteBoundary R X n y := by
  have ht : (A ∪ (closure U)ᶜ) ∪ (B ∪ (closure U)ᶜ) = univ := by
    rw [eq_univ_iff_forall]
    intro x
    by_cases hx : x ∈ closure U
    · exact (hab hx).elim (fun h ↦ Or.inl (Or.inl h)) (fun h ↦ Or.inr (Or.inl h))
    · exact Or.inl (Or.inr hx)
  obtain ⟨k, hk⟩ := exists_sdSingular_pow_small R (ha.union isClosed_closure.isOpen_compl)
    (hb.union isClosed_closure.isOpen_compl) ht c
  let d := (sdSingular R X n ^ k) c
  have hs : OnBasis (IsSmallSimplex A B) d := by
    intro s h
    have hs : range s ⊆ U := (sdSingular_pow_preserves_small R (U := U) (V := U) k
      (fun t ht ↦ Or.inl (hc t ht)) s h).elim id id
    have hh (C : Set X) (h' : range s ⊆ C ∪ (closure U)ᶜ) : range s ⊆ C :=
      fun _ hx ↦ (h' hx).resolve_right (fun hy ↦ hy (subset_closure (hs hx)))
    exact (hk s h).imp (hh _) (hh _)
  obtain ⟨a, b, hA, hB, he⟩ := split_small d hs
  have hy : Within U (homotopySingularIter R X n k c) :=
    fun t ht ↦ (homotopySingularIter_preserves_small R (U := U) (V := U)
      (fun s h ↦ Or.inl (hc s h)) t ht).elim id id
  refine ⟨a, b, _, hA, hB, hy.neg, ?_⟩
  rw [he, map_neg]
  unfold d
  cases n with
  | zero => simp [sdSingular_zero, homotopySingularIter, homotopySingular_zero]
  | succ n =>
    have h := LinearMap.congr_fun (homotopySingularIter_identity R X n k) c
    change concreteBoundary R X n c = 0 at hz
    simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.id_apply,
      hz, map_zero, add_zero] at h
    rw [h]
    abel

/-- For a finite set of possible boundaries, also only finitely many representatives
are needed for the chains with those boundaries. -/
private theorem finite_with_boundary {n : ℕ} {U V : Set X}
    (h : FiniteClasses R (n + 1) U V) {S : Set (ConcreteChain R X n)} (hs : S.Finite) :
    ∃ T : Set (ConcreteChain R X (n + 1)), T.Finite ∧
      ∀ c : ConcreteChain R X (n + 1), Within U c → concreteBoundary R X n c ∈ S →
        ∃ b : ConcreteChain R X (n + 2), Within V b ∧
          c + concreteBoundary R X (n + 1) b ∈ T := by
  classical
  obtain ⟨A, ha, hA⟩ := h
  let P := fun p : ConcreteChain R X n ↦
    ∃ c, Within U c ∧ concreteBoundary R X n c = p
  let r := fun p ↦ if h : P p then h.choose else 0
  refine ⟨(fun z ↦ z.1 + r z.2) '' (A ×ˢ S), (ha.prod hs).image _, ?_⟩
  intro c hc hd
  let p := concreteBoundary R X n c
  have hp : P p := ⟨c, hc, rfl⟩
  have hr : Within U (r p) ∧ concreteBoundary R X n (r p) = p := by
    simpa only [r, dite_eq_left hp] using hp.choose_spec
  have hcy : Cycle (c - r p) := by
    change concreteBoundary R X n _ = 0
    rw [map_sub, hr.2]
    exact sub_self _
  obtain ⟨b, hb, hmem⟩ := hA _ (OnBasis.sub hc hr.1) hcy
  refine ⟨b, hb, ⟨(_, p), ⟨hmem, hd⟩, ?_⟩⟩
  dsimp only
  abel

private theorem glue_zero {U V A B P Q : Set X}
    (ha : IsOpen A) (hb : IsOpen B) (hab : closure U ⊆ A ∪ B)
    (hap : A ⊆ P) (hbq : B ⊆ Q) (huv : U ⊆ V)
    (hp : FiniteClasses R 0 P V) (hq : FiniteClasses R 0 Q V) :
    FiniteClasses R 0 U V := by
  obtain ⟨S, hs, hS⟩ := hp
  obtain ⟨T, ht, hT⟩ := hq
  refine ⟨(fun z ↦ z.1 + z.2) '' (S ×ˢ T), (hs.prod ht).image _, ?_⟩
  intro c hc hz
  obtain ⟨a, b, y, hA, hB, hy, he⟩ := split_cycle ha hb hab c hc hz
  obtain ⟨u, hu, hu'⟩ := hS a (hA.mono hap) trivial
  obtain ⟨v, hv, hv'⟩ := hT b (hB.mono hbq) trivial
  refine ⟨_, OnBasis.add (hy.mono huv) (OnBasis.add hu hv), ⟨(_, _), ⟨hu', hv'⟩, ?_⟩⟩
  dsimp only
  rw [map_add, map_add, add_add_add_comm, he]
  abel

private theorem glue_succ {n : ℕ} {U V A B P Q : Set X}
    (ha : IsOpen A) (hb : IsOpen B) (hab : closure U ⊆ A ∪ B)
    (hap : A ⊆ P) (hbq : B ⊆ Q) (huv : U ⊆ V)
    (hp : FiniteClasses R (n + 1) P V) (hq : FiniteClasses R (n + 1) Q V)
    (hi : FiniteClasses R n (A ∩ B) (P ∩ Q)) :
    FiniteClasses R (n + 1) U V := by
  obtain ⟨F, hf, hF⟩ := hi
  obtain ⟨S, hs, hS⟩ := finite_with_boundary hp hf
  obtain ⟨T, ht, hT⟩ := finite_with_boundary hq (hf.image Neg.neg)
  refine ⟨(fun z ↦ z.1 + z.2) '' (S ×ˢ T), (hs.prod ht).image _, ?_⟩
  intro c hc hz
  obtain ⟨a, b, y, hA, hB, hy, he⟩ := split_cycle ha hb hab c hc hz
  let d := concreteBoundary R X n
  have hsum : d a + d b = 0 := by
    have he' := LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary R X n) y
    change d (concreteBoundary R X (n + 1) y) = 0 at he'
    rw [← map_add, he, map_add, he', add_zero]
    exact hz
  have hda : Within (A ∩ B) (d a) := by
    have h' : Within B (d a) := (eq_neg_of_add_eq_zero_left hsum).symm ▸ hB.boundary.neg
    exact fun t ht ↦ subset_inter (hA.boundary t ht) (h' t ht)
  have hcy : Cycle (d a) := by
    unfold d
    cases n with
    | zero => trivial
    | succ k => exact LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary R X k) a
  obtain ⟨w, hw, hw'⟩ := hF (d a) hda hcy
  obtain ⟨u, hu, hu'⟩ := hS (a + w)
    (OnBasis.add (hA.mono hap) (hw.mono inter_subset_left)) (by rw [map_add]; exact hw')
  have hb' : d (b - w) ∈ Neg.neg '' F := by
    refine ⟨_, hw', ?_⟩
    change -(d a + d w) = d (b - w)
    rw [map_sub, eq_neg_of_add_eq_zero_left hsum]
    abel
  obtain ⟨v, hv, hv'⟩ := hT (b - w)
    (OnBasis.sub (hB.mono hbq) (hw.mono inter_subset_right)) hb'
  refine ⟨_, OnBasis.add (hy.mono huv) (OnBasis.add hu hv), ⟨(_, _), ⟨hu', hv'⟩, ?_⟩⟩
  dsimp only
  rw [map_add, map_add, add_add_add_comm, show a + w + (b - w) = a + b by abel, he]
  abel

private theorem finiteClasses_mono {n : ℕ} {U V W : Set X}
    (h : FiniteClasses R n W V) (hu : U ⊆ W) : FiniteClasses R n U V := by
  obtain ⟨s, hs, h⟩ := h
  exact ⟨s, hs, fun c hc ↦ h c (hc.mono hu)⟩

private theorem finiteClasses_cover [NormalSpace X] (n : ℕ)
    (ih : ∀ m < n, ∀ A B : Set X, IsOpen A → IsOpen B → closure A ⊆ B → FiniteClasses R m A B)
    {ι : Type} (W : ι → Set X) (hw : ∀ i, IsOpen (W i)) {V : Set X}
    (hwv : ∀ i, W i ⊆ V) (hc : ∀ i, FiniteClasses R n (W i) V)
    (s : Finset ι) (U : Set X) (hu : closure U ⊆ ⋃ i ∈ s, W i) :
    FiniteClasses R n U V := by
  classical
  induction s using Finset.induction_on generalizing U with
  | empty =>
    have he : closure U ⊆ ∅ := by simpa using hu
    refine ⟨{0}, finite_singleton 0, fun c h _ ↦ ⟨_, Within.zero R V (n + 1), ?_⟩⟩
    have hz : c = 0 := by
      rw [← Finsupp.support_eq_empty, Finset.eq_empty_iff_forall_notMem]
      intro t ht
      exact he (subset_closure (h t ht (mem_range_self (StdSimplex.single 0))))
    simp [hz]
  | insert i s _ hind =>
    rw [Finset.set_biUnion_insert] at hu
    let T := ⋃ j ∈ s, W j
    have htv : T ⊆ V := iUnion₂_subset fun j _ ↦ hwv j
    have huv := subset_closure.trans (hu.trans (union_subset (hwv i) htv))
    have ht : IsOpen T := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hw j
    have h₁ : closure U \ T ⊆ W i := sdiff_subset_comm.mpr (sdiff_subset_iff.mpr hu)
    obtain ⟨P, hp, hup, hpw⟩ :=
      normal_exists_closure_subset (isClosed_closure.sdiff ht) (hw i) h₁
    obtain ⟨A, ha, hua, hap⟩ :=
      normal_exists_closure_subset (isClosed_closure.sdiff ht) hp hup
    obtain ⟨Q, hq, huq, hqt⟩ :=
      normal_exists_closure_subset (isClosed_closure.sdiff ha) ht (sdiff_subset_comm.mpr hua)
    obtain ⟨B, hb, hub, hbq⟩ :=
      normal_exists_closure_subset (isClosed_closure.sdiff ha) hq huq
    have hP := finiteClasses_mono (hc i) (subset_closure.trans hpw)
    have hQ := hind Q hqt
    have hab := sdiff_subset_iff.mp hub
    cases n with
    | zero =>
      exact glue_zero ha hb hab (subset_closure.trans hap) (subset_closure.trans hbq) huv hP hQ
    | succ m =>
      exact glue_succ ha hb hab (subset_closure.trans hap) (subset_closure.trans hbq) huv hP hQ
        (ih m (by omega) _ _ (ha.inter hb) (hp.inter hq)
          ((closure_inter_subset_inter_closure A B).trans (inter_subset_inter hap hbq)))

/-- Local contractibility formulated using nullhomotopic inclusions of neighborhoods. -/
def LocalContractions (X : Type) [TopologicalSpace X] : Prop :=
  ∀ V : Set X, IsOpen V → ∀ x ∈ V, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
    ∃ i : C(U, V), (∀ y, (i y : X) = y) ∧ i.Nullhomotopic

/-- The finite-class assertion in each degree for compact Hausdorff spaces with
local contractions. The supporting set may depend on the degree. -/
theorem finiteClasses_of_localContractions (R : Type) [Field R] [Finite R]
    [CompactSpace X] [T2Space X] (h : LocalContractions X) (n : ℕ)
    (U V : Set X) (hv : IsOpen V) (huv : closure U ⊆ V) : FiniteClasses R n U V := by
  induction n using Nat.strong_induction_on generalizing U V with
  | ind n ih =>
    choose W hw hx i hi hn using fun x : V ↦ h V hv x x.property
    have hcov : closure U ⊆ ⋃ x : V, W x :=
      fun x h ↦ mem_iUnion.mpr ⟨⟨x, huv h⟩, hx _⟩
    obtain ⟨s, hs⟩ := isClosed_closure.isCompact.elim_finite_subcover W hw hcov
    refine finiteClasses_cover n (fun m hm A B _ ↦ ih m hm A B) W hw ?_
      (fun x ↦ finiteClasses_of_nullhomotopic R (i x) (hi x) (hn x) n) s U hs
    intro x y hy
    have he : (i x ⟨y, hy⟩ : X) = y := hi x _
    exact he ▸ (i x ⟨y, hy⟩).property

/-- Straight segments provide the required local contractions, without any convex
neighborhood hypothesis. -/
theorem localContractions_of_convex {E : Type} [AddCommGroup E] [Module ℝ E]
    [TopologicalSpace E] [ContinuousAdd E] [ContinuousSMul ℝ E] {D : Set E} (hd : Convex ℝ D) :
    LocalContractions D := by
  intro V hv x hx
  let F : unitInterval × D → D := fun p ↦
    ⟨(1 - (p.1 : ℝ)) • (p.2 : E) + (p.1 : ℝ) • (x : E),
      hd p.2.property x.property (sub_nonneg.mpr p.1.property.2) p.1.property.1
        (sub_add_cancel _ _)⟩
  have hf : Continuous F := by unfold F; fun_prop
  have hzero (y : D) : F (0, y) = y := Subtype.ext (by simp [F])
  have hone (y : D) : F (1, y) = x := Subtype.ext (by simp [F])
  have hfx (t : unitInterval) : F (t, x) = x := by
    apply Subtype.ext
    simp [F, ← add_smul]
  have h : univ ×ˢ {x} ⊆ F ⁻¹' V := by
    rintro ⟨t, y⟩ ⟨-, hy : y ∈ ({x} : Set D)⟩
    rw [mem_singleton_iff] at hy
    subst y
    change F (t, x) ∈ V
    rwa [hfx]
  obtain ⟨W, U, -, hu, hw, hux, hsub⟩ := generalized_tube_lemma
    isCompact_univ isCompact_singleton (hv.preimage hf) h
  have hm (t : unitInterval) (y : U) : F (t, y) ∈ V := hsub ⟨hw (mem_univ t), y.property⟩
  let i : C(U, V) := ⟨fun y ↦ ⟨y.val, (hzero y) ▸ hm 0 y⟩, continuous_subtypeVal.subtype_mk _⟩
  refine ⟨U, hu, hux rfl, i, fun _ ↦ rfl, ⟨x, hx⟩, ⟨?_⟩⟩
  exact
    { toFun := fun p ↦ ⟨F (p.1, p.2.val), hm p.1 p.2⟩
      continuous_toFun := by fun_prop
      map_zero_left := fun y ↦ Subtype.ext (hzero y)
      map_one_left := fun y ↦ Subtype.ext (hone y) }

/-- In sufficiently high degrees every cycle supported in the smaller open set
is a boundary in the larger one. The threshold can depend on the open pair. -/
def LocalVanishing (R X : Type) [Field R] [TopologicalSpace X] : Prop :=
  ∀ U V : Set X, IsOpen U → IsOpen V → closure U ⊆ V → ∃ N, ∀ n ≥ N,
    ∀ c : ConcreteChain R X n, Within U c → Cycle c →
      ∃ b : ConcreteChain R X (n + 1), Within V b ∧ concreteBoundary R X n b = c

/-- Combine degreewise finiteness with a bound on the last nonzero degree. -/
theorem localFiniteRank_of_localVanishing [CompactSpace X] [T2Space X] [Finite R]
    (h : LocalContractions X) (hv : LocalVanishing R X) : LocalFiniteRank R X := by
  intro U V hu ho hsub
  obtain ⟨N, hn⟩ := hv U V hu ho hsub
  choose S hs hS using fun n ↦ finiteClasses_of_localContractions R h n U V ho hsub
  let F (n : ℕ) (c : ConcreteChain R X n) : Set (Σ n, Sim X n) :=
    Sigma.mk n '' (c.support : Set (Sim X n))
  let A := ⋃ n ∈ (Finset.range N : Set ℕ), ⋃ c ∈ S n, F n c
  have ha : A.Finite := (Finset.range N).finite_toSet.biUnion fun n _ ↦
    (hs n).biUnion fun c _ ↦ c.support.finite_toSet.image _
  refine ⟨A, ha, ?_⟩
  intro n c hc hz
  by_cases hlt : n < N
  · obtain ⟨b, hb, he⟩ := hS n c hc hz
    exact ⟨b, hb, fun s hs' ↦ mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hlt,
      mem_iUnion₂.mpr ⟨_, he, s, hs', rfl⟩⟩⟩
  · obtain ⟨b, hb, he⟩ := hn n (le_of_not_gt hlt) c hc hz
    exact ⟨-b, hb.neg, by simp [he, OnBasis]⟩

end TopologyByExample.OpenProblems.Schauder
