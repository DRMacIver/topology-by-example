/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RemainderStars
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Spaces.OmegaOne

/-!
# Extending homeomorphisms between disjoint clopen pieces of `ℕ*`

Let `A n` and `B n` be two sequences of pairwise disjoint infinite sets of natural numbers. Under
the continuum hypothesis, homeomorphisms between the clopen subsets `star (A n)` and `star (B n)`
of `ℕ*` have a common extension to a homeomorphism of `ℕ*` onto itself.

The proof is a back and forth construction of length `ω₁`. It builds a set of pairs `(x, y)` of
subsets of `ℕ` such that a Boolean combination of the first coordinates is finite exactly if the
same combination of the second coordinates is finite, and such that each pair agrees with the given
homeomorphisms.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RemainderExtension

open RemainderStars

private theorem mem_inter' {u : BetaNatRemainder} {a b : Set ℕ} :
    a ∩ b ∈ u.val ↔ a ∈ u.val ∧ b ∈ u.val := inter_mem_iff

/-! ### Countable families of sets -/

/-- Injective choice from countably many infinite sets. -/
private theorem exists_choice {ι : Type} [Countable ι] (A : ι → Set ℕ) (h : ∀ i, (A i).Infinite) :
    ∃ c : ι → ℕ, Function.Injective c ∧ ∀ i, c i ∈ A i := by
  classical
  obtain ⟨e, he⟩ := exists_injective_nat ι
  let _ : LinearOrder ι := LinearOrder.lift' e he
  have hfin (i : ι) : (Iio i).Finite := (finite_Iio (e i)).preimage he.injOn
  have hwf : WellFoundedLT ι := ⟨(InvImage.wf e wellFounded_lt).apply⟩
  have hex (i : ι) (p : ∀ j, j < i → ℕ) : ∃ x ∈ A i, ∀ j (hj : j < i), p j hj ≠ x := by
    by_contra! H
    have := (hfin i).to_subtype
    refine h i ((finite_range fun j : Iio i ↦ p j.val j.property).subset fun x hx ↦ ?_)
    obtain ⟨j, hj, h⟩ := H x hx
    exact ⟨⟨j, hj⟩, h⟩
  choose g hg hne using hex
  let c : ι → ℕ := WellFoundedLT.fix g
  have hc (i : ι) : c i = g i fun j _ ↦ c j := WellFoundedLT.fix_eq g i
  have hlt {i j : ι} (hij : i < j) : c i ≠ c j := by
    have h := hne j (fun k _ ↦ c k) i hij
    rwa [← hc j] at h
  refine ⟨c, fun i j hij ↦ ?_, fun i ↦ by rw [hc i]; exact hg _ _⟩
  by_contra h
  rcases lt_or_gt_of_ne h with h | h
  exacts [hlt h hij, hlt h hij.symm]

private theorem exists_separation' {𝒰 𝒱 : Set (Set ℕ)} (hU : 𝒰.Countable) (hV : 𝒱.Countable)
    (h : ∀ u ∈ 𝒰, ∀ v ∈ 𝒱, (u ∩ v).Finite) :
    ∃ y : Set ℕ, (∀ u ∈ 𝒰, (u \ y).Finite) ∧ ∀ v ∈ 𝒱, (v ∩ y).Finite := by
  obtain ⟨u, hu⟩ := (hU.insert ∅).exists_eq_range (insert_nonempty _ _)
  obtain ⟨v, hv⟩ := (hV.insert ∅).exists_eq_range (insert_nonempty _ _)
  obtain ⟨y, h1, h2⟩ := exists_separation (A := u) (B := v) fun m n ↦ by
    have hm : u m ∈ insert ∅ 𝒰 := hu ▸ mem_range_self m
    have hn : v n ∈ insert ∅ 𝒱 := hv ▸ mem_range_self n
    rcases hm with hm | hm
    · simp [hm]
    rcases hn with hn | hn
    · simp [hn]
    exact h _ hm _ hn
  refine ⟨y, fun w hw ↦ ?_, fun w hw ↦ ?_⟩
  · obtain ⟨n, rfl⟩ : w ∈ range u := hu ▸ mem_insert_of_mem _ hw
    exact h1 n
  · obtain ⟨n, rfl⟩ : w ∈ range v := hv ▸ mem_insert_of_mem _ hw
    exact h2 n

/-- Two countable orthogonal families are separated by a set which splits further infinite sets. -/
private theorem exists_split {𝒰 𝒱 : Set (Set ℕ)} (hU : 𝒰.Countable) (hV : 𝒱.Countable)
    (h : ∀ u ∈ 𝒰, ∀ v ∈ 𝒱, (u ∩ v).Finite) {ι κ : Type} [Countable ι] [Countable κ]
    (Z : ι → Set ℕ) (hZ : ∀ i, (Z i).Infinite ∧ ∀ v ∈ 𝒱, (Z i ∩ v).Finite)
    (Z' : κ → Set ℕ) (hZ' : ∀ i, (Z' i).Infinite ∧ ∀ u ∈ 𝒰, (Z' i ∩ u).Finite) :
    ∃ y : Set ℕ, (∀ u ∈ 𝒰, (u \ y).Finite) ∧ (∀ v ∈ 𝒱, (v ∩ y).Finite) ∧
      (∀ i, (Z i ∩ y).Infinite) ∧ ∀ i, (Z' i \ y).Infinite := by
  obtain ⟨c, hc, hcm⟩ := exists_choice (fun p : (ι ⊕ κ) × ℕ ↦ Sum.elim Z Z' p.1) fun p ↦ by
    rcases p with ⟨i | i, n⟩
    exacts [(hZ i).1, (hZ' i).1]
  let S (i : ι) : Set ℕ := range fun n ↦ c (.inl i, n)
  let S' (i : κ) : Set ℕ := range fun n ↦ c (.inr i, n)
  have hS (i) : S i ⊆ Z i := range_subset_iff.2 fun n ↦ hcm (.inl i, n)
  have hS' (i) : S' i ⊆ Z' i := range_subset_iff.2 fun n ↦ hcm (.inr i, n)
  have hSi (i) : (S i).Infinite := infinite_range_of_injective fun m n hmn ↦
    congrArg Prod.snd (hc hmn)
  have hSi' (i) : (S' i).Infinite := infinite_range_of_injective fun m n hmn ↦
    congrArg Prod.snd (hc hmn)
  obtain ⟨y, h1, h2⟩ := exists_separation' (hU.union (countable_range S))
    (hV.union (countable_range S')) (by
      rintro u (hu | ⟨i, rfl⟩) v (hv | ⟨j, rfl⟩)
      · exact h u hu v hv
      · rw [inter_comm]
        exact ((hZ' j).2 u hu).subset (inter_subset_inter_left _ (hS' j))
      · exact ((hZ i).2 v hv).subset (inter_subset_inter_left _ (hS i))
      · refine finite_empty.subset ?_
        rintro _ ⟨⟨m, rfl⟩, n, hn⟩
        exact absurd (congrArg Prod.fst (hc hn)) (by simp))
  refine ⟨y, fun u hu ↦ h1 u (Or.inl hu), fun v hv ↦ h2 v (Or.inl hv), fun i hfin ↦ ?_,
    fun i hfin ↦ ?_⟩
  · refine hSi i (((h1 _ (Or.inr ⟨i, rfl⟩)).union hfin).subset fun x hx ↦ ?_)
    by_cases hxy : x ∈ y
    exacts [Or.inr ⟨hS i hx, hxy⟩, Or.inl ⟨hx, hxy⟩]
  · refine hSi' i (((h2 _ (Or.inr ⟨i, rfl⟩)).union hfin).subset fun x hx ↦ ?_)
    by_cases hxy : x ∈ y
    exacts [Or.inl ⟨hx, hxy⟩, Or.inr ⟨hS' i hx, hxy⟩]

/-- A member of a free ultrafilter has an infinite subset which is almost disjoint from countably
many sets outside the ultrafilter. -/
private theorem exists_orthogonal {V : BetaNatRemainder} {𝒱 : Set (Set ℕ)} (h𝒱 : 𝒱.Countable)
    (h : ∀ v ∈ 𝒱, v ∉ V.val) {Y : Set ℕ} (hY : Y ∈ V.val) :
    ∃ Z ⊆ Y, Z.Infinite ∧ ∀ v ∈ 𝒱, (Z ∩ v).Finite := by
  obtain ⟨v, hv⟩ := (h𝒱.insert ∅).exists_eq_range (insert_nonempty _ _)
  have hvV (n) : v n ∉ V.val := by
    have hn : v n ∈ insert ∅ 𝒱 := hv ▸ mem_range_self n
    rcases hn with hn | hn
    · rw [hn]
      exact Ultrafilter.empty_notMem
    · exact h _ hn
  obtain ⟨z, hz, hzm⟩ := exists_choice (fun n ↦ Y \ ⋃ i ∈ Iic n, v i) fun n ↦
    infinite_of_mem (u := V) (inter_mem hY (Ultrafilter.compl_mem_iff_notMem.2 fun hn ↦ by
      obtain ⟨i, -, hi⟩ := (Ultrafilter.finite_biUnion_mem_iff (finite_Iic n)).1 hn
      exact hvV i hi))
  refine ⟨range z, range_subset_iff.2 fun n ↦ (hzm n).1, infinite_range_of_injective hz,
    fun w hw ↦ ?_⟩
  obtain ⟨i, rfl⟩ : w ∈ range v := hv ▸ mem_insert_of_mem _ hw
  refine ((finite_Iio i).image z).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  refine mem_image_of_mem z (mem_Iio.2 (not_le.1 fun hin ↦ (hzm n).2 ?_))
  exact mem_iUnion₂.2 ⟨i, mem_Iic.2 hin, hn⟩

/-! ### Correspondences -/

/-- The Boolean combination of first coordinates given by `P` and `N`. -/
private def lft (P N : Set (Set ℕ × Set ℕ)) : Set ℕ :=
  {x | (∀ r ∈ P, x ∈ r.1) ∧ ∀ r ∈ N, x ∉ r.1}

/-- The Boolean combination of second coordinates given by `P` and `N`. -/
private def rgt (P N : Set (Set ℕ × Set ℕ)) : Set ℕ :=
  {x | (∀ r ∈ P, x ∈ r.2) ∧ ∀ r ∈ N, x ∉ r.2}

/-- The finite subsets of `S`. -/
private def Fin' (S : Set (Set ℕ × Set ℕ)) : Set (Set (Set ℕ × Set ℕ)) := {P | P.Finite ∧ P ⊆ S}

/-- Matching Boolean combinations of the two coordinates are finite at the same time. -/
private def Iso (S : Set (Set ℕ × Set ℕ)) : Prop :=
  ∀ P ∈ Fin' S, ∀ N ∈ Fin' S, (lft P N).Finite ↔ (rgt P N).Finite

private theorem lft_mem {P N : Set (Set ℕ × Set ℕ)} (hP : P.Finite) (hN : N.Finite)
    {u : BetaNatRemainder} : lft P N ∈ u.val ↔ (∀ r ∈ P, r.1 ∈ u.val) ∧ ∀ r ∈ N, r.1 ∉ u.val := by
  have h : lft P N = (⋂ r ∈ P, r.1) ∩ ⋂ r ∈ N, r.1ᶜ := by
    ext x
    simp [lft]
  rw [h, mem_inter']
  refine and_congr (biInter_mem hP) ((biInter_mem hN).trans ?_)
  exact forall₂_congr fun r _ ↦ Ultrafilter.compl_mem_iff_notMem

private theorem rgt_eq (P N : Set (Set ℕ × Set ℕ)) :
    rgt P N = lft (Prod.swap '' P) (Prod.swap '' N) := by
  ext x
  simp only [rgt, lft, mem_ofPred_eq, forall_mem_image]
  rfl

private theorem lft_eq (P N : Set (Set ℕ × Set ℕ)) :
    lft P N = rgt (Prod.swap '' P) (Prod.swap '' N) := by
  ext x
  simp only [rgt, lft, mem_ofPred_eq, forall_mem_image]
  rfl

private theorem rgt_mem {P N : Set (Set ℕ × Set ℕ)} (hP : P.Finite) (hN : N.Finite)
    {u : BetaNatRemainder} : rgt P N ∈ u.val ↔ (∀ r ∈ P, r.2 ∈ u.val) ∧ ∀ r ∈ N, r.2 ∉ u.val := by
  rw [rgt_eq, lft_mem (hP.image _) (hN.image _), forall_mem_image, forall_mem_image]
  rfl

private theorem Iso.swap {S : Set (Set ℕ × Set ℕ)} (h : Iso S) : Iso (Prod.swap '' S) := by
  have key {P} (hP : P ∈ Fin' (Prod.swap '' S)) : Prod.swap '' P ∈ Fin' S := by
    refine ⟨hP.1.image _, ?_⟩
    rintro _ ⟨r, hr, rfl⟩
    obtain ⟨s, hs, rfl⟩ := hP.2 hr
    rwa [Prod.swap_swap]
  intro P hP N hN
  rw [lft_eq P N, rgt_eq P N]
  exact (h _ (key hP) _ (key hN)).symm

/-- A free ultrafilter on the left corresponds to one on the right. -/
private theorem Iso.transfer {S : Set (Set ℕ × Set ℕ)} (h : Iso S) (u : BetaNatRemainder) :
    ∃ v : BetaNatRemainder, ∀ r ∈ S, r.1 ∈ u.val ↔ r.2 ∈ v.val := by
  let 𝒜 := Fin' {r | r ∈ S ∧ r.1 ∈ u.val}
  let 𝒩 := Fin' {r | r ∈ S ∧ r.1 ∉ u.val}
  let F : Filter ℕ :=
    { sets := {A | ∃ P ∈ 𝒜, ∃ N ∈ 𝒩, (rgt P N \ A).Finite}
      univ_sets := ⟨∅, ⟨finite_empty, empty_subset _⟩, ∅, ⟨finite_empty, empty_subset _⟩, by simp⟩
      sets_of_superset := fun ⟨P, hP, N, hN, hf⟩ hAB ↦
        ⟨P, hP, N, hN, hf.subset (sdiff_subset_sdiff_right hAB)⟩
      inter_sets := by
        rintro A B ⟨P, hP, N, hN, hf⟩ ⟨P', hP', N', hN', hf'⟩
        refine ⟨P ∪ P', ⟨hP.1.union hP'.1, union_subset hP.2 hP'.2⟩, N ∪ N',
          ⟨hN.1.union hN'.1, union_subset hN.2 hN'.2⟩, (hf.union hf').subset ?_⟩
        rintro x ⟨⟨h1, h2⟩, hx⟩
        by_cases hA : x ∈ A
        · exact Or.inr ⟨⟨fun r hr ↦ h1 r (Or.inr hr), fun r hr ↦ h2 r (Or.inr hr)⟩,
            fun hB ↦ hx ⟨hA, hB⟩⟩
        · exact Or.inl ⟨⟨fun r hr ↦ h1 r (Or.inl hr), fun r hr ↦ h2 r (Or.inl hr)⟩, hA⟩ }
  have hne : F.NeBot := by
    refine ⟨fun hbot ↦ ?_⟩
    obtain ⟨P, hP, N, hN, hf⟩ : ∅ ∈ F := hbot ▸ mem_bot
    rw [sdiff_empty] at hf
    have h1 := (h P ⟨hP.1, fun r hr ↦ (hP.2 hr).1⟩ N ⟨hN.1, fun r hr ↦ (hN.2 hr).1⟩).2 hf
    refine infinite_of_mem (u := u) ?_ h1
    exact (lft_mem hP.1 hN.1).2 ⟨fun r hr ↦ (hP.2 hr).2, fun r hr ↦ (hN.2 hr).2⟩
  have hcof : F ≤ cofinite := fun A hA ↦
    ⟨∅, ⟨finite_empty, empty_subset _⟩, ∅, ⟨finite_empty, empty_subset _⟩,
      (mem_cofinite.1 hA).subset fun x hx ↦ hx.2⟩
  obtain ⟨v, hv⟩ := exists_le hcof
  refine ⟨v, fun r hr ↦ ⟨fun hu ↦ hv ?_, fun hrv ↦ by_contra fun hu ↦ ?_⟩⟩
  · refine ⟨{r}, ⟨finite_singleton r, singleton_subset_iff.2 ⟨hr, hu⟩⟩, ∅,
      ⟨finite_empty, empty_subset _⟩, finite_empty.subset ?_⟩
    rintro x ⟨⟨hx, -⟩, hx'⟩
    exact hx' (hx r rfl)
  · refine Ultrafilter.compl_mem_iff_notMem.1 (hv ?_) hrv
    refine ⟨∅, ⟨finite_empty, empty_subset _⟩, {r},
      ⟨finite_singleton r, singleton_subset_iff.2 ⟨hr, hu⟩⟩, finite_empty.subset ?_⟩
    rintro x ⟨⟨-, hx⟩, hx'⟩
    exact hx' (hx r rfl)

/-! ### One step -/

/-- The given homeomorphisms between the pieces. -/
private abbrev Maps (A B : ℕ → Set ℕ) : Type :=
  ∀ n, {u : BetaNatRemainder // A n ∈ u.val} ≃ₜ {u : BetaNatRemainder // B n ∈ u.val}

/-- The pair agrees with the given homeomorphisms. -/
private def Loc {A B : ℕ → Set ℕ} (h : Maps A B) (r : Set ℕ × Set ℕ) : Prop :=
  ∀ n u (hu : A n ∈ u.val), r.1 ∈ u.val ↔ r.2 ∈ (h n ⟨u, hu⟩).val.val

private theorem Loc.swap {A B : ℕ → Set ℕ} {h : Maps A B} {r : Set ℕ × Set ℕ} (hr : Loc h r) :
    Loc (fun n ↦ (h n).symm) r.swap := by
  intro n v hv
  have h1 := hr n _ ((h n).symm ⟨v, hv⟩).property
  rw [show (⟨((h n).symm ⟨v, hv⟩).val, ((h n).symm ⟨v, hv⟩).property⟩ :
    {u : BetaNatRemainder // A n ∈ u.val}) = (h n).symm ⟨v, hv⟩ from rfl,
    (h n).apply_symm_apply] at h1
  exact h1.symm

/-- The image of a set under one of the homeomorphisms. -/
private theorem exists_image {A B : ℕ → Set ℕ} (h : Maps A B) (x : Set ℕ) (n : ℕ) :
    ∃ y ⊆ B n, ∀ u (hu : A n ∈ u.val), x ∈ u.val ↔ y ∈ (h n ⟨u, hu⟩).val.val := by
  let S : Set {u : BetaNatRemainder // B n ∈ u.val} := {v | x ∈ ((h n).symm v).val.val}
  have hS : IsClopen S :=
    ((isClopen_star x).preimage continuous_subtypeVal).preimage (h n).symm.continuous
  have hS' : IsClopen (Subtype.val '' S) :=
    ⟨(isClopen_star (B n)).isClosed.isClosedEmbedding_subtypeVal.isClosedMap _ hS.isClosed,
      (isClopen_star (B n)).isOpen.isOpenEmbedding_subtypeVal.isOpenMap _ hS.isOpen⟩
  obtain ⟨y, hy⟩ := exists_star_eq hS'
  refine ⟨y ∩ B n, inter_subset_right, fun u hu ↦ ?_⟩
  rw [mem_inter', and_iff_left (h n ⟨u, hu⟩).property, ← mem_star (A := y), ← hy]
  constructor
  · intro hx
    refine ⟨_, ?_, rfl⟩
    change x ∈ ((h n).symm (h n ⟨u, hu⟩)).val.val
    rwa [(h n).symm_apply_apply]
  · rintro ⟨v, hv, hvu⟩
    obtain rfl := Subtype.val_injective hvu
    change x ∈ ((h n).symm (h n ⟨u, hu⟩)).val.val at hv
    rwa [(h n).symm_apply_apply] at hv

private theorem lft_insert {P N : Set (Set ℕ × Set ℕ)} (r : Set ℕ × Set ℕ) :
    lft (insert r P) N = lft P N ∩ r.1 ∧ lft P (insert r N) = lft P N \ r.1 ∧
      rgt (insert r P) N = rgt P N ∩ r.2 ∧ rgt P (insert r N) = rgt P N \ r.2 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext x <;>
    simp only [lft, rgt, mem_ofPred_eq, forall_mem_insert, mem_inter_iff, Set.mem_sdiff] <;> tauto

/-- A new pair keeps the correspondence if it splits all Boolean combinations correctly. -/
private theorem Iso.insert_pair {S : Set (Set ℕ × Set ℕ)} (h : Iso S) {r : Set ℕ × Set ℕ}
    (h1 : ∀ P ∈ Fin' S, ∀ N ∈ Fin' S, (lft P N ∩ r.1).Finite ↔ (rgt P N ∩ r.2).Finite)
    (h2 : ∀ P ∈ Fin' S, ∀ N ∈ Fin' S, (lft P N \ r.1).Finite ↔ (rgt P N \ r.2).Finite) :
    Iso (insert r S) := by
  have key {P} (hP : P ∈ Fin' (insert r S)) : P \ {r} ∈ Fin' S :=
    ⟨hP.1.sdiff, fun s hs ↦ (hP.2 hs.1).resolve_left hs.2⟩
  intro P hP N hN
  obtain ⟨e1, e2, e3, e4⟩ := lft_insert (P := P \ {r}) (N := N \ {r}) r
  have hrem {Q : Set (Set ℕ × Set ℕ)} (hr : r ∈ Q) : insert r (Q \ {r}) = Q := by
    rw [insert_sdiff_singleton, insert_eq_of_mem hr]
  by_cases hrP : r ∈ P <;> by_cases hrN : r ∈ N
  · have h3 : lft P N = ∅ := eq_empty_of_forall_notMem fun x hx ↦ hx.2 r hrN (hx.1 r hrP)
    have h4 : rgt P N = ∅ := eq_empty_of_forall_notMem fun x hx ↦ hx.2 r hrN (hx.1 r hrP)
    rw [h3, h4]
  · rw [sdiff_singleton_eq_self hrN, hrem hrP] at e1 e3
    rw [e1, e3]
    have := h1 _ (key hP) _ (key hN)
    rwa [sdiff_singleton_eq_self hrN] at this
  · rw [sdiff_singleton_eq_self hrP, hrem hrN] at e2 e4
    rw [e2, e4]
    have := h2 _ (key hP) _ (key hN)
    rwa [sdiff_singleton_eq_self hrP] at this
  · have := h _ (key hP) _ (key hN)
    rwa [sdiff_singleton_eq_self hrP, sdiff_singleton_eq_self hrN] at this

/-- Every set can be added to the left side. -/
private theorem exists_right {A B : ℕ → Set ℕ} (hB : Pairwise fun m n ↦ Disjoint (B m) (B n))
    (h : Maps A B) {S : Set (Set ℕ × Set ℕ)} (hc : S.Countable) (hS : Iso S)
    (hloc : ∀ r ∈ S, Loc h r) (hAB : ∀ n, (A n, B n) ∈ S) (x : Set ℕ) :
    ∃ y, Iso (insert (x, y) S) ∧ Loc h (x, y) := by
  choose y₀ hy₀B hy₀ using exists_image h x
  have hcF : (Fin' S).Countable := countable_ofPred_finite_subset hc
  have := hcF.to_subtype
  -- a free ultrafilter on the right for each one on the left
  have htr (u : BetaNatRemainder) : ∃ v : BetaNatRemainder, (∀ r ∈ S, r.1 ∈ u.val ↔ r.2 ∈ v.val) ∧
      ∀ n, B n ∈ v.val → (x ∈ u.val ↔ y₀ n ∈ v.val) := by
    by_cases hu : ∃ n, A n ∈ u.val
    · obtain ⟨n, hn⟩ := hu
      refine ⟨(h n ⟨u, hn⟩).val, fun r hr ↦ hloc r hr n u hn, fun m hm ↦ ?_⟩
      obtain rfl : m = n := by
        by_contra hmn
        obtain ⟨z, hz, hz'⟩ := Filter.nonempty_of_mem (inter_mem hm (h n ⟨u, hn⟩).property)
        exact disjoint_left.1 (hB hmn) hz hz'
      exact hy₀ m u hn
    · obtain ⟨v, hv⟩ := hS.transfer u
      exact ⟨v, hv, fun n hn ↦ absurd ⟨n, (hv _ (hAB n)).2 hn⟩ hu⟩
  -- the reverse direction, for the sets inside one piece
  have hback {n} {v : BetaNatRemainder} (hv : B n ∈ v.val) : ∃ u : BetaNatRemainder,
      (∀ r ∈ S, r.1 ∈ u.val ↔ r.2 ∈ v.val) ∧ (x ∈ u.val ↔ y₀ n ∈ v.val) := by
    refine ⟨((h n).symm ⟨v, hv⟩).val, fun r hr ↦ ?_, ?_⟩
    · have h1 := hloc r hr n _ ((h n).symm ⟨v, hv⟩).property
      rwa [Subtype.coe_eta, (h n).apply_symm_apply] at h1
    · have h1 := hy₀ n _ ((h n).symm ⟨v, hv⟩).property
      rwa [Subtype.coe_eta, (h n).apply_symm_apply] at h1
  let 𝒰 : Set (Set ℕ) := (fun p : Set (Set ℕ × Set ℕ) × Set (Set ℕ × Set ℕ) ↦ rgt p.1 p.2) ''
    {p | p ∈ Fin' S ×ˢ Fin' S ∧ (lft p.1 p.2 \ x).Finite} ∪ range y₀
  let 𝒱 : Set (Set ℕ) := (fun p : Set (Set ℕ × Set ℕ) × Set (Set ℕ × Set ℕ) ↦ rgt p.1 p.2) ''
    {p | p ∈ Fin' S ×ˢ Fin' S ∧ (lft p.1 p.2 ∩ x).Finite} ∪ range fun n ↦ B n \ y₀ n
  have h𝒰 : 𝒰.Countable :=
    (((hcF.prod hcF).mono fun _ hp ↦ And.left hp).image _).union (countable_range _)
  have h𝒱 : 𝒱.Countable :=
    (((hcF.prod hcF).mono fun _ hp ↦ And.left hp).image _).union (countable_range _)
  have hbox {P N} (hP : P ∈ Fin' S) (hN : N ∈ Fin' S) {u v : BetaNatRemainder}
      (huv : ∀ r ∈ S, r.1 ∈ u.val ↔ r.2 ∈ v.val) : lft P N ∈ u.val ↔ rgt P N ∈ v.val := by
    rw [lft_mem hP.1 hN.1, rgt_mem hP.1 hN.1]
    exact and_congr (forall₂_congr fun r hr ↦ huv r (hP.2 hr))
      (forall₂_congr fun r hr ↦ not_congr (huv r (hN.2 hr)))
  -- members of the families in terms of ultrafilters
  have hU {u v : BetaNatRemainder} (huv : ∀ r ∈ S, r.1 ∈ u.val ↔ r.2 ∈ v.val)
      (hy : ∀ n, B n ∈ v.val → (x ∈ u.val ↔ y₀ n ∈ v.val)) {w} (hw : w ∈ 𝒰) (hwv : w ∈ v.val) :
      x ∈ u.val := by
    rcases hw with ⟨⟨P, N⟩, ⟨⟨hP, hN⟩, hf⟩, rfl⟩ | ⟨n, rfl⟩
    · have h1 := (hbox hP hN huv).2 hwv
      by_contra h2
      exact infinite_of_mem (u := u) (inter_mem h1 (Ultrafilter.compl_mem_iff_notMem.2 h2)) hf
    · exact (hy n (mem_of_superset hwv (hy₀B n))).2 hwv
  have hV {u v : BetaNatRemainder} (huv : ∀ r ∈ S, r.1 ∈ u.val ↔ r.2 ∈ v.val)
      (hy : ∀ n, B n ∈ v.val → (x ∈ u.val ↔ y₀ n ∈ v.val)) {w} (hw : w ∈ 𝒱) (hwv : w ∈ v.val) :
      x ∉ u.val := by
    rcases hw with ⟨⟨P, N⟩, ⟨⟨hP, hN⟩, hf⟩, rfl⟩ | ⟨n, rfl⟩
    · have h1 := (hbox hP hN huv).2 hwv
      exact fun h2 ↦ infinite_of_mem (u := u) (inter_mem h1 h2) hf
    · intro h2
      have h3 := (hy n (mem_of_superset hwv sdiff_subset)).1 h2
      obtain ⟨z, hz, hz'⟩ := Filter.nonempty_of_mem (inter_mem hwv h3)
      exact hz.2 hz'
  have horth : ∀ w ∈ 𝒰, ∀ w' ∈ 𝒱, (w ∩ w').Finite := by
    intro w hw w' hw'
    by_contra hinf
    obtain ⟨v, hv⟩ := star_nonempty hinf
    obtain ⟨hv1, hv2⟩ := mem_inter'.1 (mem_star.1 hv)
    by_cases hB' : ∃ n, B n ∈ v.val
    · obtain ⟨n, hn⟩ := hB'
      obtain ⟨u, hu, hu'⟩ := hback hn
      have hy : ∀ m, B m ∈ v.val → (x ∈ u.val ↔ y₀ m ∈ v.val) := fun m hm ↦ by
        obtain rfl : m = n := by
          by_contra hmn
          obtain ⟨z, hz, hz'⟩ := Filter.nonempty_of_mem (inter_mem hm hn)
          exact disjoint_left.1 (hB hmn) hz hz'
        exact hu'
      exact hV hu hy hw' hv2 (hU hu hy hw hv1)
    · obtain ⟨u, hu⟩ := hS.swap.transfer v
      have hu' : ∀ r ∈ S, r.1 ∈ u.val ↔ r.2 ∈ v.val := fun r hr ↦
        (hu _ (mem_image_of_mem _ hr)).symm
      have hy : ∀ m, B m ∈ v.val → (x ∈ u.val ↔ y₀ m ∈ v.val) := fun m hm ↦ absurd ⟨m, hm⟩ hB'
      exact hV hu' hy hw' hv2 (hU hu' hy hw hv1)
  -- infinite sets which have to be split
  let ι := {p : ↥(Fin' S) × ↥(Fin' S) // (lft p.1.val p.2.val ∩ x).Infinite}
  let κ := {p : ↥(Fin' S) × ↥(Fin' S) // (lft p.1.val p.2.val \ x).Infinite}
  have hZ (i : ι) : ∃ Z ⊆ rgt i.val.1.val i.val.2.val, Z.Infinite ∧ ∀ v ∈ 𝒱, (Z ∩ v).Finite := by
    obtain ⟨u, hu⟩ := star_nonempty i.property
    obtain ⟨hu1, hu2⟩ := mem_inter'.1 (mem_star.1 hu)
    obtain ⟨v, hv, hy⟩ := htr u
    exact exists_orthogonal h𝒱 (fun w hw hwv ↦ hV hv hy hw hwv hu2)
      ((hbox i.val.1.property i.val.2.property hv).1 hu1)
  have hZ' (i : κ) : ∃ Z ⊆ rgt i.val.1.val i.val.2.val, Z.Infinite ∧ ∀ v ∈ 𝒰, (Z ∩ v).Finite := by
    obtain ⟨u, hu⟩ := star_nonempty i.property
    obtain ⟨hu1, hu2⟩ := mem_inter'.1 (show _ ∩ xᶜ ∈ u.val from hu)
    obtain ⟨v, hv, hy⟩ := htr u
    exact exists_orthogonal h𝒰 (fun w hw hwv ↦ Ultrafilter.compl_mem_iff_notMem.1 hu2
      (hU hv hy hw hwv)) ((hbox i.val.1.property i.val.2.property hv).1 hu1)
  choose Z hZs hZi using hZ
  choose Z' hZs' hZi' using hZ'
  obtain ⟨y, h1, h2, h3, h4⟩ := exists_split h𝒰 h𝒱 horth Z hZi Z' hZi'
  refine ⟨y, hS.insert_pair (fun P hP N hN ↦ ⟨fun hf ↦ ?_, fun hf ↦ ?_⟩)
    (fun P hP N hN ↦ ⟨fun hf ↦ ?_, fun hf ↦ ?_⟩), fun n u hu ↦ ?_⟩
  · exact h2 _ (Or.inl ⟨(P, N), ⟨⟨hP, hN⟩, hf⟩, rfl⟩)
  · by_contra hinf
    exact h3 ⟨(⟨P, hP⟩, ⟨N, hN⟩), hinf⟩ (hf.subset (inter_subset_inter_left _ (hZs _)))
  · exact h1 _ (Or.inl ⟨(P, N), ⟨⟨hP, hN⟩, hf⟩, rfl⟩)
  · by_contra hinf
    exact h4 ⟨(⟨P, hP⟩, ⟨N, hN⟩), hinf⟩ (hf.subset (sdiff_subset_sdiff_left (hZs' _)))
  · change x ∈ u.val ↔ y ∈ (h n ⟨u, hu⟩).val.val
    rw [hy₀ n u hu]
    constructor
    · exact fun h5 ↦ star_subset_iff.2 (h1 _ (Or.inr ⟨n, rfl⟩)) h5
    · intro h5
      by_contra h6
      have h7 := inter_mem (inter_mem (h n ⟨u, hu⟩).property
        (Ultrafilter.compl_mem_iff_notMem.2 h6)) h5
      exact infinite_of_mem h7 (h2 _ (Or.inr ⟨n, rfl⟩))

/-- Every set can be added to the right side. -/
private theorem exists_left {A B : ℕ → Set ℕ} (hA : Pairwise fun m n ↦ Disjoint (A m) (A n))
    (h : Maps A B) {S : Set (Set ℕ × Set ℕ)} (hc : S.Countable) (hS : Iso S)
    (hloc : ∀ r ∈ S, Loc h r) (hAB : ∀ n, (A n, B n) ∈ S) (y : Set ℕ) :
    ∃ x, Iso (insert (x, y) S) ∧ Loc h (x, y) := by
  obtain ⟨x, h1, h2⟩ := exists_right hA (fun n ↦ (h n).symm) (hc.image Prod.swap) hS.swap
    (by rintro _ ⟨r, hr, rfl⟩; exact (hloc r hr).swap) (fun n ↦ ⟨_, hAB n, rfl⟩) y
  refine ⟨x, ?_, h2.swap⟩
  have h3 := h1.swap
  rw [image_insert_eq, image_image] at h3
  simpa using h3

/-- The pieces themselves form a correspondence. -/
private theorem iso_pieces {A B : ℕ → Set ℕ} (hA : Pairwise fun m n ↦ Disjoint (A m) (A n))
    (hB : Pairwise fun m n ↦ Disjoint (B m) (B n)) (hAi : ∀ n, (A n).Infinite)
    (hBi : ∀ n, (B n).Infinite) : Iso (range fun n ↦ (A n, B n)) := by
  have key {A : ℕ → Set ℕ} (hA : Pairwise fun m n ↦ Disjoint (A m) (A n))
      (hAi : ∀ n, (A n).Infinite) {I J : Set ℕ} (hJ : J.Finite) :
      {x | (∀ i ∈ I, x ∈ A i) ∧ ∀ i ∈ J, x ∉ A i}.Finite ↔ ¬ ∃ k ∉ J, I ⊆ {k} := by
    constructor
    · rintro hf ⟨k, hk, hI⟩
      refine hAi k (hf.subset fun x hx ↦ ⟨fun i hi ↦ ?_, fun i hi hxi ↦ ?_⟩)
      · rwa [mem_singleton_iff.1 (hI hi)]
      · have hne : k ≠ i := fun h ↦ hk (h ▸ hi)
        exact disjoint_left.1 (hA hne) hx hxi
    · intro h
      refine finite_empty.subset fun x hx ↦ h ?_
      rcases I.eq_empty_or_nonempty with rfl | ⟨k, hk⟩
      · obtain ⟨k, hk⟩ := hJ.infinite_compl.nonempty
        exact ⟨k, hk, empty_subset _⟩
      · refine ⟨k, fun hkJ ↦ hx.2 k hkJ (hx.1 k hk), fun i hi ↦ ?_⟩
        by_contra hne
        exact disjoint_left.1 (hA hne) (hx.1 i hi) (hx.1 k hk)
  have hinj : Function.Injective fun n ↦ (A n, B n) := fun m n hmn ↦ by
    by_contra hne
    have h1 : A m = A n := congrArg Prod.fst hmn
    have h2 : Disjoint (A m) (A n) := hA hne
    rw [h1, disjoint_self] at h2
    exact (hAi n).nonempty.ne_empty h2
  intro P hP N hN
  obtain ⟨I, rfl⟩ := subset_range_iff_exists_image_eq.1 hP.2
  obtain ⟨J, rfl⟩ := subset_range_iff_exists_image_eq.1 hN.2
  have hJ : J.Finite := hN.1.of_finite_image hinj.injOn
  have h1 := (key hA hAi (I := I) hJ).trans (key hB hBi (I := I) hJ).symm
  simpa only [lft, rgt, forall_mem_image] using h1

/-! ### The recursion -/

/-- Recursion of length `ω₁` for a property of finite character. -/
private theorem exists_sequence {T : Type} {Q : Set T → Prop}
    (hQ : ∀ S, (∀ G ⊆ S, G.Finite → Q G) → Q S) (hQm : ∀ S S', S ⊆ S' → Q S' → Q S) {S₀ : Set T}
    (hS₀ : S₀.Countable) (h₀ : Q S₀) {P : OmegaOne → T → Prop}
    (step : ∀ S, S₀ ⊆ S → S.Countable → Q S → ∀ ξ, ∃ t, P ξ t ∧ Q (insert t S)) :
    ∃ F : OmegaOne → T, (∀ ξ, P ξ (F ξ)) ∧ Q (S₀ ∪ range F) := by
  classical
  obtain ⟨t₀, -⟩ := step S₀ Subset.rfl hS₀ h₀ (Classical.arbitrary _)
  let g (ξ : OmegaOne) (B : ∀ η < ξ, T) : T :=
    if h : ∃ t, P ξ t ∧ Q (insert t (S₀ ∪ range fun η : Iio ξ ↦ B η.val η.property)) then h.choose
    else t₀
  let F : OmegaOne → T := WellFoundedLT.fix g
  have hF (ξ) : F ξ = g ξ fun η _ ↦ F η := WellFoundedLT.fix_eq g ξ
  have hfine {I : Set OmegaOne} (h : ∀ ξ ∈ I, Q (insert (F ξ) (S₀ ∪ F '' Iio ξ))) :
      Q (S₀ ∪ F '' I) := by
    refine hQ _ fun G hG hfin ↦ ?_
    obtain ⟨J, hJI, hJ, hJG⟩ := exists_subset_image_finite_and.1
      ⟨G ∩ F '' I, inter_subset_right, hfin.inter_of_left _, rfl⟩
    have hGJ : G ⊆ S₀ ∪ F '' J := fun t ht ↦ (hG ht).imp id fun h ↦ hJG ▸ ⟨ht, h⟩
    rcases J.eq_empty_or_nonempty with rfl | hne
    · exact hQm _ _ (by simpa using hGJ) h₀
    obtain ⟨ξ, hξ, hmax⟩ := hJ.exists_maximalFor id J hne
    refine hQm _ _ (hGJ.trans ?_) (h ξ (hJI hξ))
    rintro t (ht | ⟨η, hη, rfl⟩)
    · exact Or.inr (Or.inl ht)
    · rcases ((le_total η ξ).elim id fun h ↦ hmax hη h : η ≤ ξ).eq_or_lt with rfl | h
      exacts [Or.inl rfl, Or.inr (Or.inr ⟨η, h, rfl⟩)]
  have key (ξ) : P ξ (F ξ) ∧ Q (insert (F ξ) (S₀ ∪ F '' Iio ξ)) := by
    induction ξ using WellFoundedLT.induction with
    | ind ξ ih =>
      have h1 : (range fun η : Iio ξ ↦ F η.val) = F '' Iio ξ := by rw [image_eq_range]
      have h2 : ∃ t, P ξ t ∧ Q (insert t (S₀ ∪ range fun η : Iio ξ ↦ F η.val)) := by
        rw [h1]
        exact step _ subset_union_left (hS₀.union ((OmegaOne.countable_Iio ξ).image F))
          (hfine fun η hη ↦ (ih η hη).2) ξ
      have h3 : F ξ = h2.choose := (hF ξ).trans (dite_eq_left h2)
      rw [h3, ← h1]
      exact h2.choose_spec
  refine ⟨F, fun ξ ↦ (key ξ).1, ?_⟩
  rw [← image_univ]
  exact hfine fun ξ _ ↦ (key ξ).2

/-- A correspondence containing all sets on both sides gives a homeomorphism. -/
private theorem Iso.exists_homeomorph {S : Set (Set ℕ × Set ℕ)} (hS : Iso S)
    (h1 : ∀ x, ∃ y, (x, y) ∈ S) (h2 : ∀ y, ∃ x, (x, y) ∈ S) :
    ∃ H : BetaNatRemainder ≃ₜ BetaNatRemainder, ∀ u, ∀ r ∈ S, r.1 ∈ u.val ↔ r.2 ∈ (H u).val := by
  choose f hf using hS.transfer
  choose g hg using hS.swap.transfer
  have hg' (v : BetaNatRemainder) : ∀ r ∈ S, r.2 ∈ v.val ↔ r.1 ∈ (g v).val := fun r hr ↦
    hg v _ (mem_image_of_mem _ hr)
  have hcont {f : BetaNatRemainder → BetaNatRemainder}
      (h : ∀ y : Set ℕ, ∃ x : Set ℕ, ∀ u, x ∈ u.val ↔ y ∈ (f u).val) : Continuous f := by
    refine continuous_iff_continuousAt.2 fun u G hG ↦ ?_
    obtain ⟨O, hO, hOo, huO⟩ := mem_nhds_iff.1 hG
    obtain ⟨y, hy, hyO⟩ := exists_star_subset hOo huO
    obtain ⟨x, hx⟩ := h y
    exact mem_map.2 (mem_of_superset ((isClopen_star x).isOpen.mem_nhds ((hx u).2 hy)) fun w hw ↦
      hO (hyO ((hx w).1 hw)))
  refine ⟨⟨⟨f, g, fun u ↦ ?_, fun v ↦ ?_⟩, hcont fun y ↦ ?_, hcont fun x ↦ ?_⟩, hf⟩
  · refine Subtype.ext (Ultrafilter.ext fun x ↦ ?_)
    obtain ⟨y, hy⟩ := h1 x
    exact ((hf u _ hy).trans (hg' (f u) _ hy)).symm
  · refine Subtype.ext (Ultrafilter.ext fun y ↦ ?_)
    obtain ⟨x, hx⟩ := h2 y
    exact ((hg' v _ hx).trans (hf (g v) _ hx)).symm
  · obtain ⟨x, hx⟩ := h2 y
    exact ⟨x, fun u ↦ hf u _ hx⟩
  · obtain ⟨y, hy⟩ := h1 x
    exact ⟨y, fun v ↦ hg' v _ hy⟩

/-- Under the continuum hypothesis, homeomorphisms between pairwise disjoint clopen pieces of `ℕ*`
have a common extension. -/
theorem exists_extension (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) {A B : ℕ → Set ℕ}
    (hA : Pairwise fun m n ↦ Disjoint (A m) (A n)) (hB : Pairwise fun m n ↦ Disjoint (B m) (B n))
    (hAi : ∀ n, (A n).Infinite) (hBi : ∀ n, (B n).Infinite)
    (h : ∀ n, {u : BetaNatRemainder // A n ∈ u.val} ≃ₜ {u : BetaNatRemainder // B n ∈ u.val}) :
    ∃ H : BetaNatRemainder ≃ₜ BetaNatRemainder, ∀ n u (hu : A n ∈ u.val),
      H u = (h n ⟨u, hu⟩).val := by
  obtain ⟨e, he⟩ : ∃ e : OmegaOne → Set ℕ ⊕ Set ℕ, Function.Surjective e := by
    have h1 : #(Set ℕ ⊕ Set ℕ) = #OmegaOne := by
      rw [mk_sum, lift_id, mk_set, mk_nat, two_power_aleph0, continuum_add_self, hCH]
      simp [OmegaOne]
    obtain ⟨e⟩ := Cardinal.eq.1 h1
    exact ⟨e.symm, e.symm.surjective⟩
  have hloc₀ : ∀ r ∈ range fun n ↦ (A n, B n), Loc h r := by
    rintro _ ⟨m, rfl⟩ n u hu
    by_cases hmn : m = n
    · subst hmn
      exact iff_of_true hu (h m ⟨u, hu⟩).property
    · refine iff_of_false (fun h1 ↦ ?_) fun h1 ↦ ?_
      · obtain ⟨z, hz, hz'⟩ := Filter.nonempty_of_mem (inter_mem h1 hu)
        exact disjoint_left.1 (hA hmn) hz hz'
      · obtain ⟨z, hz, hz'⟩ := Filter.nonempty_of_mem (inter_mem h1 (h n ⟨u, hu⟩).property)
        exact disjoint_left.1 (hB hmn) hz hz'
  obtain ⟨F, hF, hQ⟩ := exists_sequence (T := Set ℕ × Set ℕ)
    (Q := fun S ↦ Iso S ∧ ∀ r ∈ S, Loc h r) (S₀ := range fun n ↦ (A n, B n))
    (P := fun ξ r ↦ Sum.elim (fun x ↦ r.1 = x) (fun y ↦ r.2 = y) (e ξ))
    (fun S hS ↦ ⟨fun P hP N hN ↦ (hS (P ∪ N) (union_subset hP.2 hN.2) (hP.1.union hN.1)).1
        P ⟨hP.1, subset_union_left⟩ N ⟨hN.1, subset_union_right⟩,
      fun r hr ↦ (hS {r} (singleton_subset_iff.2 hr) (finite_singleton r)).2 r rfl⟩)
    (fun S S' hSS' hS ↦ ⟨fun P hP N hN ↦ hS.1 P ⟨hP.1, hP.2.trans hSS'⟩ N ⟨hN.1, hN.2.trans hSS'⟩,
      fun r hr ↦ hS.2 r (hSS' hr)⟩)
    (countable_range _) ⟨iso_pieces hA hB hAi hBi, hloc₀⟩ fun S hS₀ hSc hS ξ ↦ by
      have hmem (n) : (A n, B n) ∈ S := hS₀ (mem_range_self n)
      rcases e ξ with x | y
      · obtain ⟨y, h1, h2⟩ := exists_right hB h hSc hS.1 hS.2 hmem x
        exact ⟨(x, y), rfl, h1, forall_mem_insert.2 ⟨h2, hS.2⟩⟩
      · obtain ⟨x, h1, h2⟩ := exists_left hA h hSc hS.1 hS.2 hmem y
        exact ⟨(x, y), rfl, h1, forall_mem_insert.2 ⟨h2, hS.2⟩⟩
  obtain ⟨H, hH⟩ := hQ.1.exists_homeomorph
    (fun x ↦ by
      obtain ⟨ξ, hξ⟩ := he (.inl x)
      have h1 := hF ξ
      rw [hξ] at h1
      exact ⟨(F ξ).2, Or.inr ⟨ξ, Prod.ext h1 rfl⟩⟩)
    (fun y ↦ by
      obtain ⟨ξ, hξ⟩ := he (.inr y)
      have h1 := hF ξ
      rw [hξ] at h1
      exact ⟨(F ξ).1, Or.inr ⟨ξ, Prod.ext rfl h1⟩⟩)
  refine ⟨H, fun n u hu ↦ Subtype.ext (Ultrafilter.ext fun y ↦ ?_)⟩
  obtain ⟨ξ, hξ⟩ := he (.inr y)
  have h1 := hF ξ
  rw [hξ] at h1
  have h1 : (F ξ).2 = y := h1
  rw [← h1]
  have h2 : F ξ ∈ (range fun n ↦ (A n, B n)) ∪ range F := Or.inr ⟨ξ, rfl⟩
  exact (hH u _ h2).symm.trans (hQ.2 _ h2 n u hu)

end TopologyByExample.OpenProblems.Resolved.RemainderExtension

end
