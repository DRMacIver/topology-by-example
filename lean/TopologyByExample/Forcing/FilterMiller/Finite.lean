/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Combinatorics.Colex
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# Large families of finite sets

A family `Z` of finite sets of natural numbers is big if for every finite colouring of the
natural numbers it has members beyond any bound on which the colouring is constant. A
sequence of big families, each refining the one before, has an ultrafilter all of whose members
contain members of all the families.

Pairs of a big family and a set of nodes are the conditions of a Miller type forcing. A node is a
finite set, and every member of the big family which lies above a node contains a step to
another node.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.FilterMiller

open Set

/-! ### Binary codes -/

/-- The finite set with a given binary code. -/
def fs (n : ℕ) : Finset ℕ := n.bitIndices.toFinset

/-- The binary code of a finite set. -/
def code (s : Finset ℕ) : ℕ := ∑ i ∈ s, 2 ^ i

/-- The elements of a finite set are the places of the binary digits one of its code. -/
@[simp] theorem mem_fs {i n : ℕ} : i ∈ fs n ↔ n.testBit i = true := by simp [fs]

/-- The code determines the finite set. -/
@[simp] theorem fs_code (s : Finset ℕ) : fs (code s) = s := Finset.toFinset_bitIndices_sum_two_pow s

/-- Each number is the code of its finite set. -/
@[simp] theorem code_fs (n : ℕ) : code (fs n) = n := Finset.sum_toFinset_bitIndices_two_pow n

/-- Different codes give different finite sets. -/
theorem fs_injective : Function.Injective fs := fun m n h ↦ by
  rw [← code_fs m, h, code_fs]

/-- Larger sets have larger codes. -/
theorem code_mono {s t : Finset ℕ} (h : s ⊆ t) : code s ≤ code t :=
  Finset.sum_le_sum_of_subset h

/-- Finite sets with the same code are equal. -/
theorem code_inj {s t : Finset ℕ} (h : code s = code t) : s = t := by
  rw [← fs_code s, h, fs_code]

/-- Proper subsets have smaller codes. -/
theorem code_lt {s t : Finset ℕ} (h : s ⊆ t) (hne : s ≠ t) : code s < code t :=
  lt_of_le_of_ne (code_mono h) fun he ↦ hne (code_inj he)

/-- A bound for the code of a finite set with bounded elements. -/
theorem lt_two_pow {n a : ℕ} (h : ∀ b ∈ fs n, b < a) : n < 2 ^ a := by
  refine Nat.lt_pow_two_of_testBit _ fun i hi ↦ ?_
  by_contra h'
  exact absurd (h i (mem_fs.mpr (by simpa using h'))) (by omega)

/-- Every element of a set is at most some element of any set with a larger code. -/
theorem exists_le_of_code_le {m n a : ℕ} (h : m ≤ n) (ha : a ∈ fs m) : ∃ b ∈ fs n, a ≤ b := by
  by_contra! hb
  have h1 := lt_two_pow hb
  have h2 := Nat.ge_two_pow_of_testBit (mem_fs.mp ha)
  omega

/-! ### End extensions -/

/-- All elements of `s` are smaller than all elements of `z`. -/
def Below (s z : Finset ℕ) : Prop := ∀ a ∈ s, ∀ b ∈ z, a < b

/-- The set `t` is an end extension of `s`. -/
def Ext (s t : Finset ℕ) : Prop := s ⊆ t ∧ ∀ b ∈ t, b ∉ s → ∀ a ∈ s, a < b

variable {s t u x z o : Finset ℕ}

/-- The upper set in `Below` can be made smaller. -/
theorem Below.mono (h : Below s z) (hx : x ⊆ z) : Below s x := fun a ha b hb ↦ h a ha b (hx hb)

/-- The lower set in `Below` can be made smaller. -/
theorem Below.anti (h : Below t z) (hs : s ⊆ t) : Below s z := fun a ha b hb ↦ h a (hs ha) b hb

/-- The empty set lies below each set. -/
theorem below_empty : Below ∅ z := fun _ h ↦ absurd h (Finset.notMem_empty _)

/-- End extension is reflexive. -/
theorem Ext.refl (s : Finset ℕ) : Ext s s := ⟨subset_rfl, fun _ h h' ↦ absurd h h'⟩

/-- End extension is transitive. -/
theorem Ext.trans (h : Ext s t) (h' : Ext t u) : Ext s u := by
  refine ⟨h.1.trans h'.1, fun b hb hbs a ha ↦ ?_⟩
  by_cases hbt : b ∈ t
  · exact h.2 b hbt hbs a ha
  · exact h'.2 b hb hbt a (h.1 ha)

/-- End extension is antisymmetric. -/
theorem Ext.antisymm (h : Ext s t) (h' : Ext t s) : s = t := h.1.antisymm h'.1

/-- Adding larger elements gives an end extension. -/
theorem Below.ext (h : Below s x) : Ext s (s ∪ x) :=
  ⟨Finset.subset_union_left, fun b hb hbs a ha ↦
    h a ha b ((Finset.mem_union.mp hb).resolve_left hbs)⟩

/-- The new elements of an end extension are larger. -/
theorem Ext.below (h : Ext s t) : Below s (t \ s) := fun a ha b hb ↦
  h.2 b (Finset.mem_sdiff.mp hb).1 (Finset.mem_sdiff.mp hb).2 a ha

/-- The sets with a given end extension are linearly ordered. -/
theorem Ext.linear (h : Ext s u) (h' : Ext t u) : Ext s t ∨ Ext t s := by
  by_cases hst : s ⊆ t
  · exact .inl ⟨hst, fun b hb hbs a ha ↦ h.2 b (h'.1 hb) hbs a ha⟩
  obtain ⟨c, hc, hct⟩ := Finset.not_subset.mp hst
  have hts : t ⊆ s := fun b hb ↦ by
    by_contra hbs
    have h1 := h.2 b (h'.1 hb) hbs c hc
    have h2 := h'.2 c (h.1 hc) hct b hb
    omega
  exact .inr ⟨hts, fun b hb hbs a ha ↦ h'.2 b (h.1 hb) hbs a ha⟩

/-- End extensions have larger codes. -/
theorem Ext.code_le (h : Ext s t) : code s ≤ code t := code_mono h.1

/-- Proper end extensions have strictly larger codes. -/
theorem Ext.code_lt (h : Ext s t) (hne : s ≠ t) : code s < code t :=
  FilterMiller.code_lt h.1 hne

/-- A set above an end extension lies above the original set. -/
theorem Below.trans_ext (hst : Ext s t) (h : Below t z) : Below s z := h.anti hst.1

/-! ### Big families -/

/-- Every finite colouring is constant on nonempty members of `Z` beyond any bound. -/
def Big (Z : Set (Finset ℕ)) : Prop :=
  ∀ (k : ℕ) (c : ℕ → ℕ), (∀ n, c n < k) → ∀ m : ℕ, ∃ z ∈ Z, z.Nonempty ∧ (∀ a ∈ z, m ≤ a) ∧
    ∃ v, ∀ a ∈ z, c a = v

/-- Every member of `Z'` contains a member of `Z`. -/
def Refine (Z' Z : Set (Finset ℕ)) : Prop := ∀ z' ∈ Z', ∃ z ∈ Z, z ⊆ z'

/-- Refinement is transitive. -/
theorem Refine.trans {Z₁ Z₂ Z₃ : Set (Finset ℕ)} (h : Refine Z₁ Z₂) (h' : Refine Z₂ Z₃) :
    Refine Z₁ Z₃ := fun z hz ↦ by
  obtain ⟨y, hy, hyz⟩ := h z hz
  obtain ⟨x, hx, hxy⟩ := h' y hy
  exact ⟨x, hx, hxy.trans hyz⟩

/-- A subfamily is a refinement. -/
theorem Refine.of_subset {Z' Z : Set (Finset ℕ)} (h : Z' ⊆ Z) : Refine Z' Z :=
  fun z hz ↦ ⟨z, h hz, subset_rfl⟩

/-- Refinement is reflexive. -/
theorem Refine.refl (Z : Set (Finset ℕ)) : Refine Z Z := .of_subset subset_rfl

/-- A family with a big subfamily is big. -/
theorem Big.mono {Z Z' : Set (Finset ℕ)} (h : Big Z) (hZ : Z ⊆ Z') : Big Z' :=
  fun k c hc m ↦ let ⟨z, hz, h⟩ := h k c hc m; ⟨z, hZ hz, h⟩

/-- A family of nonempty sets refined by a big family is big. -/
theorem Big.of_refine {Z Z' : Set (Finset ℕ)} (h : Big Z') (hZ : Refine Z' Z)
    (hne : ∀ z ∈ Z, z.Nonempty) : Big Z :=
  fun k c hc m ↦ by
    obtain ⟨z', hz', -, h1, v, h2⟩ := h k c hc m
    obtain ⟨z, hz, hs⟩ := hZ z' hz'
    exact ⟨z, hz, hne z hz, fun a ha ↦ h1 a (hs ha), v, fun a ha ↦ h2 a (hs ha)⟩

/-- The members of a big family beyond a bound form a big family. -/
theorem Big.tail {Z : Set (Finset ℕ)} (h : Big Z) (m : ℕ) : Big {z ∈ Z | ∀ a ∈ z, m ≤ a} :=
  fun k c hc n ↦ by
    obtain ⟨z, hz, h0, h1, h2⟩ := h k c hc (max m n)
    exact ⟨z, ⟨hz, fun a ha ↦ (le_max_left _ _).trans (h1 a ha)⟩, h0,
      fun a ha ↦ (le_max_right _ _).trans (h1 a ha), h2⟩

/-- A bound separating two finite sets shows that one lies below the other. -/
theorem below_of_forall_ge {m : ℕ} (hm : ∀ a ∈ s, a < m) (h : ∀ a ∈ z, m ≤ a) : Below s z :=
  fun a ha b hb ↦ (hm a ha).trans_le (h b hb)

/-- A number larger than all elements of a finite set. -/
theorem exists_bound (s : Finset ℕ) : ∃ m, ∀ a ∈ s, a < m :=
  ⟨s.sup id + 1, fun _ ha ↦ Nat.lt_succ_of_le (Finset.le_sup (f := id) ha)⟩

/-- The members of a big family above a finite set form a big family. -/
theorem Big.above {Z : Set (Finset ℕ)} (h : Big Z) (s : Finset ℕ) : Big {z ∈ Z | Below s z} := by
  obtain ⟨m, hm⟩ := exists_bound s
  exact (h.tail m).mono fun z hz ↦ ⟨hz.1, below_of_forall_ge hm hz.2⟩

/-- The members of a family inside a set. -/
def inside (Z : Set (Finset ℕ)) (A : Set ℕ) : Set (Finset ℕ) := {z ∈ Z | ∀ a ∈ z, a ∈ A}

/-- Larger sets contain more members of a family. -/
theorem inside_mono {Z : Set (Finset ℕ)} {A B : Set ℕ} (h : A ⊆ B) : inside Z A ⊆ inside Z B :=
  fun _ hz ↦ ⟨hz.1, fun a ha ↦ h (hz.2 a ha)⟩

/-- If a big family is refining `Z₁` and `Z₂`, its members inside `A ∪ B` cannot be spread over
two small parts. -/
theorem Big.inside_union {Z Z₁ Z₂ : Set (Finset ℕ)} {A B : Set ℕ} (h : Big (inside Z (A ∪ B)))
    (h1 : Refine Z Z₁) (h2 : Refine Z Z₂) (hn1 : ∀ z ∈ Z₁, z.Nonempty)
    (hn2 : ∀ z ∈ Z₂, z.Nonempty) : Big (inside Z₁ A) ∨ Big (inside Z₂ B) := by
  classical
  by_contra! hc
  obtain ⟨hA, hB⟩ := hc
  unfold Big at hA hB
  push Not at hA hB
  obtain ⟨k, c, hc, m, hm⟩ := hA
  obtain ⟨l, d, hd, n, hn⟩ := hB
  obtain ⟨z, hz, h0, hge, v, hv⟩ := h (Nat.pair (Nat.pair k l) 2 + 1)
    (fun a ↦ Nat.pair (Nat.pair (c a) (d a)) (if a ∈ A then 1 else 0))
    (fun a ↦ Nat.lt_succ_of_le (by
      refine (Nat.pair_lt_pair_left _ (Nat.pair_lt_pair_left _ (hc a))).le.trans ?_
      refine (Nat.pair_lt_pair_left _ (Nat.pair_lt_pair_right _ (hd a))).le.trans ?_
      refine (Nat.pair_lt_pair_right _ ?_).le
      split_ifs <;> omega)) (max m n)
  have key : ∀ a ∈ z, ∀ b ∈ z, c a = c b ∧ d a = d b ∧ (a ∈ A ↔ b ∈ A) := fun a ha b hb ↦ by
    have := (hv a ha).trans (hv b hb).symm
    rw [Nat.pair_eq_pair, Nat.pair_eq_pair] at this
    refine ⟨this.1.1, this.1.2, ?_⟩
    have h := this.2
    split_ifs at h <;> simp_all
  obtain ⟨a, ha⟩ := h0
  by_cases haA : a ∈ A
  · obtain ⟨y, hy, hyz⟩ := h1 z hz.1
    obtain ⟨b, hb, hne⟩ := hm y ⟨hy, fun b hb ↦ (key a ha b (hyz hb)).2.2.mp haA⟩ (hn1 y hy)
      (fun b hb ↦ (le_max_left _ _).trans (hge b (hyz hb))) (c a)
    exact hne (key b (hyz hb) a ha).1
  · obtain ⟨y, hy, hyz⟩ := h2 z hz.1
    obtain ⟨b, hb, hne⟩ := hn y ⟨hy, fun b hb ↦ (hz.2 b (hyz hb)).resolve_left
      fun h ↦ haA ((key a ha b (hyz hb)).2.2.mpr h)⟩ (hn2 y hy)
      (fun b hb ↦ (le_max_right _ _).trans (hge b (hyz hb))) (d a)
    exact hne (key b (hyz hb) a ha).2.1

/-- All families of a sequence of big families, each refining the one before, have members
inside every set of some ultrafilter. -/
theorem exists_ultrafilter {Z : ℕ → Set (Finset ℕ)} (hb : ∀ n, Big (Z n))
    (hr : ∀ n, Refine (Z (n + 1)) (Z n)) (hne : ∀ n, ∀ z ∈ Z n, z.Nonempty) :
    ∃ U : Ultrafilter ℕ, ∀ A ∈ U, ∀ n, Big (inside (Z n) A) := by
  have hmono : ∀ {m n}, m ≤ n → Refine (Z n) (Z m) := fun {m n} h ↦ by
    induction h with
    | refl => exact .refl _
    | step _ ih => exact (hr _).trans ih
  let F : Filter ℕ := {
    sets := {A | ∃ n, ¬ Big (inside (Z n) Aᶜ)}
    univ_sets := ⟨0, fun h ↦ by
      obtain ⟨z, hz, ⟨a, ha⟩, -⟩ := h 1 (fun _ ↦ 0) (fun _ ↦ Nat.one_pos) 0
      exact hz.2 a ha (mem_univ a)⟩
    sets_of_superset := fun {A B} ⟨n, hn⟩ hAB ↦
      ⟨n, fun h ↦ hn (h.mono (inside_mono (compl_subset_compl.mpr hAB)))⟩
    inter_sets := fun {A B} ⟨m, hm⟩ ⟨n, hn⟩ ↦ ⟨max m n, fun h ↦ by
      rw [compl_inter] at h
      exact (h.inside_union (hmono (le_max_left _ _)) (hmono (le_max_right _ _)) (hne m)
        (hne n)).elim hm hn⟩ }
  have hF : F.NeBot := ⟨fun h ↦ by
    have : (∅ : Set ℕ) ∈ F := h ▸ Filter.mem_bot
    obtain ⟨n, hn⟩ := this
    exact hn ((hb n).mono fun z hz ↦ ⟨hz, fun _ _ h ↦ h⟩)⟩
  refine ⟨.of F, fun A hA n ↦ by_contra fun h ↦ ?_⟩
  have hAc : Aᶜ ∈ Ultrafilter.of F := Ultrafilter.of_le F ⟨n, by rwa [compl_compl]⟩
  exact Ultrafilter.compl_notMem_iff.mpr hA hAc

/-- Such an ultrafilter contains the complements of finite sets. -/
theorem tail_mem {Z : Set (Finset ℕ)} {U : Ultrafilter ℕ}
    (hU : ∀ A ∈ U, ∀ _ : ℕ, Big (inside Z A)) (m : ℕ) : {a | m ≤ a} ∈ U := by
  by_contra hm
  obtain ⟨z, hz, ⟨a, ha⟩, h1, -⟩ := hU _ (Ultrafilter.compl_mem_iff_notMem.mpr hm) 0 1 (fun _ ↦ 0)
    (fun _ ↦ Nat.one_pos) m
  exact hz.2 a ha (h1 a ha)

/-- An ultrafilter contains a class of every finite colouring. -/
theorem exists_class (U : Ultrafilter ℕ) {k : ℕ} {c : ℕ → ℕ} (hc : ∀ n, c n < k) :
    ∃ v, {a | c a = v} ∈ U := by
  have h : (⋃ v ∈ Set.Iio k, {a | c a = v}) ∈ U :=
    Filter.mem_of_superset Filter.univ_mem fun a _ ↦ by simpa using hc a
  obtain ⟨v, -, hv⟩ := (Ultrafilter.finite_biUnion_mem_iff (Set.finite_Iio k)).mp h
  exact ⟨v, hv⟩

/-- A big family is big already for colourings of finite sets. -/
theorem Big.finite {Z : Set (Finset ℕ)} (h : Big Z) (k m : ℕ) :
    ∃ n : ℕ, ∀ c : ℕ → ℕ, (∀ a < n, c a < k) → ∃ z ∈ Z, z.Nonempty ∧ (∀ a ∈ z, m ≤ a ∧ a < n) ∧
      ∃ v, ∀ a ∈ z, c a = v := by
  by_contra! hb
  choose c hc hbad using hb
  have hlim (a : ℕ) : ∃ v < k, ∀ᶠ n in (Filter.hyperfilter ℕ : Filter ℕ), c n a = v := by
    have h : (⋃ v ∈ Set.Iio k, {n | c n a = v}) ∈ Filter.hyperfilter ℕ := by
      refine Filter.mem_hyperfilter_of_finite_compl ((Set.finite_Iic a).subset fun n hn ↦ ?_)
      by_contra hna
      exact hn (by simpa using hc n a (by simpa using hna))
    obtain ⟨v, hv, h⟩ := (Ultrafilter.finite_biUnion_mem_iff (Set.finite_Iio k)).mp h
    exact ⟨v, hv, h⟩
  choose d hd hdc using hlim
  obtain ⟨z, hz, h0, hge, v, hv⟩ := h k d hd m
  obtain ⟨N, hN⟩ := exists_bound z
  have h1 : ∀ᶠ n in (Filter.hyperfilter ℕ : Filter ℕ), ∀ a ∈ z, c n a = d a :=
    (Filter.eventually_all_finset z).mpr fun a _ ↦ hdc a
  have h2 : ∀ᶠ n in (Filter.hyperfilter ℕ : Filter ℕ), N ≤ n := by
    refine Filter.mem_hyperfilter_of_finite_compl ((Set.finite_Iio N).subset fun n hn ↦ ?_)
    simpa using hn
  obtain ⟨n, hn, hNn⟩ := (h1.and h2).exists
  obtain ⟨a, ha, hne⟩ := hbad n z hz h0 (fun a ha ↦ ⟨hge a ha, (hN a ha).trans_le hNn⟩) v
  exact hne ((hn a ha).trans (hv a ha))

/-- If every member of a big family contains a member of `X` or one of `Y`, then the sets which
contain a member of the family and a member of `X`, or those for `Y`, form a big family. -/
theorem Big.split {Z X Y : Set (Finset ℕ)} (h : Big Z) (hne : ∀ z ∈ Z, z.Nonempty)
    (hXY : ∀ z ∈ Z, (∃ x ∈ X, x ⊆ z) ∨ ∃ y ∈ Y, y ⊆ z) :
    Big {z | (∃ y ∈ Z, y ⊆ z) ∧ ∃ x ∈ X, x ⊆ z} ∨ Big {z | (∃ y ∈ Z, y ⊆ z) ∧ ∃ x ∈ Y, x ⊆ z} := by
  obtain ⟨U, hU⟩ := exists_ultrafilter (Z := fun _ ↦ Z) (fun _ ↦ h) (fun _ ↦ .refl _) fun _ ↦ hne
  by_cases hA : ∃ A ∈ U, ∀ x ∈ X, ¬ ∀ a ∈ x, a ∈ A
  · obtain ⟨A, hA, hX⟩ := hA
    refine .inr fun k c hc m ↦ ?_
    obtain ⟨z, hz, h0, h1, h2⟩ := hU A hA 0 k c hc m
    refine ⟨z, ⟨⟨z, hz.1, subset_rfl⟩, (hXY z hz.1).resolve_left ?_⟩, h0, h1, h2⟩
    exact fun ⟨x, hx, hxz⟩ ↦ hX x hx fun a ha ↦ hz.2 a (hxz ha)
  push Not at hA
  refine .inl fun k c hc m ↦ ?_
  obtain ⟨v, hv⟩ := exists_class U hc
  have hT := (Filter.inter_mem hv (tail_mem hU m))
  obtain ⟨x, hx, hxA⟩ := hA _ hT
  obtain ⟨z, hz, h0, -⟩ := hU _ hT 0 1 (fun _ ↦ 0) (fun _ ↦ Nat.one_pos) 0
  refine ⟨z ∪ x, ⟨⟨z, hz.1, Finset.subset_union_left⟩, x, hx, Finset.subset_union_right⟩,
    h0.mono Finset.subset_union_left, fun a ha ↦ ?_, v, fun a ha ↦ ?_⟩
  · exact ((Finset.mem_union.mp ha).elim (hz.2 a) (hxA a)).2
  · exact ((Finset.mem_union.mp ha).elim (hz.2 a) (hxA a)).1

end TopologyByExample.Forcing.FilterMiller
