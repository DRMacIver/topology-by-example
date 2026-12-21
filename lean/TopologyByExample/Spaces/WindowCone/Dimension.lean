/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WindowCone.Cone
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.OrderedBound
import Mathlib.Topology.Instances.Irrational

/-!
# Finite covering dimension for a cone with part of the top removed

Shrink horizontally on each slice. The shrinking persists over a strip
by compactness of the base below height one. Two disjoint families of
strips suffice, by using rational and irrational endpoints separately.
One further horizontal shrinking covers the remaining part of the top.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.WindowCone

open UniformCone

/-- Trim an interval cover to disjoint open sets, at the cost of possibly
losing endpoints from a prescribed dense set. -/
private theorem trim {ι : Type} (A : ι → Set ℝ)
    (ho : ∀ i, IsOpen (A i)) (hc : Ioo 0 1 ⊆ ⋃ i, A i)
    (P : ℝ → Prop) (hp : ∀ a b : ℝ, a < b → ∃ x, P x ∧ a < x ∧ x < b) :
    ∃ G : ℕ → Set ℝ, ∃ f : ℕ → ι, (∀ n, IsOpen (G n)) ∧
      (∀ n, G n ⊆ A (f n)) ∧ Pairwise (fun i j ↦ Disjoint (G i) (G j)) ∧
      ∀ t ∈ Ioo (0 : ℝ) 1, ¬ P t → ∃ n, t ∈ G n := by
  classical
  have intervals (t : Ioo (0 : ℝ) 1) :
      ∃ (a b : ℝ) (i : ι), P a ∧ P b ∧ t.val ∈ Ioo a b ∧ Ioo a b ⊆ A i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc t.property)
    obtain ⟨u, v, ⟨hu, hv⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp ((ho i).mem_nhds hi)
    obtain ⟨a, ha, hua, hat⟩ := hp _ _ hu
    obtain ⟨b, hb, htb, hbv⟩ := hp _ _ hv
    exact ⟨a, b, i, ha, hb, ⟨hat, htb⟩, (Ioo_subset_Ioo hua.le hbv.le).trans hs⟩
  choose a b i ha hb ht hs using intervals
  have : Nonempty (Ioo (0 : ℝ) 1) := (nonempty_Ioo.mpr zero_lt_one).to_subtype
  obtain ⟨g, hg⟩ :=
    (HereditarilyLindelofSpace.isLindelof (Ioo (0 : ℝ) 1)).indexed_countable_subcover
      (fun j ↦ Ioo (a j) (b j)) (fun _ ↦ isOpen_Ioo) (fun t h ↦ mem_iUnion.mpr ⟨⟨t, h⟩, ht _⟩)
  let G (n : ℕ) := Ioo (a (g n)) (b (g n)) \ ⋃ k ∈ Iio n, Icc (a (g k)) (b (g k))
  have excl {m n : ℕ} (h : m < n) : Disjoint (G m) (G n) :=
    disjoint_left.mpr fun _ hm hn ↦ hn.2 (mem_iUnion₂.mpr ⟨m, h, Ioo_subset_Icc_self hm.1⟩)
  refine ⟨G, fun n ↦ i (g n), fun n ↦ isOpen_Ioo.sdiff
    ((finite_Iio n).isClosed_biUnion fun _ _ ↦ isClosed_Icc),
    fun n ↦ sdiff_subset.trans (hs (g n)), fun m n h ↦
      (lt_or_gt_of_ne h).elim excl (fun e ↦ (excl e).symm), ?_⟩
  intro t ht' hpt
  have hx : ∃ n, t ∈ Ioo (a (g n)) (b (g n)) := mem_iUnion.mp (hg ht')
  refine ⟨Nat.find hx, Nat.find_spec hx, ?_⟩
  intro he
  obtain ⟨k, hk, hk₁, hk₂⟩ := mem_iUnion₂.mp he
  exact Nat.find_min hx hk
    ⟨hk₁.lt_of_ne (fun e ↦ hpt (e ▸ ha _)), hk₂.lt_of_ne (fun e ↦ hpt (e.symm ▸ hb _))⟩

variable {L : Type} [TopologicalSpace L] [GeneralizedOrderedSpace L] {m : ℕ}
  {U : Fin m → Set (L × ConeHeight)}

/-- Extend a shrinking on a horizontal section vertically, keeping each
member inside its original open set. -/
private theorem horizontal (hu : ∀ i, IsOpen (U i)) {S : Set L} (hs : IsOpen S)
    (t : ConeHeight) (hc : ∀ x ∈ S, ∃ i, (x, t) ∈ U i) :
    ∃ V : Fin m → Set (L × ConeHeight), (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      (∀ z, {i | z ∈ V i}.ncard ≤ 2) ∧ ∀ x ∈ S, ∃ i, (x, t) ∈ V i := by
  have : GeneralizedOrderedSpace S := generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  obtain ⟨A, ho, ha, he, hn⟩ := (GeneralizedOrderedSpace.dimAtMostOne (X := S)).out m
    (fun i ↦ {x : S | (x.val, t) ∈ U i})
    (fun i ↦ (hu i).preimage (continuous_subtypeVal.prodMk continuous_const))
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hc x x.property))
  let V := fun i ↦ U i ∩ Prod.fst ⁻¹' (Subtype.val '' A i)
  refine ⟨V, fun i ↦ (hu i).inter ((hs.isOpenMap_subtypeVal _ (ho i)).preimage continuous_fst),
    fun _ ↦ inter_subset_left, ?_, ?_⟩
  · rintro ⟨x, r⟩
    by_cases hx : x ∈ S
    · refine (ncard_le_ncard ?_).trans (hn ⟨x, hx⟩)
      rintro i ⟨_, ⟨y, hy⟩, hi, heq⟩
      exact (show (⟨y, hy⟩ : S) = ⟨x, hx⟩ from Subtype.ext heq) ▸ hi
    · have h : {i | (x, r) ∈ V i} = ∅ := eq_empty_of_forall_notMem fun i hi ↦ by
        obtain ⟨y, _, heq⟩ := hi.2
        exact hx ((show y.val = x from heq) ▸ y.property)
      rw [h, ncard_empty]
      exact Nat.zero_le _
  · intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show (⟨x, hx⟩ : S) ∈ ⋃ i, A i by rw [he]; trivial)
    exact ⟨i, ha i hi, ⟨_, hi, rfl⟩⟩

variable [CompactSpace L]

private theorem band (hu : ∀ i, IsOpen (U i)) (t : ConeHeight) (hc : ∀ x, ∃ i, (x, t) ∈ U i) :
    ∃ (A : Set ℝ) (V : Fin m → Set (L × ConeHeight)), IsOpen A ∧ t.val ∈ A ∧
      (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧ (∀ z, {i | z ∈ V i}.ncard ≤ 2) ∧
      ∀ (x : L) (r : ConeHeight), r.val ∈ A → ∃ i, (x, r) ∈ V i := by
  obtain ⟨V, ho, hs, hn, hv⟩ := horizontal hu isOpen_univ t (fun x _ ↦ hc x)
  obtain ⟨a, b, _, hb, ha, ht, hab⟩ := generalized_tube_lemma isCompact_univ
    (isCompact_singleton (x := t)) (isOpen_iUnion ho) (by
      rintro ⟨x, y⟩ ⟨hx, hy⟩
      have : y = t := hy
      subst y
      exact mem_iUnion.mpr (hv x hx))
  obtain ⟨A, hA, rfl⟩ := isOpen_induced_iff.mp hb
  exact ⟨A, V, hA, ht rfl, ho, hs, hn, fun x _ hr ↦
    mem_iUnion.mp (hab ⟨ha (mem_univ x), hr⟩)⟩

private theorem layer (hu : ∀ i, IsOpen (U i))
    (hc : ∀ (x : L) (r : ConeHeight), r.val < 1 → ∃ i, (x, r) ∈ U i)
    (P : ℝ → Prop) (hp : ∀ a b : ℝ, a < b → ∃ x, P x ∧ a < x ∧ x < b) :
    ∃ V : Fin m → Set (L × ConeHeight), (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      (∀ z, {i | z ∈ V i}.ncard ≤ 2) ∧
      ∀ (x : L) (r : ConeHeight), r.val < 1 → ¬ P r.val → ∃ i, (x, r) ∈ V i := by
  choose A V ho ht hv hs hn hcov using fun t : Ioo (0 : ℝ) 1 ↦
    band hu (⟨t.val, t.property.1, t.property.2.le⟩ : ConeHeight)
      (fun x ↦ hc x _ t.property.2)
  obtain ⟨G, f, hgo, hg, hd, he⟩ := trim A ho
    (fun t h ↦ mem_iUnion.mpr ⟨⟨t, h⟩, ht _⟩) P hp
  let Z (i : Fin m) := ⋃ n, V (f n) i ∩ {z : L × ConeHeight | z.2.val ∈ G n}
  refine ⟨Z, fun i ↦ isOpen_iUnion fun n ↦ (hv _ i).inter
    ((hgo n).preimage (continuous_subtypeVal.comp continuous_snd)),
    fun i ↦ iUnion_subset fun n ↦ inter_subset_left.trans (hs (f n) i), ?_, ?_⟩
  · intro z
    obtain hem | ⟨i, hi⟩ := {i | z ∈ Z i}.eq_empty_or_nonempty
    · rw [hem, ncard_empty]
      exact Nat.zero_le _
    obtain ⟨n, _, hz⟩ := mem_iUnion.mp (show z ∈ Z i from hi)
    refine (ncard_le_ncard ?_).trans (hn (f n) z)
    intro j hj
    obtain ⟨k, hk, hh⟩ := mem_iUnion.mp (show z ∈ Z j from hj)
    have hkn : k = n := by_contra fun h ↦ disjoint_left.mp (hd h) hh hz
    subst k
    exact hk
  · intro x r hr hp'
    obtain ⟨n, hrg⟩ := he r.val ⟨r.property.1, hr⟩ hp'
    obtain ⟨i, hi⟩ := hcov (f n) x r (hg n hrg)
    exact ⟨i, mem_iUnion.mpr ⟨n, hi, hrg⟩⟩

private theorem cylinder (hu : ∀ i, IsOpen (U i)) {W : Set L} (hw : IsOpen W)
    (hc : ∀ (x : L) (r : ConeHeight), r.val < 1 ∨ x ∈ W → ∃ i, (x, r) ∈ U i) :
    ∃ V : Fin m → Set (L × ConeHeight), (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      (∀ z, {i | z ∈ V i}.ncard ≤ 6) ∧
      ∀ (x : L) (r : ConeHeight), r.val < 1 ∨ x ∈ W → ∃ i, (x, r) ∈ V i := by
  have low := layer hu (fun x t h ↦ hc x t (.inl h))
  obtain ⟨A, ha, hsa, hna, hca⟩ := low Irrational (fun _ _ h ↦ exists_irrational_btwn h)
  obtain ⟨B, hb, hsb, hnb, hcb⟩ := low (fun x ↦ ¬ Irrational x) (by
    intro a b h
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
    exact ⟨q, Rat.not_irrational q, hq, hq'⟩)
  let t : ConeHeight := ⟨1, zero_lt_one, le_rfl⟩
  obtain ⟨C, hc', hsc, hnc, hcc⟩ := horizontal hu hw t (fun x h ↦ hc x t (.inr h))
  refine ⟨fun i ↦ A i ∪ B i ∪ C i, fun i ↦ ((ha i).union (hb i)).union (hc' i),
    fun i ↦ union_subset (union_subset (hsa i) (hsb i)) (hsc i), ?_, ?_⟩
  · intro z
    have h := (ncard_union_le _ _).trans (Nat.add_le_add (hna z) (hnb z))
    exact (ncard_union_le _ _).trans (Nat.add_le_add h (hnc z))
  · intro x r hr
    rcases r.property.2.lt_or_eq with h | h
    · by_cases hi : Irrational r.val
      · obtain ⟨i, hi'⟩ := hcb x r h (not_not.mpr hi)
        exact ⟨i, Or.inl (Or.inr hi')⟩
      · obtain ⟨i, hi'⟩ := hca x r h hi
        exact ⟨i, Or.inl (Or.inl hi')⟩
    · obtain ⟨i, hi⟩ := hcc x (hr.resolve_left (not_lt.mpr h.ge))
      exact ⟨i, Or.inr ((show r = t from Subtype.ext h).symm ▸ hi)⟩

/-- An open part of the top of a uniform cone on a compact generalized
ordered space may be retained along with the rest of the cone. The resulting
subspace has covering dimension at most six. -/
theorem finiteDimensional {W : Set L} (hw : IsOpen W) : FiniteDimensionalSpace (Space W) := by
  classical
  refine ⟨6, ?_⟩
  intro m A ho he
  have hit (z : Space W) : ∃ i, z ∈ A i :=
    mem_iUnion.mp (show z ∈ ⋃ i, A i by rw [he]; trivial)
  obtain ⟨k, hk⟩ := hit ⟨apex, Or.inl (show (0 : ℝ) < 1 from zero_lt_one)⟩
  choose B hb hba using fun i ↦ isOpen_induced_iff.mp (ho i)
  have hc (x : L) (r : ConeHeight) (h : r.val < 1 ∨ x ∈ W) :
      ∃ i, (x, r) ∈ of ⁻¹' B i := by
    have h' : of (x, r) ∈ region W :=
      h.imp_right fun hx ↦ ⟨(x, r), ⟨hx, mem_univ _⟩, rfl⟩
    obtain ⟨i, hi⟩ := hit ⟨_, h'⟩
    rw [← hba i] at hi
    exact ⟨i, hi⟩
  obtain ⟨V, hv, hs, hn, hcov⟩ := cylinder
    (fun i ↦ (hb i).preimage continuous_of) hw hc
  let Z := fun i ↦ if i = k then A i else (Subtype.val : Space W → UniformCone L) ⁻¹' (of '' V i)
  have lift {z : Space W} {i : Fin m} (h : z ∈ Z i) (hi : i ≠ k) : z.val ∈ of '' V i := by
    rw [show Z i = _ from ite_eq_right hi] at h
    exact h
  refine ⟨Z, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall ?_, ?_⟩
  · dsimp only [Z]
    split
    · exact ho i
    · exact (isOpen_image_of (hv i)).preimage continuous_subtypeVal
  · dsimp only [Z]
    split
    · exact Subset.rfl
    · rw [← hba i]
      exact preimage_mono (image_subset_iff.mpr (hs i))
  · rintro ⟨_ | ⟨x, r⟩, hz⟩
    · exact mem_iUnion.mpr ⟨k, by rw [show Z k = A k from ite_eq_left rfl]; exact hk⟩
    · have h : r.val < 1 ∨ x ∈ W := by
        rcases hz with h | ⟨p, hp, hp'⟩
        · exact Or.inl h
        · have heq : p = (x, r) := of_injective hp'
          exact Or.inr ((heq ▸ hp : (x, r) ∈ W ×ˢ univ).1)
      obtain ⟨i, hi⟩ := hcov x r h
      refine mem_iUnion.mpr ⟨i, ?_⟩
      dsimp only [Z]
      split
      · rw [← hba i]
        exact hs i hi
      · exact ⟨_, hi, rfl⟩
  · rintro ⟨_ | p, hz⟩
    · have h : {i | (⟨none, hz⟩ : Space W) ∈ Z i} ⊆ {k} := by
        intro i hi
        by_contra hik
        obtain ⟨p, _, hp⟩ := lift hi hik
        exact of_ne_apex p hp
      exact (ncard_le_ncard h).trans (by rw [ncard_singleton]; decide)
    · refine (ncard_le_ncard ?_).trans ((ncard_insert_le k {i | p ∈ V i}).trans
        (Nat.add_le_add_right (hn p) 1))
      intro i hi
      by_cases hik : i = k
      · exact Or.inl hik
      · obtain ⟨q, hq, heq⟩ := lift hi hik
        exact Or.inr ((show q = p from of_injective heq) ▸ hq)

end TopologyByExample.WindowCone
