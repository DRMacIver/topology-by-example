/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalDispersion.Series
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Order.Filter.Finite
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.Metrizable.Urysohn

/-!
# Rational compactification from discrete frontiers

Give the quotient of ultrafilters a countable subbasis of opens,
one for each closed side, consisting of the points that avoid that
side. Each cut separates two opens with only countably many points
left over. The principal ultrafilters yield a dense embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.RationalDispersion

/-! ## Ultrafilters indistinguishable by disjoint closed terms

Two ultrafilters correspond to the same point if every pair of
finite closed tests belonging respectively to them intersects.
Separation of disjoint tests by cuts gives transitivity. The tests
of related ultrafilters can all be realized in one ultrafilter.
-/

section

variable {X : Type} [TopologicalSpace X] {U : Series X} {u v w : Ultrafilter X}

@[simp]
theorem term_singleton (U : Series X) (i : Letter) : term U {i} = side U i := by
  simp [term]

theorem term_union (U : Series X) (s t : Term) :
    term U (s ∪ t) = term U s ∩ term U t := by
  ext x
  simp [term, or_imp, forall_and]

theorem term_mem (s : Term) : term U s ∈ u ↔ ∀ i ∈ s, side U i ∈ u :=
  biInter_finset_mem s

/-- Related ultrafilters will give one point of the compactification. -/
def Related (U : Series X) (u v : Ultrafilter X) : Prop :=
  ∀ s t, term U s ∈ u → term U t ∈ v → (term U s ∩ term U t).Nonempty

theorem related_refl (U : Series X) (u : Ultrafilter X) : Related U u u := by
  intro s t hs ht
  exact Ultrafilter.nonempty_of_mem (f := u) (inter_mem hs ht)

theorem Related.symm (h : Related U u v) : Related U v u :=
  fun s t hs ht ↦ (h t s ht hs).mono (by rw [inter_comm])

theorem related_of_sides (h : ∀ i, side U i ∈ u ↔ side U i ∈ v) : Related U u v := by
  intro s t hs ht
  refine related_refl U v s t ?_ ht
  exact (term_mem _).mpr fun i hi ↦ (h i).mp ((term_mem _).mp hs i hi)

theorem Related.meet (h : Related U u v) {s : Term} (hs : term U s ∈ u) {i : Letter}
    (hi : side U i ∈ v) : (term U s ∩ side U i).Nonempty := by
  rw [← term_singleton]
  exact h _ _ hs (by rw [term_singleton]; exact hi)

theorem Related.trans (hc : Controlled U) (h : Related U u v) (h' : Related U v w) :
    Related U u w := by
  intro s t hs ht
  by_contra hn
  obtain ⟨n, k, hsub, hd⟩ := hc.separates s t (disjoint_left.mpr fun x hx hy ↦ hn ⟨x, hx, hy⟩)
  by_cases hv : U n k ∈ v
  · obtain ⟨x, hx, hy⟩ := h'.symm.meet ht
      (show side U (n, k, true) ∈ v from mem_of_superset hv subset_closure)
    exact disjoint_left.mp hd hy hx
  obtain ⟨x, hx, hy⟩ := h.meet hs
    (show side U (n, k, false) ∈ v from Ultrafilter.compl_mem_iff_notMem.mpr hv)
  exact hy (hsub hx)

theorem related_closed (U : Series X) :
    IsClosed {q : Ultrafilter X × Ultrafilter X | Related U q.1 q.2} := by
  apply isOpen_compl_iff.mp
  refine isOpen_iff_mem_nhds.mpr fun q hq ↦ ?_
  change ¬ Related U q.1 q.2 at hq
  unfold Related at hq
  push Not at hq
  obtain ⟨s, t, hs, ht, h⟩ := hq
  have hm := (ultrafilter_isOpen_basic (term U s)).prod (ultrafilter_isOpen_basic (term U t))
  refine mem_of_superset (hm.mem_nhds (show q ∈ _ from ⟨hs, ht⟩)) ?_
  intro p hp hr
  exact (hr s t hp.1 hp.2).ne_empty h

private abbrev Tests (U : Series X) (u : Ultrafilter X) :=
  {s : Term // term U s ∈ u}

private theorem tests_nonempty (U : Series X) (u : Ultrafilter X) : Nonempty (Tests U u) :=
  ⟨⟨∅, (term_mem _).mpr fun _ h ↦ (Finset.notMem_empty _ h).elim⟩⟩

private def combine (a b : Tests U u) : Tests U u :=
  ⟨a.val ∪ b.val, by rw [term_union]; exact inter_mem a.property b.property⟩

theorem Related.common (h : Related U u v) :
    ∃ w : Ultrafilter X, (∀ s, term U s ∈ u → term U s ∈ w) ∧
      (∀ t, term U t ∈ v → term U t ∈ w) := by
  have : Nonempty (Tests U u) := tests_nonempty U u
  have : Nonempty (Tests U v) := tests_nonempty U v
  let A := Tests U u × Tests U v
  let F (a : A) := {w : Ultrafilter X | term U a.1.val ∩ term U a.2.val ∈ w}
  have hf (a : A) : IsClosed (F a) := ultrafilter_isClosed_basic _
  have hd : Directed (· ⊇ ·) F := by
    intro a b
    refine ⟨(combine a.1 b.1, combine a.2 b.2), ?_, ?_⟩
    · intro w hw
      refine mem_of_superset hw ?_
      simp only [combine, term_union]
      exact fun x hx ↦ ⟨hx.1.1, hx.2.1⟩
    intro w hw
    refine mem_of_superset hw ?_
    simp only [combine, term_union]
    exact fun x hx ↦ ⟨hx.1.2, hx.2.2⟩
  have hn (a : A) : (F a).Nonempty := by
    obtain ⟨x, hx⟩ := h _ _ a.1.property a.2.property
    exact ⟨pure x, Ultrafilter.mem_pure.mpr hx⟩
  obtain ⟨w, hw⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    F hd hn (fun a ↦ (hf a).isCompact) hf
  obtain ⟨a, b⟩ := Classical.choice (inferInstance : Nonempty A)
  exact ⟨w, fun s hs ↦ mem_of_superset (mem_iInter.mp hw (⟨s, hs⟩, b)) inter_subset_left,
    fun t ht ↦ mem_of_superset (mem_iInter.mp hw (a, ⟨t, ht⟩)) inter_subset_right⟩

theorem Related.edge (h : Related U u v) (n k : ℕ)
    (hu : closure (U n k) ∈ u) (hv : (U n k)ᶜ ∈ v) :
    ∃ w, Related U u w ∧ frontier (U n k) ∈ w := by
  obtain ⟨w, h₁, h₂⟩ := h.common
  refine ⟨w, fun s t hs ht ↦ related_refl U w s t (h₁ s hs) ht, ?_⟩
  have h₃ := h₁ {(n, k, true)} (by rw [term_singleton]; exact hu)
  have h₄ := h₂ {(n, k, false)} (by rw [term_singleton]; exact hv)
  rw [term_singleton] at h₃ h₄
  exact mem_of_superset (inter_mem h₃ h₄) fun x hx ↦ ⟨hx.1, fun h ↦ hx.2 (interior_subset h)⟩

end

/-! ## Only countably many traces above each frontier

At each stage the closures of all but one cut are pairwise disjoint.
Consequently an ultrafilter has a finite record of positive tests through
any fixed stage. For a free ultrafilter concentrating on an early boundary,
this record determines its answers to every later test as well.
-/

section

variable {X : Type} [TopologicalSpace X] {U : Series X} {u v : Ultrafilter X}

private def Free (u : Ultrafilter X) : Prop := ∀ S : Set X, S.Finite → S ∉ u

private def code (U : Series X) (u : Ultrafilter X) (r : ℕ) : Set Letter :=
  {i | i.1 ≤ r ∧ (if i.2.2 then closure (U i.1 i.2.1) else U i.1 i.2.1) ∈ u}

private theorem finite_code (hc : Controlled U) (u : Ultrafilter X) (r : ℕ) :
    (code U u r).Finite := by
  let T (n : ℕ) := {k : ℕ | closure (U n (k+1)) ∈ u}
  have ht (n) : (T n).Subsingleton := by
    intro i hi j hj
    by_contra h
    obtain ⟨x, hx, hy⟩ := Ultrafilter.nonempty_of_mem (f := u) (inter_mem hi hj)
    exact disjoint_left.mp ((hc.sparse n).apart i j h) hx hy
  let F (n : ℕ) := insert 0 (Nat.succ '' T n)
  have hf (n) : (F n).Finite := ((ht n).finite.image _).insert _
  let S (n : ℕ) := {n} ×ˢ (F n ×ˢ (univ : Set Bool))
  have hs (n) : (S n).Finite := (finite_singleton n).prod ((hf n).prod finite_univ)
  refine ((finite_Iic r).biUnion (fun n _ ↦ hs n)).subset ?_
  rintro ⟨n, k, b⟩ ⟨hn, hx⟩
  refine mem_iUnion₂.mpr ⟨n, hn, rfl, ?_, trivial⟩
  cases k with
  | zero => exact mem_insert _ _
  | succ k =>
    refine Or.inr ⟨k, ?_, rfl⟩
    cases b
    · exact mem_of_superset hx subset_closure
    exact hx

private theorem recover {r : ℕ} (he : code U u r = code U v r) (i : Letter)
    (hi : i.1 ≤ r) : side U i ∈ u ↔ side U i ∈ v := by
  have h := Set.ext_iff.mp he i
  rcases i with ⟨n, k, _ | _⟩
  · change n ≤ r at hi
    change (U n k)ᶜ ∈ u ↔ (U n k)ᶜ ∈ v
    rw [Ultrafilter.compl_mem_iff_notMem, Ultrafilter.compl_mem_iff_notMem]
    exact not_congr ((and_iff_right hi).symm.trans (h.trans (and_iff_right hi)))
  exact (and_iff_right hi).symm.trans (h.trans (and_iff_right hi))

private theorem copied {n k : ℕ} {s : Term} (hu : past U n ∈ u)
    (h₁ : closure (U n k) ∩ past U n ⊆ term U s)
    (h₂ : term U s ∩ past U n ⊆ U n k) :
    (closure (U n k) ∈ u ↔ term U s ∈ u) ∧ (U n k ∈ u ↔ term U s ∈ u) := by
  have h (h : closure (U n k) ∈ u) : term U s ∈ u := mem_of_superset (inter_mem h hu) h₁
  have h' (h : term U s ∈ u) : U n k ∈ u := mem_of_superset (inter_mem h hu) h₂
  exact ⟨⟨h, fun ht ↦ mem_of_superset (h' ht) subset_closure⟩,
    fun ht ↦ h (mem_of_superset ht subset_closure), h'⟩

private theorem agree (hc : Controlled U) (hu : Free u) (hv : Free v)
    {r l : ℕ} (hu' : frontier (U r l) ∈ u) (hv' : frontier (U r l) ∈ v)
    (he : code U u r = code U v r) (i : Letter) : side U i ∈ u ↔ side U i ∈ v := by
  rcases i with ⟨n, k, b⟩
  induction n using Nat.strongRecOn generalizing k b with
  | ind n ih =>
    by_cases hn : n ≤ r
    · exact recover he _ hn
    have hs : frontier (U r l) ⊆ past U n := fun _ hx ↦
      mem_iUnion₂.mpr ⟨r, lt_of_not_ge hn, mem_iUnion.mpr ⟨l, hx⟩⟩
    have pu : past U n ∈ u := mem_of_superset hu' hs
    have pv : past U n ∈ v := mem_of_superset hv' hs
    rcases hc.recorded n k with hf | ⟨s, h, h₁, h₂⟩
    · have hnu : closure (U n k) ∉ u := fun ht ↦ hu _ hf (inter_mem ht pu)
      have hnv : closure (U n k) ∉ v := fun ht ↦ hv _ hf (inter_mem ht pv)
      cases b
      · exact iff_of_true
          (Ultrafilter.compl_mem_iff_notMem.mpr fun hm ↦ hnu (mem_of_superset hm subset_closure))
          (Ultrafilter.compl_mem_iff_notMem.mpr fun hm ↦ hnv (mem_of_superset hm subset_closure))
      exact iff_of_false hnu hnv
    have hterm : term U s ∈ u ↔ term U s ∈ v := by
      change term U s ∈ (u : Filter X) ↔ term U s ∈ (v : Filter X)
      unfold term
      rw [biInter_finset_mem, biInter_finset_mem]
      refine forall_congr' fun i ↦ forall_congr' fun hi ↦ ?_
      exact ih _ (h i hi) _ _
    obtain ⟨hcu, hou⟩ := copied pu h₁ h₂
    obtain ⟨hcv, hov⟩ := copied pv h₁ h₂
    cases b
    · change (U n k)ᶜ ∈ u ↔ (U n k)ᶜ ∈ v
      rw [Ultrafilter.compl_mem_iff_notMem, Ultrafilter.compl_mem_iff_notMem]
      exact not_congr (hou.trans (hterm.trans hov.symm))
    exact hcu.trans (hterm.trans hcv.symm)

theorem Controlled.countable_frontier [SecondCountableTopology X] (hc : Controlled U)
    {Y : Type} (q : Ultrafilter X → Y)
    (hq : ∀ u v, (∀ i, side U i ∈ u ↔ side U i ∈ v) → q u = q v) (r l : ℕ) :
    (q '' {u | frontier (U r l) ∈ u}).Countable := by
  let S := frontier (U r l)
  let T (A : Set Letter) := {y | ∃ u, Free u ∧ S ∈ u ∧ code U u r = A ∧ q u = y}
  have ht (A) : (T A).Subsingleton := by
    rintro _ ⟨u, hu, hu', he, rfl⟩ _ ⟨v, hv, hv', he', rfl⟩
    exact hq _ _ (agree hc hu hv hu' hv' (he.trans he'.symm))
  have hs : S.Countable :=
    (hc.sparse r).edges.countable.mono (subset_iUnion (fun k ↦ frontier (U r k)) l)
  have hf : {A : Set Letter | A.Finite}.Countable := Set.Countable.ofPred_finite
  refine ((hs.image fun x ↦ q (pure x)).union
    (hf.biUnion (fun A _ ↦ (ht A).countable))).mono ?_
  rintro _ ⟨u, hu, rfl⟩
  by_cases h : Free u
  · exact Or.inr (mem_iUnion₂.mpr ⟨_, finite_code hc u r, u, h, hu, rfl, rfl⟩)
  unfold Free at h
  push Not at h
  obtain ⟨A, hA, ha⟩ := h
  obtain ⟨x, _, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem hA ha
  exact Or.inl ⟨x, Ultrafilter.mem_pure.mp hu, rfl⟩

end

/-- Any two distinct points can be separated by a countable set. -/
def CountableSeparators (X : Type) [TopologicalSpace X] : Prop :=
  ∀ x y : X, x ≠ y → ∃ C U V : Set X, C.Countable ∧ IsOpen U ∧ IsOpen V ∧
    Disjoint U V ∧ x ∈ U ∧ y ∈ V ∧ U ∪ V = Cᶜ

variable {X : Type} [TopologicalSpace X]

namespace Controlled

variable {U : Series X} (h : Controlled U)

/-- Equivalence of ultrafilters that cannot be separated by disjoint terms. -/
def indistinguishable : Setoid (Ultrafilter X) where
  r := Related U
  iseqv := ⟨related_refl U, fun h₁ ↦ h₁.symm, fun h₁ h₂ ↦ Related.trans h h₁ h₂⟩

/-- The compactification associated to this system of cuts. -/
def Hull : Type := Quotient h.indistinguishable

/-- The point represented by an ultrafilter. -/
def point (u : Ultrafilter X) : h.Hull := Quotient.mk h.indistinguishable u

theorem point_onto : Surjective h.point := Quotient.mk_surjective

theorem point_eq {u v : Ultrafilter X} : h.point u = h.point v ↔ Related U u v :=
  Quotient.eq

/-- Open set of points missing the specified side. -/
def region (i : Letter) : Set h.Hull := (h.point '' {u | side U i ∈ u})ᶜ

instance : TopologicalSpace h.Hull := generateFrom (range h.region)

instance : SecondCountableTopology h.Hull :=
  ⟨⟨range h.region, countable_range _, rfl⟩⟩

theorem region_open (i : Letter) : IsOpen (h.region i) :=
  isOpen_generateFrom_of_mem (mem_range_self i)

theorem point_continuous : Continuous h.point := by
  refine continuous_generateFrom_iff.mpr ?_
  rintro _ ⟨i, rfl⟩
  have he : h.point ⁻¹' h.region i =
      (Prod.fst '' ({q : Ultrafilter X × Ultrafilter X | Related U q.1 q.2} ∩
        Prod.snd ⁻¹' {u | side U i ∈ u}))ᶜ := by
    ext u
    apply not_congr
    constructor
    · rintro ⟨v, hv, he⟩
      exact ⟨(u, v), ⟨h.point_eq.mp he.symm, hv⟩, rfl⟩
    rintro ⟨⟨u, v⟩, ⟨hr, hv⟩, rfl⟩
    exact ⟨v, hv, (h.point_eq.mpr hr).symm⟩
  rw [he]
  exact (isClosedMap_fst_of_compactSpace _ ((related_closed U).inter
    ((ultrafilter_isClosed_basic _).preimage continuous_snd))).isOpen_compl

instance : CompactSpace h.Hull := h.point_onto.compactSpace h.point_continuous

theorem regions_disjoint (n k : ℕ) :
    Disjoint (h.region (n, k, false)) (h.region (n, k, true)) := by
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  obtain ⟨u, rfl⟩ := h.point_onto x
  by_cases hu : U n k ∈ u
  · exact hy ⟨u, mem_of_superset hu subset_closure, rfl⟩
  exact hx ⟨u, Ultrafilter.compl_mem_iff_notMem.mpr hu, rfl⟩

theorem in_region {u : Ultrafilter X} {s : Term} (hu : term U s ∈ u) {i : Letter}
    (hd : Disjoint (term U s) (side U i)) : h.point u ∈ h.region i := by
  rintro ⟨v, hv, he⟩
  obtain ⟨x, hx, hy⟩ := (h.point_eq.mp he.symm).meet hu hv
  exact disjoint_left.mp hd hx hy

theorem distinguish {x y : h.Hull} (hne : x ≠ y) :
    ∃ n k, x ∈ h.region (n, k, false) ∧ y ∈ h.region (n, k, true) := by
  obtain ⟨u, rfl⟩ := h.point_onto x
  obtain ⟨v, rfl⟩ := h.point_onto y
  rw [Ne, h.point_eq, Related] at hne
  push Not at hne
  obtain ⟨s, t, hs, ht, hd⟩ := hne
  obtain ⟨n, k, hsub, he⟩ := h.separates s t (disjoint_iff_inter_eq_empty.mpr hd)
  exact ⟨n, k, h.in_region hs (disjoint_left.mpr fun _ ha hb ↦ hb (hsub ha)),
    h.in_region ht he.symm⟩

instance : T2Space h.Hull where
  t2 _ _ hne := by
    obtain ⟨n, k, hn, hk⟩ := h.distinguish hne
    exact ⟨_, _, h.region_open _, h.region_open _, hn, hk, h.regions_disjoint n k⟩


/-- The canonical map into the compactification. -/
def embed : X → h.Hull := h.point ∘ pure

theorem embed_dense : DenseRange h.embed :=
  h.point_onto.denseRange.comp denseRange_pure h.point_continuous

theorem embed_region (i : Letter) : h.embed ⁻¹' h.region i = (side U i)ᶜ := by
  ext x
  constructor
  · exact fun hx he ↦ hx ⟨pure x, Ultrafilter.mem_pure.mpr he, rfl⟩
  intro hx
  obtain ⟨n, k, hx', hs⟩ := h.refines x _ ((side_closed h.sparse i).isOpen_compl.mem_nhds hx)
  refine h.in_region (s := {(n, k, true)}) ?_ ?_
  · rw [term_singleton]
    exact Ultrafilter.mem_pure.mpr (subset_closure hx')
  rw [term_singleton]
  exact disjoint_left.mpr fun _ hy hy' ↦ hs hy hy'

theorem embedding [T1Space X] : IsEmbedding h.embed := by
  have he : Continuous h.embed := by
    refine continuous_generateFrom_iff.mpr ?_
    rintro _ ⟨i, rfl⟩
    rw [h.embed_region]
    exact (side_closed h.sparse i).isOpen_compl
  apply isEmbedding_iff_isInducing.mpr
  refine isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (map_le_iff_le_comap.mp (he.continuousAt (x := x))) ?_
  intro S hs
  obtain ⟨n, k, hx, hsub⟩ := h.refines x S hs
  have hpre : h.embed ⁻¹' h.region (n, k, false) = U n k := by
    rw [h.embed_region]
    exact compl_compl _
  refine mem_of_superset (preimage_mem_comap ((h.region_open (n, k, false)).mem_nhds ?_)) ?_
  · exact show x ∈ h.embed ⁻¹' h.region (n, k, false) from hpre.symm ▸ hx
  rw [hpre]
  exact subset_closure.trans hsub

theorem countable_separators [SecondCountableTopology X] : CountableSeparators h.Hull := by
  intro x y hne
  obtain ⟨n, k, hx, hy⟩ := h.distinguish hne
  let A := h.region (n, k, false)
  let B := h.region (n, k, true)
  refine ⟨(A ∪ B)ᶜ, A, B, ?_, h.region_open _, h.region_open _,
    h.regions_disjoint n k, hx, hy, (compl_compl _).symm⟩
  have hq : ∀ u v, (∀ i, side U i ∈ u ↔ side U i ∈ v) → h.point u = h.point v :=
    fun _ _ he ↦ h.point_eq.mpr (related_of_sides he)
  refine (h.countable_frontier h.point hq n k).mono ?_
  intro z hz
  have h₁ : z ∈ h.point '' {u | side U (n, k, true) ∈ u} :=
    Classical.byContradiction fun h ↦ hz (Or.inr h)
  have h₂ : z ∈ h.point '' {u | side U (n, k, false) ∈ u} :=
    Classical.byContradiction fun h ↦ hz (Or.inl h)
  obtain ⟨u, hu, rfl⟩ := h₁
  obtain ⟨v, hv, he⟩ := h₂
  obtain ⟨w, hw, hf⟩ := (h.point_eq.mp he.symm).edge n k hu hv
  exact ⟨w, hf, (h.point_eq.mpr hw).symm⟩

end Controlled

/-- A nonempty second countable T₁ space with a basis of arbitrarily small
neighbourhoods with discrete frontiers admits a metrizable compactification
in which any two points are separated by a countable set. -/
theorem Rim.compactification [T1Space X] [SecondCountableTopology X] [Nonempty X]
    (hr : Rim X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y), IsEmbedding e ∧ DenseRange e ∧
      CompactSpace Y ∧ T2Space Y ∧ MetrizableSpace Y ∧ CountableSeparators Y := by
  obtain ⟨_, h⟩ := hr.exists_controlled
  exact ⟨h.Hull, inferInstance, h.embed, h.embedding, h.embed_dense, inferInstance,
    inferInstance, inferInstance, h.countable_separators⟩

end TopologyByExample.RationalDispersion
