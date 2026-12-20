/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Data.Finset.Powerset
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# An α₃ space which fails α₂

View finite subsets of the naturals as strictly increasing words. A set of
words converges to the root precisely when it meets every branch finitely.
To amalgamate infinitely many rows, take a cluster point of their respective
cluster points in Cantor space. Thin the selected rows to approach this
point while missing its branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter Function

namespace TopologyByExample.Alpha.Tree

/-- All finite initial segments of the increasing enumeration of a set. -/
def branch (x : Set ℕ) : Set (Finset ℕ) :=
  {d | ∀ k ∈ d, ∀ j ≤ k, j ∈ d ↔ j ∈ x}

/-- Sets meeting every branch in only finitely many nodes. -/
def Admissible (A : Set (Finset ℕ)) : Prop :=
  ∀ x, (A ∩ branch x).Finite

/-- The tree of increasing words with the branch topology at the root. -/
def Point := Finset ℕ

/-- Root neighbourhoods almost cover all admissible sets. Other points are isolated. -/
@[instance_reducible] def tree : TopologicalSpace (Finset ℕ) where
  IsOpen U := (∅ : Finset ℕ) ∈ U → ∀ A, Admissible A → (A \ U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv h A ha := by
    rw [sdiff_inter]
    exact (hu h.1 A ha).union (hv h.2 A ha)
  isOpen_sUnion S hs h A ha := by
    obtain ⟨U, hu, hx⟩ := h
    exact (hs U hu hx A ha).subset (sdiff_subset_sdiff Subset.rfl (subset_sUnion_of_mem hu))

instance : TopologicalSpace Point := tree
instance : Countable Point := inferInstanceAs (Countable (Finset ℕ))
instance : Nonempty Point := ⟨(∅ : Finset ℕ)⟩
instance : Nontrivial Point := inferInstanceAs (Nontrivial (Finset ℕ))

/-- The convergence criterion at the empty word. -/
theorem converges_iff (A : Set (Finset ℕ)) :
    @Converges Point _ (∅ : Finset ℕ) A ↔ Admissible A := by
  let := tree
  change @Converges (Finset ℕ) tree ∅ A ↔ Admissible A
  constructor
  · intro hc x
    let U : Set (Finset ℕ) := insert (∅ : Finset ℕ) (branch x)ᶜ
    have ho : IsOpen U := by
      intro _ S hs
      exact (hs x).subset fun _ hx ↦
        ⟨hx.1, Classical.byContradiction fun hn ↦ hx.2 (Or.inr hn)⟩
    apply ((hc U (ho.mem_nhds (mem_insert _ _))).insert (∅ : Finset ℕ)).subset
    intro d hd
    rw [mem_insert_iff]
    exact or_iff_not_imp_left.mpr fun hn ↦
      ⟨hd.1, fun hu ↦ (mem_insert_iff.mp hu).elim hn (fun h ↦ h hd.2)⟩
  · intro ha U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact (ho hx A ha).subset (sdiff_subset_sdiff Subset.rfl hv)

private def limit (f : ℕ → Set ℕ) : Set ℕ :=
  {j | {i | j ∈ f i} ∈ hyperfilter ℕ}

private theorem agree (f : ℕ → Set ℕ) (N : ℕ) :
    ∀ᶠ i in (hyperfilter ℕ).toFilter, ∀ j < N, j ∈ f i ↔ j ∈ limit f := by
  refine (eventually_all_finite (finite_Iio N)
    (p := fun j i ↦ j ∈ f i ↔ j ∈ limit f)).mpr ?_
  intro j _
  by_cases hj : j ∈ limit f
  · have h : ∀ᶠ i in (hyperfilter ℕ).toFilter, j ∈ f i := hj
    exact h.mono fun _ hi ↦ iff_of_true hi hj
  · have h : ∀ᶠ i in (hyperfilter ℕ).toFilter, j ∉ f i :=
      Ultrafilter.compl_mem_iff_notMem.mpr hj
    exact h.mono fun _ hi ↦ iff_of_false hi hj

private def Near (x : Set ℕ) (N : ℕ) : Set (Finset ℕ) :=
  {d | (∃ k ∈ d, N ≤ k) ∧ ∀ j < N, j ∈ d ↔ j ∈ x}

private theorem cluster {S : Set (Finset ℕ)} (hs : S.Infinite) :
    ∃ x, ∀ N, (S ∩ Near x N).Infinite := by
  let f : ℕ → Finset ℕ := fun i ↦ (hs.natEmbedding S i).val
  have hi : Injective f := fun _ _ h ↦ (hs.natEmbedding S).injective (Subtype.ext h)
  let g : ℕ → Set ℕ := fun i ↦ f i
  refine ⟨limit g, fun N hf ↦ ?_⟩
  have hshort := ((Finset.range N).powerset.finite_toSet.preimage hi.injOn).compl_mem_hyperfilter
  have hrare := (hf.preimage hi.injOn).compl_mem_hyperfilter
  obtain ⟨i, hmatch, hlen, hbad⟩ :=
    ((agree g N).and (Filter.Eventually.and hshort hrare)).exists
  refine hbad ⟨(hs.natEmbedding S i).property, ?_, hmatch⟩
  by_contra! h
  exact hlen (Finset.mem_powerset.mpr fun j hj ↦ Finset.mem_range.mpr (h j hj))

private theorem amalgamate (s : ℕ → Set (Finset ℕ))
    (hs : ∀ i, (s i).Infinite) (ha : ∀ i, Admissible (s i)) :
    ∃ A ⊆ ⋃ n, s n, A.Infinite ∧ Admissible A ∧ Captures s A .three := by
  choose f hf using fun i ↦ cluster (hs i)
  let x := limit f
  have hex (N : ℕ) : ∃ i ≥ N, ((s i ∩ Near x N) \ branch x).Infinite := by
    obtain ⟨i, hmatch, hi⟩ :=
      ((agree f N).and ((eventually_ge_atTop N).filter_mono Nat.hyperfilter_le_atTop)).exists
    refine ⟨i, hi, ((hf i N).sdiff (ha i x)).mono ?_⟩
    rintro d ⟨⟨hd, hk, he⟩, hn⟩
    exact ⟨⟨hd, hk, fun j hj ↦ (he j hj).trans (hmatch j hj)⟩, fun h ↦ hn ⟨hd, h⟩⟩
  choose i hi ht using hex
  let T := fun n ↦ (s (i n) ∩ Near x n) \ branch x
  let A := ⋃ n, T n
  refine ⟨A, ?_, (ht 0).mono (subset_iUnion T 0), ?_, ?_⟩
  · exact iUnion_subset fun n d hd ↦ mem_iUnion.mpr ⟨i n, hd.1.1⟩
  · intro y
    by_cases hy : y = x
    · subst y
      apply (finite_empty : (∅ : Set (Finset ℕ)).Finite).subset
      rintro d ⟨hd, hy⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp hd
      exact False.elim (hn.2 hy)
    obtain ⟨j, hj⟩ : ∃ j, ¬(j ∈ y ↔ j ∈ x) := not_forall.mp (fun h ↦ hy (Set.ext h))
    refine ((finite_Iic j).biUnion (t := fun n ↦ s (i n) ∩ branch y)
      fun n _ ↦ ha (i n) y).subset ?_
    rintro d ⟨hd, hy'⟩
    obtain ⟨n, ⟨hs', ⟨k, hk, hnk⟩, he⟩, _⟩ := mem_iUnion.mp hd
    exact mem_iUnion₂.mpr ⟨n, le_of_not_gt fun hjn ↦ hj
      ((hy' k hk j (hjn.le.trans hnk)).symm.trans (he j hjn)), hs', hy'⟩
  · intro h
    obtain ⟨m, hm⟩ := h.bddAbove
    have hhit : (s (i (m + 1)) ∩ A).Infinite :=
      (ht (m + 1)).mono fun d (hd : d ∈ T (m + 1)) ↦
        ⟨hd.1.1, mem_iUnion.mpr ⟨m + 1, hd⟩⟩
    exact (Nat.not_succ_le_self m) ((hi (m + 1)).trans (hm hhit))

/-- Infinitely many rows can be captured infinitely often. -/
theorem positive : Space .three Point := by
  let := tree
  change @Space .three (Finset ℕ) tree
  constructor
  intro x s hs _
  by_cases hx : x = (∅ : Finset ℕ)
  · subst x
    obtain ⟨A, ha, hi, hu, hc⟩ := amalgamate s (fun i ↦ (hs i).2.1)
      (fun i ↦ (converges_iff _).mp (hs i).2.2)
    exact ⟨A, ha, to_countable _, hi, (converges_iff _).mpr hu, hc⟩
  · have ho : IsOpen {x} := fun hn ↦ False.elim (hx (Eq.symm hn))
    have hf := (hs 0).2.2 {x} (ho.mem_nhds (mem_singleton x))
    exact False.elim ((hs 0).2.1 (hf.of_sdiff (finite_singleton _)))

private def children (d : Finset ℕ) : Set (Finset ℕ) :=
  {e | ∃ k, (∀ j ∈ d, j < k) ∧ e = insert k d}

private theorem children_infinite (d : Finset ℕ) : (children d).Infinite := by
  obtain ⟨m, hm⟩ := d.finite_toSet.bddAbove
  have hb (n) (j) (hj : j ∈ d) : j < m + 1 + n :=
    (Nat.lt_succ_of_le (hm hj)).trans_le (Nat.le_add_right _ _)
  let f : ℕ → Finset ℕ := fun n ↦ insert (m + 1 + n) d
  have hi : Injective f := by
    intro i j h
    have hmem : m + 1 + i ∈ f j := h ▸ Finset.mem_insert_self _ _
    exact Nat.add_left_cancel ((Finset.mem_insert.mp hmem).resolve_right fun hd ↦
      lt_irrefl _ (hb i _ hd))
  exact (infinite_range_of_injective hi).mono (by rintro _ ⟨n, rfl⟩; exact ⟨_, hb n, rfl⟩)

private theorem children_admissible (d : Finset ℕ) : Admissible (children d) := by
  intro x
  apply Set.Subsingleton.finite
  rintro _ ⟨⟨k, hk, rfl⟩, hx⟩ _ ⟨⟨l, hl, rfl⟩, hy⟩
  have h1 := (hx k (Finset.mem_insert_self _ _) k le_rfl).mp (Finset.mem_insert_self _ _)
  have h2 := (hy l (Finset.mem_insert_self _ _) l le_rfl).mp (Finset.mem_insert_self _ _)
  rcases lt_trichotomy k l with h | h | h
  · have hd := (hy l (Finset.mem_insert_self _ _) k h.le).mpr h1
    exact False.elim (lt_irrefl _ (hk _ ((Finset.mem_insert.mp hd).resolve_left h.ne)))
  · rw [h]
  · have hd := (hx k (Finset.mem_insert_self _ _) l h.le).mpr h2
    exact False.elim (lt_irrefl _ (hl _ ((Finset.mem_insert.mp hd).resolve_left h.ne)))

private theorem no_chain {A : Set (Finset ℕ)} (ha : Admissible A)
    (hc : ∀ d, (children d ∩ A).Nonempty) : False := by
  choose e he using hc
  let d : ℕ → Finset ℕ := fun n ↦ Nat.rec (motive := fun _ ↦ Finset ℕ) ∅ (fun _ ↦ e) n
  have hstep (n) : d (n + 1) ∈ children (d n) ∩ A := he (d n)
  have hmono : StrictMono d := by
    apply strictMono_nat_of_lt_succ
    intro n
    obtain ⟨k, hk, heq⟩ := (hstep n).1
    rw [heq]
    exact Finset.ssubset_insert (fun h ↦ lt_irrefl _ (hk k h))
  let f : ℕ → Set ℕ := fun n ↦ d n
  have hbranch (n) : d n ∈ branch (limit f) := by
    intro k hk j hj
    have stable (m) (hm : n ≤ m) : j ∈ d n ↔ j ∈ d m := by
      induction m, hm using Nat.le_induction with
      | base => rfl
      | succ m hm ih =>
        obtain ⟨l, hl, heq⟩ := (hstep m).1
        have hlt := hj.trans_lt (hl k (hmono.monotone hm hk))
        rw [heq, Finset.mem_insert, or_iff_right hlt.ne]
        exact ih
    obtain ⟨m, hmatch, hm⟩ :=
      ((agree f (j + 1)).and ((eventually_ge_atTop n).filter_mono Nat.hyperfilter_le_atTop)).exists
    exact (stable m hm).trans (hmatch j (Nat.lt_succ_self _))
  have hi : Injective (fun n ↦ d (n + 1)) :=
    fun _ _ h ↦ Nat.succ.inj (hmono.injective h)
  apply (infinite_range_of_injective hi)
  refine (ha (limit f)).subset ?_
  rintro _ ⟨n, rfl⟩
  exact ⟨(hstep n).2, hbranch (n + 1)⟩

/-- Meeting every set of immediate successors forces an infinite branch. -/
theorem negative : ¬Space .two Point := by
  let := tree
  change ¬@Space .two (Finset ℕ) tree
  intro h
  obtain ⟨u, hu⟩ := exists_surjective_nat (Finset ℕ)
  obtain ⟨A, _, _, _, ht, hc⟩ := h.out (∅ : Finset ℕ) (children ∘ u)
    (fun i ↦ ⟨to_countable _, children_infinite _, (converges_iff _).mpr
      (children_admissible _)⟩) (by simp)
  apply no_chain ((converges_iff _).mp ht)
  intro d
  obtain ⟨i, rfl⟩ := hu d
  exact (hc i).nonempty

end TopologyByExample.Alpha.Tree
