/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.Theorems.SparseTwin010

/-!
# Partition distributivity and ordinary distributivity under CH

From the nth partition in a descending sequence, select a block missing the first n
integers that is a union of blocks in each earlier partition. Each selected block meets
only finitely many later ones, so we can pass to a disjoint subsequence. Add one block
covering everything left over to get a common almost coarsening.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.PartitionDistributivity

open PorterWoodsMonkSetTheory

private def obstructs {X : Type} (v : X → Prop) (r : X → X → Prop) (κ : Cardinal.{0}) : Prop :=
  ∃ F : Set (Set X),
    (∀ D ∈ F, (∀ p, v p → ∃ q ∈ D, v q ∧ r q p) ∧
      (∀ p ∈ D, ∀ q, v q → r q p → q ∈ D)) ∧
    (¬ ∃ p, v p ∧ ∀ D ∈ F, p ∈ D) ∧ #F = κ

private theorem bounds {X : Type} (v : X → Prop) (r : X → X → Prop)
    (hne : ∃ p, v p) (refl : ∀ p, r p p)
    (trans : ∀ {p q s}, r p q → r q s → r p s)
    (strict : ∀ p, v p → ∃ q, v q ∧ r q p ∧ ¬r p q)
    (fusion : ∀ p : ℕ → X, (∀ n, v (p n)) → (∀ i j, i ≤ j → r (p j) (p i)) →
      ∃ q, v q ∧ ∀ i, r q (p i))
    (hsize : #X ≤ 𝔠) (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    sInf {κ | obstructs v r κ} = ℵ₁ := by
  let omitAbove (p : X) := {q | v p → ¬r p q}
  have upper : obstructs v r #(range omitAbove) := by
    refine ⟨range omitAbove, ?_, ?_, rfl⟩
    · rintro _ ⟨a, rfl⟩
      refine ⟨fun p hp ↦ ?_, fun p hn q _ hqp ha h ↦ hn ha (trans h hqp)⟩
      by_cases ha : v a ∧ r a p
      · obtain ⟨b, hb, hba, hn⟩ := strict a ha.1
        exact ⟨b, fun _ ↦ hn, hb, trans hba ha.2⟩
      exact ⟨p, fun hv h ↦ ha ⟨hv, h⟩, hp, refl _⟩
    · rintro ⟨p, hv, hp⟩
      exact hp _ (mem_range_self p) hv (refl p)
  refine le_antisymm ((csInf_le' upper).trans (mk_range_le.trans (hsize.trans_eq ch))) ?_
  obtain ⟨F, hf, no, he⟩ := csInf_mem
    (show {κ | obstructs v r κ}.Nonempty from ⟨_, upper⟩)
  rw [← he, aleph_one_le_iff]
  by_contra! hle
  obtain ⟨p₀, hp₀⟩ := hne
  have hneF : F.Nonempty := by
    by_contra hs
    exact no ⟨p₀, hp₀, fun D hd ↦ (hs ⟨D, hd⟩).elim⟩
  obtain ⟨D, rfl⟩ := (le_aleph0_iff_set_countable.mp hle).exists_eq_range hneF
  have step (n : ℕ) (p : Subtype v) : ∃ q : Subtype v, q.val ∈ D n ∧ r q.val p.val := by
    obtain ⟨q, hq, hv, hr⟩ := (hf _ (mem_range_self n)).1 _ p.property
    exact ⟨⟨q, hv⟩, hq, hr⟩
  choose next hd hnext using step
  let s := Nat.rec (motive := fun _ ↦ Subtype v) ⟨p₀, hp₀⟩ next
  have descend (i j : ℕ) (h : i ≤ j) : r (s j).val (s i).val := by
    induction h with
    | refl => exact refl _
    | @step j _ ih => exact trans (hnext j (s j)) ih
  obtain ⟨q, hq, hr⟩ := fusion _ (fun i ↦ (s i).property) descend
  refine no ⟨q, hq, ?_⟩
  rintro _ ⟨n, rfl⟩
  exact (hf _ (mem_range_self n)).2 _ (hd n (s n)) _ hq (hr (n + 1))

private abbrev Part := {P : Set (Set ℕ) // P.Infinite ∧ (∀ B ∈ P, B.Nonempty) ∧
  (∀ B ∈ P, ∀ C ∈ P, B ≠ C → Disjoint B C) ∧ ⋃₀ P = univ}

private abbrev good (P : Part) (B : Set ℕ) : Prop :=
  ∀ C ∈ P.val, (C ∩ B).Nonempty → C ⊆ B

private abbrev coarser (Q P : Part) : Prop :=
  ∃ F : Finset (Set ℕ), ∀ B ∈ Q.val, B ∉ F → good P B

private theorem unique {P : Part} {B C : Set ℕ} (hb : B ∈ P.val) (hc : C ∈ P.val)
    (hi : (B ∩ C).Nonempty) : B = C :=
  by_contra fun h ↦ (P.property.2.2.1 B hb C hc h).notMem_of_mem_left
    hi.choose_spec.1 hi.choose_spec.2

private theorem covers (P : Part) (n : ℕ) : ∃ B ∈ P.val, n ∈ B :=
  mem_sUnion.mp (P.property.2.2.2.symm ▸ mem_univ n : n ∈ ⋃₀ P.val)

private noncomputable def block (P : Part) (n : ℕ) := (covers P n).choose

private theorem block_eq {P : Part} {B : Set ℕ} (hb : B ∈ P.val) {n : ℕ} (hn : n ∈ B) :
    block P n = B :=
  unique (covers P n).choose_spec.1 hb ⟨n, (covers P n).choose_spec.2, hn⟩

open scoped Classical in
private noncomputable def mark (B : Set ℕ) := if h : B.Nonempty then h.choose else 0

private theorem mark_mem {B : Set ℕ} (h : B.Nonempty) : mark B ∈ B := by
  rw [mark, dite_eq_left h]
  exact h.choose_spec

private theorem small : #Part ≤ 𝔠 := by
  have he (P : Part) : range (block P) = P.val := by
    refine Subset.antisymm (range_subset_iff.mpr fun n ↦ (covers P n).choose_spec.1)
      fun B hb ↦ ?_
    obtain ⟨n, hn⟩ := P.property.2.1 _ hb
    exact ⟨n, block_eq hb hn⟩
  have hin : Injective block :=
    fun p q eq ↦ Subtype.ext ((he p).symm.trans ((congrArg range eq).trans (he q)))
  exact (mk_le_of_injective hin).trans (by simp)

private theorem refl (P : Part) : coarser P P := by
  refine ⟨∅, fun B hb _ C hc hi ↦ ?_⟩
  exact (unique hc hb hi).subset

private theorem trans {P Q R : Part} (h : coarser R Q) (k : coarser Q P) :
    coarser R P := by
  classical
  obtain ⟨F, hf⟩ := h
  obtain ⟨G, hg⟩ := k
  refine ⟨F ∪ G.image (block R ∘ mark), fun B hb hm C hc hcb ↦ ?_⟩
  obtain ⟨n, hnc, hnb⟩ := hcb
  obtain ⟨D, hd, hnd⟩ := covers Q n
  have hdb := hf B hb (fun h ↦ hm (Finset.mem_union_left _ h)) D hd ⟨n, hnd, hnb⟩
  have hdg : D ∉ G := by
    intro h
    exact hm (Finset.mem_union_right _ (Finset.mem_image.mpr
      ⟨D, h, block_eq hb (hdb (mark_mem (Q.property.2.1 _ hd)))⟩))
  exact (hg D hd hdg C hc ⟨n, hnc, hnd⟩).trans hdb

private theorem complete (H : Set (Set ℕ)) (hi : H.Infinite) (hn : ∀ B ∈ H, B.Nonempty)
    (hd : ∀ B ∈ H, ∀ C ∈ H, B ≠ C → Disjoint B C) (hc : ((⋃₀ H)ᶜ).Nonempty) :
    ∃ Q : Part, Q.val = insert (⋃₀ H)ᶜ H := by
  refine ⟨⟨_, hi.mono (subset_insert _ _), ?_, ?_, ?_⟩, rfl⟩
  · rintro B (rfl | hb)
    · exact hc
    exact hn _ hb
  · rintro B (rfl | hb) C (rfl | hc') h
    · exact (h rfl).elim
    · exact disjoint_left.mpr fun _ he hf ↦ he (mem_sUnion_of_mem hf hc')
    · exact disjoint_right.mpr fun _ he hf ↦ he (mem_sUnion_of_mem hf hb)
    exact hd B hb C hc' h
  · rw [sUnion_insert, compl_union_self]

private theorem strict (P : Part) : ∃ Q, coarser Q P ∧ ¬coarser P Q := by
  classical
  obtain ⟨H, hs, hi, hr⟩ := exists_infinite_subset_infinite_sdiff P.property.1
  let A := (⋃₀ H)ᶜ
  have rest (B) (h : B ∈ P.val \ H) : B ⊆ A := by
    intro n hn he
    obtain ⟨C, hc, hnc⟩ := mem_sUnion.mp he
    exact h.2 ((unique (hs hc) h.1 ⟨n, hnc, hn⟩) ▸ hc)
  obtain ⟨B, hb⟩ := hr.nonempty
  have hn := (P.property.2.1 _ hb.1).mono (rest B hb)
  obtain ⟨Q, eq⟩ := complete H hi (fun _ h ↦ P.property.2.1 _ (hs h))
    (fun _ h _ k ↦ P.property.2.2.1 _ (hs h) _ (hs k)) hn
  refine ⟨Q, ⟨{A}, fun C hc he D hd hdc ↦ ?_⟩, ?_⟩
  · rw [eq] at hc
    have hm : C ∈ H := hc.resolve_left (fun e ↦ he (Finset.mem_singleton.mpr e))
    exact (unique hd (hs hm) hdc).subset
  rintro ⟨F, hf⟩
  obtain ⟨C, hc, he⟩ := (hr.sdiff (F.finite_toSet.insert B)).nonempty
  obtain ⟨m, hm⟩ := P.property.2.1 _ hc.1
  have hac := hf C hc.1 (fun h ↦ he (Or.inr h)) A (eq.symm ▸ mem_insert _ _)
    ⟨m, rest C hc hm, hm⟩
  obtain ⟨n, hnb⟩ := P.property.2.1 _ hb.1
  exact he (Or.inl (unique hc.1 hb.1 ⟨n, hac (rest B hb hnb), hnb⟩))

private theorem fusion (P : ℕ → Part) (hr : ∀ i j, i ≤ j → coarser (P j) (P i)) :
    ∃ Q : Part, ∀ i, coarser Q (P i) := by
  classical
  have pick (n : ℕ) : ∃ B ∈ (P n).val, (∀ i ≤ n, good (P i) B) ∧ ∀ k ∈ B, n < k := by
    choose F hf using fun i : Iic n ↦ hr i n i.property
    have hfin : (⋃ i : Iic n, (F i : Set (Set ℕ))).Finite :=
      finite_iUnion fun i ↦ (F i).finite_toSet
    obtain ⟨B, hb, hn⟩ := ((P n).property.1.sdiff
      (hfin.union ((finite_Iic n).image (block (P n))))).nonempty
    refine ⟨B, hb, fun i hi ↦ hf ⟨i, hi⟩ B hb
      (fun h ↦ hn (Or.inl (mem_iUnion.mpr ⟨⟨i, hi⟩, h⟩))), fun k hk ↦ ?_⟩
    exact lt_of_not_ge fun he ↦ hn (Or.inr ⟨k, he, block_eq hb hk⟩)
  choose b hb hg hm using pick
  let f := Nat.rec (motive := fun _ ↦ ℕ) 0 (fun _ m ↦ m + mark (b m) + 1)
  have eq (n : ℕ) : f (n + 1) = f n + mark (b (f n)) + 1 := rfl
  have hmono : StrictMono f := strictMono_nat_of_lt_succ fun n ↦ by rw [eq]; omega
  let B := b ∘ f
  have hn (i) : (B i).Nonempty := (P (f i)).property.2.1 _ (hb _)
  have hdis (i j : ℕ) (hij : i < j) : Disjoint (B i) (B j) := by
    refine disjoint_left.mpr fun k hi hj ↦ ?_
    have hsub := hg (f j) (f i) (hmono hij).le _ (hb _) ⟨k, hi, hj⟩
    have hle := hmono.monotone (show i + 1 ≤ j from hij)
    rw [eq] at hle
    have hl := hm (f j) _ (hsub (mark_mem (hn i)))
    change f j < mark (b (f i)) at hl
    omega
  have hd (i j : ℕ) (hij : i ≠ j) : Disjoint (B i) (B j) := by
    rcases lt_or_gt_of_ne hij with h | h
    · exact hdis _ _ h
    exact (hdis _ _ h).symm
  have hin : Injective B := by
    intro i j he
    by_contra hn'
    obtain ⟨k, hk⟩ := hn i
    exact (hd i j hn').notMem_of_mem_left hk (he ▸ hk)
  have hole : ((⋃₀ range B)ᶜ).Nonempty := by
    refine ⟨0, fun h ↦ ?_⟩
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_sUnion.mp h
    exact (Nat.not_lt_zero _) (hm (f i) _ hi)
  obtain ⟨Q, he⟩ := complete (range B) (infinite_range_of_injective hin)
    (by rintro _ ⟨i, rfl⟩; exact hn _) (by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
      exact hd _ _ (fun e ↦ h (congrArg _ e))) hole
  refine ⟨Q, fun i ↦ ⟨insert (⋃₀ range B)ᶜ ((Finset.range i).image B),
    fun C hc he' ↦ ?_⟩⟩
  rw [he] at hc
  rcases hc with rfl | ⟨j, rfl⟩
  · exact (he' (Finset.mem_insert_self _ _)).elim
  have hi : i ≤ j := le_of_not_gt fun h ↦ he'
    (Finset.mem_insert_of_mem (Finset.mem_image_of_mem B (Finset.mem_range.mpr h)))
  exact hg _ i (hi.trans (hmono.id_le j))

private theorem start : Nonempty Part := by
  let f (n : ℕ) : Set ℕ := {n}
  have hin : Injective f := fun i j h ↦ singleton_injective h
  refine ⟨⟨range f, infinite_range_of_injective hin, ?_, ?_, ?_⟩⟩
  · rintro _ ⟨i, rfl⟩
    exact singleton_nonempty _
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
    exact disjoint_singleton.mpr (fun he ↦ h (congrArg _ he))
  exact eq_univ_of_forall fun i ↦ mem_sUnion_of_mem (mem_singleton i) (mem_range_self i)

/-- TBE-OP-1832 under CH. Both distributivity numbers are `ℵ₁`. -/
public theorem op1832 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    DualMathiasDistributivityEqualsDistributivity := by
  obtain ⟨p⟩ := start
  have hp := bounds (fun _ : Part ↦ True) coarser ⟨p, trivial⟩ refl trans
    (fun p _ ↦ by
      obtain ⟨q, h⟩ := strict p
      exact ⟨q, trivial, h⟩)
    (fun P _ hr ↦ by
      obtain ⟨q, h⟩ := fusion P hr
      exact ⟨q, trivial, h⟩) small ch
  have hc := bounds (fun s : Set ℕ ↦ s.Infinite) AlmostSubset ⟨univ, infinite_univ⟩
    AlmostSubset.refl AlmostSubset.trans
    (fun s hs ↦ by
      obtain ⟨t, ht, hi, hd⟩ := exists_infinite_subset_infinite_sdiff hs
      exact ⟨t, hi, almostSubset_of_subset ht, hd⟩)
    (fun _ hi h ↦ exists_infinite_forall_almostSubset hi (fun i j ↦ h i j)) mk_set_nat.le ch
  simp only [obstructs, true_implies, true_and] at hp
  exact hp.trans hc.symm

end TopologyByExample.OpenProblems.Resolved.PartitionDistributivity
