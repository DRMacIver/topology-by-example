/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionTail
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion

/-!
# Covering dimension and separation for dispersion tails

Restricting a cover to the closed limit copy and lifting it back along
the projection off the apex costs one extra set at each tail point.
Conversely, an apex neighbourhood in any refinement must meet every
tail, so the extra set cannot in general be avoided.

The countable-cover argument extends David R. MacIver's
`Refinements.subpara_of_countable_r0`. Written by Codex (OpenAI, GPT-6)
under the direction of Evgenii Pavlov (@ep599).
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- In a countable space, subparacompactness is equivalent to requiring
each point closure to fit in some member of every open cover. -/
theorem subparacompact_iff_cover_closures {X : Type*} [TopologicalSpace X] [Countable X] :
    SubparacompactSpace X ↔ ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∀ x : X, ∃ u ∈ U, closure {x} ⊆ u := by
  constructor
  · intro h U ho hc x
    obtain ⟨V, hv, hs⟩ := h.refineCover U ho hc
    obtain ⟨n, hn⟩ := hs x
    obtain ⟨v, hm, hx⟩ := Refinements.member (hv n).cover x
    obtain ⟨u, hu, hsub⟩ := (hv n).refines _ hm
    refine ⟨u, hu, fun y hy ↦ hsub ?_⟩
    obtain ⟨w, hw, hyw⟩ := Refinements.member (hv n).cover y
    have hxw := (specializes_iff_mem_closure.mpr hy).mem_open ((hv n).isOpen _ hw) hyw
    rwa [hn (show v ∈ {a ∈ V n | x ∈ a} from ⟨hm, hx⟩) ⟨hw, hxw⟩]
  · intro h
    constructor
    intro U ho hc
    rcases isEmpty_or_nonempty X with he | hn
    · exact ⟨fun _ ↦ U, fun _ ↦ ⟨ho, hc, fun v hv ↦ ⟨v, hv, subset_rfl⟩⟩,
        fun x ↦ isEmptyElim x⟩
    obtain ⟨f, hf⟩ := exists_surjective_nat X
    choose u hu hs using h U ho hc
    let W (x : X) := insert (u x) ((fun v ↦ v \ closure {x}) '' U)
    refine ⟨fun n ↦ W (f n), fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
    · rintro _ (rfl | ⟨v, hv, rfl⟩)
      · exact ho _ (hu _)
      · exact (ho _ hv).sdiff isClosed_closure
    · refine eq_univ_of_forall fun y ↦ mem_sUnion.mpr ?_
      by_cases hy : y ∈ closure {f n}
      · exact ⟨_, Or.inl rfl, hs _ hy⟩
      obtain ⟨v, hv, hyv⟩ := Refinements.member hc y
      exact ⟨_, Or.inr ⟨v, hv, rfl⟩, hyv, hy⟩
    · rintro _ (rfl | ⟨v, hv, rfl⟩)
      · exact ⟨_, hu _, subset_rfl⟩
      · exact ⟨v, hv, sdiff_subset⟩
    · intro x
      obtain ⟨n, rfl⟩ := hf x
      have ht : {v ∈ W (f n) | f n ∈ v} ⊆ {u (f n)} := by
        rintro v ⟨rfl | ⟨w, _, rfl⟩, hv⟩
        · rfl
        · exact (hv.2 (subset_closure rfl)).elim
      exact ⟨n, (subsingleton_singleton.anti ht)⟩

/-- Equivalently, each point closure has a least point in the
specialization preorder. This need not be the original point. -/
theorem subparacompact_iff_least_specialization {X : Type*} [TopologicalSpace X] [Countable X] :
    SubparacompactSpace X ↔ ∀ x : X, ∃ y ∈ closure ({x} : Set X),
      ∀ z ∈ closure ({x} : Set X), z ⤳ y := by
  rw [subparacompact_iff_cover_closures]
  constructor
  · intro h x
    by_contra hn
    let U : Set (Set X) := {W | IsOpen W ∧ ¬ closure ({x} : Set X) ⊆ W}
    have hc : ⋃₀ U = univ := by
      refine eq_univ_of_forall fun y ↦ mem_sUnion.mpr ?_
      by_cases hy : y ∈ closure ({x} : Set X)
      · have hh : ¬ ∀ z ∈ closure ({x} : Set X), z ⤳ y := fun hs ↦ hn ⟨y, hy, hs⟩
        push Not at hh
        obtain ⟨z, hz, hzy⟩ := hh
        exact ⟨(closure ({z} : Set X))ᶜ, ⟨isClosed_closure.isOpen_compl,
          fun hw ↦ hw hz (subset_closure rfl)⟩, mt specializes_iff_mem_closure.mpr hzy⟩
      · exact ⟨(closure ({x} : Set X))ᶜ, ⟨isClosed_closure.isOpen_compl,
          fun hw ↦ hw (subset_closure rfl) (subset_closure rfl)⟩, hy⟩
    obtain ⟨_, hu, hs⟩ := h U (fun _ hw ↦ hw.1) hc x
    exact hu.2 hs
  · intro h U ho hc x
    obtain ⟨y, _, hy⟩ := h x
    obtain ⟨u, hu, hm⟩ := Refinements.member hc y
    exact ⟨u, hu, fun z hz ↦ (hy z hz).mem_open (ho _ hu) hm⟩

namespace DispersionTail

variable {R : Type*} [TopologicalSpace R]

private theorem closed_lim [T1Space R] (r : R) :
    IsClosed ({lim r} : Set (DispersionTail R)) := by
  simpa only [image_singleton] using
    isClosedEmbedding_lim.isClosedMap _ (isClosed_singleton (x := r))

/-- The apex and any particular limit are closed points that cannot be
separated by disjoint open sets. -/
theorem not_collectionwiseHausdorff [Nonempty R] [T1Space R] :
    ¬ CollectionwiseHausdorffSpace (DispersionTail R) := by
  intro h
  let r := Classical.arbitrary R
  let D := ({apex, lim r} : Set (DispersionTail R))
  have hd : IsClosed D := isClosed_singleton_apex.union (closed_lim r)
  have hi : IsDiscrete D := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ (rfl | hx)
    · refine ⟨_, (closed_lim r).isOpen_compl, ?_⟩
      ext x
      simp [D]
      grind
    · rw [mem_singleton_iff] at hx
      subst hx
      refine ⟨_, isClosed_singleton_apex.isOpen_compl, ?_⟩
      ext x
      simp [D]
      grind
  obtain ⟨V, ho, hm, hp⟩ := h.expand D hd hi
  let i : D := ⟨apex, Or.inl rfl⟩
  let j : D := ⟨lim r, Or.inr rfl⟩
  have hne : i ≠ j := fun e ↦ by cases congrArg Subtype.val e
  obtain ⟨A, _, hr, _, k, hk⟩ := (isOpen_iff.mp (ho j)).1 r (hm j)
  exact disjoint_left.mp (hp hne) ((isOpen_iff.mp (ho i)).2 (hm i) r k) (hk r hr k le_rfl)

/-- Countable T₁ bases give subparacompact dispersion tails. A cover
member through the apex contains the closure of every isolated point. -/
theorem subparacompact [Countable R] [T1Space R] : SubparacompactSpace (DispersionTail R) := by
  let code : DispersionTail R → (R × ℕ) ⊕ R ⊕ Unit
    | iso r n => .inl (r, n)
    | lim r => .inr (.inl r)
    | apex => .inr (.inr ())
  have : Countable (DispersionTail R) :=
    (show Function.Injective code by
      intro x y; cases x <;> cases y <;> simp [code]).countable
  apply subparacompact_iff_cover_closures.mpr
  intro U ho hc x
  obtain ⟨v, hv, ha⟩ := Refinements.member hc apex
  cases x with
  | apex =>
    exact ⟨v, hv, by rw [isClosed_singleton_apex.closure_eq]; exact singleton_subset_iff.mpr ha⟩
  | lim r =>
    obtain ⟨w, hw, hl⟩ := Refinements.member hc (lim r)
    exact ⟨w, hw, by rw [(closed_lim r).closure_eq]; exact singleton_subset_iff.mpr hl⟩
  | iso r n =>
    refine ⟨v, hv, ?_⟩
    have he : IsClosed ({apex, iso r n} : Set (DispersionTail R)) := by
      rw [← isOpen_compl_iff]
      have eq : ({apex, iso r n} : Set (DispersionTail R))ᶜ =
          {x | x ≠ apex ∧ x ≠ iso r n} := by ext; simp
      rw [eq]
      exact isOpen_compl_apex_and_iso r n
    exact (closure_minimal (singleton_subset_iff.mpr (Or.inr rfl)) he).trans
      (insert_subset ha (singleton_subset_iff.mpr ((isOpen_iff.mp (ho _ hv)).2 ha r n)))

private def body (R : Type*) : Set (DispersionTail R) := (range lim)ᶜ

omit [TopologicalSpace R] in
private theorem apex_body : (apex : DispersionTail R) ∈ body R := by
  rintro ⟨_, h⟩
  cases h

private theorem body_subset {U : Set (DispersionTail R)} (ho : IsOpen U) (ha : apex ∈ U) :
    body R ⊆ U := by
  intro x hx
  cases x with
  | iso r n => exact (isOpen_iff.mp ho).2 ha r n
  | lim r => exact (hx (mem_range_self _)).elim
  | apex => exact ha

/-- Lift a shrinking from the limit copy. Adding the least neighbourhood
of the apex to one chosen member costs at most one extra overlap. -/
theorem coveringDimLe {n : ℕ} (h : CoveringDimLe R n) :
    CoveringDimLe (DispersionTail R) (n + 1) := by
  classical
  intro m U ho hc
  have hex (x : DispersionTail R) : ∃ i, x ∈ U i := mem_iUnion.mp (hc.symm ▸ mem_univ x)
  obtain ⟨j, hj⟩ := hex apex
  obtain ⟨V, hv, hs, he, hh⟩ := h m (fun i ↦ lim ⁻¹' U i)
    (fun i ↦ (ho i).preimage isClosedEmbedding_lim.continuous)
    (eq_univ_of_forall fun r ↦ mem_iUnion.mpr (hex (lim r)))
  let W (i : Fin m) := (liftSet (V i) ∩ U i) ∪ if i = j then body R else ∅
  refine ⟨W, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · apply ((isOpen_liftSet (hv i)).inter (ho i)).union
    split
    · exact isClosed_range_lim.isOpen_compl
    · exact isOpen_empty
  · apply union_subset inter_subset_right
    split
    · subst i
      exact body_subset (ho j) hj
    · exact empty_subset _
  · apply mem_iUnion.mpr
    by_cases hx : x ∈ body R
    · exact ⟨j, Or.inr (by simpa using hx)⟩
    obtain ⟨r, rfl⟩ := notMem_compl_iff.mp hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm ▸ mem_univ r)
    exact ⟨i, Or.inl ⟨hi, hs i hi⟩⟩
  · have step {r : R} (hl : ∀ i, x ∈ liftSet (V i) → r ∈ V i) :
        {i | x ∈ W i}.ncard ≤ n + 1 + 1 := by
      have sub : {i | x ∈ W i} ⊆ insert j {i | r ∈ V i} := by
        intro i hi
        rcases hi with hi | hi
        · exact Or.inr (hl i hi.1)
        · by_cases hij : i = j
          · exact Or.inl hij
          · simp [hij] at hi
      exact (ncard_le_ncard sub).trans ((ncard_insert_le _ _).trans (Nat.add_le_add_right (hh r) 1))
    cases x with
    | iso r k => exact step (r := r) fun _ hi ↦ hi
    | lim r => exact step (r := r) fun _ hi ↦ hi
    | apex =>
      have sub : {i | apex ∈ W i} ⊆ {j} := by
        intro i hi
        rcases hi with hi | hi
        · exact False.elim hi.1
        · by_contra hj
          simp [show i ≠ j from hj] at hi
      exact (ncard_le_ncard sub).trans (by simp)

/-- Countable normal spaces have dimension at most zero before taking tails. -/
theorem dimAtMostOne [Countable R] [NormalSpace R] : DimAtMostOneSpace (DispersionTail R) :=
  ⟨coveringDimLe (PolishSpaces.coveringDimLe_zero_of_normal_small
    (Cardinal.mk_le_aleph0.trans_lt Cardinal.aleph0_lt_continuum))⟩

/-- In the reverse direction, give the apex its own cover member.
Over each base point a sufficiently late tail point lies in all the
members through the limit and also in the apex member. -/
theorem coveringDimLe_iff (n : ℕ) :
    CoveringDimLe (DispersionTail R) (n + 1) ↔ CoveringDimLe R n := by
  refine ⟨fun h m U hu hc ↦ ?_, coveringDimLe⟩
  let A : Fin (m + 1) → Set (DispersionTail R) :=
    Fin.cases (body R) (fun i ↦ liftSet (U i))
  have ha : ∀ i, IsOpen (A i) := by
    intro i
    cases i using Fin.cases with
    | zero => exact isClosed_range_lim.isOpen_compl
    | succ i => exact isOpen_liftSet (hu i)
  have he : ⋃ i, A i = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases hx : x ∈ body R
    · exact ⟨0, hx⟩
    obtain ⟨r, rfl⟩ := notMem_compl_iff.mp hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ r)
    exact ⟨i.succ, hi⟩
  obtain ⟨V, hv, hs, hcov, hord⟩ := h (m + 1) A ha he
  have hex (x : DispersionTail R) : ∃ i, x ∈ V i := mem_iUnion.mp (hcov.symm ▸ mem_univ x)
  have h₀ : apex ∈ V 0 := by
    obtain ⟨i, hi⟩ := hex apex
    cases i using Fin.cases with
    | zero => exact hi
    | succ i => exact False.elim (hs _ hi)
  refine ⟨fun i ↦ lim ⁻¹' V i.succ,
    fun i ↦ (hv i.succ).preimage isClosedEmbedding_lim.continuous,
    fun i r hr ↦ hs i.succ hr, eq_univ_of_forall fun r ↦ ?_, fun r ↦ ?_⟩
  · obtain ⟨i, hi⟩ := hex (lim r)
    cases i using Fin.cases with
    | zero => exact (hs 0 hi (mem_range_self _)).elim
    | succ i => exact mem_iUnion.mpr ⟨i, hi⟩
  · let I := {i : Fin m | lim r ∈ V i.succ}
    have late (i : Fin m) : ∃ k : ℕ, ∀ j ≥ k, i ∈ I → iso r j ∈ V i.succ := by
      by_cases hi : i ∈ I
      · obtain ⟨W, _, hr, _, k, hk⟩ := (isOpen_iff.mp (hv i.succ)).1 r hi
        exact ⟨k, fun j hj _ ↦ hk r hr j hj⟩
      exact ⟨0, fun _ _ h ↦ (hi h).elim⟩
    choose k hk using late
    let M := Finset.univ.sup k
    have hsub : insert 0 (Fin.succ '' I) ⊆ {i | iso r M ∈ V i} := by
      rintro i (rfl | ⟨j, hj, rfl⟩)
      · exact (isOpen_iff.mp (hv 0)).2 h₀ r M
      · exact hk j M (Finset.le_sup (Finset.mem_univ j)) hj
    have hb := (ncard_le_ncard hsub).trans (hord (iso r M))
    rw [ncard_insert_of_notMem (by simp), ncard_image_of_injective _ (Fin.succ_injective m)] at hb
    exact Nat.le_of_succ_le_succ hb

variable {S : Type*} [TopologicalSpace S]

/-- Apply a map to row labels, leaving the apex and tail levels unchanged. -/
def mapBase (f : R → S) : DispersionTail R → DispersionTail S
  | iso r n => iso (f r) n
  | lim r => lim (f r)
  | apex => apex

/-- Changing row labels along a continuous map is continuous. -/
theorem continuous_mapBase {f : R → S} (hf : Continuous f) : Continuous (mapBase f) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr ⟨fun r hr ↦ ?_, ?_⟩
  · obtain ⟨W, hw, hwf, hl, m, hi⟩ := (isOpen_iff.mp hu).1 (f r) hr
    exact ⟨f ⁻¹' W, hw.preimage hf, hwf, fun z hz ↦ hl _ hz, m,
      fun z hz k hk ↦ hi _ hz k hk⟩
  · exact fun ha r k ↦ (isOpen_iff.mp hu).2 ha (f r) k

private def high (S : Type*) (m : ℕ) : Set (DispersionTail S) :=
  {x | match x with
    | iso _ k => m ≤ k
    | lim _ => True
    | apex => False}

private theorem open_high (m : ℕ) : IsOpen (high S m) := by
  refine isOpen_iff.mpr ⟨?_, fun h ↦ False.elim h⟩
  exact fun _ _ ↦ ⟨univ, isOpen_univ, trivial, fun _ _ ↦ trivial, m, fun _ _ _ h ↦ h⟩

/-- Dispersion tails preserve embeddings. The projection off the apex
pulls back a neighbourhood of the base point, which we truncate at a
single level to obtain a neighbourhood of its limit. -/
theorem isEmbedding_mapBase {f : R → S} (hf : IsEmbedding f) : IsEmbedding (mapBase f) := by
  have hinj : Function.Injective (mapBase f) := by
    intro x y
    cases x <;> cases y <;> simp [mapBase, hf.injective.eq_iff]
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    ((continuous_mapBase hf.continuous).tendsto x).le_comap ?_, hinj⟩
  intro U hu
  obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp hu
  apply Filter.mem_comap.mpr
  cases x with
  | apex =>
    refine ⟨body S, isClosed_range_lim.isOpen_compl.mem_nhds apex_body, ?_⟩
    apply Subset.trans _ (Subset.trans (body_subset ho hx) hs)
    intro y h
    rintro ⟨r, rfl⟩
    exact h ⟨f r, rfl⟩
  | iso r k =>
    exact ⟨_, (isOpen_singleton_iso (f r) k).mem_nhds rfl,
      fun y hy ↦ (show y = iso r k from hinj hy).symm ▸ hs hx⟩
  | lim r =>
    obtain ⟨W, hw, hr, hl, m, hi⟩ := (isOpen_iff.mp ho).1 r hx
    obtain ⟨T, ht, rfl⟩ := hf.isInducing.isOpen_iff.mp hw
    refine ⟨_, ((isOpen_liftSet ht).inter (open_high m)).mem_nhds
      (show mapBase f (lim r) ∈ liftSet T ∩ high S m from ⟨hr, trivial⟩), ?_⟩
    intro y hy
    apply hs
    cases y with
    | apex => exact False.elim hy.1
    | lim z => exact hl z hy.1
    | iso z k => exact hi z hy.1 k hy.2

/-- An embedded copy of the discrete naturals in the base gives a
nonparacompact subspace of the dispersion tail. -/
theorem not_hereditarilyParacompact_of_embedding {f : ℕ → R} (hf : IsEmbedding f) :
    ¬ HereditarilyParacompactSpace (DispersionTail R) := by
  intro h
  have e := (isEmbedding_mapBase hf).toHomeomorph
  exact DispersionTailNat.not_paracompactSpace
    ((Homeomorph.paracompactSpace_iff e).mpr (h.out _))

/-- In particular the compact dispersion tail over the convergent
sequence fails hereditary paracompactness. -/
theorem not_hereditarilyParacompact_onePoint :
    ¬ HereditarilyParacompactSpace (DispersionTail (OnePoint ℕ)) :=
  not_hereditarilyParacompact_of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding

end DispersionTail

end TopologyByExample
