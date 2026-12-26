/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HausdorffKMenger.Words
public import TopologyByExample.Theorems.CoverGames
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Baire.Lemmas

/-!
# Branches and antichains in a tree of compact sets

For a compact set, consider the first nodes along each branch whose compact
sets miss it. Their union is closed by compact coherence and the antichain
condition. Its complement contains the original compact set. Baire category
in Cantor space shows that no countable family of these open sets can cover
all the compact bounds of branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames.Hausdorff

private def Thin (S : Set Word) : Prop :=
  ∀ t : ℕ → Word, StrictMono (fun i ↦ (t i).1) →
    (∀ i j, i < j → Disjoint (cylinder (t i)) (cylinder (t j))) →
    (∀ i, t i ∈ S) → False

private def firstMiss (S : Set Word) : Set Word :=
  {t | t ∉ S ∧ ∀ b ∈ cylinder t, ∀ n < t.1, word b n ∈ S}

private theorem finite_firstMiss_inter (S : Set Word) {T : Set Word} (ht : Thin T) :
    (firstMiss S ∩ T).Finite := by
  by_contra h
  have hlarge (m : ℕ) : ∃ t ∈ firstMiss S ∩ T, m < t.1 := by
    by_contra! hb
    let L (n : ℕ) := range (fun f : Fin n → Bool ↦ (⟨n, f⟩ : Word))
    have hf : (⋃ n ∈ Iic m, L n).Finite :=
      (finite_Iic m).biUnion fun n _ ↦ finite_range _
    exact h (hf.subset fun ⟨n, f⟩ hf ↦ mem_iUnion₂.mpr ⟨n, hb _ hf, mem_range_self f⟩)
  choose f hf hgt using hlarge
  let t : ℕ → Word := Nat.rec (f 0) fun _ w ↦ f w.1
  have hm (i) : t i ∈ firstMiss S ∩ T := by
    cases i with
    | zero => exact hf 0
    | succ j => exact hf (t j).1
  have hlen : StrictMono (fun i ↦ (t i).1) :=
    strictMono_nat_of_lt_succ fun i ↦ hgt (t i).1
  refine ht t hlen (fun i j hij ↦ disjoint_left.mpr ?_) fun i ↦ (hm i).2
  intro b hi hj
  have hx := (hm j).1.2 b hj _ (hlen hij)
  rw [word_eq_of_mem hi] at hx
  exact (hm i).1.1 hx

-- Flipping a single bit beyond the support of an open neighbourhood
-- produces incompatible prefixes whose lengths increase with the bit.
private theorem exists_miss {S : Set Word} (hs : Thin S)
    {V : Set (ℕ → Bool)} (hv : IsOpen V) (hne : V.Nonempty) :
    ∃ b ∈ V, ∃ n, word b n ∉ S := by
  by_contra! h
  obtain ⟨b, hb⟩ := hne
  obtain ⟨F, U, hu, hsub⟩ := isOpen_pi_iff.mp hv b hb
  obtain ⟨m, hm⟩ := F.finite_toSet.bddAbove
  let k (i : ℕ) := m + 1 + i
  let g (i : ℕ) := Function.update b (k i) (!(b (k i)))
  have hk : StrictMono k := fun i j hij ↦ Nat.add_lt_add_left hij _
  have hg (i) : g i ∈ V := by
    apply hsub
    intro j hj
    have hjk : j ≠ k i :=
      ((hm hj).trans_lt ((Nat.lt_succ_self m).trans_le (Nat.le_add_right _ i))).ne
    simpa only [g, Function.update_of_ne hjk] using (hu j hj).2
  refine hs (fun i ↦ word (g i) (k i + 1))
    (fun _ _ hij ↦ Nat.succ_lt_succ (hk hij))
    (fun i j hij ↦ disjoint_left.mpr ?_) fun i ↦ h _ (hg i) _
  intro c hi hj
  have e₁ : c (k i) = g i (k i) := hi ⟨k i, Nat.lt_succ_self _⟩
  have e₂ : c (k i) = g j (k i) := hj ⟨k i, (hk hij).trans (Nat.lt_succ_self _)⟩
  have he := e₁.symm.trans e₂
  simp [g, Function.update_of_ne (hk hij).ne] at he

private theorem firstMiss_dense {S : Set Word} (hs : Thin S) :
    Dense (⋃ t ∈ firstMiss S, cylinder t) := by
  classical
  refine dense_iff_inter_open.mpr fun V hv hne ↦ ?_
  obtain ⟨b, hb, h⟩ := exists_miss hs hv hne
  refine ⟨b, hb, mem_iUnion₂.mpr ⟨word b (Nat.find h), ?_, mem_cylinder_word _ _⟩⟩
  refine ⟨Nat.find_spec h, fun c hc n hn ↦ ?_⟩
  have he : word c n = word b n :=
    congrArg (Sigma.mk n) (funext fun i ↦ hc ⟨i.val, i.isLt.trans hn⟩)
  rw [he]
  exact not_not.mp (Nat.find_min h hn)

variable {X : Type*} (B : Word → Set X)

private def hits (K : Set X) := {t | (B t ∩ K).Nonempty}

private def escape (U : Set X) :=
  ⋃ t ∈ {s | Disjoint (B s) U}, cylinder t

private theorem open_escape (U : Set X) : IsOpen (escape B U) := by
  refine isOpen_biUnion fun t _ ↦ ?_
  rw [cylinder, ofPred_forall]
  refine isOpen_iInter_of_finite fun i ↦ ?_
  have h : Continuous (fun b : ℕ → Bool ↦ b i.val) := continuous_apply i.val
  exact (isOpen_discrete {t.2 i}).preimage h

variable [TopologicalSpace X] [T2Space X] [CompactlyCoherentSpace X]

private theorem closed_firstMiss_union (hc : ∀ t, IsCompact (B t))
    (ha : ∀ K, IsCompact K → Thin (hits B K)) (S : Set Word) :
    IsClosed (⋃ t ∈ firstMiss S, B t) := by
  refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hk ↦ ?_
  have hf := finite_firstMiss_inter S (ha K hk)
  have he : (Subtype.val : K → X) ⁻¹' (⋃ t ∈ firstMiss S, B t) =
      Subtype.val ⁻¹' (⋃ t ∈ firstMiss S ∩ hits B K, B t) := by
    ext x
    simp only [mem_preimage, mem_iUnion, exists_prop]
    exact ⟨fun ⟨t, ht, hx⟩ ↦ ⟨t, ⟨ht, x.val, hx, x.property⟩, hx⟩,
      fun ⟨t, ht, hx⟩ ↦ ⟨t, ht.1, hx⟩⟩
  rw [he]
  exact (hf.isClosed_biUnion fun t _ ↦ (hc t).isClosed).preimage continuous_subtypeVal

omit [T2Space X] [CompactlyCoherentSpace X] in
private theorem no_countable_cover
    (hbranch : ∀ b : ℕ → Bool, ∃ K : Set X, IsCompact K ∧
      ∀ n, (B (word b n) ∩ K).Nonempty)
    {F : Set (Set X)} (hf : F.Countable) (hd : ∀ U ∈ F, Dense (escape B U)) :
    ¬ Covers .compact F := by
  intro hcov
  obtain ⟨b, hb⟩ := (dense_biInter_of_isOpen (fun U _ ↦ open_escape B U) hf hd).nonempty
  obtain ⟨K, hk, hh⟩ := hbranch b
  obtain ⟨U, hu, hsub⟩ := hcov K hk
  obtain ⟨t, ht, hbt⟩ := mem_iUnion₂.mp (mem_iInter₂.mp hb U hu)
  obtain ⟨x, hx, hxk⟩ := hh t.1
  rw [word_eq_of_mem hbt] at hx
  exact disjoint_left.mp ht hx (hsub hxk)

/-- A tree of compact sets with compactly bounded branches and compact-finite
antichains contradicts the countable subcover property for k-covers of a
compactly coherent Hausdorff space. -/
theorem antichain_contradiction (hl : CountableSubcover .compact X)
    (B : Word → Set X) (hc : ∀ t, IsCompact (B t))
    (hbranch : ∀ b : ℕ → Bool, ∃ K : Set X, IsCompact K ∧
      ∀ n, (B (word b n) ∩ K).Nonempty)
    (hanti : ∀ K : Set X, IsCompact K → ∀ t : ℕ → Word,
      StrictMono (fun i ↦ (t i).1) →
      (∀ i j, i < j → Disjoint (cylinder (t i)) (cylinder (t j))) →
      (∀ i, (B (t i) ∩ K).Nonempty) → False) :
    False := by
  let F := {U : Set X | IsOpen U ∧ Dense (escape B U)}
  have hcov (K : Set X) (hk : IsCompact K) : ∃ U ∈ F, K ⊆ U := by
    let S := hits B K
    let U := (⋃ t ∈ firstMiss S, B t)ᶜ
    have ho : IsOpen U := (closed_firstMiss_union B hc hanti S).isOpen_compl
    refine ⟨U, ⟨ho, (firstMiss_dense (S := S) (hanti K hk)).mono ?_⟩, ?_⟩
    · refine biUnion_subset_biUnion_left fun t ht ↦ disjoint_left.mpr ?_
      exact fun x hx hu ↦ hu (mem_iUnion₂.mpr ⟨t, ht, hx⟩)
    · intro x hx hu
      obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.mp hu
      exact ht.1 ⟨x, hxt, hx⟩
  have hproper : univ ∉ F := fun h ↦
    no_countable_cover B hbranch (countable_singleton univ) (fun _ he ↦ he ▸ h.2)
      (fun K _ ↦ ⟨univ, rfl, subset_univ K⟩)
  obtain ⟨U, hu, _⟩ := hcov _ isCompact_empty
  obtain ⟨G, hsub, hg, hG⟩ := hl.out F ⟨⟨U, hu⟩, fun _ h ↦ h.1, fun _ ↦ hproper, hcov⟩
  exact no_countable_cover B hbranch hg (fun _ h ↦ (hsub h).2) hG

end TopologyByExample.CoverGames.Hausdorff
