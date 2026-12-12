/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DominatingScale
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Order.CountableDenseLinearOrder

/-!
# Slaloms controlling the ranks in a locally compact Scott space

We adapt Lemma 3.1 of Zhengmao He's *A locally compact dcpo is not
Scott sober*. Instead of covers by compact subsets of Cantor space,
we use eventual membership in finite sets of letters.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.He

/-- Alphabet at the indicated coordinate. -/
abbrev Letter (k : ℕ) := Fin (2 ^ (k+1))

/-- The product of the alphabets. -/
abbrev Path := ∀ k, Letter k

/-- A sequence of finite coordinate sets. -/
abbrev Mask := ∀ k, Finset (Letter k)

/-- Membership throughout a tail. -/
def Catches (M : Mask) (x : Path) := ∀ᶠ k in atTop, x k ∈ M k

/-- The sets covered at every width by a countable sequence of masks. -/
def Small (A : Set Path) : Prop :=
  ∀ n : ℕ, ∃ M : ℕ → Mask, (∀ j k, (M j k).card ≤ 2 ^ (k / (n+1))) ∧
    ∀ x ∈ A, ∃ j, Catches (M j) x

private theorem small_one (x : Path) : Small {x} := by
  intro n
  refine ⟨fun _ k ↦ {x k}, fun j k ↦ ?_, ?_⟩
  · rw [Finset.card_singleton]
    exact Nat.one_le_two_pow
  · rintro _ rfl
    exact ⟨0, Eventually.of_forall fun _ ↦ Finset.mem_singleton_self _⟩

private theorem small_seq {A : ℕ → Set Path} (ha : ∀ i, Small (A i)) :
    Small (⋃ i, A i) := by
  intro n
  choose M hsize hcat using fun i ↦ ha i n
  let e := Nat.pairEquiv
  refine ⟨fun j ↦ M (e.symm j).1 (e.symm j).2, fun j ↦ hsize _ _, ?_⟩
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨j, hj⟩ := hcat i x hi
  exact ⟨e (i,j), by simpa using hj⟩

private theorem not_small : ¬Small univ := by
  intro h
  obtain ⟨M, hM, hc⟩ := h 0
  have chooseLetter (k : ℕ) : ∃ l : Letter k, l ∉ M (Nat.unpair k).1 k := by
    have hlt : (M (Nat.unpair k).1 k).card < (Finset.univ : Finset (Letter k)).card := by
      simpa [Letter] using (hM (Nat.unpair k).1 k).trans_lt
        (show 2 ^ (k / 1) < 2 ^ (k+1) by simp [pow_succ])
    obtain ⟨l, _, hl⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
    exact ⟨l, hl⟩
  choose x hx using chooseLetter
  obtain ⟨j, hj⟩ := hc x trivial
  obtain ⟨k, hk⟩ := eventually_atTop.mp hj
  exact hx (Nat.pair j k) (by simpa using hk _ (Nat.right_le_pair j k))

/-- The additivity of the covering ideal. -/
def κ : Cardinal.{0} :=
  sInf {k | ∃ S : Set (Set Path), (∀ A ∈ S, Small A) ∧ ¬Small (⋃₀ S) ∧ #S = k}

private theorem minimum : ∃ S : Set (Set Path), (∀ A ∈ S, Small A) ∧
    ¬Small (⋃₀ S) ∧ #S = κ := by
  change κ ∈ {k | ∃ S : Set (Set Path), (∀ A ∈ S, Small A) ∧ ¬Small (⋃₀ S) ∧ #S = k}
  refine csInf_mem ⟨_, range (fun x : Path ↦ ({x} : Set Path)), ?_, ?_, rfl⟩
  · rintro _ ⟨x,rfl⟩
    exact small_one x
  · rw [show ⋃₀ range (fun x : Path ↦ ({x} : Set Path)) = univ from
      eq_univ_of_forall fun x ↦ ⟨_, mem_range_self x, rfl⟩]
    exact not_small


private theorem small_empty : Small ∅ :=
  fun _ ↦ ⟨fun _ _ ↦ ∅, fun _ _ ↦ by simp, fun _ hx ↦ hx.elim⟩

/-- Uncountably many stages are required. -/
theorem uncountable_κ : ℵ₀ < κ := by
  obtain ⟨S, hs, hn, he⟩ := minimum
  rw [← he]
  by_contra! hc
  have hne : S.Nonempty := by
    by_contra! h
    exact hn (by rw [h, sUnion_empty]; exact small_empty)
  obtain ⟨A,rfl⟩ := (le_aleph0_iff_set_countable.mp hc).exists_eq_range hne
  rw [sUnion_range] at hn
  exact hn (small_seq fun i ↦ hs _ (mem_range_self i))

/-- An ordinal indexing the stages. -/
abbrev Rank := κ.ord.ToType

/-- There are exactly κ ranks. -/
theorem card_rank : #Rank = κ := mk_ord_toType _

instance : Nonempty Rank := Cardinal.mk_ne_zero_iff.mp
  (card_rank.symm ▸ (aleph0_pos.trans uncountable_κ).ne')

private theorem closed_initial (a : Rank) : #(Iic a) < κ := by
  have hi : #(Iio a) < κ := by
    have he : Cardinal.ord #Rank = typeLT Rank := by
      rw [card_rank, Ordinal.type_toType]
    simpa only [card_rank] using Cardinal.mk_Iio_lt a he
  have he : Iic a = insert a (Iio a) := by
    ext b
    change b ≤ a ↔ b = a ∨ b < a
    exact le_iff_eq_or_lt
  rw [he, mk_insert (by simp : a ∉ Iio a)]
  exact Cardinal.add_lt_of_lt uncountable_κ.le hi (one_lt_aleph0.trans uncountable_κ)

/-- Nested small sets with non-small union. -/
theorem hierarchy : ∃ G : Rank → Set Path,
    Monotone G ∧ (∀ a, Small (G a)) ∧ ¬Small (⋃ a, G a) := by
  obtain ⟨S, hs, hn, he⟩ := minimum
  let e := Classical.choice (Cardinal.eq.mp (card_rank.trans he.symm))
  let H := fun a ↦ (e a).val
  let G := fun a ↦ ⋃₀ (H '' Iic a)
  have hmono : Monotone G := fun _ _ h ↦ sUnion_mono (image_mono (Iic_subset_Iic.mpr h))
  refine ⟨G,hmono,fun a ↦ ?_,fun h ↦ hn ?_⟩
  · by_contra hb
    have hle : κ ≤ #(H '' Iic a) := by
      unfold κ
      refine csInf_le' ⟨H '' Iic a, ?_, hb, rfl⟩
      rintro _ ⟨b,_,rfl⟩
      exact hs _ (e b).property
    exact (closed_initial a).not_ge (hle.trans mk_image_le)
  · have heq : ⋃ a, G a = ⋃₀ S := by
      ext x
      simp only [G, mem_iUnion, mem_sUnion, mem_image, mem_Iic]
      constructor
      · rintro ⟨a,_,⟨b,_,rfl⟩,hx⟩
        exact ⟨_,(e b).property,hx⟩
      · rintro ⟨A,hA,hx⟩
        obtain ⟨a,ha⟩ := e.surjective ⟨A,hA⟩
        exact ⟨a,A,⟨a,le_rfl,by simp [H,ha]⟩,hx⟩
    rwa [heq] at h

/-- The small sets attached to the ranks. -/
def family := hierarchy.choose

/-- Every initial segment is small. -/
theorem small_family (a) : Small (family a) := hierarchy.choose_spec.2.1 a

/-- The sets increase with rank. -/
theorem mono_family : Monotone family := hierarchy.choose_spec.1

/-- Countably many ranks admit a strict common bound. -/
theorem later (s : ℕ → Rank) : ∃ a, ∀ n, s n < a := by
  by_contra! h
  have he : (⋃ n, family (s n)) = ⋃ a, family a := by
    refine le_antisymm (iUnion_mono' fun n ↦ ⟨s n, subset_rfl⟩) ?_
    exact iUnion_mono' fun a ↦ (h a).imp fun _ hn ↦ mono_family hn
  have hu := small_seq fun i ↦ small_family (s i)
  rw [he] at hu
  exact hierarchy.choose_spec.2.2 hu

/-- One positive width exponent rules out capture of the whole hierarchy. -/
theorem obstruction : ∃ d : ℕ, ∀ M : ℕ → Mask,
    (∀ j k, (M j k).card ≤ 2 ^ (k / (d+1))) →
    ∃ a, ∃ x ∈ family a, ∀ j, ¬Catches (M j) x := by
  by_contra! h
  apply hierarchy.choose_spec.2.2
  intro n
  obtain ⟨M, hw, hc⟩ := h n
  refine ⟨M, hw, ?_⟩
  intro x hx
  obtain ⟨a,ha⟩ := mem_iUnion.mp hx
  exact hc a x ha

end TopologyByExample.He
