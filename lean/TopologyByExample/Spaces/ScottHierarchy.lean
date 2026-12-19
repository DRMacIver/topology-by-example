/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottReduction

/-!
# Iterating row unions

Start with finite sets and allow one more layer of row unions at each
stage. When a row varies, find the first block taking uncountably many
values and reduce that block. The remaining blocks already lie high.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.ScottLadder

open OrdinalCombinatorics

/-- The least countable ordinal supplies the initial stage. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

variable (d : System)

/-- The union of the blocks starting at the given position in a row. -/
def Row.tail {a : I} (R : Row a) (m : ℕ) : Set I := ⋃ n ≥ m, R.block n

/-- Include a tail if all blocks in its row belong to the given stage. -/
def tails (A : Family) : Family :=
  {s | ∃ a : d.active, ∃ m, s = (d.row a).tail m ∧ ∀ n, (d.row a).block n ∈ A}

/-- The singleton supports. -/
def atoms : Family := range fun x : I ↦ {x}

/-- The successive stages of the hierarchy. -/
def stage : ℕ → Family
  | 0 => hull atoms
  | n + 1 => hull (stage n ∪ tails d (stage n))

theorem additive (n : ℕ) : Additive (stage d n) := by
  cases n <;> exact additive_hull _

theorem increase : Monotone (stage d) :=
  monotone_nat_of_le_succ fun _ ↦ subset_union_left.trans (subset_hull _)

theorem tail_mem {n : ℕ} {a : d.active}
    (h : ∀ k, (d.row a).block k ∈ stage d n) (m : ℕ) :
    (d.row a).tail m ∈ stage d (n+1) :=
  subset_hull _ (Or.inr ⟨a, m, rfl, h⟩)

theorem empty_mem (n : ℕ) : ∅ ∈ stage d n := (increase d (Nat.zero_le n)) (empty_hull _)

theorem atom_mem (x : I) : {x} ∈ stage d 0 := subset_hull _ (mem_range_self x)

private theorem hull_all {A : Family} {p : Set I → Prop} (he : p ∅)
    (hu : ∀ x y, p x → p y → p (x ∪ y)) (ha : ∀ x ∈ A, p x) :
    ∀ x ∈ hull A, p x := by
  intro x hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  clear hx
  induction n generalizing x with
  | zero => exact (show x = ∅ from hn).symm ▸ he
  | succ n ih =>
    obtain ⟨y, hy, z, hz, rfl⟩ := hn
    exact hu _ _ (ih _ hy) (ha _ hz)

theorem stage_countable (n : ℕ) : ∀ x ∈ stage d n, x.Countable := by
  induction n with
  | zero =>
    apply hull_all countable_empty (fun _ _ ↦ Countable.union)
    rintro _ ⟨x, rfl⟩
    exact countable_singleton x
  | succ n ih =>
    apply hull_all countable_empty (fun _ _ ↦ Countable.union)
    rintro x (hx | ⟨a, m, rfl, h⟩)
    · exact ih _ hx
    exact countable_iUnion fun k ↦ countable_iUnion fun _ ↦ ih _ (h k)

private theorem atoms_reduce : Reduces atoms {∅} (stage d 0) := by
  intro u hu
  choose x hx using hu
  by_cases h : (range x).Countable
  · obtain ⟨r, _, p, hp, he⟩ := repeats x h
    exact Or.inl ⟨{r}, mem_range_self r, p, hp, fun i ↦ by rw [← hx, he]⟩
  have hhigh (i : I) : ∃ j, i ≤ j ∧ i < x j := by
    obtain ⟨b, hb⟩ := exists_bound_of_countable ((to_countable (Iio i)).image x)
    obtain ⟨w, hw⟩ := exists_gt (max b i)
    obtain ⟨y, ⟨j, rfl⟩, hy⟩ := isCofinal_of_uncountable h w
    obtain ⟨h1, h2⟩ := max_lt_iff.mp (hw.trans_le hy)
    exact ⟨j, le_of_not_gt fun hj ↦ not_lt_of_ge h1.le (hb (mem_image_of_mem x hj)), h2⟩
  choose p hp he using hhigh
  exact Or.inr ⟨∅, rfl, p, hp, fun i ↦
    ⟨_, atom_mem d (x (p i)), singleton_nonempty _, singleton_subset_iff.mpr (he i),
      by rw [empty_union]; exact (hx _).symm⟩⟩

private theorem sparse {α : Type} (f : I → α) (hf : ¬(range f).Countable) :
    ∃ p : I → I, Thin p ∧ ∀ q : I → I, Thin q → ∀ r, ¬∀ i, f (p (q i)) = r := by
  have aux (b : I) : ∃ i, b ≤ i ∧ f i ∉ f '' Iio b := by
    have hh : ¬range f ⊆ f '' Iio b := fun h ↦
      hf (((to_countable (Iio b)).image f).mono h)
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := not_subset.mp hh
    exact ⟨i, le_of_not_gt fun h ↦ hi (mem_image_of_mem f h), hi⟩
  choose p hp he using aux
  refine ⟨p, hp, fun q hq _ hh ↦ ?_⟩
  obtain ⟨b, hb⟩ := exists_gt (p (q ⊥))
  exact he (q b) ⟨p (q ⊥), hb.trans_le (hq _), (hh _).trans (hh _).symm⟩

private theorem vary_block (a : I → d.active) (m : ℕ)
    (h : ¬(range (fun i ↦ (d.row (a i)).tail m)).Countable) :
    ∃ k ≥ m, ¬(range (fun i ↦ (d.row (a i)).block k)).Countable := by
  by_contra! hc
  have hall : (⋃ k : ℕ, ⋃ _ : m ≤ k, ⋃ i, (d.row (a i)).block k).Countable := by
    refine countable_iUnion fun k ↦ countable_iUnion fun hk ↦ ?_
    rw [← sUnion_range]
    apply (hc k hk).sUnion
    rintro _ ⟨i, rfl⟩
    exact (to_countable (Iio (a i).val)).mono ((d.row (a i)).below k)
  obtain ⟨b, hb⟩ := exists_bound_of_countable hall
  have hle (i : I) : (a i).val ≤ b := by
    by_contra! hn
    obtain ⟨n, hh⟩ := (d.row (a i)).high b hn
    obtain ⟨x, hx⟩ := (d.row (a i)).inhabited (max m n)
    have hx' : b < x := hh _ (le_max_right m n) hx
    exact hx'.not_ge (show x < b from hb
      (mem_iUnion₂.mpr ⟨max m n, le_max_left _ _, mem_iUnion.mpr ⟨i, hx⟩⟩)).le
  obtain ⟨c, hc⟩ := exists_gt b
  have hca : (range a).Countable :=
    ((to_countable (Iio c)).preimage (f := @Subtype.val _ (· ∈ d.active))
      Subtype.val_injective).mono
      (by rintro _ ⟨i, rfl⟩; exact (hle i).trans_lt hc)
  apply h
  refine (hca.image (fun j ↦ (d.row j).tail m)).mono ?_
  rintro _ ⟨i, rfl⟩
  exact ⟨a i, mem_range_self _, rfl⟩

private def early (a : d.active) (m k : ℕ) : Set I :=
  ⋃ j ∈ Finset.Ico m k, (d.row a).block j

private theorem early_mem {a : d.active} {n : ℕ} (m k : ℕ)
    (h : ∀ j, (d.row a).block j ∈ stage d n) : early d a m k ∈ stage d n := by
  unfold early
  induction Finset.Ico m k using Finset.induction_on with
  | empty => simpa using empty_mem d n
  | insert j s _ ih =>
    rw [Finset.set_biUnion_insert]
    exact additive d _ (h j) ih

private theorem early_countable (a : I → d.active) (m k : ℕ)
    (h : ∀ j, m ≤ j → j < k → (range fun i ↦ (d.row (a i)).block j).Countable) :
    (range fun i ↦ early d (a i) m k).Countable := by
  let J := ↥(Finset.Ico m k)
  let F (j : J) := range fun i ↦ (d.row (a i)).block j.val
  have hc (j : J) : Countable (F j) :=
    (h _ (Finset.mem_Ico.mp j.property).1 (Finset.mem_Ico.mp j.property).2).to_subtype
  let P (g : ∀ j : J, F j) := ⋃ j, (g j).val
  refine (countable_range P).mono ?_
  rintro _ ⟨i, rfl⟩
  refine ⟨fun j ↦ ⟨_, mem_range_self i⟩, ?_⟩
  ext x
  simp [P, early, J]

private theorem rest_tail {a : d.active} {n : ℕ} (ha : ∀ j, (d.row a).block j ∈ stage d n)
    {m k : ℕ} (hk : m ≤ k) {r : Set I} {i : I} (hr : Rest (stage d n) r ((d.row a).block k) i) :
    Rest (stage d (n+1)) (early d a m k ∪ r) ((d.row a).tail m) i := by
  obtain ⟨t, ht, hn, hl, he⟩ := hr
  have ht' : t ⊆ (d.row a).block k := he.symm ▸ subset_union_right
  have hh : (d.row a).tail (k+1) ⊆ Ioi i := by
    obtain ⟨x, hx⟩ := hn
    intro y hy
    obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp hy
    exact (show i < x from hl hx).trans ((d.row a).sep _ _ hj x (ht' hx) _ hy)
  refine ⟨_, additive d _ (increase d (Nat.le_succ _) ht) (tail_mem d ha (k+1)),
    hn.mono subset_union_left, union_subset hl hh, ?_⟩
  rw [union_assoc, ← union_assoc r, ← he]
  ext y
  constructor
  · intro hy
    obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp hy
    rcases lt_trichotomy j k with lt | rfl | gt
    · exact Or.inl (mem_iUnion₂.mpr ⟨j, Finset.mem_Ico.mpr ⟨hj, lt⟩, hy⟩)
    · exact Or.inr (Or.inl hy)
    exact Or.inr (Or.inr (mem_iUnion₂.mpr ⟨_, gt, hy⟩))
  rintro (hy | hy | hy)
  · obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp hy
    exact mem_iUnion₂.mpr ⟨j, (Finset.mem_Ico.mp hj).1, hy⟩
  · exact mem_iUnion₂.mpr ⟨k, hk, hy⟩
  obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp hy
  exact mem_iUnion₂.mpr ⟨j, (hk.trans (Nat.le_succ _)).trans hj, hy⟩

private theorem fixed_start (n m : ℕ) (h : Reduces (stage d n) (stage d n) (stage d n))
    (a : I → d.active) (ha : ∀ i j, (d.row (a i)).block j ∈ stage d n)
    (hu : ¬(range (fun i ↦ (d.row (a i)).tail m)).Countable) :
    ∃ r ∈ stage d n, ∃ p : I → I, Thin p ∧
      ∀ i, Rest (stage d (n+1)) r ((d.row (a (p i))).tail m) i := by
  classical
  have hv := vary_block d a m hu
  let k := Nat.find hv
  have hmk : m ≤ k := (Nat.find_spec hv).1
  obtain ⟨p, hp, hs⟩ := sparse _ (Nat.find_spec hv).2
  have he := early_countable d a m k (fun j hm hj ↦
    by_contra fun hn ↦ Nat.find_min hv hj ⟨hm, hn⟩)
  obtain ⟨R, ⟨l, rfl⟩, q, hq, hR⟩ := repeats (fun i ↦ early d (a (p i)) m k)
    (he.mono (by rintro _ ⟨i, rfl⟩; exact mem_range_self _))
  let f (i : I) := (d.row (a (p (q i)))).block k
  rcases h f (fun i ↦ ha _ _) with ⟨r, _, t, ht, he⟩ | ⟨r, hr, t, ht, hh⟩
  · exact (hs (q ∘ t) (fun i ↦ (ht i).trans (hq _)) r he).elim
  refine ⟨_, additive d _ (early_mem d m k (ha (p l))) hr, p ∘ q ∘ t,
    fun i ↦ ((ht i).trans (hq _)).trans (hp _), fun i ↦ ?_⟩
  change ∀ j, early d (a (p (q j))) m k = early d (a (p l)) m k at hR
  rw [← hR (t i)]
  exact rest_tail d (ha _) hmk (hh i)

private theorem tails_reduce {n : ℕ} (h : Reduces (stage d n) (stage d n) (stage d n)) :
    Reduces (tails d (stage d n)) (stage d n) (stage d (n+1)) := by
  intro u hu
  choose a m he ha using hu
  obtain ⟨k, _, p, hp, hk⟩ := repeats m (to_countable _)
  have eq (i) : u (p i) = (d.row (a (p i))).tail k := by rw [he, hk]
  by_cases hc : (range (fun i ↦ u (p i))).Countable
  · obtain ⟨r, ⟨j, rfl⟩, q, hq, hq'⟩ := repeats _ hc
    exact Or.inl ⟨u (p j), ⟨_, _, he _, ha _⟩, p ∘ q, fun i ↦ (hq i).trans (hp _), hq'⟩
  have hn : ¬(range (fun i ↦ (d.row (a (p i))).tail k)).Countable := by
    simpa only [eq] using hc
  obtain ⟨r, hr, q, hq, hh⟩ := fixed_start d n k h (a ∘ p) (fun i ↦ ha _) hn
  refine Or.inr ⟨r, hr, p ∘ q, fun i ↦ (hq i).trans (hp _), fun i ↦ ?_⟩
  rw [Function.comp_apply, eq]
  exact hh i

theorem self_reduce (n : ℕ) : Reduces (stage d n) (stage d n) (stage d n) := by
  induction n with
  | zero =>
    exact reduces_hull ((atoms_reduce d).roots (singleton_subset_iff.mpr (empty_mem d 0)))
  | succ n ih =>
    have hsub := increase d (Nat.le_succ n)
    exact reduces_hull (((ih.mono hsub).union (tails_reduce d ih)).roots hsub)

theorem stage_built (n : ℕ) : Built (stage d) (stage d n) := by
  induction n with
  | zero =>
    have he : Built (stage d) {∅} :=
      .small (countable_singleton _) (singleton_subset_iff.mpr (mem_iUnion.mpr ⟨0, empty_mem d 0⟩))
    have h : Built (stage d) atoms := .step
      (fun _ ⟨i, hi⟩ ↦ hi ▸ mem_iUnion.mpr ⟨0, atom_mem d i⟩) he (atoms_reduce d)
    exact h.hull (increase d) (additive d) (empty_mem d 0)
  | succ n ih =>
    have ht : Built (stage d) (tails d (stage d n)) := by
      refine .step ?_ ih (tails_reduce d (self_reduce d n))
      rintro _ ⟨_, m, rfl, h⟩
      exact mem_iUnion.mpr ⟨_, tail_mem d h m⟩
    exact (ih.union ht).hull (increase d) (additive d) (empty_mem d 0)

/-- Every support has bounded trace below each omitted limit stage. -/
theorem bounded_trace {a : I} (hl : IsSuccLimit a) (ha : a ∉ d.active) (n : ℕ) :
    ∀ s ∈ stage d n, ∃ b < a, ∀ x ∈ s, x < a → x ≤ b := by
  let P (s : Set I) := ∃ b < a, ∀ x ∈ s, x < a → x ≤ b
  have emp : P ∅ := ⟨⊥, hl.bot_lt, by simp⟩
  have pair : ∀ s t, P s → P t → P (s ∪ t) := by
    rintro s t ⟨b, hb, hs⟩ ⟨c, hc, ht⟩
    refine ⟨max b c, max_lt hb hc, ?_⟩
    rintro x (hx | hx) hxa
    · exact (hs x hx hxa).trans (le_max_left _ _)
    exact (ht x hx hxa).trans (le_max_right _ _)
  induction n with
  | zero =>
    apply hull_all emp pair
    rintro _ ⟨x, rfl⟩
    by_cases h : x < a
    · exact ⟨x, h, by simp⟩
    exact ⟨⊥, hl.bot_lt, by simpa using fun hx ↦ (h hx).elim⟩
  | succ n ih =>
    apply hull_all emp pair
    rintro x (hx | ⟨b, m, rfl, hb⟩)
    · exact ih _ hx
    rcases lt_trichotomy b.val a with lt | eq | gt
    · refine ⟨_, lt, fun x hx _ ↦ ?_⟩
      obtain ⟨j, _, hx⟩ := mem_iUnion₂.mp hx
      exact (show x < b.val from (d.row b).below j hx).le
    · exact (ha (eq ▸ b.property)).elim
    obtain ⟨k, hk⟩ := (d.row b).high a gt
    obtain ⟨c, hc, hs⟩ := ih _ (early_mem d m k hb)
    refine ⟨c, hc, fun x hx hxa ↦ hs x ?_ hxa⟩
    obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp hx
    have hjk : j < k := lt_of_not_ge fun h ↦ hxa.not_ge (show a < x from hk j h hx).le
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_Ico.mpr ⟨hj, hjk⟩, hx⟩

end TopologyByExample.ScottLadder
