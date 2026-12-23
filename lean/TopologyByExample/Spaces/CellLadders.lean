/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinLadders
import all TopologyByExample.Spaces.ColouredGuess

/-!
# Ladders through cells

The points are triples `(k, i, m)` of natural numbers. The points with given `k` form a block, and
those with given `k` and `i` form a cell. Under diamond we choose supports, each of which is a graph
`{(k, g k, h k) : k}` with `g k ≤ k`. Every such `g` occurs. The supports are chosen so that finite
choices from countably many covers can be made to avoid all finite unions of supports.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.CellLadders

open OrdinalCombinatorics Coloured
open LuzinLadders (fin fin_mono fin_subset exists_subset_fin countable_finsets)

/-- The least countable ordinal supplies the initial stage. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

/-- The points. -/
abbrev Pt := ℕ × ℕ × ℕ

/-- The point of a cell chosen in each block. -/
def graph (g h : ℕ → ℕ) : Set Pt := range fun k ↦ (k, g k, h k)

/-- The trace of a set on a cell. -/
def trace (v : Set Pt) (k i : ℕ) : Set ℕ := {m | (k, i, m) ∈ v}

/-- From some block on, the traces on the cells used have bounded size. -/
def Thin (v : Set Pt) (s l : ℕ) : Prop := ∀ k ≥ l, ∀ i ≤ k, (trace v k i).encard ≤ s

theorem Thin.mono {v w : Set Pt} {s t l m : ℕ} (h : Thin w s l) (hv : v ⊆ w) (hs : s ≤ t)
    (hl : l ≤ m) : Thin v t m := fun k hk i hi ↦
  (encard_le_encard (show trace v k i ⊆ trace w k i from fun _ hm ↦ hv hm)).trans
    ((h k (hl.trans hk) i hi).trans (Nat.cast_le.mpr hs))

theorem Thin.union {v w : Set Pt} {s t l m : ℕ} (h : Thin v s l) (h' : Thin w t m) :
    Thin (v ∪ w) (s + t) (max l m) := fun k hk i hi ↦ by
  refine (encard_union_le (trace v k i) (trace w k i)).trans ?_
  push_cast
  exact add_le_add (h k ((le_max_left _ _).trans hk) i hi) (h' k ((le_max_right _ _).trans hk) i hi)

theorem thin_sUnion {S : Finset (Set Pt)} (h : ∀ v ∈ S, ∃ s l, Thin v s l) :
    ∃ s l, Thin (⋃₀ ↑S) s l := by
  classical
  induction S using Finset.induction_on with
  | empty => exact ⟨0, 0, fun k _ i _ ↦ by simp [trace]⟩
  | insert v S _ ih =>
    obtain ⟨s, l, hs⟩ := ih fun w hw ↦ h w (Finset.mem_insert_of_mem hw)
    obtain ⟨t, m, ht⟩ := h v (Finset.mem_insert_self _ _)
    rw [Finset.coe_insert, sUnion_insert]
    exact ⟨_, _, ht.union hs⟩

/-- A graph has at most one point in each cell. -/
theorem thin_graph (g h : ℕ → ℕ) : Thin (graph g h) 1 0 := fun k _ i _ ↦ by
  rw [Nat.cast_one, encard_le_one_iff]
  rintro a b ⟨x, hx⟩ ⟨y, hy⟩
  simp only [Prod.mk.injEq] at hx hy
  obtain ⟨rfl, -, rfl⟩ := hx
  obtain ⟨rfl, -, rfl⟩ := hy
  rfl

/-- The points of the cells picked by `g` with last coordinate in the given sets. -/
def fill (g : ℕ → ℕ) (P : ℕ → Set ℕ) : Set Pt := {p | p.2.1 = g p.1 ∧ p.2.2 ∈ P p.1}

/-- Some member of the family avoids `K`, even after `r` further moves. Each move enlarges `K` by
more than `s` points of each cell picked by a given function. -/
def Avoids (s : ℕ) (S : Set (Set Pt)) : ℕ → Set Pt → Prop
  | 0, K => ∃ v ∈ S, Disjoint v K
  | r + 1, K => ∀ g : ℕ → ℕ, (∀ k, g k ≤ k) → ∃ P : ℕ → Set ℕ, (∀ k, (s : ℕ∞) < (P k).encard) ∧
      Avoids s S r (K ∪ fill g P)

theorem Avoids.mono {s t : ℕ} (hs : s ≤ t) {S T : Set (Set Pt)} (hS : S ⊆ T) {r : ℕ} :
    ∀ {K L : Set Pt}, Avoids t S r K → L ∩ ⋃₀ S ⊆ K → Avoids s T r L := by
  induction r with
  | zero =>
    rintro K L ⟨v, hv, hd⟩ hL
    refine ⟨v, hS hv, disjoint_left.mpr fun x hx hxL ↦ ?_⟩
    exact disjoint_left.mp hd hx (hL ⟨hxL, v, hv, hx⟩)
  | succ r ih =>
    intro K L h hL g hg
    obtain ⟨P, hP, hr⟩ := h g hg
    refine ⟨P, fun k ↦ lt_of_le_of_lt (by exact_mod_cast hs) (hP k), ih hr ?_⟩
    rw [union_inter_distrib_right]
    exact union_subset_union hL inter_subset_left

theorem Avoids.pred {s : ℕ} {S : Set (Set Pt)} {r : ℕ} {K : Set Pt} (h : Avoids s S (r + 1) K) :
    Avoids s S r K := by
  obtain ⟨P, -, hP⟩ := h (fun _ ↦ 0) fun _ ↦ Nat.zero_le _
  exact hP.mono le_rfl subset_rfl (inter_subset_left.trans subset_union_left)

theorem Avoids.le {s : ℕ} {S : Set (Set Pt)} {r t : ℕ} {K : Set Pt} (hr : r ≤ t)
    (h : Avoids s S t K) : Avoids s S r K := by
  induction hr with
  | refl => exact h
  | step _ ih => exact ih h.pred

/-- The last coordinate of the point of a support, and a set to be avoided by later supports. -/
structure Row where
  /-- The last coordinates of the points of the support. -/
  h : ℕ → ℕ
  /-- The set to be avoided. -/
  D : Set Pt

instance : Inhabited Row := ⟨⟨0, ∅⟩⟩

/-- The data prescribed for each stage. -/
structure Data where
  /-- The cells of the support. -/
  g : I → ℕ → ℕ
  le : ∀ i k, g i k ≤ k
  /-- A set to be met. -/
  v : I → Set Pt
  /-- A set which should not be compact. -/
  K : I → Set Pt
  /-- The finite choices to be preserved. -/
  S : I → ℕ → Finset (Set Pt)

/-- The support of a given index. -/
def supp (X : Data) (H : I → Row) (i : I) : Set Pt := graph (X.g i) (H i).h

/-- A finite union of supports. -/
def supps (X : Data) (H : I → Row) (F : Finset I) : Set Pt := ⋃ i ∈ F, supp X H i

/-- The choices of stage `a` avoid finite unions of supports with index below `b`. -/
def Good (X : Data) (H : I → Row) (a b : I) : Prop :=
  ∀ (F : Finset I), ↑F ⊆ Iio b → ∀ (E : Finset Pt) (r : ℕ), ∃ n,
    Avoids r ↑(X.S a n) r (supps X H F ∪ ↑E)

/-- All the choices of a stage consist of thin sets. -/
def Fine (X : Data) (a : I) : Prop := ∀ n, ∀ v ∈ X.S a n, ∃ s l, Thin v s l

/-- The set to be met has unbounded traces on the cells of the support. -/
def Fat (v : Set Pt) (g : ℕ → ℕ) : Prop := ∀ s l : ℕ, ∃ k ≥ l, (s : ℕ∞) < (trace v k (g k)).encard

/-- The requirements at a stage. -/
structure Step (X : Data) (b : I) (H : I → Row) (x : Row) : Prop where
  sub : x.D ⊆ X.K b
  thin : Thin x.D 1 0
  orth : ∀ i < b, (x.D ∩ supp X H i).Finite
  inf : (∀ k, {p ∈ X.K b | p.1 = k}.Finite) →
    (∀ F : Finset I, ↑F ⊆ Iio b → (X.K b \ supps X H F).Infinite) → x.D.Infinite
  self : (x.D ∩ graph (X.g b) x.h).Finite
  avoid : ∀ i < b, ((H i).D ∩ graph (X.g b) x.h).Finite
  almost : ∀ i < b, (supp X H i ∩ graph (X.g b) x.h).Finite
  hit : Fat (X.v b) (X.g b) → (X.v b ∩ graph (X.g b) x.h).Infinite
  keep : ∀ a ≤ b, Fine X a → Good X H a b → ∀ (F : Finset I), ↑F ⊆ Iio b →
    ∀ (E : Finset Pt) (r : ℕ), ∃ n,
      Avoids r ↑(X.S a n) r (supps X H F ∪ ↑E ∪ graph (X.g b) x.h)

private theorem exists_D (X : Data) (H : I → Row) (b : I) : ∃ D : Set Pt, D ⊆ X.K b ∧
    Thin D 1 0 ∧ (∀ i < b, (D ∩ supp X H i).Finite) ∧
    ((∀ k, {p ∈ X.K b | p.1 = k}.Finite) →
      (∀ F : Finset I, ↑F ⊆ Iio b → (X.K b \ supps X H F).Infinite) → D.Infinite) := by
  by_cases h : (∀ k, {p ∈ X.K b | p.1 = k}.Finite) ∧
      ∀ F : Finset I, ↑F ⊆ Iio b → (X.K b \ supps X H F).Infinite
  swap
  · exact ⟨∅, empty_subset _, fun k _ i _ ↦ by simp [trace], by simp, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩
  obtain ⟨hf, hi⟩ := h
  have hex (n l : ℕ) : ∃ p ∈ X.K b \ supps X H (fin b n), l < p.1 := by
    by_contra! hn
    refine hi _ (fin_subset b n) (((finite_Iic l).biUnion fun k _ ↦ hf k).subset fun p hp ↦ ?_)
    exact mem_iUnion₂.mpr ⟨p.1, hn p hp, hp.1, rfl⟩
  choose p hp hl using hex
  let z : ℕ → Pt := Nat.rec (p 0 0) fun n y ↦ p (n + 1) y.1
  have hz (n : ℕ) : z n ∈ X.K b \ supps X H (fin b n) := by
    cases n <;> exact hp _ _
  have hm : StrictMono fun n ↦ (z n).1 := strictMono_nat_of_lt_succ fun n ↦ hl _ _
  refine ⟨range z, range_subset_iff.mpr fun n ↦ (hz n).1, fun k _ i _ ↦ ?_, fun i hib ↦ ?_,
    fun _ _ ↦ infinite_range_of_injective fun m n h ↦ hm.injective (congrArg Prod.fst h)⟩
  · rw [Nat.cast_one, encard_le_one_iff]
    rintro a c ⟨m, hm'⟩ ⟨n, hn⟩
    obtain rfl : m = n := hm.injective (by simp only [hm', hn])
    exact (Prod.mk.inj (Prod.mk.inj (hm'.symm.trans hn)).2).2
  · obtain ⟨N, hN⟩ := exists_subset_fin (a := b) (F := {i}) (by simpa using hib)
    refine ((finite_Iio N).image z).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    refine ⟨n, mem_Iio.mpr (lt_of_not_ge fun h ↦ (hz n).2 ?_), rfl⟩
    exact mem_iUnion₂.mpr ⟨i, fin_mono b h (hN (Finset.mem_singleton_self i)), hn⟩

/-- A stage in the choice of the last coordinates of a support. -/
private structure State where
  h : ℕ → ℕ
  k : ℕ
  u : Set Pt
  s : ℕ
  thin : Thin u s k

private theorem exists_not_mem {P : Set ℕ} {s : ℕ} (hP : (s : ℕ∞) < P.encard) {Q : Set ℕ}
    (hQ : Q.encard ≤ s) : ∃ m ∈ P, m ∉ Q := by
  by_contra! h
  exact ((encard_le_encard h).trans hQ).not_gt hP

private theorem exists_next {X : Data} {H : I → Row} {b : I} (st : State) (Φ : Set Pt)
    (hΦ : Thin Φ 1 0) (q : Option ({a : I // Fine X a ∧ Good X H a b} ×
      {F : Finset I // ↑F ⊆ Iio b} × Finset Pt × ℕ)) :
    ∃ st' : State, st.k < st'.k ∧ (∀ m < st.k, st'.h m = st.h m) ∧ st.u ⊆ st'.u ∧ Φ ⊆ st'.u ∧
      (∀ m ≥ st.k, m < st'.k → (m, X.g b m, st'.h m) ∉ st.u) ∧
      (Fat (X.v b) (X.g b) → ∃ m ≥ st.k, (m, X.g b m, st'.h m) ∈ X.v b ∧ m < st'.k) ∧
      ∀ R, q = some R → ∃ n, ∀ h : ℕ → ℕ, (∀ m < st'.k, h m = st'.h m) →
        (∀ m ≥ st'.k, (m, X.g b m, h m) ∉ st'.u) →
        Avoids R.2.2.2 ↑(X.S R.1.val n) R.2.2.2
          (supps X H R.2.1.val ∪ ↑R.2.2.1 ∪ graph (X.g b) h) := by
  classical
  -- a finite family and large sets of candidates in each cell
  obtain ⟨T, hT, P, hP, hR⟩ : ∃ T : Finset (Set Pt), (∀ v ∈ T, ∃ s l, Thin v s l) ∧
      ∃ P : ℕ → Set ℕ, (∀ k, (st.s : ℕ∞) < (P k).encard) ∧ ∀ R, q = some R → ∃ n,
        ∀ L : Set Pt, L ∩ ⋃₀ ↑T ⊆ supps X H R.2.1.val ∪ ↑R.2.2.1 ∪
          (graph (X.g b) st.h ∩ {p | p.1 < st.k}) ∪ fill (X.g b) P →
        Avoids R.2.2.2 ↑(X.S R.1.val n) R.2.2.2 L := by
    rcases q with _ | ⟨⟨a, ha, hG⟩, ⟨F, hF⟩, E, r⟩
    · exact ⟨∅, by simp, fun _ ↦ univ, by simp, by simp⟩
    have hf : (graph (X.g b) st.h ∩ {p | p.1 < st.k}).Finite := by
      refine ((finite_Iio st.k).image fun k ↦ (k, X.g b k, st.h k)).subset ?_
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      exact ⟨k, hk, rfl⟩
    obtain ⟨n, hn⟩ := hG F hF (E ∪ hf.toFinset) (max r st.s + 1)
    obtain ⟨P, hP, hA⟩ := hn (X.g b) (X.le b)
    refine ⟨X.S a n, ha n, P, fun k ↦ lt_of_le_of_lt ?_ (hP k), ?_⟩
    · exact_mod_cast (le_max_right r st.s).trans (Nat.le_succ _)
    rintro _ ⟨rfl⟩
    refine ⟨n, fun L hL ↦ ((hA.le (le_max_left _ _)).mono
      ((le_max_left _ _).trans (Nat.le_succ _)) subset_rfl ?_)⟩
    simpa [union_assoc] using hL
  obtain ⟨t, l, ht⟩ := thin_sUnion hT
  obtain ⟨s', k', hth, hk'⟩ : ∃ s' k', Thin (st.u ∪ Φ ∪ ⋃₀ ↑T) s' k' ∧ st.k ≤ k' :=
    ⟨_, _, (st.thin.union hΦ).union ht, (le_max_left _ _).trans (le_max_left _ _)⟩
  -- a block in which the prescribed set is met
  obtain ⟨m₀, hm₀, hv⟩ : ∃ m₀ ≥ k', ∃ z, (m₀, X.g b m₀, z) ∉ st.u ∪ Φ ∪ ⋃₀ ↑T ∧
      (Fat (X.v b) (X.g b) → (m₀, X.g b m₀, z) ∈ X.v b) := by
    by_cases hF : Fat (X.v b) (X.g b)
    · obtain ⟨m, hm, hs⟩ := hF s' k'
      obtain ⟨z, hz, hz'⟩ := exists_not_mem hs (hth m hm _ (X.le b m))
      exact ⟨m, hm, z, hz', fun _ ↦ hz⟩
    · obtain ⟨z, -, hz⟩ := exists_not_mem (P := univ) (by simp) (hth k' le_rfl _ (X.le b k'))
      exact ⟨k', le_rfl, z, hz, fun h ↦ (hF h).elim⟩
  obtain ⟨z, hz, hzv⟩ := hv
  have h1 (m : ℕ) (hm : st.k ≤ m) : ∃ y ∈ P m, (m, X.g b m, y) ∉ st.u :=
    exists_not_mem (hP m) (st.thin m hm _ (X.le b m))
  have h2 (m : ℕ) (hm : k' ≤ m) : ∃ y, (m, X.g b m, y) ∉ st.u ∪ Φ ∪ ⋃₀ ↑T := by
    obtain ⟨y, -, hy⟩ := exists_not_mem (P := univ) (by simp) (hth m hm _ (X.le b m))
    exact ⟨y, hy⟩
  have hc (m : ℕ) : ∃ y, (m < st.k → y = st.h m) ∧
      (st.k ≤ m → m < k' → y ∈ P m ∧ (m, X.g b m, y) ∉ st.u) ∧
      (k' ≤ m → (m, X.g b m, y) ∉ st.u ∪ Φ ∪ ⋃₀ ↑T) ∧ (m = m₀ → y = z) := by
    rcases lt_or_ge m st.k with h | h
    · exact ⟨st.h m, fun _ ↦ rfl, by omega, by omega, by omega⟩
    rcases lt_or_ge m k' with h' | h'
    · obtain ⟨y, hy, hy'⟩ := h1 m h
      exact ⟨y, by omega, fun _ _ ↦ ⟨hy, hy'⟩, by omega, by omega⟩
    rcases eq_or_ne m m₀ with rfl | hne
    · exact ⟨z, by omega, by omega, fun _ ↦ hz, fun _ ↦ rfl⟩
    · obtain ⟨y, hy⟩ := h2 m h'
      exact ⟨y, by omega, by omega, fun _ ↦ hy, fun h ↦ (hne h).elim⟩
  choose y hy₁ hy₂ hy₃ hy₄ using hc
  refine ⟨⟨y, m₀ + 1, st.u ∪ Φ ∪ ⋃₀ ↑T, s', hth.mono subset_rfl le_rfl (hm₀.trans (Nat.le_succ _))⟩,
    Nat.lt_succ_of_le (hk'.trans hm₀), hy₁, subset_union_left.trans subset_union_left,
    subset_union_right.trans subset_union_left, fun m hm _ hu ↦ ?_, fun hF ↦ ?_, fun R hq ↦ ?_⟩
  · rcases lt_or_ge m k' with h | h
    · exact (hy₂ m hm h).2 hu
    · exact hy₃ m h (Or.inl (Or.inl hu))
  · exact ⟨m₀, hk'.trans hm₀, by simpa only [hy₄ m₀ rfl] using hzv hF, Nat.lt_succ_self _⟩
  · obtain ⟨n, hn⟩ := hR R hq
    refine ⟨n, fun h hh hu ↦ hn _ ?_⟩
    rintro _ ⟨hx | ⟨m, rfl⟩, hT'⟩
    · exact Or.inl (Or.inl hx)
    rcases lt_or_ge m (m₀ + 1) with hm | hm
    · have he := hh m hm
      simp only at he hT' ⊢
      rcases lt_or_ge m st.k with h₁ | h₁
      · refine Or.inl (Or.inr ⟨⟨m, ?_⟩, h₁⟩)
        simp only [he, hy₁ m h₁]
      rcases lt_or_ge m k' with h₂ | h₂
      · exact Or.inr ⟨rfl, by simp only [he]; exact (hy₂ m h₁ h₂).1⟩
      · exact (hy₃ m h₂ (Or.inr (he ▸ hT'))).elim
    · exact (hu m hm (Or.inr hT')).elim

private theorem exists_h (X : Data) (H : I → Row) (b : I) (hH : ∀ i < b, Thin (H i).D 1 0)
    {D : Set Pt} (hD : Thin D 1 0) : ∃ h : ℕ → ℕ, (D ∩ graph (X.g b) h).Finite ∧
      (∀ i < b, ((H i).D ∩ graph (X.g b) h).Finite) ∧
      (∀ i < b, (supp X H i ∩ graph (X.g b) h).Finite) ∧
      (Fat (X.v b) (X.g b) → (X.v b ∩ graph (X.g b) h).Infinite) ∧
      ∀ a ≤ b, Fine X a → Good X H a b → ∀ (F : Finset I), ↑F ⊆ Iio b →
        ∀ (E : Finset Pt) (r : ℕ), ∃ n,
          Avoids r ↑(X.S a n) r (supps X H F ∪ ↑E ∪ graph (X.g b) h) := by
  classical
  let Q := {a : I // a ≤ b ∧ Fine X a ∧ Good X H a b} × {F : Finset I // ↑F ⊆ Iio b} ×
    Finset Pt × ℕ
  have : Countable (Iio b) := to_countable _
  have : Countable (Iic b) := by
    obtain ⟨d, hd⟩ := exists_gt b
    exact ((to_countable (Iio d)).mono (Iic_subset_Iio.mpr hd)).to_subtype
  have : Countable {a : I // a ≤ b ∧ Fine X a ∧ Good X H a b} :=
    Function.Injective.countable (f := fun a ↦ (⟨a.val, a.property.1⟩ : Iic b)) fun x y h ↦
      Subtype.ext (Subtype.mk.inj h)
  have : Countable {F : Finset I // ↑F ⊆ Iio b} :=
    (countable_finsets (to_countable (Iio b))).to_subtype
  obtain ⟨t, ht⟩ := exists_surjective_nat (Option Q)
  let Ψ : Option (Iio b ⊕ Iio b) → Set Pt := fun o ↦
    o.elim D (Sum.elim (fun i ↦ (H i).D) fun i ↦ supp X H i)
  have hΨ (o) : Thin (Ψ o) 1 0 := by
    rcases o with _ | i | i
    · exact hD
    · exact hH i i.property
    · exact thin_graph _ _
  obtain ⟨w, hw⟩ := exists_surjective_nat (Option (Iio b ⊕ Iio b))
  choose next h₁ h₂ h₃ h₄ h₅ h₆ h₇ using fun (j : ℕ) (st : State) ↦
    exists_next (X := X) (H := H) (b := b) st (Ψ (w j)) (hΨ _)
      ((t j).map fun R ↦ (⟨R.1.val, R.1.property.2⟩, R.2))
  let st : ℕ → State := Nat.rec ⟨0, 0, ∅, 0, fun _ _ _ _ ↦ by simp [trace]⟩ next
  have hk : StrictMono fun j ↦ (st j).k := strictMono_nat_of_lt_succ fun j ↦ h₁ j (st j)
  have hu : Monotone fun j ↦ (st j).u := monotone_nat_of_le_succ fun j ↦ h₃ j (st j)
  let h (m : ℕ) : ℕ := (st (m + 1)).h m
  have hag {j l : ℕ} (hjl : j ≤ l) {m : ℕ} (hm : m < (st j).k) : (st l).h m = (st j).h m := by
    induction hjl with
    | refl => rfl
    | step hl ih => exact (h₂ _ _ m (hm.trans_le (hk.monotone hl))).trans ih
  have hh (j m : ℕ) (hm : m < (st j).k) : h m = (st j).h m := by
    rcases le_total j (m + 1) with hj | hj
    · exact hag hj hm
    · exact (hag hj ((Nat.lt_succ_self m).trans_le (hk.id_le (m + 1)))).symm
  have hav (j m : ℕ) (hm : (st j).k ≤ m) : (m, X.g b m, h m) ∉ (st j).u := by
    obtain ⟨l, hl, hl'⟩ : ∃ l, (st l).k ≤ m ∧ m < (st (l + 1)).k := by
      have hex : ∃ l, m < (st (l + 1)).k :=
        ⟨m, (Nat.lt_succ_self m).trans_le (hk.id_le (m + 1))⟩
      refine ⟨Nat.find hex, ?_, Nat.find_spec hex⟩
      rcases hn : Nat.find hex with _ | l
      · exact Nat.zero_le _
      · exact not_lt.mp (Nat.find_min hex (m := l) (by omega))
    have hjl : j ≤ l := Nat.lt_succ_iff.mp (hk.lt_iff_lt.mp (hm.trans_lt hl'))
    intro hmem
    have := h₅ l (st l) m hl hl'
    rw [hh (l + 1) m hl'] at hmem
    exact this (hu hjl hmem)
  have hfin (o) : (Ψ o ∩ graph (X.g b) h).Finite := by
    obtain ⟨j, rfl⟩ := hw o
    refine ((finite_Iio (st (j + 1)).k).image fun k ↦ (k, X.g b k, h k)).subset ?_
    rintro _ ⟨hx, k, rfl⟩
    exact ⟨k, lt_of_not_ge fun hk' ↦ hav (j + 1) k hk' (h₄ j (st j) hx), rfl⟩
  refine ⟨h, hfin none, fun i hi ↦ hfin (some (.inl ⟨i, hi⟩)),
    fun i hi ↦ hfin (some (.inr ⟨i, hi⟩)), fun hF ↦ ?_, fun a ha hfa hG F hF E r ↦ ?_⟩
  · refine infinite_of_forall_exists_gt (α := ℕ) (s := Prod.fst '' (X.v b ∩ graph (X.g b) h))
      (fun N ↦ ?_) |>.of_image _
    obtain ⟨m, hm, hmv, hm'⟩ := h₆ (N + 1) (st (N + 1)) hF
    refine ⟨m, ⟨(m, X.g b m, h m), ⟨?_, m, rfl⟩, rfl⟩, (Nat.lt_succ_self N).trans_le
      ((hk.id_le (N + 1)).trans hm)⟩
    rw [hh (N + 2) m hm']
    exact hmv
  · obtain ⟨j, hj⟩ := ht (some (⟨a, ha, hfa, hG⟩, ⟨F, hF⟩, E, r))
    obtain ⟨n, hn⟩ := h₇ j (st j) (⟨a, hfa, hG⟩, ⟨F, hF⟩, E, r) (by rw [hj]; rfl)
    exact ⟨n, hn h (hh (j + 1)) (hav (j + 1))⟩

theorem exists_step (X : Data) (b : I) (H : I → Row) (hH : ∀ i < b, Thin (H i).D 1 0) :
    ∃ x, Step X b H x := by
  obtain ⟨D, h₁, h₂, h₃, h₄⟩ := exists_D X H b
  obtain ⟨h, h₅, h₆, h₇, h₈, h₉⟩ := exists_h X H b hH h₂
  exact ⟨⟨h, D⟩, h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈, h₉⟩

section Recursion

variable {X : Data}

private theorem supps_congr {H H' : I → Row} {b : I} (h : ∀ i < b, H i = H' i) {F : Finset I}
    (hF : ↑F ⊆ Iio b) : supps X H F = supps X H' F :=
  iUnion₂_congr fun i hi ↦ by rw [supp, supp, h i (hF hi)]

private theorem good_congr {H H' : I → Row} {a b : I} (h : ∀ i < b, H i = H' i) :
    Good X H a b ↔ Good X H' a b :=
  forall₂_congr fun F hF ↦ by rw [supps_congr h hF]

private theorem Step.congr {H H' : I → Row} {b : I} (h : ∀ i < b, H i = H' i) {x : Row}
    (hx : Step X b H x) : Step X b H' x where
  sub := hx.sub
  thin := hx.thin
  orth i hi := by simpa only [supp, h i hi] using hx.orth i hi
  inf h₁ h₂ := hx.inf h₁ fun F hF ↦ by rw [supps_congr h hF]; exact h₂ F hF
  self := hx.self
  avoid i hi := h i hi ▸ hx.avoid i hi
  almost i hi := by simpa only [supp, h i hi] using hx.almost i hi
  hit := hx.hit
  keep a ha hf hG F hF E r := by
    simpa only [supps_congr h hF] using hx.keep a ha hf ((good_congr h).mpr hG) F hF E r

open scoped Classical in
/-- The rows of the construction. -/
def rows (X : Data) : I → Row :=
  wellFounded_lt.fix fun b f ↦
    if h : ∃ x, Step X b (fun i ↦ if h : i < b then f i h else default) x then h.choose else default

theorem rows_step (X : Data) (b : I) : Step X b (rows X) (rows X b) := by
  classical
  induction b using WellFoundedLT.induction with
  | ind b ih =>
    let H (i : I) : Row := if i < b then rows X i else default
    have hH (i : I) (hi : i < b) : H i = rows X i := ite_eq_left hi
    have he : ∃ x, Step X b H x := exists_step X b H fun i hi ↦ by
      rw [hH i hi]
      exact (ih i hi).thin
    have hr : rows X b = he.choose := by
      rw [rows, WellFounded.fix_eq]
      exact dite_eq_left he
    rw [hr]
    exact he.choose_spec.congr hH

private theorem good {a : I} (hf : Fine X a) (ha : Good X (rows X) a a) (b : I) :
    Good X (rows X) a b := by
  classical
  induction b using WellFoundedLT.induction with
  | ind b ih =>
    intro F hF E r
    rcases F.eq_empty_or_nonempty with rfl | hne
    · exact ha ∅ (by simp) E r
    let d := F.max' hne
    have hd : d ∈ F := F.max'_mem hne
    rcases lt_or_ge d a with hda | hda
    · exact ha F (fun x hx ↦ (F.le_max' x hx).trans_lt hda) E r
    have hE : ↑(F.erase d) ⊆ Iio d := fun x hx ↦
      (F.le_max' x (Finset.mem_of_mem_erase hx)).lt_of_ne (Finset.ne_of_mem_erase hx)
    obtain ⟨n, hn⟩ := (rows_step X d).keep a hda hf (ih d (hF hd)) _ hE E r
    refine ⟨n, hn.mono le_rfl subset_rfl (inter_subset_left.trans ?_)⟩
    refine union_subset (iUnion₂_subset fun i hi ↦ ?_)
      (subset_union_right.trans subset_union_left)
    rcases eq_or_ne i d with rfl | hid
    · exact subset_union_right
    · exact (subset_biUnion_of_mem (u := supp X (rows X))
        (Finset.mem_coe.mpr (Finset.mem_erase.mpr ⟨hid, hi⟩))).trans
        (subset_union_left.trans subset_union_left)

private theorem finite_inter {i j : I} (h : i ≠ j) :
    (supp X (rows X) i ∩ supp X (rows X) j).Finite := by
  rcases lt_or_gt_of_ne h with h | h
  · exact (rows_step X j).almost i h
  · exact inter_comm _ _ ▸ (rows_step X i).almost j h

private theorem finite_block (g h : ℕ → ℕ) (k : ℕ) (S : Set Pt) :
    ({p ∈ S | p.1 = k} ∩ graph g h).Finite := by
  refine (finite_singleton (k, g k, h k)).subset ?_
  rintro _ ⟨⟨-, hk⟩, m, rfl⟩
  obtain rfl : m = k := hk
  rfl

private theorem compact_cover {K : Set Pt} (b : I) (hb : X.K b = K)
    (hK : ∀ D ⊆ K, (∀ i, (D ∩ supp X (rows X) i).Finite) → D.Finite) :
    ∃ F : Finset I, (K \ supps X (rows X) F).Finite := by
  subst hb
  by_contra! h
  have hs := rows_step X b
  refine hs.inf (fun k ↦ hK _ (sep_subset _ _) fun i ↦ finite_block _ _ _ _) (fun F _ ↦ h F)
    (hK _ hs.sub fun i ↦ ?_)
  rcases lt_trichotomy i b with hi | rfl | hi
  · exact hs.orth i hi
  · exact hs.self
  · exact (rows_step X i).avoid b hi

/-- A set with finite traces on all supports is thin. -/
private theorem thin_of_orth {v : Set Pt} (hX : ∀ g : ℕ → ℕ, (∀ k, g k ≤ k) →
      ∃ i, X.g i = g ∧ X.v i = v) (hv : ∀ i, (v ∩ supp X (rows X) i).Finite) :
    ∃ s l, Thin v s l := by
  classical
  by_contra! h
  simp only [Thin, not_forall, not_le] at h
  choose κ hκ ι hι hs using h
  let z : ℕ → ℕ := Nat.rec (κ 0 0) fun n y ↦ κ (n + 1) (y + 1)
  have hz : StrictMono z := strictMono_nat_of_lt_succ fun n ↦ hκ (n + 1) (z n + 1)
  have hex (n : ℕ) : ∃ i ≤ z n, (n : ℕ∞) < (trace v (z n) i).encard := by
    cases n <;> exact ⟨_, hι _ _, hs _ _⟩
  choose c hc hcs using hex
  let g : ℕ → ℕ := Function.extend z c 0
  have hg (n : ℕ) : g (z n) = c n := hz.injective.extend_apply c 0 n
  obtain ⟨i, hi, rfl⟩ := hX g fun m ↦ by
    by_cases h : ∃ n, z n = m
    · obtain ⟨n, rfl⟩ := h
      exact (hg n).trans_le (hc n)
    · have h0 : g m = 0 := Function.extend_apply' c (0 : ℕ → ℕ) m h
      exact h0.trans_le (Nat.zero_le _)
  refine (rows_step X i).hit (fun s l ↦ ?_) (hv i)
  refine ⟨z (max s l), (le_max_right s l).trans (hz.id_le _), ?_⟩
  rw [hi, hg]
  exact lt_of_le_of_lt (by exact_mod_cast le_max_left s l) (hcs _)

/-- Finitely many supports with prescribed cells have many points in almost every cell. -/
private theorem many {g : ℕ → ℕ} (hg : {i | X.g i = g}.Infinite) (s : ℕ) :
    ∃ (G : Finset I) (l : ℕ), ∀ k ≥ l,
      (s : ℕ∞) < {m | (k, g k, m) ∈ supps X (rows X) G}.encard := by
  classical
  obtain ⟨G, hG, hc⟩ := hg.exists_subset_card_eq (s + 1)
  have hf : (⋃ i ∈ G, ⋃ j ∈ G.erase i, {k | (rows X i).h k = (rows X j).h k}).Finite := by
    refine G.finite_toSet.biUnion fun i hi ↦ (G.erase i).finite_toSet.biUnion fun j hj ↦ ?_
    have hij : i ≠ j := (Finset.ne_of_mem_erase hj).symm
    refine ((finite_inter (X := X) hij).preimage (f := fun k ↦ (k, g k, (rows X i).h k))
      fun a _ b _ h ↦ congrArg Prod.fst h).subset fun k hk ↦ ?_
    exact ⟨⟨k, by rw [hG hi]⟩, k, by
      rw [show X.g j = g from hG (Finset.mem_of_mem_erase hj)]
      exact congrArg (fun y ↦ (k, g k, y)) hk.symm⟩
  obtain ⟨l, hl⟩ := hf.bddAbove
  refine ⟨G, l + 1, fun k hk ↦ ?_⟩
  have hinj : InjOn (fun i ↦ (rows X i).h k) ↑G := fun i hi j hj h ↦ by
    by_contra hij
    have := hl (mem_iUnion₂.mpr ⟨i, hi, mem_iUnion₂.mpr
      ⟨j, Finset.mem_erase.mpr ⟨Ne.symm hij, hj⟩, h⟩⟩)
    omega
  have : ((fun i ↦ (rows X i).h k) '' ↑G).encard = (s + 1 : ℕ) := by
    rw [hinj.encard_image, encard_coe_eq_coe_finsetCard, hc]
  refine lt_of_lt_of_le ?_ (encard_le_encard (s := (fun i ↦ (rows X i).h k) '' ↑G) ?_)
  · rw [this]
    exact_mod_cast Nat.lt_succ_self s
  · rintro _ ⟨i, hi, rfl⟩
    exact mem_iUnion₂.mpr ⟨i, hi, k, by rw [hG hi]⟩

/-- The functions picking a cell in each block form a compact set. -/
private theorem isCompact_le : IsCompact {g : ℕ → ℕ | ∀ k, g k ≤ k} := by
  have := isCompact_univ_pi fun k : ℕ ↦ (finite_Iic k).isCompact
  simpa [Set.pi] using this

/-- Finitely many members of a cover avoid a compact set after any number of moves. -/
private theorem exists_avoids {V : Set (Set Pt)} (hV : ∀ v ∈ V, ∃ s l, Thin v s l)
    (hc : ∀ (F : Finset I) (E : Finset Pt), ∃ v ∈ V, Disjoint v (supps X (rows X) F ∪ ↑E))
    (hX : ∀ g : ℕ → ℕ, (∀ k, g k ≤ k) → {i | X.g i = g}.Infinite) (s r : ℕ) :
    ∀ (F : Finset I) (E : Finset Pt), ∃ T : Finset (Set Pt), ↑T ⊆ V ∧
      Avoids s ↑T r (supps X (rows X) F ∪ ↑E) := by
  classical
  induction r with
  | zero =>
    intro F E
    obtain ⟨v, hv, hd⟩ := hc F E
    exact ⟨{v}, by simpa using hv, v, by simp, hd⟩
  | succ r ih =>
    intro F E
    have hloc (g : ℕ → ℕ) (hg : ∀ k, g k ≤ k) : ∃ T : Finset (Set Pt), ↑T ⊆ V ∧ ∃ l,
        ∀ g' : ℕ → ℕ, (∀ k, g' k ≤ k) → (∀ k < l, g' k = g k) → ∃ P : ℕ → Set ℕ,
          (∀ k, (s : ℕ∞) < (P k).encard) ∧
            Avoids s ↑T r (supps X (rows X) F ∪ ↑E ∪ fill g' P) := by
      obtain ⟨G, l, hG⟩ := many (hX g hg) s
      let E' : Finset Pt := (Finset.range l ×ˢ Finset.range (s + 1)).image fun x ↦ (x.1, g x.1, x.2)
      obtain ⟨T, hT, hA⟩ := ih (F ∪ G) (E ∪ E')
      obtain ⟨t, l', ht⟩ := thin_sUnion fun v hv ↦ hV v (hT hv)
      refine ⟨T, hT, l', fun g' hg' he ↦ ?_⟩
      refine ⟨fun k ↦ if k < l' then (if k < l then ↑(Finset.range (s + 1)) else
        {m | (k, g k, m) ∈ supps X (rows X) G}) else (trace (⋃₀ ↑T) k (g' k))ᶜ, fun k ↦ ?_, ?_⟩
      · dsimp only
        split_ifs with h₁ h₂
        · rw [encard_coe_eq_coe_finsetCard, Finset.card_range]
          exact_mod_cast Nat.lt_succ_self s
        · exact hG k (not_lt.mp h₂)
        · have hf : (trace (⋃₀ ↑T) k (g' k)).Finite :=
            finite_of_encard_le_coe (ht k (not_lt.mp h₁) _ (hg' k))
          rw [hf.infinite_compl.encard_eq]
          exact ENat.natCast_lt_top s
      · refine hA.mono le_rfl subset_rfl ?_
        rintro ⟨k, i, m⟩ ⟨hx | ⟨hi, hm⟩, hT'⟩
        · refine hx.imp (fun h ↦ ?_) fun h ↦ ?_
          · obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp h
            exact mem_iUnion₂.mpr ⟨j, Finset.mem_union_left _ hj, h⟩
          · exact Finset.mem_coe.mpr (Finset.mem_union_left _ h)
        dsimp only at hi hm
        subst hi
        split_ifs at hm with h₁ h₂
        · refine Or.inr (Finset.mem_coe.mpr (Finset.mem_union_right _ (Finset.mem_image.mpr
            ⟨(k, m), Finset.mem_product.mpr ⟨Finset.mem_range.mpr h₂, hm⟩, ?_⟩)))
          rw [he k h₁]
        · refine Or.inl ?_
          rw [he k h₁]
          obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp hm
          exact mem_iUnion₂.mpr ⟨j, Finset.mem_union_right _ hj, h⟩
        · exact (hm hT').elim
    choose! T hT l hl using hloc
    obtain ⟨t, ht, hcov⟩ := isCompact_le.elim_nhds_subcover
      (fun g ↦ {g' | ∀ k < l g, g' k = g k}) fun g _ ↦ by
        have : {g' : ℕ → ℕ | ∀ k < l g, g' k = g k} = (Iio (l g)).pi fun k ↦ {g k} := by
          ext; simp [Set.pi]
        rw [this]
        exact set_pi_mem_nhds (finite_Iio _) fun k _ ↦ (isOpen_discrete _).mem_nhds rfl
    refine ⟨t.biUnion T, fun v hv ↦ ?_, fun g hg ↦ ?_⟩
    · obtain ⟨g, hg, hv⟩ := Finset.mem_biUnion.mp (Finset.mem_coe.mp hv)
      exact hT g (ht g hg) hv
    · obtain ⟨g₀, hg₀, h⟩ := mem_iUnion₂.mp (hcov hg)
      obtain ⟨P, hP, hA⟩ := hl g₀ (ht g₀ hg₀) g hg h
      refine ⟨P, hP, hA.mono le_rfl (fun v hv ↦ ?_) inter_subset_left⟩
      exact Finset.mem_coe.mpr (Finset.mem_biUnion.mpr ⟨g₀, hg₀, hv⟩)

end Recursion

/-- Supports through cells with the combinatorial properties used below. -/
structure System where
  /-- The cells of a support. -/
  g : I → ℕ → ℕ
  /-- The last coordinates of the points of a support. -/
  h : I → ℕ → ℕ
  le : ∀ i k, g i k ≤ k
  onto : ∀ f : ℕ → ℕ, (∀ k, f k ≤ k) → ∃ i, g i = f
  compact : ∀ K : Set Pt, (∀ D ⊆ K, (∀ i, (D ∩ graph (g i) (h i)).Finite) → D.Finite) →
    ∃ F : Finset I, (K \ ⋃ i ∈ F, graph (g i) (h i)).Finite
  choose : ∀ V : ℕ → Set (Set Pt), (∀ n, ∀ v ∈ V n, ∀ i, (v ∩ graph (g i) (h i)).Finite) →
    (∀ n (F : Finset I) (E : Finset Pt), ∃ v ∈ V n,
      Disjoint v ((⋃ i ∈ F, graph (g i) (h i)) ∪ ↑E)) →
    ∃ S : ℕ → Finset (Set Pt), (∀ n, ↑(S n) ⊆ V n) ∧
      ∀ (F : Finset I) (E : Finset Pt), ∃ n, ∃ v ∈ S n,
        Disjoint v ((⋃ i ∈ F, graph (g i) (h i)) ∪ ↑E)

private theorem exists_onto (h : Diamond) {α : Type} [Nonempty α]
    (hα : Cardinal.mk α ≤ Cardinal.continuum) : ∃ f : I → α, Function.Surjective f := by
  have hc : Cardinal.mk α ≤ Cardinal.mk I := by
    refine hα.trans ?_
    rw [h.continuum_hypothesis]
    have : Cardinal.mk I = Cardinal.aleph 1 := by
      simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
    exact this.ge
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- Diamond guesses the values of a function at finite sets of earlier ordinals. -/
private theorem exists_guess (h : Diamond) : ∃ G : I → ℕ → Finset I → I,
    ∀ φ : ℕ → Finset I → I, ∃ a, ∀ n F, ↑F ⊆ Iio a → G a n F = φ n F := by
  classical
  obtain ⟨d⟩ := h
  have : Infinite I := by
    rw [Cardinal.infinite_iff, show Cardinal.mk I = Cardinal.aleph 1 by
      simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0]
    exact Cardinal.aleph0_le_aleph 1
  have hsize : Cardinal.mk (ℕ × Finset I × I) ≤ Cardinal.mk I := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_nat, Cardinal.mk_finset_of_infinite,
      Cardinal.mul_mk_eq_max, Cardinal.aleph0_mul_mk_eq, max_self]
    exact le_rfl
  obtain ⟨e⟩ := hsize
  refine ⟨fun a n F ↦ if h : ∃ x, e (n, F, x) ∈ d.guess a then h.choose else ⊥, fun φ ↦ ?_⟩
  have hb (i : I) : ∃ c : I, ∀ (n : ℕ) (F : Finset I), ↑F ⊆ Iic i → e (n, F, φ n F) < c := by
    have hc : (Iic i).Countable := by
      obtain ⟨d, hd⟩ := exists_gt i
      exact (to_countable (Iio d)).mono (Iic_subset_Iio.mpr hd)
    obtain ⟨c, hc⟩ := exists_bound_of_countable (countable_iUnion fun n : ℕ ↦
      (countable_finsets hc).image fun F ↦ e (n, F, φ n F))
    exact ⟨c, fun n F hF ↦ hc (mem_iUnion.mpr ⟨n, F, hF, rfl⟩)⟩
  choose f hf using hb
  obtain ⟨a, hl, hc, hg⟩ := closure_guess d (range fun x : ℕ × Finset I ↦ e (x.1, x.2, φ x.1 x.2)) f
  refine ⟨a, fun n F hF ↦ ?_⟩
  have hlt : e (n, F, φ n F) < a := by
    obtain ⟨i, hia, hi⟩ : ∃ i < a, ↑F ⊆ Iic i := by
      rcases F.eq_empty_or_nonempty with rfl | hne
      · exact ⟨⊥, hl.bot_lt, by simp⟩
      · exact ⟨F.max' hne, hF (F.max'_mem hne), fun x hx ↦ F.le_max' x hx⟩
    exact (hf i n F hi).trans (hc i hia)
  have hex : ∃ x, e (n, F, x) ∈ d.guess a := ⟨φ n F, by rw [hg]; exact ⟨⟨(n, F), rfl⟩, hlt⟩⟩
  change (if h : ∃ x, e (n, F, x) ∈ d.guess a then h.choose else ⊥) = φ n F
  rw [dite_eq_left hex]
  have := hg.subset hex.choose_spec
  obtain ⟨⟨⟨m, F'⟩, hm⟩, -⟩ := this
  have := e.injective hm
  simp only [Prod.mk.injEq] at this
  obtain ⟨rfl, rfl, h⟩ := this
  exact h.symm

/-- An increasing sequence of finite sets of points with union all points. -/
private theorem exists_finsets :
    ∃ E : ℕ → Finset Pt, Monotone E ∧ ∀ F : Finset Pt, ∃ n, F ⊆ E n := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat Pt
  refine ⟨fun n ↦ (Finset.range n).image e, fun m n h ↦
    Finset.image_subset_image (Finset.range_subset_range.mpr h), fun F ↦ ?_⟩
  choose c hc using he
  refine ⟨F.sup c + 1, fun x hx ↦ Finset.mem_image.mpr ⟨c x, ?_, hc x⟩⟩
  exact Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_sup hx))

/-- Diamond gives a system. -/
theorem exists_system (h : Diamond) : Nonempty System := by
  classical
  obtain ⟨G, hG⟩ := exists_guess h
  have hc : Cardinal.mk (Set Pt) = Cardinal.continuum := by
    rw [Cardinal.mk_set, Cardinal.mk_eq_aleph0, Cardinal.two_power_aleph0]
  have hf : Cardinal.mk (ℕ → ℕ) = Cardinal.continuum := by simp
  obtain ⟨x, hx⟩ := exists_onto h (α := ((ℕ → ℕ) × Set Pt) × Set Pt) (by
    rw [Cardinal.mk_prod, Cardinal.mk_prod]
    simp only [Cardinal.lift_id, hc, hf, Cardinal.continuum_mul_self, le_refl])
  have : Infinite (Set Pt) := by
    rw [Cardinal.infinite_iff, hc]
    exact Cardinal.aleph0_le_continuum
  obtain ⟨y, hy⟩ := exists_onto h (α := Finset (Set Pt)) (by
    rw [Cardinal.mk_finset_of_infinite, hc])
  let X : Data := ⟨fun i k ↦ min ((x i).1.1 k) k, fun _ _ ↦ min_le_right _ _, fun i ↦ (x i).1.2,
    fun i ↦ (x i).2, fun a n ↦ y (G a n (fin a n))⟩
  have hX (g : ℕ → ℕ) (hg : ∀ k, g k ≤ k) (v K : Set Pt) :
      ∃ i, X.g i = g ∧ X.v i = v ∧ X.K i = K := by
    obtain ⟨i, hi⟩ := hx ((g, v), K)
    exact ⟨i, funext fun k ↦ by simp only [X, hi]; exact min_eq_left (hg k), by simp only [X, hi],
      by simp only [X, hi]⟩
  have hinf (g : ℕ → ℕ) (hg : ∀ k, g k ≤ k) : {i | X.g i = g}.Infinite := by
    choose i hi hv _ using fun v ↦ hX g hg v ∅
    have : Function.Injective i := fun v w h ↦ (hv v).symm.trans ((congrArg X.v h).trans (hv w))
    exact (infinite_range_of_injective this).mono (range_subset_iff.mpr hi)
  refine ⟨⟨X.g, fun i ↦ (rows X i).h, X.le, fun f hf ↦ ?_, fun K hK ↦ ?_, fun V hV hcov ↦ ?_⟩⟩
  · obtain ⟨i, hi, -⟩ := hX f hf ∅ ∅
    exact ⟨i, hi⟩
  · obtain ⟨b, -, -, hb⟩ := hX (fun _ ↦ 0) (fun _ ↦ Nat.zero_le _) ∅ K
    exact compact_cover b hb hK
  · have hthin (n) (v) (hv : v ∈ V n) : ∃ s l, Thin v s l := by
      refine thin_of_orth (X := X) (fun g hg ↦ ?_) (hV n v hv)
      obtain ⟨i, hi, hi', -⟩ := hX g hg v ∅
      exact ⟨i, hi, hi'⟩
    obtain ⟨E, hEm, hE⟩ := exists_finsets
    choose T hT hA using fun (n : ℕ) (F : Finset I) ↦
      exists_avoids (X := X) (hthin n) (hcov n) hinf n n F (E n)
    choose c hc using hy
    obtain ⟨a, ha⟩ := hG fun n F ↦ c (T n F)
    have hS (n : ℕ) : X.S a n = T n (fin a n) := by
      simp only [X, ha n _ (fin_subset a n), hc]
    have hgood : Good X (rows X) a a := by
      intro F hF E' r
      obtain ⟨n₁, h₁⟩ := exists_subset_fin hF
      obtain ⟨n₂, h₂⟩ := hE E'
      let n := max r (max n₁ n₂)
      have hr : r ≤ n := le_max_left _ _
      have h₁' : F ⊆ fin a n := h₁.trans (fin_mono a ((le_max_left _ _).trans (le_max_right _ _)))
      have h₂' : E' ⊆ E n := h₂.trans (hEm ((le_max_right _ _).trans (le_max_right _ _)))
      refine ⟨n, ?_⟩
      rw [hS]
      refine ((hA n (fin a n)).le hr).mono hr subset_rfl (inter_subset_left.trans ?_)
      exact union_subset_union (biUnion_subset_biUnion_left h₁') (Finset.coe_subset.mpr h₂')
    refine ⟨X.S a, fun n ↦ by rw [hS]; exact hT n _, fun F E' ↦ ?_⟩
    obtain ⟨b, hb⟩ := exists_bound_of_countable F.countable_toSet
    exact good (fun n v hv ↦ hthin n v (hT n _ (by rw [← hS]; exact hv))) hgood b F hb E' 0

end TopologyByExample.CellLadders
