/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Masks.Basic
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Preserving countably many finite support tests

At step `n` protect the first `n` requirements. Each requirement uses the
earlier finite prefix as its starting point. Compactness bounds the new
positions made invisible during the rest of the construction, and a finite
family of detecting characters is preserved for each position in turn.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.Masks

open RowForms

/-- Points chosen before a step. -/
def front (u : ℕ → K) (n : ℕ) := u '' Iio n

theorem finite_front (u : ℕ → K) (n : ℕ) : (front u n).Finite := (finite_Iio n).image _

private theorem front_mono (u : ℕ → K) {m n : ℕ} (h : m ≤ n) : front u m ⊆ front u n :=
  image_mono (Iio_subset_Iio h)

private theorem front_succ (u : ℕ → K) (n : ℕ) :
    front u (n + 1) = insert (u n) (front u n) := by
  ext x
  constructor
  · rintro ⟨m, hm, rfl⟩
    rcases (Nat.le_of_lt_succ hm).eq_or_lt with rfl | h
    · exact mem_insert _ _
    exact Or.inr ⟨m, h, rfl⟩
  rintro (rfl | ⟨m, hm, rfl⟩)
  · exact ⟨n, Nat.lt_succ_self n, rfl⟩
  exact ⟨m, Nat.lt_succ_of_lt hm, rfl⟩

/-- A common free ultrafilter is used only to make finitely many choices at once. -/
abbrev U : Ultrafilter ℕ := Ultrafilter.of atTop

/-- A rule for keeping the successive additions small. -/
def Strategy (J : Rule) (a : ℕ → ℕ → K) : Prop :=
  ∀ L : Dual, Nice L → ∀ d : ℕ, ∃ R : ℕ → Set K → K → Prop,
    (∀ n B, B.Finite → ∀ᶠ k in U, R n B (a n k)) ∧
    ∀ (u : ℕ → K) (j : ℕ), (∀ n ≥ j, R n (front u n) (u n)) →
      J.small (⋃ n ≥ j, extra L d (u n))

private theorem cut_mono {A B : Set K} (h : A ⊆ B) (L : Dual) :
    cut (cut L A) B = cut L B := by
  ext f
  exact ⟨fun hf ↦ ⟨hf.1.1, hf.2⟩, fun hf ↦ ⟨⟨hf.1, fun _ hx ↦ hf.2 _ (h hx)⟩, hf.2⟩⟩

private theorem pass {L : Dual} {d : ℕ} {u : ℕ → K} {j : ℕ}
    (h : ∀ n ≥ j, bad (cut L (front u (n + 1))) d ⊆ bad (cut L (front u n)) d ∪
      bad (cut L (front u j)) (d + d + (d + d)) ∪ extra (cut L (front u j)) d (u n))
    (hp : ∀ i, ∃ k ≥ j, i ∉ bad (cut L (front u k)) d → i ∉ bad (cut L (range u)) d) :
    bad (cut L (range u)) d ⊆ bad (cut L (front u j)) (d + d + (d + d)) ∪
      (⋃ n ≥ j, extra (cut L (front u j)) d (u n)) := by
  let S := bad (cut L (front u j)) (d + d + (d + d)) ∪
    (⋃ n ≥ j, extra (cut L (front u j)) d (u n))
  have aux (k : ℕ) (hk : j ≤ k) : bad (cut L (front u k)) d ⊆ S := by
    induction k, hk using Nat.le_induction with
    | base =>
      rintro i ⟨x, hx, he, hi⟩
      exact Or.inl ⟨x, hx.mono (by omega), he, hi⟩
    | succ n hn ih =>
      intro i hi
      rcases h n hn hi with (hs | hs) | hs
      · exact ih hs
      · exact Or.inl hs
      exact Or.inr (mem_iUnion₂.mpr ⟨n, hn, hs⟩)
  intro i hi
  obtain ⟨k, hk, he⟩ := hp i
  exact aux k hk (by_contra fun hn ↦ he hn hi)

private theorem make {J : Rule} {a : ℕ → ℕ → K} (st : Strategy J a)
    (ha : ∀ n, Tendsto (a n) atTop (𝓝 0)) (L : ℕ → Dual) (d : ℕ → ℕ)
    (hl : ∀ j, Nice (L j)) (hs : ∀ j, Safe J (L j)) :
    ∃ g : ℕ → ℕ, (∀ n, n ≤ g n) ∧
      ∀ j, J.small (bad (cut (L j) (range fun n ↦ a n (g n))) (d j)) := by
  classical
  choose R hr hb using fun (j : ℕ) (A : Set K) ↦ st _ ((hl j).cut A) (d j)
  choose V hv hp using fun (j : ℕ) (A : Set K) (i : I) ↦ protect ((hl j).cut A) (d j) i
  let S (n : ℕ) := ((Finset.range (n + 1)).product (Finset.range (n + 1)) : Finset I)
  let Step (n : ℕ) (u : ℕ → K) (x : K) := ∀ j ≤ n,
    R j (front u j) n (front u n) x ∧
    (bad (cut (cut (L j) (front u j)) (insert x (front u n))) (d j) ⊆
      bad (cut (cut (L j) (front u j)) (front u n)) (d j) ∪
      bad (cut (L j) (front u j)) (d j + d j + (d j + d j)) ∪
      extra (cut (L j) (front u j)) (d j) x) ∧
    ∀ k ≤ n, ∀ i ∈ S k, x ∈ V j (front u k) i
  have ex (n : ℕ) (u : ℕ → K) : ∀ᶠ m in U, Step n u (a n m) := by
    unfold Step
    refine (eventually_all_finite (finite_Iic n)).mpr fun j hj ↦
      (hr j _ _ _ (finite_front u n)).and ?_
    have ht := (ha n).mono_left (Ultrafilter.of_le _)
    refine (ht.eventually (grow ((hl j).cut (front u j)) (finite_front u n) (d j))).and ?_
    refine (eventually_all_finite (finite_Iic n)).mpr fun k hk ↦
      (eventually_all_finset (S k)).mpr fun i _ ↦ ht.eventually (hv _ _ _)
  let seq (n : ℕ) (s : Iio n → ℕ) (i : ℕ) := if h : i < n then a i (s ⟨i, h⟩) else 0
  obtain ⟨g, hg⟩ := select (E := ℕ) (fun n s m ↦ n ≤ m ∧ Step n (seq n s) (a n m))
    fun n s ↦ (((eventually_ge_atTop n).filter_mono (Ultrafilter.of_le _)).and
      (ex n (seq n s))).exists
  let u (n : ℕ) := a n (g n)
  have hu (n : ℕ) : Step n u (u n) := by
    have he (k) (hk : k ≤ n) : front (seq n (fun i ↦ g i.val)) k = front u k :=
      EqOn.image_eq fun i hi ↦ dite_eq_left ((show i < k from hi).trans_le hk)
    intro j hj
    obtain ⟨h₁, h₂, h₃⟩ := (hg n).2 j hj
    rw [he j hj, he n le_rfl] at h₁ h₂
    exact ⟨h₁, h₂, fun k hk ↦ by rw [← he k hk]; exact h₃ k hk⟩
  refine ⟨g, fun n ↦ (hg n).1, fun j ↦ ?_⟩
  refine J.mono (J.union ((hs j).restrict (finite_front u j) _)
    (hb j (front u j) u j fun n hn ↦ (hu n j hn).1)) (pass ?_ ?_)
  · intro n hn
    have he := (hu n j hn).2.1
    rw [← front_succ, cut_mono (front_mono u (hn.trans (Nat.le_succ _))),
      cut_mono (front_mono u hn)] at he
    exact he
  intro i
  let k := j + i.1 + i.2
  have hi : i ∈ S k := by simp [S, k]; omega
  let A := u '' Ici k
  have hA : A ⊆ V j (front u k) i := by
    rintro _ ⟨n, hn, rfl⟩
    exact (hu n j (le_trans (show j ≤ k by unfold k; omega) hn)).2.2 k hn i hi
  refine ⟨k, by unfold k; omega, fun hn hi' ↦ hp j _ _ A hA hn ?_⟩
  rcases hi' with ⟨x, hx, he, hxi⟩
  exact ⟨x, hx, fun f hf ↦ he f ⟨hf.1.1, by
    rintro _ ⟨n, rfl⟩
    rcases lt_or_ge n k with h | h
    · exact hf.1.2 _ ⟨n, h, rfl⟩
    exact hf.2 _ ⟨n, h, rfl⟩⟩, hxi⟩


/-- Continuous characters vanishing on prescribed sequences and initial rows. -/
def allowed (A : Set (ℕ → K)) (p : ℕ) : Dual where
  carrier := {f | Continuous f ∧ (∀ i : I, i.1 < p → f (unit i.1 i.2) = 0) ∧
    ∀ z ∈ A, ∀ n, f (z n) = 0}
  zero_mem' := ⟨continuous_const, fun _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩
  add_mem' := fun ha hb ↦ ⟨ha.1.add hb.1,
    fun i hi ↦ by rw [AddMonoidHom.add_apply, ha.2.1 i hi, hb.2.1 i hi, zero_add],
    fun z hz n ↦ by rw [AddMonoidHom.add_apply, ha.2.2 z hz, hb.2.2 z hz, zero_add]⟩
  neg_mem' := fun ha ↦ ⟨ha.1.neg,
    fun i hi ↦ by rw [AddMonoidHom.neg_apply, ha.2.1 i hi, neg_zero],
    fun z hz n ↦ by rw [AddMonoidHom.neg_apply, ha.2.2 z hz, neg_zero]⟩

/-- Every finite selection has small exceptional sets at every cutoff and weight. -/
def Suitable (J : Rule) (A : Set (ℕ → K)) : Prop :=
  ∀ B ⊆ A, B.Finite → ∀ p, Safe J (allowed B p)

theorem suitable_empty (J : Rule) : Suitable J ∅ := by
  intro B hb _ p d
  rw [subset_empty_iff.mp hb]
  refine J.mono (J.rows p) ?_
  rintro i ⟨x, _, he, hi⟩
  by_contra hn
  let f : K →+ F := ⟨⟨fun y ↦ y i, rfl⟩, fun _ _ ↦ rfl⟩
  refine hi (he f ⟨continuous_apply i, fun k hk ↦ ?_, by simp⟩)
  have hne : i ≠ k := fun h ↦ hn ((congrArg Prod.fst h).trans_lt hk)
  exact Pi.single_eq_of_ne hne _

/-- Select one point far along each row of an array of null sequences. -/
theorem choose_points {J : Rule} {A : Set (ℕ → K)} (h : Suitable J A) (hc : A.Countable)
    {a : ℕ → ℕ → K} (ha : ∀ n, Tendsto (a n) atTop (𝓝 0)) (st : Strategy J a) :
    ∃ g : ℕ → ℕ, (∀ n, n ≤ g n) ∧ Suitable J (insert (fun n ↦ a n (g n)) A) := by
  classical
  have : Countable A := hc.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (Finset A × ℕ × ℕ)
  let B (n : ℕ) := Subtype.val '' ((e n).1 : Set A)
  let L (n : ℕ) := allowed (B n) (e n).2.1
  have hl (n : ℕ) : Nice (L n) := fun _ hf ↦ hf.1
  have hs (n : ℕ) : Safe J (L n) := h _ (image_subset_iff.mpr fun x _ ↦ x.property)
    ((e n).1.finite_toSet.image _) _
  obtain ⟨g, hg, hv⟩ := make st ha L (fun n ↦ (e n).2.2) hl hs
  let u (n : ℕ) := a n (g n)
  refine ⟨g, hg, fun V hV hf p d ↦ ?_⟩
  let T := (hf.preimage (Subtype.val_injective (p := (· ∈ A))).injOn).toFinset
  obtain ⟨n, hn⟩ := he (T, p, d)
  have ht : J.small (bad (cut (allowed (Subtype.val '' (T : Set A)) p) (range u)) d) := by
    simpa only [L, B, hn, u] using hv n
  refine J.mono ht ?_
  rintro i ⟨x, hx, hy, hi⟩
  refine ⟨x, hx, fun f hF ↦ hy f ⟨hF.1.1, hF.1.2.1, fun z hz k ↦ ?_⟩, hi⟩
  rcases hV hz with heq | hm
  · rw [show z = u from heq]
    exact hF.2 _ (mem_range_self _)
  exact hF.1.2.2 _ ⟨⟨z, hm⟩, by simp [T, hz], rfl⟩ _

end TopologyByExample.OpenProblems.Resolved.Masks
