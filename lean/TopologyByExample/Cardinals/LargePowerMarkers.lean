/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerWalk

/-!
# Finite sets of labelled coordinates with compatible unions

Use the walk coloring to constrain the simultaneous heights of labels
on different coordinates. Give each finite set a fresh marker and increase
colors to allow its own marker at arbitrary height. We show that among
more than κ many compatible finite sets there are two whose union is
compatible. This is the chain condition for the ensuing topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.ColorWalk

/-- A finite set of labelled coordinates. A coordinate may occur at
several heights. -/
abbrev Labels (κ : Cardinal.{0}) := Finset (SuccOrdIdx κ × ℕ)

variable {κ : Cardinal.{0}}

/-- A finite set satisfies the coloring bounds if the smaller height
of two labels on distinct coordinates never exceeds their color. -/
def Good (d : SuccOrdIdx κ → SuccOrdIdx κ → ℕ) (p : Labels κ) : Prop :=
  ∀ x ∈ p, ∀ y ∈ p, x.1 ≠ y.1 → min x.2 y.2 ≤ d x.1 y.1

theorem Good.mono {d : SuccOrdIdx κ → SuccOrdIdx κ → ℕ} {p q : Labels κ}
    (h : Good d p) (hs : q ⊆ p) : Good d q :=
  fun x hx y hy ↦ h x (hs hx) y (hs hy)

/-- A high coloring with a supply of distinct markers for finite sets. -/
structure Scheme (κ : Cardinal.{0}) where
  /-- Color of a pair. -/
  d : SuccOrdIdx κ → SuccOrdIdx κ → ℕ
  /-- The color is symmetric. -/
  symm : ∀ α β, d α β = d β α
  /-- Arbitrarily high cross colors. -/
  high : High d
  /-- The fresh coordinate for every finite set. -/
  mark : Labels κ ↪ SuccOrdIdx κ
  /-- The marker does not already occur in its set. -/
  fresh : ∀ p, ∀ x ∈ p, mark p ≠ x.1
  /-- The marker can be added at any height. -/
  allows : ∀ p, ∀ x ∈ p, x.2 ≤ d (mark p) x.1

theorem mk_labels (hk : ℵ₀ ≤ κ) : #(Labels κ) = Order.succ κ := by
  have hlo := hk.trans (Order.le_succ κ)
  have : Infinite (SuccOrdIdx κ) := aleph0_le_mk_iff.mp (by rwa [mk_succOrdIdx])
  rw [Labels, mk_finset_of_infinite, mk_prod, lift_id, lift_id, mk_nat, mk_succOrdIdx,
    mul_eq_max hlo le_rfl, max_eq_left hlo]

private theorem markers (hk : ℵ₀ ≤ κ) :
    ∃ m : Labels κ ↪ SuccOrdIdx κ, ∀ p, ∀ x ∈ p, m p ≠ x.1 := by
  have hlo := hk.trans (Order.le_succ κ)
  have he : #(Labels κ × ℕ) = #(SuccOrdIdx κ) := by
    rw [mk_prod, lift_id, lift_id, mk_nat, mk_labels hk, mk_succOrdIdx,
      mul_eq_max hlo le_rfl, max_eq_left hlo]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  have h (p : Labels κ) : ∃ n : ℕ, ∀ x ∈ p, e (p, n) ≠ x.1 := by
    have hi : Injective (fun n : ℕ ↦ e (p, n)) :=
      fun _ _ h ↦ congrArg Prod.snd (e.injective h)
    obtain ⟨n, hn⟩ := ((p.image Prod.fst).finite_toSet.preimage hi.injOn).exists_notMem
    exact ⟨n, fun x hx he ↦ hn (Finset.mem_image.mpr ⟨x, hx, he.symm⟩)⟩
  choose n hn using h
  exact ⟨⟨fun p ↦ e (p, n p), fun _ _ he ↦ congrArg Prod.fst (e.injective he)⟩, hn⟩

/-- Increasing colors preserves every lower bound supplied by the walk
coloring, so the marker requirements can be imposed simultaneously. -/
theorem exists_scheme (hk : ℵ₀ ≤ κ) : Nonempty (Scheme κ) := by
  obtain ⟨d, hsym, hd⟩ := exists_high hk
  obtain ⟨m, hm⟩ := markers hk
  let H : SuccOrdIdx κ → ℕ := extend m (fun p ↦ p.sup Prod.snd) (fun _ ↦ 0)
  refine ⟨⟨fun a b ↦ max (d a b) (max (H a) (H b)), ?_, ?_, m, hm, ?_⟩⟩
  · intro a b
    rw [hsym a b, max_comm (H a)]
  · intro A ha n
    obtain ⟨a, ha, b, hb, hna, hnb, h⟩ := hd A ha n
    exact ⟨a, ha, b, hb, hna, hnb, fun α hα β hβ ↦
      ⟨(h α hα β hβ).1, (h α hα β hβ).2.trans (le_max_left _ _)⟩⟩
  · intro p x hx
    refine le_trans ?_ ((le_max_left _ _).trans (le_max_right _ _))
    rw [show H (m p) = p.sup Prod.snd from m.injective.extend_apply _ _ _]
    exact Finset.le_sup (f := Prod.snd) hx

theorem Scheme.insert_good (s : Scheme κ) {p : Labels κ} (hp : Good s.d p) (n : ℕ) :
    Good s.d (insert (s.mark p, n) p) := by
  intro x hx y hy hne
  rcases Finset.mem_insert.mp hx with rfl | hx <;> rcases Finset.mem_insert.mp hy with rfl | hy
  · exact absurd rfl hne
  · exact (min_le_right _ _).trans (s.allows p y hy)
  · rw [s.symm]
    exact (min_le_left _ _).trans (s.allows p x hx)
  · exact hp x hx y hy hne

private theorem fiber_bound (hk : ℵ₀ ≤ κ) {I J : Type} (f : I → J) (hj : #J ≤ κ)
    (hf : ∀ j, #{i | f i = j} ≤ κ) : #I ≤ κ := by
  have h : (univ : Set I) ⊆ ⋃ j, {i | f i = j} := fun i _ ↦ mem_iUnion.mpr ⟨f i, rfl⟩
  rw [← mk_univ]
  exact (mk_le_mk_of_subset h).trans ((mk_iUnion_le _).trans
    ((mul_le_mul' hj (ciSup_le' hf)).trans (mul_eq_self hk).le))

private theorem good_of_cross (s : Scheme κ) {p q : Labels κ} (hp : Good s.d p)
    (hq : Good s.d q) (h : ∀ x ∈ p, ∀ y ∈ q, min x.2 y.2 ≤ s.d x.1 y.1) :
    Good s.d (p ∪ q) := by
  intro x hx y hy hne
  rcases Finset.mem_union.mp hx with hx | hx <;> rcases Finset.mem_union.mp hy with hy | hy
  · exact hp x hx y hy hne
  · exact h x hx y hy
  · rw [s.symm, min_comm]
    exact h y hy x hx
  · exact hq x hx y hy hne

private theorem good_of_erase {d : SuccOrdIdx κ → SuccOrdIdx κ → ℕ} {p q : Labels κ}
    {z : SuccOrdIdx κ × ℕ} (hp : Good d p) (hq : Good d q) (hz : z ∈ p) (hz' : z ∈ q)
    (h : Good d (p.erase z ∪ q.erase z)) : Good d (p ∪ q) := by
  intro x hx y hy hne
  by_cases he : x = z
  · subst x
    rcases Finset.mem_union.mp hy with hy | hy
    · exact hp z hz y hy hne
    · exact hq z hz' y hy hne
  by_cases he' : y = z
  · subst y
    rcases Finset.mem_union.mp hx with hx | hx
    · exact hp x hx z hz hne
    · exact hq x hx z hz' hne
  rw [← Finset.erase_union_distrib] at h
  exact h x (Finset.mem_erase.mpr ⟨he, hx⟩) y (Finset.mem_erase.mpr ⟨he', hy⟩) hne

/-- At fixed bounds on size and height, incompatible sets form a small
family. Cofinal supports contradict the high coloring. Otherwise split by
a common label and apply induction after erasing that label. -/
private theorem bounded_incompatible (hk : ℵ₀ ≤ κ) (s : Scheme κ) (m n : ℕ)
    {I : Type} (f : I → Labels κ) (hg : ∀ i, Good s.d (f i))
    (hn : ∀ i, ∀ x ∈ f i, x.2 ≤ n) (hm : ∀ i, (f i).card ≤ m)
    (hs : ∀ i j, Good s.d (f i ∪ f j) → i = j) : #I ≤ κ := by
  induction m generalizing I with
  | zero =>
    have : Subsingleton I := ⟨fun i j ↦ hs i j (by
      rw [Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero (hm i)), Finset.empty_union]
      exact hg j)⟩
    exact (lt_aleph0_of_finite I).le.trans hk
  | succ m ih =>
    by_cases he : ∃ i, f i = ∅
    · obtain ⟨i, hi⟩ := he
      have hall (j : I) : i = j := hs i j (by rw [hi, Finset.empty_union]; exact hg j)
      have : Subsingleton I := ⟨fun j k ↦ (hall j).symm.trans (hall k)⟩
      exact (lt_aleph0_of_finite I).le.trans hk
    let B (i : I) := (f i).image Prod.fst
    by_cases hc : CofinalBlocks (range B)
    · obtain ⟨_, ⟨i, rfl⟩, _, ⟨j, rfl⟩, hi, -, h⟩ := s.high _ hc n
      have hij : i = j := hs i j (good_of_cross s (hg i) (hg j) fun x hx y hy ↦
        (min_le_left _ _).trans ((hn i x hx).trans
          (h _ (Finset.mem_image_of_mem _ hx) _ (Finset.mem_image_of_mem _ hy)).2))
      subst j
      obtain ⟨x, hx⟩ := hi
      exact absurd (h x hx x hx).1 (lt_irrefl _)
    unfold CofinalBlocks at hc
    push Not at hc
    obtain ⟨γ, hγ⟩ := hc
    have hsmall (i : I) : ∃ x : Iic γ × ℕ, (x.1.val, x.2) ∈ f i := by
      have hne := Finset.ne_empty_iff_nonempty.mp (show f i ≠ ∅ from fun h ↦ he ⟨i, h⟩)
      obtain ⟨a, ha, hal⟩ := hγ (B i) (mem_range_self i) (hne.image _)
      obtain ⟨⟨b, k⟩, hb, rfl⟩ := Finset.mem_image.mp ha
      exact ⟨⟨⟨b, hal⟩, k⟩, hb⟩
    choose z hz using hsmall
    have hj : #(Iic γ × ℕ) ≤ κ := by
      rw [mk_prod, lift_id, lift_id, mk_nat]
      exact (mul_le_mul' (mk_Iic_succOrdIdx_le hk γ) hk).trans (mul_eq_self hk).le
    refine fiber_bound hk z hj fun a ↦ ?_
    let J := {i | z i = a}
    let w := (a.1.val, a.2)
    have hw (i : J) : w ∈ f i.val := by
      simpa only [show z i.val = a from i.property] using hz i.val
    refine ih (fun i : J ↦ (f i.val).erase w)
      (fun i ↦ (hg i.val).mono (Finset.erase_subset _ _))
      (fun i x hx ↦ hn _ _ (Finset.mem_of_mem_erase hx)) ?_ ?_
    · intro i
      rw [Finset.card_erase_of_mem (hw i)]
      exact Nat.sub_le_iff_le_add.mpr (hm i.val)
    · exact fun i j h ↦ Subtype.ext
        (hs i.val j.val (good_of_erase (hg _) (hg _) (hw i) (hw j) h))

/-- A family of good sets with pairwise bad unions has size at most κ. -/
theorem incompatible_le (hk : ℵ₀ ≤ κ) (s : Scheme κ) {I : Type} (f : I → Labels κ)
    (hg : ∀ i, Good s.d (f i)) (hs : ∀ i j, Good s.d (f i ∪ f j) → i = j) : #I ≤ κ := by
  let b (i : I) := ((f i).card, (f i).sup Prod.snd)
  apply fiber_bound hk b ((Cardinal.mk_le_aleph0 (α := ℕ × ℕ)).trans hk)
  intro a
  refine bounded_incompatible hk s a.1 a.2 (fun i ↦ f i.val) (fun i ↦ hg i.val)
    ?_ ?_ (fun i j h ↦ Subtype.ext (hs _ _ h))
  · intro i x hx
    rw [← i.property]
    exact Finset.le_sup (f := Prod.snd) hx
  · intro i
    exact (congrArg Prod.fst i.property).le

end TopologyByExample.Cardinals.ColorWalk
