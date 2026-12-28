/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.TreeLevels
import Mathlib.SetTheory.Cardinal.Aleph

/-!
# The antichains of a tree which is built from guesses

The task at `δ` asks for a proposal of chains, in the sense of `Scheduling`, for the set of nodes
below `δ` which is coded by a binary sequence. It depends only on the levels of the tree below `δ`,
hence on the earlier guesses. For an antichain `A` of the tree consider the set `y` of the nodes
which are above a member of `A` or comparable with no member of `A`. For some `δ` the part of `y`
below `δ` is dense and the guess at `δ` is correct for its code. Then each node of level `δ` is
above a member of `y` of smaller level, so all members of `A` have levels below `δ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Order
open scoped Finset

namespace TopologyByExample.Capturing

open OrdinalCombinatorics (OmegaOne)
open SplittingCompacta (countable_Iio exists_forall_lt)

private theorem exists_code : ∃ e : OmegaOne × ℕ → OmegaOne, Function.Injective e := by
  have h : Cardinal.mk (OmegaOne × ℕ) = Cardinal.mk OmegaOne := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_toType,
      Ordinal.card_omega, Cardinal.mk_nat]
    exact Cardinal.mul_eq_left (Cardinal.aleph0_le_aleph _) (Cardinal.aleph0_le_aleph _)
      Cardinal.aleph0_ne_zero
  obtain ⟨e⟩ := Cardinal.eq.mp h
  exact ⟨e, e.injective⟩

/-- An injection of the pairs into the countable ordinals. -/
noncomputable def code : OmegaOne × ℕ → OmegaOne := exists_code.choose

private theorem code_injective : Function.Injective code := exists_code.choose_spec

/-- The parts below `n` which do not have the proposed chain at `k`. -/
noncomputable def treeTask : Task where
  enum δ _ i := code (pos δ i)
  bad δ T k p := {q | q.1 = p.1 ∧ ¬ (chainOf p.2 k = p.1 ∧
    IsChain (Extends (below (tower T) δ) δ) (High δ) (q.2 : Set ℕ) k (chainOf p.2))}
  congr δ T T' h := by
    refine ⟨rfl, ?_⟩
    simp only [below_tower_congr δ h]

private theorem admits_iff {δ : OmegaOne} {T : OmegaOne → Guess} {k : ℕ} {p : ℕ × ℕ} {y : Set ℕ} :
    Admits (treeTask.bad δ T k p) y ↔ chainOf p.2 k = p.1 ∧
      IsChain (Extends (below (tower T) δ) δ) (High δ) y k (chainOf p.2) := by
  have hp (n : ℕ) : part (part y n : Set ℕ) n = part y n := by
    ext i
    simp only [mem_part, Finset.mem_coe]
    tauto
  constructor
  · intro h
    obtain ⟨h₁, h₂⟩ := not_not.mp fun hn ↦ h p.1 ⟨rfl, hn⟩
    exact ⟨h₁, h₂.congr (by rw [h₁, hp])⟩
  · rintro ⟨h₁, h₂⟩ n ⟨hn, hc⟩
    simp only at hn hc
    subst hn
    exact hc ⟨h₁, h₂.congr (by rw [h₁, hp])⟩

/-- Every chain is given by a natural number. -/
private theorem exists_chainOf {R H : ℕ → ℕ → Prop} {y : Set ℕ} {k : ℕ} {c : ℕ → ℕ}
    (h : IsChain R H y k c) : ∃ r, IsChain R H y k (chainOf r) := by
  have hc (i : ℕ) (hi : i ≤ k) :
      chainOf (Encodable.encode ((List.range (k + 1)).map c)) i = c i := by
    simp [chainOf, List.getD_eq_getElem?_getD, Nat.lt_succ_of_le hi]
  refine ⟨Encodable.encode ((List.range (k + 1)).map c), ?_, fun i hi ↦ ?_⟩
  · rw [hc 0 (Nat.zero_le _)]
    exact h.1
  · rw [hc i hi.le, hc (i + 1) hi]
    exact h.2 i hi

section Antichain

variable {T : OmegaOne → Guess}

/-- The node `s` is an initial segment of `t`. -/
@[expose] def Le (T : OmegaOne → Guess) (s t : Seq) : Prop := ∃ a, s ∈ tower T a ∧ cut t a = s

theorem Le.level_le {s t : Seq} {a b : OmegaOne} (h : Le T s t) (hs : s ∈ tower T a)
    (ht : t ∈ tower T b) : a ≤ b ∧ cut t a = s := by
  obtain ⟨a', hs', hc⟩ := h
  obtain rfl := level_unique T hs hs'
  refine ⟨?_, hc⟩
  by_contra! hlt
  have he : s = t := by
    conv_rhs => rw [← (isCofinal_of_mem_tower T ht).cut_self]
    rw [← hc]
    funext x
    by_cases hx : x < b
    · rw [cut_of_lt hx, cut_of_lt (hx.trans hlt)]
    · have h0 := (isCofinal_of_mem_tower T ht).zero x (not_lt.mp hx)
      rw [cut_of_le (not_lt.mp hx)]
      by_cases hxa : x < a
      · rw [cut_of_lt hxa, h0]
      · rw [cut_of_le (not_lt.mp hxa)]
  exact hlt.ne' (level_unique T hs (he ▸ ht))

private theorem Le.trans {s t u : Seq} {b : OmegaOne} (h : Le T s t) (h' : Le T t u)
    (ht : t ∈ tower T b) : Le T s u := by
  obtain ⟨a, hs, hc⟩ := id h
  obtain ⟨b', ht', hc'⟩ := h'
  obtain rfl := level_unique T ht ht'
  exact ⟨a, hs, by rw [← hc, ← hc', cut_cut _ (h.level_le hs ht).1]⟩

/-- The nodes above a member of `A` or comparable with no member of `A`. -/
private def dense (T : OmegaOne → Guess) (A : Set Seq) : Set Seq :=
  {t | (∃ a ∈ A, Le T a t) ∨ ∀ a ∈ A, ¬ Le T a t ∧ ¬ Le T t a}

/-- Every node has an extension above a member of the dense set. -/
private theorem exists_extension {A : Set Seq} (hA : ∀ a ∈ A, ∃ α, a ∈ tower T α) {α : OmegaOne}
    {s : Seq} (hs : s ∈ tower T α) : ∃ β, α ≤ β ∧ ∃ w ∈ tower T β, w ∈ dense T A ∧ cut w α = s := by
  have hself := (isCofinal_of_mem_tower T hs).cut_self
  by_cases h : ∃ a ∈ A, Le T s a
  · obtain ⟨a, ha, hsa⟩ := h
    obtain ⟨β, hβ⟩ := hA a ha
    obtain ⟨hle, hc⟩ := hsa.level_le hs hβ
    exact ⟨β, hle, a, hβ, .inl ⟨a, ha, β, hβ, (isCofinal_of_mem_tower T hβ).cut_self⟩, hc⟩
  · refine ⟨α, le_rfl, s, hs, ?_, hself⟩
    by_cases h' : ∃ a ∈ A, Le T a s
    · exact .inl h'
    · exact .inr fun a ha ↦ ⟨fun hl ↦ h' ⟨a, ha, hl⟩, fun hl ↦ h ⟨a, ha, hl⟩⟩

/-- **The antichains of the tower are countable**, if the guesses solve the task. -/
theorem countable_antichain (hT : ∀ (f x : Point) (g : OmegaOne → OmegaOne),
      ∃ δ, (Iio δ).Nonempty ∧ (∀ ξ < δ, g ξ < δ) ∧ treeTask.IsCorrect T f x δ)
    {A : Set Seq} (hA : ∀ a ∈ A, ∃ α, a ∈ tower T α)
    (hanti : ∀ a ∈ A, ∀ b ∈ A, Le T a b → a = b) : A.Countable := by
  classical
  let D := dense T A
  let f : Point := fun ξ ↦ decide (∃ q, code q = ξ ∧ num (tower T q.1) q.2 ∈ D)
  have hnum (α : OmegaOne) (n : ℕ) : num (tower T α) n ∈ tower T α := by
    exact (range_num (tower_spec T α).1 (tower_spec T α).2.1).subset (mem_range_self n)
  choose β hβ w hw hwD hwc using fun α n ↦ exists_extension hA (hnum α n)
  choose g hg using fun α ↦ exists_forall_lt
    (((countable_range (β α)).union (countable_range fun n ↦ code (α, n))).insert (succ α))
  obtain ⟨δ, hδ, hgδ, hcor⟩ := hT f f g
  have hclosed (α : OmegaOne) (hα : α < δ) :
      succ α < δ ∧ ∀ n, β α n < δ ∧ code (α, n) < δ := by
    have h := hgδ α hα
    exact ⟨(hg α _ (mem_insert _ _)).trans h, fun n ↦
      ⟨(hg α _ (.inr (.inl ⟨n, rfl⟩))).trans h, (hg α _ (.inr (.inr ⟨n, rfl⟩))).trans h⟩⟩
  have hlim : IsSuccLimit δ := by
    refine ⟨fun h ↦ hδ.elim fun a ha ↦ h.not_lt ha, fun a ha ↦ ?_⟩
    exact ha.2 (lt_succ a) (hclosed a ha.1).1
  let L := below (tower T) δ
  have hL : IsTree L δ := isTree_below T δ
  have hLe {a : OmegaOne} (ha : a < δ) : L a = tower T a := by simp [L, below, ha]
  let y : Set ℕ := {i | node L δ i ∈ D}
  have hy : reading (treeTask.enum δ T) δ f = y := by
    ext i
    have hi := pos_lt hδ i
    have hn : node L δ i = num (tower T (pos δ i).1) (pos δ i).2 := by rw [node, hLe hi]
    refine mem_reading.trans ⟨fun h ↦ ?_, fun h ↦ ⟨((hclosed _ hi).2 _).2, ?_⟩⟩
    · obtain ⟨q, hq, hqD⟩ := of_decide_eq_true h.2
      obtain rfl := code_injective hq
      exact (hn ▸ hqD : node L δ i ∈ D)
    · exact decide_eq_true ⟨pos δ i, rfl, hn ▸ h⟩
  -- the set is dense below `δ`
  have hd (n u : ℕ) : ∃ v, Extends L δ u v ∧ High δ n v ∧ ∃ a ∈ y, Extends L δ a v := by
    obtain ⟨α, hα⟩ : ∃ α, α = (pos δ u).1 := ⟨_, rfl⟩
    have hαδ : α < δ := hα ▸ pos_lt hδ u
    have hu : node L δ u = num (tower T α) (pos δ u).2 := by rw [node, hLe (pos_lt hδ u), hα]
    have hb := ((hclosed α hαδ).2 (pos δ u).2).1
    have hwL := hLe hb ▸ hw α (pos δ u).2
    obtain ⟨a, ha, haw⟩ := hL.exists_node hb hwL
    obtain ⟨v, hav, hcv, hv⟩ := hL.exists_high hδ n hb hwL
    refine ⟨v, ⟨hα ▸ (hβ α _).trans hav, ?_⟩, hv, a, ?_, ha ▸ hav, by rw [ha, haw, hcv]⟩
    · rw [← hα, ← cut_cut _ (hβ α (pos δ u).2), hcv, hwc, hu]
    · exact (haw ▸ hwD α _ : node L δ a ∈ D)
  have hev := hcor.event fun k ↦ by
    obtain ⟨c, hc⟩ := exists_isChain hd k
    obtain ⟨r, hr⟩ := exists_chainOf hc
    exact ⟨(chainOf r k, r), admits_iff.mpr ⟨rfl, hy ▸ hr⟩⟩
  rw [hy] at hev
  have hparts := hcor.part_mem
  rw [hy] at hparts
  have hfr : ∃ᶠ k in atTop, IsChain (Extends L δ) (High δ) y k (chainOf ((T δ).1 k).2) ∧
      #((T δ).2 (chainOf ((T δ).1 k).2 k)) < k := by
    refine (hev.and_eventually (hcor.narrow δ le_rfl)).mono fun k ⟨h, hn⟩ ↦ ?_
    obtain ⟨h₁, h₂⟩ := admits_iff.mp h
    refine ⟨h₂, h₁ ▸ ?_⟩
    have hk := hn ((h₂.1.trans (h₂.le (Nat.zero_le k) le_rfl)).trans_eq h₁)
    exact (Nat.lt_two_pow_self.trans Nat.lt_two_pow_self).trans_le hk
  -- each node of level `δ` is above a member of the dense set
  have hmeet (t : Seq) (ht : t ∈ tower T δ) : ∃ α < δ, ∃ z ∈ tower T α, z ∈ D ∧ cut t α = z := by
    rw [tower_eq] at ht
    obtain ⟨i, h, rfl⟩ := ht.2 hlim
    obtain ⟨a, ha, hat⟩ := h.choose_spec.meets y hparts hfr
    exact ⟨_, pos_lt hδ a, _, hLe (pos_lt hδ a) ▸ hL.node_mem hδ a, ha, hat⟩
  refine ((countable_Iio δ).biUnion fun α _ ↦ (tower_spec T α).1).mono fun a ha ↦ ?_
  obtain ⟨γ, hγ⟩ := hA a ha
  refine mem_iUnion₂.mpr ⟨γ, ?_, hγ⟩
  by_contra hge
  have hge : δ ≤ γ := not_lt.mp hge
  have ht : cut a δ ∈ tower T δ := by
    rcases hge.lt_or_eq with h | rfl
    · exact (isCofinal_of_mem_tower T hγ).cut_mem δ h
    · rwa [(isCofinal_of_mem_tower T hγ).cut_self]
  obtain ⟨α, hα, z, hz, hzD, hc⟩ := hmeet _ ht
  rw [cut_cut _ hα.le] at hc
  have hza : Le T z a := ⟨α, hz, hc⟩
  rcases hzD with ⟨a', ha', h⟩ | h
  · obtain rfl := hanti a' ha' a ha (h.trans hza hz)
    exact absurd (h.level_le hγ hz).1 (not_le.mpr (hα.trans_le hge))
  · exact (h a ha).2 hza

end Antichain

end TopologyByExample.Capturing
