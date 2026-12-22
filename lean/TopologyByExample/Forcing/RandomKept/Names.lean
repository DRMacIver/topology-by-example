/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.Laver
public import TopologyByExample.Forcing.RandomKept.Cover
import Mathlib.Data.Set.Finite.List

/-!
# Names of open sets for Laver forcing

A sequence of names of open subsets of the Cantor space is given by a set `E` of pairs of a
condition and the code of a pair `(m, s)`. Such a pair says that the condition forces the interval
of the string `s` to be contained in the `m`-th open set.

Suppose that the relative measures of these open sets in the intervals converge along the successors
of a node `t` of a Laver tree. The limits form densities. They are subadditive, they are the limits
of the corresponding densities at the successors of `t`, and a limit is one for each interval which
is forced to be contained in the open set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomKept

open TransitiveModel PartitionTight Encodable Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {E S S' X p q s t : ZFSet.{u}}
  {d d' : ℕ → Str → ℝ} {m m₀ m₁ n : ℕ} {w : Str} {e x : ℝ}

/-- The strings whose intervals are forced by `p` to be contained in the `m`-th open set. -/
def Dc (E : ZFSet.{u}) (m : ℕ) (p : ZFSet.{u}) : Set Str :=
  {w | ZFSet.pair p (zfNat (encode (m, w))) ∈ E}

/-- The relation passes to stronger conditions. -/
def Down (M : Set ZFSet.{u}) [TransitiveModel M] (E : ZFSet.{u}) : Prop :=
  ∀ m p q, (laverPoset M).Le q p → Dc E m p ⊆ Dc E m q

/-- Below `X` the relative measure of the `m`-th open set in the interval of `w` differs from `x` by
at most `e`. -/
structure Near (M : Set ZFSet.{u}) [TransitiveModel M] (E : ZFSet.{u}) (m : ℕ) (X : ZFSet.{u})
    (w : Str) (e x : ℝ) : Prop where
  lower : ∀ p, (laverPoset M).Le p X → ∃ q, (laverPoset M).Le q p ∧ ∃ L : List Str,
    (∀ s ∈ L, s ∈ Dc E m q) ∧ x - e ≤ dens L w
  upper : ∀ p, (laverPoset M).Le p X → ∀ L : List Str, (∀ s ∈ L, s ∈ Dc E m p) → dens L w ≤ x + e

/-- The relative measures converge to `d` along the successors of the node `t` of the tree `S`. -/
def Reads (M : Set ZFSet.{u}) [TransitiveModel M] (E S t : ZFSet.{u}) (d : ℕ → Str → ℝ) : Prop :=
  ∀ m w n, ∃ b : ℕ, ∀ k > b, ∀ X, (laverPoset M).Le X S → IsLaverStem X (snoc t (zfNat k)) →
    Near M E m X w (2⁻¹ ^ n) (d m w)

/-- Smaller trees give the same limits. -/
theorem Reads.mono (h : Reads M E S t d) (hS : (laverPoset M).Le S' S) : Reads M E S' t d := by
  intro m w n
  obtain ⟨b, hb⟩ := h m w n
  exact ⟨b, fun k hk X hX ↦ hb k hk X (hX.trans hS)⟩

/-- Approximations pass to stronger conditions. -/
theorem Near.le (h : Near M E m X w e x) (hp : (laverPoset M).Le p X) : Near M E m p w e x :=
  ⟨fun q hq ↦ h.lower q (hq.trans hp), fun q hq ↦ h.upper q (hq.trans hp)⟩

/-- The node `t` belongs to the tree and extends its stem. -/
def IsNode (M : Set ZFSet.{u}) [TransitiveModel M] (S t : ZFSet.{u}) : Prop :=
  IsLaverTree M S ∧ ∃ s, IsLaverStem S s ∧ t ∈ S ∧ s ⊆ t

/-- There are subtrees at arbitrarily large successors. -/
theorem IsNode.exists_succ (h : IsNode M S t) (b : ℕ) : ∃ k > b, ∃ X, (laverPoset M).Le X S ∧
    IsLaverStem X (snoc t (zfNat k)) := by
  obtain ⟨hS, s, hs, ht, hst⟩ := h
  obtain ⟨k, hk, hbk, hkS⟩ := hs.2.2 t ht hst _ (zfNat_mem_omega b)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨h1, h2⟩ := isLaverTree_laverSubtree hS hs hkS fun _ h ↦ subset_snoc _ _ (hst h)
  exact ⟨k, zfNat_mem_iff.mp hbk, _,
    laverPoset_le_iff.mpr ⟨h1, hS, laverSubtree_subset _ _⟩, h2⟩

/-- A common subtree on which finitely many limits are approximated. -/
theorem Reads.exists_near (h : Reads M E S t d) (ht : IsNode M S t) (n : ℕ)
    (F : List (ℕ × Str)) (b : ℕ) : ∃ k > b, ∃ X, (laverPoset M).Le X S ∧
      IsLaverStem X (snoc t (zfNat k)) ∧
      ∀ a ∈ F, Near M E a.1 X a.2 (2⁻¹ ^ n) (d a.1 a.2) := by
  have key : ∃ c ≥ b, ∀ a ∈ F, ∀ k > c, ∀ X, (laverPoset M).Le X S →
      IsLaverStem X (snoc t (zfNat k)) → Near M E a.1 X a.2 (2⁻¹ ^ n) (d a.1 a.2) := by
    induction F with
    | nil => exact ⟨b, le_rfl, fun a ha ↦ (List.not_mem_nil ha).elim⟩
    | cons a F ih =>
      obtain ⟨c, hc, hF⟩ := ih
      obtain ⟨c', hc'⟩ := h a.1 a.2 n
      refine ⟨max c c', le_trans hc (le_max_left _ _), fun a' ha' k hk ↦ ?_⟩
      rcases List.mem_cons.mp ha' with rfl | ha'
      · exact hc' k (lt_of_le_of_lt (le_max_right _ _) hk)
      · exact hF a' ha' k (lt_of_le_of_lt (le_max_left _ _) hk)
  obtain ⟨c, hc, hF⟩ := key
  obtain ⟨k, hk, X, h1, h2⟩ := ht.exists_succ c
  exact ⟨k, by omega, X, h1, h2, fun a ha ↦ hF a ha k hk X h1 h2⟩

/-- One finite list approximates the relative measures in finitely many intervals. -/
theorem exists_list (hE : Down M E) {f : Str → ℝ} (F : List Str)
    (hX : (laverPoset M).Le X X) (h : ∀ w ∈ F, Near M E m X w e (f w)) :
    ∃ p, (laverPoset M).Le p X ∧ ∃ L : List Str, (∀ s ∈ L, s ∈ Dc E m p) ∧
      ∀ w ∈ F, f w - e ≤ dens L w ∧ dens L w ≤ f w + e := by
  suffices ∃ p, (laverPoset M).Le p X ∧ ∃ L : List Str, (∀ s ∈ L, s ∈ Dc E m p) ∧
      ∀ w ∈ F, f w - e ≤ dens L w by
    obtain ⟨p, hp, L, hL, h1⟩ := this
    exact ⟨p, hp, L, hL, fun w hw ↦ ⟨h1 w hw, (h w hw).upper p hp L hL⟩⟩
  induction F with
  | nil => exact ⟨X, hX, [], by simp, by simp⟩
  | cons a F ih =>
    obtain ⟨p, hp, L, hL, h1⟩ := ih fun w hw ↦ h w (List.mem_cons_of_mem _ hw)
    obtain ⟨q, hq, L', hL', h2⟩ := (h a List.mem_cons_self).lower p hp
    refine ⟨q, hq.trans hp, L ++ L', fun s hs ↦ ?_, fun w hw ↦ ?_⟩
    · rcases List.mem_append.mp hs with hs | hs
      · exact hE m _ _ hq (hL s hs)
      · exact hL' s hs
    · rcases List.mem_cons.mp hw with rfl | hw
      · exact h2.trans (dens_mono (fun s hs ↦ List.mem_append_right _ hs) _)
      · exact (h1 w hw).trans (dens_mono (fun s hs ↦ List.mem_append_left _ hs) _)

private theorem exists_pow_lt {e : ℝ} (he : 0 < e) : ∃ n : ℕ, (2⁻¹ : ℝ) ^ n < e :=
  exists_pow_lt_of_lt_one he (by norm_num)

private theorem le_of_pow {a b c : ℝ} (hc : 0 < c) (h : ∀ n : ℕ, a ≤ b + c * 2⁻¹ ^ n) : a ≤ b := by
  refine le_of_forall_pos_le_add fun e he ↦ ?_
  obtain ⟨n, hn⟩ := exists_pow_lt (div_pos he hc)
  have h1 := (lt_div_iff₀ hc).mp hn
  linarith [h n]

/-- **The limits form densities.** -/
theorem Reads.isDensity (h : Reads M E S t d) (ht : IsNode M S t) (hE : Down M E) (m : ℕ) :
    IsDensity (d m) := by
  have key (F : List Str) (n : ℕ) : ∃ L : List Str, ∀ w ∈ F,
      d m w - 2⁻¹ ^ n ≤ dens L w ∧ dens L w ≤ d m w + 2⁻¹ ^ n := by
    obtain ⟨k, -, X, h1, -, h2⟩ := h.exists_near ht n (F.map fun w ↦ (m, w)) 0
    obtain ⟨-, -, L, -, h3⟩ := exists_list hE F (.refl h1.mem_left)
      fun w hw ↦ h2 (m, w) (List.mem_map_of_mem hw)
    exact ⟨L, h3⟩
  refine ⟨fun w ↦ ?_, fun w ↦ ?_, fun w ↦ ?_⟩
  · refine le_of_pow one_pos fun n ↦ ?_
    obtain ⟨L, hL⟩ := key [w] n
    have := (isDensity_dens L).nonneg w
    have := hL w (by simp)
    linarith
  · refine le_of_pow one_pos fun n ↦ ?_
    obtain ⟨L, hL⟩ := key [w] n
    have := (isDensity_dens L).le_one w
    have := hL w (by simp)
    linarith
  · refine le_antisymm (le_of_pow (c := 4) (by norm_num) fun n ↦ ?_)
      (le_of_pow (c := 4) (by norm_num) fun n ↦ ?_) <;>
    · obtain ⟨L, hL⟩ := key [w, w ++ [false], w ++ [true]] n
      have h1 := (isDensity_dens L).split w
      have h2 := hL w (by simp)
      have h3 := hL (w ++ [false]) (by simp)
      have h4 := hL (w ++ [true]) (by simp)
      linarith [h2.1, h2.2, h3.1, h3.2, h4.1, h4.2]

/-- **Limits at the successors.** The limits at the node `t` are the limits of the values at its
successors. -/
theorem Reads.close (h : Reads M E S t d) (m : ℕ) (w : Str) (n : ℕ) : ∃ b : ℕ, ∀ k > b,
    ∀ X d', (laverPoset M).Le X S → IsLaverStem X (snoc t (zfNat k)) →
      IsNode M X (snoc t (zfNat k)) → Reads M E X (snoc t (zfNat k)) d' →
        |d' m w - d m w| ≤ 2 * 2⁻¹ ^ n := by
  obtain ⟨b, hb⟩ := h m w n
  refine ⟨b, fun k hk X d' hX hXs hn hd' ↦ ?_⟩
  have h1 := hb k hk X hX hXs
  obtain ⟨-, -, Y, h2, -, h3⟩ := hd'.exists_near hn n [(m, w)] 0
  have h4 : Near M E m Y w (2⁻¹ ^ n) (d' m w) := h3 (m, w) (by simp)
  have h5 := h1.le h2
  have h6 : (laverPoset M).Le Y Y := .refl h2.mem_left
  obtain ⟨q, hq, L, hL, h7⟩ := h4.lower Y h6
  have h8 := h5.upper q hq L hL
  obtain ⟨q', hq', L', hL', h9⟩ := h5.lower Y h6
  have h10 := h4.upper q' hq' L' hL'
  rw [abs_le]
  constructor <;> linarith

/-- **Subadditivity of the limits.** -/
theorem Reads.le_add (h : Reads M E S t d) (ht : IsNode M S t) {m₂ : ℕ}
    (hs : ∀ p, Dc E m₂ p ⊆ Dc E m₀ p ∪ Dc E m₁ p) (w : Str) :
    d m₂ w ≤ d m₀ w + d m₁ w := by
  classical
  refine le_of_pow (c := 3) (by norm_num) fun n ↦ ?_
  obtain ⟨-, -, X, h1, -, h2⟩ := h.exists_near ht n [(m₀, w), (m₁, w), (m₂, w)] 0
  have h3 := h2 (m₀, w) (by simp)
  have h4 := h2 (m₁, w) (by simp)
  obtain ⟨p, hp, L, hL, h5⟩ := (h2 (m₂, w) (by simp)).lower X (.refl h1.mem_left)
  have h6 := h3.upper p hp (L.filter (· ∈ Dc E m₀ p)) fun s hs ↦ by
    simpa using (List.mem_filter.mp hs).2
  have h7 := h4.upper p hp (L.filter (· ∈ Dc E m₁ p)) fun s hs ↦ by
    simpa using (List.mem_filter.mp hs).2
  have h8 := dens_le_add (L := L) (L₁ := L.filter (· ∈ Dc E m₀ p))
    (L₂ := L.filter (· ∈ Dc E m₁ p)) (fun s hs' ↦ by
      rcases hs p (hL s hs') with h9 | h9
      · exact .inl (List.mem_filter.mpr ⟨hs', by simpa using h9⟩)
      · exact .inr (List.mem_filter.mpr ⟨hs', by simpa using h9⟩)) w
  dsimp only at h5 h6 h7
  linarith

/-- **Intersections of open sets.** Suppose that densely many conditions force that a sufficiently
long string belongs to the set with the index `m`, if it belongs to all sets with an index in the
finite set `F`. Then the complement of the first set is covered by the complements of the other
sets, for the limits. -/
theorem Reads.one_sub_le (h : Reads M E S t d) (ht : IsNode M S t) (hE : Down M E) (F : Finset ℕ)
    (hu : ∀ i ∈ F, ∀ p s w, s ∈ Dc E i p → s <+: w → w ∈ Dc E i p)
    (hs : ∀ p, (laverPoset M).Le p S → ∃ q, (laverPoset M).Le q p ∧ ∃ N : ℕ, ∀ w : Str,
      N ≤ w.length → (∀ i ∈ F, w ∈ Dc E i q) → w ∈ Dc E m q) (w : Str) :
    1 - d m w ≤ ∑ i ∈ F, (1 - d i w) := by
  classical
  refine le_of_pow (c := F.card + 1) (by positivity) fun n ↦ ?_
  obtain ⟨-, -, X, h1, -, h2⟩ := h.exists_near ht n ((m, w) :: F.toList.map fun i ↦ (i, w)) 0
  have hm := h2 (m, w) (by simp)
  have hF (i : ℕ) (hi : i ∈ F) : Near M E i X w (2⁻¹ ^ n) (d i w) := h2 (i, w) (by simp [hi])
  -- lists for all indices in `F`
  obtain ⟨p, hp, K, hK⟩ : ∃ p, (laverPoset M).Le p X ∧ ∃ K : ℕ → List Str, ∀ i ∈ F,
      (∀ s ∈ K i, s ∈ Dc E i p) ∧ d i w - 2⁻¹ ^ n ≤ dens (K i) w := by
    clear hu hs h2
    induction F using Finset.induction_on with
    | empty => exact ⟨X, .refl h1.mem_left, fun _ ↦ [], by simp⟩
    | insert i F hi ih =>
      obtain ⟨p, hp, K, hK⟩ := ih fun i hi ↦ hF i (Finset.mem_insert_of_mem hi)
      obtain ⟨q, hq, L, hL, h3⟩ := (hF i (Finset.mem_insert_self _ _)).lower p hp
      refine ⟨q, hq.trans hp, Function.update K i L, fun i' hi' ↦ ?_⟩
      rcases Finset.mem_insert.mp hi' with rfl | hiF
      · rw [Function.update_self]
        exact ⟨hL, h3⟩
      · rw [Function.update_of_ne (by rintro rfl; exact hi hiF)]
        exact ⟨fun s hs ↦ hE _ _ _ hq ((hK i' hiF).1 s hs), (hK i' hiF).2⟩
  obtain ⟨q, hq, N, hN⟩ := hs p (hp.trans h1)
  -- all strings of a large length which belong to the set
  let N' := w.length + N + ∑ i ∈ F, size (K i)
  obtain ⟨L, hL⟩ : ∃ L : List Str, ∀ s, s ∈ L ↔ s.length = N' ∧ s ∈ Dc E m q :=
    ⟨((List.finite_length_lt Bool (N' + 1)).toFinset.toList.filter
      fun s ↦ s.length = N' ∧ s ∈ Dc E m q), fun s ↦ by simp; omega⟩
  have h3 := hm.upper q (hq.trans hp) L fun s hs ↦ ((hL s).mp hs).2
  have h4 : 1 - dens L w ≤ ∑ i ∈ F, (1 - dens (K i) w) := by
    have h5 (v : Str) (hv : N' ≤ v.length) (h6 : ∀ i ∈ F, ∃ s ∈ K i, s <+: v) :
        v ∈ Dc E m q := by
      refine hN v (by omega) fun i hi ↦ ?_
      obtain ⟨s, hs, hsv⟩ := h6 i hi
      exact hu i hi _ s v (hE _ _ _ hq ((hK i hi).1 s hs)) hsv
    refine one_sub_dens_le (N := N' + w.length + size L) F (fun v hv h6 ↦ ?_) (by omega)
      (fun i hi ↦ ?_) (by omega)
    · refine ⟨v.take N', (hL _).mpr ⟨by simp; omega, h5 _ (by simp; omega) fun i hi ↦ ?_⟩,
        List.take_prefix _ _⟩
      obtain ⟨s, hs, hsv⟩ := h6 i hi
      refine ⟨s, hs, List.prefix_of_prefix_length_le hsv (List.take_prefix _ _) ?_⟩
      have h7 := length_le_size hs
      have h8 := Finset.single_le_sum (f := fun i ↦ size (K i)) (fun _ _ ↦ Nat.zero_le _) hi
      simp only [List.length_take]
      omega
    · have := Finset.single_le_sum (f := fun i ↦ size (K i)) (fun _ _ ↦ Nat.zero_le _) hi
      omega
  have h6 : ∑ i ∈ F, (1 - dens (K i) w) ≤ ∑ i ∈ F, (1 - d i w + 2⁻¹ ^ n) :=
    Finset.sum_le_sum fun i hi ↦ by linarith [(hK i hi).2]
  rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul] at h6
  dsimp only at h3
  linarith

/-- An interval which is forced to be contained in the open set has full measure. -/
theorem Reads.one_le (h : Reads M E S t d) (hE : Down M E) (hp : (laverPoset M).Le p S)
    (hpt : IsNode M p t) (hw : w ∈ Dc E m p) : 1 ≤ d m w := by
  refine le_of_pow one_pos fun n ↦ ?_
  obtain ⟨-, -, X, h1, -, h2⟩ := (h.mono hp).exists_near hpt n [(m, w)] 0
  have h3 := (h2 (m, w) (by simp)).upper X (.refl h1.mem_left) [w] fun s hs ↦ by
    rw [List.mem_singleton.mp hs]
    exact hE m _ _ h1 hw
  rw [dens_eq_one (List.mem_singleton.mpr rfl) List.prefix_rfl] at h3
  linarith

/-- Bounds for the total measure pass to the limit. -/
theorem Reads.le_bound (h : Reads M E S t d) (ht : IsNode M S t)
    (hb : ∀ p, (laverPoset M).Le p S → ∀ L : List Str, (∀ s ∈ L, s ∈ Dc E m p) → dens L w ≤ x) :
    d m w ≤ x := by
  refine le_of_pow one_pos fun n ↦ ?_
  obtain ⟨-, -, X, h1, -, h2⟩ := h.exists_near ht n [(m, w)] 0
  obtain ⟨p, hp, L, hL, h3⟩ := (h2 (m, w) (by simp)).lower X (.refl h1.mem_left)
  have := hb p (hp.trans h1) L hL
  dsimp only at h3
  linarith

/-- **Comparison of limits in an interval.** -/
theorem Reads.le_of_ext (h : Reads M E S t d) (ht : IsNode M S t) {w : Str}
    (hu : ∀ p s w, s ∈ Dc E m₁ p → s <+: w → w ∈ Dc E m₁ p)
    (hs : ∀ p, (laverPoset M).Le p S → ∀ s, s ∈ Dc E m₁ p → w <+: s → s ∈ Dc E m₀ p) :
    d m₁ w ≤ d m₀ w := by
  classical
  refine le_of_pow (c := 2) (by norm_num) fun n ↦ ?_
  obtain ⟨-, -, X, h1, -, h2⟩ := h.exists_near ht n [(m₀, w), (m₁, w)] 0
  obtain ⟨p, hp, L, hL, h5⟩ := (h2 (m₁, w) (by simp)).lower X (.refl h1.mem_left)
  let K := (L.map fun s ↦ if s <+: w then w else s).filter (w <+: ·)
  have h6 := (h2 (m₀, w) (by simp)).upper p hp K fun s hs' ↦ by
    obtain ⟨h7, h8⟩ := List.mem_filter.mp hs'
    obtain ⟨s', h9, rfl⟩ := List.mem_map.mp h7
    refine hs p (hp.trans h1) _ ?_ (by simpa using h8)
    split_ifs with h10
    · exact hu p s' w (hL s' h9) h10
    · exact hL s' h9
  have h7 : dens L w ≤ dens K w := by
    refine dens_le_of_hit fun v hv ⟨s, hs', hsv⟩ ↦ ?_
    refine ⟨if s <+: w then w else s, List.mem_filter.mpr ⟨List.mem_map.mpr ⟨s, hs', rfl⟩, ?_⟩, ?_⟩
    · split_ifs with h10
      · simp
      · simpa using (List.prefix_or_prefix_of_prefix hsv hv).resolve_left h10
    · split_ifs
      exacts [hv, hsv]
  dsimp only at h5 h6
  linarith

/-- Limits are unique. -/
theorem Reads.unique (h : Reads M E S t d) (h' : Reads M E S t d') (ht : IsNode M S t) :
    d = d' := by
  have key {d d' : ℕ → Str → ℝ} (h : Reads M E S t d) (h' : Reads M E S t d') (m : ℕ) (w : Str) :
      d m w ≤ d' m w := by
    refine le_of_pow (c := 2) (by norm_num) fun n ↦ ?_
    obtain ⟨b, hb⟩ := h' m w n
    obtain ⟨k, hk, X, h1, h2, h3⟩ := h.exists_near ht n [(m, w)] b
    obtain ⟨p, hp, L, hL, h4⟩ := (h3 (m, w) (by simp)).lower X (.refl h1.mem_left)
    have := (hb k hk X h1 h2).upper p hp L hL
    dsimp only at h4
    linarith
  funext m w
  exact le_antisymm (key h h' m w) (key h' h m w)

end TopologyByExample.Forcing.RandomKept
