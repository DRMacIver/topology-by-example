/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Resolved.DegreeSpace
public import Mathlib.Analysis.Real.Cardinality

/-!
# Metrizability degree and uniform weight

The metrizability degree of a space is the least infinite `κ` such that the space has a base which
is the union of `κ` discrete families of open sets; the uniform weight is defined in the same way
with cozero sets. We show that the space `Pt Ω J`, for `Ω` of the size of the continuum and `J`
larger, is a Tychonoff space whose metrizability degree is at most the continuum, while its uniform
weight is larger. More precisely, the open set of all points beyond the empty sequence is not a
union of continuum many cozero sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DegreeSpace

open TreeTools Pt

variable {Ω J : Type}

/-! ### The base -/

/-- The indices of the discrete families. -/
abbrev Idx (Ω : Type) : Type := ℕ ⊕ (ℕ × ℕ × Ω) ⊕ (ℕ × Ω × Ω)

/-- The families of basic open sets. -/
def fam (Ω J : Type) : Idx Ω → Set (Set (Pt Ω J))
  | .inl m => {B | ∃ s : List J, s.length = m ∧ B = V s}
  | .inr (.inl (k, m, ξ)) => {B | ∃ s : List J, ∃ d, s.length = m ∧ d.x = ξ ∧ B = N k s d}
  | .inr (.inr (m, ξ, η)) => {B | ∃ s : List J, ∃ j d d', s.length = m ∧ d.x = ξ ∧ d'.x = η ∧
      B = {ed s j d d'}}

theorem isOpen_of_mem_fam {i : Idx Ω} {B : Set (Pt Ω J)} (h : B ∈ fam Ω J i) : IsOpen B := by
  rcases i with m | ⟨k, m, ξ⟩ | ⟨m, ξ, η⟩
  · obtain ⟨s, -, rfl⟩ := h
    exact isOpen_V s
  · obtain ⟨s, d, -, -, rfl⟩ := h
    exact isOpen_N _ _ _
  · obtain ⟨s, j, d, d', -, -, -, rfl⟩ := h
    exact isOpen_ed _ _ _ _

theorem isTopologicalBasis_fam : IsTopologicalBasis (⋃ i, fam Ω J i) := by
  refine isTopologicalBasis_of_isOpen_of_nhds (fun B hB => ?_) fun x U hx hU => ?_
  · obtain ⟨i, hi⟩ := mem_iUnion.1 hB
    exact isOpen_of_mem_fam hi
  · rcases x with ⟨s, d⟩ | ⟨s, j, d, d'⟩ | e
    · obtain ⟨k, hk⟩ := (isOpen_iff.1 hU).1 s d hx
      exact ⟨_, mem_iUnion.2 ⟨.inr (.inl (k, s.length, d.x)), s, d, rfl, rfl, rfl⟩,
        mem_N_self _ _ _, hk⟩
    · exact ⟨_, mem_iUnion.2 ⟨.inr (.inr (s.length, d.x, d'.x)), s, j, d, d', rfl, rfl, rfl, rfl⟩,
        rfl, singleton_subset_iff.2 hx⟩
    · obtain ⟨m, hm⟩ := (isOpen_iff.1 hU).2 e hx
      exact ⟨_, mem_iUnion.2 ⟨.inl m, _, PiNat.res_length e m, rfl⟩, en_mem_V_res e m, hm⟩

private theorem exists_nhd (i : Idx Ω) (x : Pt Ω J) : ∃ U, IsOpen U ∧ x ∈ U ∧
    ∃ B₀, ∀ B ∈ fam Ω J i, (U ∩ B).Nonempty → B = B₀ := by
  rcases i with m | ⟨k, m, ξ⟩ | ⟨m, ξ, η⟩
  · rcases x with ⟨t, d⟩ | ⟨t, j, d₁, d₂⟩ | e
    · by_cases h : m < t.length
      · have h1 : (t.drop (t.length - m)).length = m := by rw [List.length_drop]; omega
        refine ⟨V (t.drop (t.length - m)), isOpen_V _, ⟨List.drop_suffix _ _, fun h2 => ?_⟩,
          V (t.drop (t.length - m)), ?_⟩
        · rw [← h2] at h1
          omega
        · rintro _ ⟨s, hs, rfl⟩ h2
          rw [(V_inter_V h2 (by rw [h1, hs])).eq_of_length (by rw [h1, hs])]
      · refine ⟨N 0 t d, isOpen_N _ _ _, mem_N_self _ _ _, V t, ?_⟩
        rintro _ ⟨s, hs, rfl⟩ ⟨⟨u, d'⟩ | ⟨u, j, d₁, d₂⟩ | e, h1, h2⟩
        · obtain ⟨rfl, -⟩ := h1
          rw [h2.1.eq_of_length_le (by omega)]
        · have h3 := (ed_mem_V.1 h2)
          have h4 := h3.length_le
          rcases h1 with ⟨rfl, -⟩ | ⟨rfl, -⟩
          · rw [h3.eq_of_length_le (by omega)]
          · rw [List.length_cons] at h
            omega
        · exact absurd h1 id
    · refine ⟨_, isOpen_ed _ _ _ _, rfl, V (t.drop (t.length - m)), ?_⟩
      rintro _ ⟨s, hs, rfl⟩ ⟨_, rfl, h⟩
      have h1 := ed_mem_V.1 h
      have h2 := h1.length_le
      rw [eq_of_suffix h1 (List.drop_suffix (t.length - m) _) (by rw [List.length_drop]; omega)]
    · refine ⟨_, isOpen_V _, en_mem_V_res e m, V (PiNat.res e m), ?_⟩
      rintro _ ⟨s, hs, rfl⟩ h2
      rw [(V_inter_V h2 (by rw [PiNat.res_length, hs])).eq_of_length
        (by rw [PiNat.res_length, hs])]
  · rcases x with ⟨t, d⟩ | ⟨t, j, d₁, d₂⟩ | e
    · refine ⟨N (d.n ξ + d.b ξ + 1) t d, isOpen_N _ _ _, mem_N_self _ _ _, N k t d, ?_⟩
      rintro _ ⟨s, d', -, rfl, rfl⟩ ⟨⟨u, d'⟩ | ⟨u, j, d₁, d₂⟩ | e, h1, h2⟩
      · obtain ⟨rfl, rfl⟩ := h1
        obtain ⟨rfl, rfl⟩ := h2
        rfl
      · rcases h1 with ⟨rfl, rfl, -, h1⟩ | ⟨rfl, rfl, h1⟩
        · rcases h2 with ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩
          · rfl
          · omega
        · rcases h2 with ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩
          · omega
          · rfl
      · exact absurd h1 id
    · refine ⟨_, isOpen_ed _ _ _ _, rfl, if t.length = m then N k t d₁ else N k (j :: t) d₂, ?_⟩
      rintro _ ⟨s, d', hs, -, rfl⟩ ⟨_, rfl, h⟩
      rcases h with ⟨rfl, rfl, -⟩ | ⟨rfl, rfl, -⟩
      · rw [ite_eq_left hs]
      · rw [ite_eq_right]
        rw [List.length_cons] at hs
        omega
    · refine ⟨_, isOpen_V _, en_mem_V_res e (m + 1), ∅, ?_⟩
      rintro _ ⟨s, d, hs, -, rfl⟩ ⟨z, h1, h2⟩
      exact ((N_inter_V (k := k) d (by rw [hs, PiNat.res_length]; omega)).le ⟨h2, h1⟩).elim
  · rcases x with ⟨t, d⟩ | ⟨t, j, d₁, d₂⟩ | e
    · refine ⟨N (d.n ξ + d.b η + 1) t d, isOpen_N _ _ _, mem_N_self _ _ _, ∅, ?_⟩
      rintro _ ⟨s, j, d₁, d₂, -, rfl, rfl, rfl⟩ ⟨_, h1, rfl⟩
      rcases h1 with ⟨rfl, rfl, -, h1⟩ | ⟨rfl, rfl, h1⟩ <;> omega
    · refine ⟨_, isOpen_ed _ _ _ _, rfl, {ed t j d₁ d₂}, ?_⟩
      rintro _ ⟨s, j, d₁, d₂, -, rfl, rfl, rfl⟩ ⟨_, h1, h2⟩
      rw [← mem_singleton_iff.1 h1, ← mem_singleton_iff.1 h2]
    · refine ⟨_, isOpen_V _, en_mem_V_res e (m + 1), ∅, ?_⟩
      rintro _ ⟨s, j, d₁, d₂, hs, -, -, rfl⟩ ⟨_, h1, rfl⟩
      have h2 := (ed_mem_V.1 h1).length_le
      rw [PiNat.res_length] at h2
      omega

theorem isDiscreteFamily_fam (i : Idx Ω) :
    IsDiscreteFamily fun U : fam Ω J i => U.val := fun x => by
  obtain ⟨U, hU, hx, B₀, h⟩ := exists_nhd i x
  exact ⟨U, hU, hx, fun B B' hB hB' =>
    Subtype.ext ((h _ B.property hB).trans (h _ B'.property hB').symm)⟩

/-! ### Continuous functions -/

/-- A value which is attained in all neighbourhoods is a bound for the value at the point. -/
theorem le_of_frequently {f : Pt Ω J → ℝ} (hf : Continuous f) {r : ℝ} {s : List J} {d : Data Ω J}
    (h : ∀ k, ∃ z ∈ N k s d, r ≤ f z) : r ≤ f (pt s d) := by
  by_contra hlt
  obtain ⟨k, hk⟩ := (isOpen_iff.1 (isOpen_Iio.preimage hf)).1 s d
    (show pt s d ∈ f ⁻¹' Iio r from not_le.1 hlt)
  obtain ⟨z, hz, hr⟩ := h k
  exact (mem_Iio.1 (hk hz)).not_ge hr

/-- For all but countably many positions, and all values of the last coordinate, `f` has a value of
at least `r` at the node `s`. -/
@[expose] def Good (f : Pt Ω J → ℝ) (r : ℝ) (s : List J) : Prop :=
  {ξ : Ω | ¬ ∀ n, ∃ a b, r ≤ f (pt s ⟨ξ, a, b, n⟩)}.Countable

private theorem extend_nat {A : Type} {g : ℕ → A} (hg : Function.Injective g) (i : ℕ) :
    Function.extend g id 0 (g i) = i := hg.extend_apply _ _ _

theorem good_of_V [Infinite Ω] [Infinite J] {f : Pt Ω J → ℝ} (hf : Continuous f) {r : ℝ}
    {s : List J} (h : ∀ z ∈ V s, r ≤ f z) : Good f r s := by
  refine countable_empty.mono fun ξ hξ => hξ fun n => ?_
  let j := Infinite.natEmbedding J
  let x := Infinite.natEmbedding Ω
  refine ⟨Function.extend j id 0, Function.extend x id 0, le_of_frequently hf fun k => ?_⟩
  refine ⟨ed s (j k) _ ⟨x k, 0, 0, 0⟩, Or.inl ⟨rfl, rfl, ?_, ?_⟩, h _ List.suffix_rfl⟩
  · exact (extend_nat j.injective k).ge
  · exact (extend_nat x.injective k).ge

theorem good_of_infinite [Uncountable Ω] {f : Pt Ω J → ℝ} (hf : Continuous f) {r r' : ℝ}
    (hr : r' < r) {s : List J} (h : {j | Good f r (j :: s)}.Infinite) : Good f r' s := by
  classical
  let j := h.natEmbedding
  have hx : ∀ i, #ℕ ≤ #{ξ : Ω | ∀ n, ∃ a b, r ≤ f (pt ((j i).val :: s) ⟨ξ, a, b, n⟩)} := by
    intro i
    have h1 : {ξ : Ω | ∀ n, ∃ a b, r ≤ f (pt ((j i).val :: s) ⟨ξ, a, b, n⟩)}.Infinite := by
      intro hfin
      refine not_countable_univ (α := Ω) ((hfin.countable.union (j i).property).mono fun ξ _ => ?_)
      exact em _
    rw [mk_nat]
    exact Cardinal.infinite_iff.1 (infinite_coe_iff.2 h1)
  obtain ⟨x, hxi, hx⟩ := TorontoStudy.distinct_choices _ hx
  choose a b hab using hx
  have hζ : ∀ i n, ∃ k, ∀ z ∈ N k ((j i).val :: s) ⟨x i, a i n, b i n, n⟩, r' < f z := fun i n =>
    (isOpen_iff.1 (isOpen_Ioi.preimage hf)).1 _ _ (hr.trans_le (hab i n))
  choose ζ hζ using hζ
  choose k hk using fun i => exists_finite_exceptions (ζ i)
  refine (countable_iUnion fun i => (hk i).countable).mono fun ξ hξ => ?_
  by_contra hne
  refine hξ fun n => ?_
  have hj : Function.Injective fun i => (j i).val := Subtype.val_injective.comp j.injective
  refine ⟨Function.extend (fun i => (j i).val) id 0, Function.extend x id 0,
    le_of_frequently hf fun l => ?_⟩
  have h1 : ¬ ∃ β, ∀ n, ζ l n ≤ k l → n ξ ≤ β := fun h => hne (mem_iUnion.2 ⟨l, h⟩)
  push Not at h1
  obtain ⟨n', hn', hlt⟩ := h1 (k l)
  refine ⟨ed s (j l) _ ⟨x l, a l n', b l n', n'⟩, Or.inl ⟨rfl, rfl, ?_, ?_⟩,
    (hζ l n' _ (Or.inr ⟨rfl, rfl, hn'.trans hlt.le⟩)).le⟩
  · exact (extend_nat hj l).ge
  · exact (extend_nat hxi l).ge

/-- Nodes with many extensions of length `m` in `A`, at each step more than `κ`. -/
@[expose] def Large (κ : Cardinal.{0}) (A : Set (List J)) : ℕ → List J → Prop
  | 0, s => s ∈ A
  | m + 1, s => κ < #{j | Large κ A m (j :: s)}

/-- If `V ∅` is the union of `κ` cozero sets, then one of the functions is positive at a point at
the empty sequence. -/
theorem not_cover {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hJ : κ < #J) [Uncountable Ω] {I : Type}
    (hI : #I ≤ κ) (f : I → Pt Ω J → ℝ) (hf : ∀ i, Continuous (f i))
    (h1 : ∀ i z, 0 < f i z → z ∈ V ([] : List J)) (h2 : ∀ z ∈ V ([] : List J), ∃ i, 0 < f i z) :
    False := by
  have : Infinite J := Cardinal.infinite_iff.2 (hκ.trans hJ.le)
  let r : ℕ → ℝ := fun q => 1 / ((q : ℝ) + 1)
  have hr : ∀ q, 0 < r q := fun q => Nat.one_div_pos_of_nat
  let A : I → ℕ → Set (List J) := fun i q => {s | ∀ z ∈ V s, r q < f i z}
  have hA : ∃ i q m, Large κ (A i q) m [] := by
    by_contra hne
    push Not at hne
    obtain ⟨e, he⟩ := exists_branch (P := fun s : List J => ∀ i q m, ¬ Large κ (A i q) m s) hne
      fun s hs => by
        have h3 : #(⋃ p : I × ℕ × ℕ, {j | Large κ (A p.1 p.2.1) p.2.2 (j :: s)} : Set J) ≤ κ := by
          refine (mk_iUnion_le _).trans ?_
          have h4 : #(I × ℕ × ℕ) ≤ κ := by
            simp only [mk_prod, lift_id, mk_nat, aleph0_mul_aleph0]
            exact mul_le_of_le hκ hI hκ
          refine mul_le_of_le hκ h4 (ciSup_le' fun p => ?_)
          exact not_lt.1 (hs p.1 p.2.1 (p.2.2 + 1))
        obtain ⟨j, hj⟩ : ∃ j, j ∉ (⋃ p : I × ℕ × ℕ,
            {j | Large κ (A p.1 p.2.1) p.2.2 (j :: s)} : Set J) := by
          by_contra hall
          push Not at hall
          rw [eq_univ_of_forall hall, mk_univ] at h3
          exact h3.not_gt hJ
        exact ⟨j, fun i q m h => hj (mem_iUnion.2 ⟨(i, q, m), h⟩)⟩
    obtain ⟨i, hi⟩ := h2 (en e) rfl
    obtain ⟨q, hq⟩ := exists_nat_one_div_lt hi
    obtain ⟨m, hm⟩ := (isOpen_iff.1 (isOpen_Ioi.preimage (hf i))).2 e hq
    exact he m i q 0 hm
  obtain ⟨i, q, m, hm⟩ := hA
  have key : ∀ m s, Large κ (A i q) m s → ∀ r' < r q, Good (f i) r' s := by
    intro m
    induction m with
    | zero => exact fun s hs r' hr' => good_of_V (hf i) fun z hz => (hr'.trans (hs z hz)).le
    | succ m ih =>
      intro s hs r' hr'
      obtain ⟨r'', h3, h4⟩ := exists_between hr'
      refine good_of_infinite (hf i) h3 ?_
      have h5 : {j | Large κ (A i q) m (j :: s)}.Infinite :=
        infinite_coe_iff.1 (Cardinal.infinite_iff.2 (hκ.trans (le_of_lt hs)))
      exact h5.mono fun j hj => ih _ hj r'' h4
  have h3 := key m [] hm (r q / 2) (half_lt_self (hr q))
  obtain ⟨ξ, hξ⟩ : ∃ ξ, ξ ∉ {ξ : Ω | ¬ ∀ n, ∃ a b, r q / 2 ≤ f i (pt [] ⟨ξ, a, b, n⟩)} := by
    by_contra hall
    rw [not_exists] at hall
    exact not_countable_univ (Countable.mono (fun ξ _ => not_not.1 (hall ξ)) h3)
  rw [mem_ofPred_eq, not_not] at hξ
  obtain ⟨a, b, hab⟩ := hξ 0
  exact (h1 i _ ((half_pos (hr q)).trans_le hab)).2 rfl

/-- The union of the members of a discrete family of cozero sets which are contained in a given
set is a cozero set. -/
theorem exists_fun_of_discrete {X : Type} [TopologicalSpace X] {ℬ : Set (Set X)}
    (hc : ∀ U ∈ ℬ, IsCozeroSet U) (hd : IsDiscreteFamily fun U : ℬ => U.val) (W : Set X) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ x, 0 < f x → x ∈ W) ∧
      ∀ U ∈ ℬ, U ⊆ W → ∀ x ∈ U, 0 < f x := by
  classical
  choose! g hg using hc
  let 𝒲 : Type := {U : ℬ // U.val ⊆ W}
  have hsupp : ∀ (U : 𝒲) x, |g U.val.val x| ≠ 0 ↔ x ∈ U.val.val := fun U x => by
    rw [abs_ne_zero]
    exact (Set.ext_iff.1 (hg _ U.val.property) x).symm
  refine ⟨fun x => ∑ᶠ U : 𝒲, |g U.val.val x|, ?_, fun x hx => ?_, fun U hU hUW x hx => ?_⟩
  · refine continuous_finsum (fun U => (g U.val.val).continuous.abs) fun x => ?_
    obtain ⟨O, hO, hxO, h⟩ := hd x
    refine ⟨O, hO.mem_nhds hxO, Set.Subsingleton.finite ?_⟩
    rintro U ⟨y, hy, hyO⟩ U' ⟨y', hy', hyO'⟩
    exact Subtype.ext (h _ _ ⟨y, hyO, (hsupp U y).1 hy⟩ ⟨y', hyO', (hsupp U' y').1 hy'⟩)
  · by_contra hne
    refine hx.ne' (finsum_eq_zero_of_forall_eq_zero fun U => ?_)
    by_contra h
    exact hne (U.property ((hsupp U x).1 h))
  · obtain ⟨O, hO, hxO, h⟩ := hd x
    beta_reduce
    rw [finsum_eq_single _ (⟨⟨U, hU⟩, hUW⟩ : 𝒲) fun U' hne => ?_]
    · exact lt_of_le_of_ne (abs_nonneg _) ((hsupp ⟨⟨U, hU⟩, hUW⟩ x).2 hx).symm
    · by_contra h'
      exact hne (Subtype.ext (h _ _ ⟨x, hxO, (hsupp U' x).1 h'⟩ ⟨x, hxO, hx⟩))

end TopologyByExample.OpenProblems.Resolved.DegreeSpace

namespace TopologyByExample.OpenProblems.Resolved.MetrizabilityDegree

open DegreeSpace EncyclopediaAndHandbook

/-- The metrizability degree and the uniform weight of a Tychonoff space may differ. -/
theorem op3390 : ¬ MetrizabilityDegreeEqualsUniformWeightTychonoff := by
  intro h
  let Ω : Type := ℝ
  let J : Type := Set ℝ
  have hΩ : #Ω = 𝔠 := mk_real
  have hJ : 𝔠 < #J := by
    rw [mk_set, mk_real]
    exact cantor _
  have : Uncountable Ω := inferInstanceAs (Uncountable ℝ)
  have h1 : metrizabilityDegree (Pt Ω J) ≤ 𝔠 := csInf_le' ⟨aleph0_le_continuum, Idx Ω, fam Ω J, by
    simp [hΩ], fun i U hU => isOpen_of_mem_fam hU, isDiscreteFamily_fam, isTopologicalBasis_fam⟩
  have h2 : ℵ₀ ≤ metrizabilityDegree (Pt Ω J) := by
    refine le_csInf ⟨𝔠, aleph0_le_continuum, Idx Ω, fam Ω J, ?_, fun i U hU =>
      isOpen_of_mem_fam hU, isDiscreteFamily_fam, isTopologicalBasis_fam⟩ fun κ hκ => hκ.1
    simp [hΩ]
  have h3 := h (Pt Ω J) inferInstance
  rw [h3] at h1 h2
  have h4 : {κ : Cardinal.{0} | ℵ₀ ≤ κ ∧ ∃ (I : Type) (ℬ : I → Set (Set (Pt Ω J))), #I ≤ κ ∧
      (∀ i, ∀ U ∈ ℬ i, IsCozeroSet U) ∧ (∀ i, IsDiscreteFamily (fun U : ℬ i => U.val)) ∧
      IsTopologicalBasis (⋃ i, ℬ i)}.Nonempty := by
    by_contra hne
    rw [not_nonempty_iff_eq_empty] at hne
    have : uniformWeight (Pt Ω J) = 0 := by rw [uniformWeight, hne, Cardinal.sInf_empty]
    rw [this] at h2
    exact h2.not_gt aleph0_pos
  obtain ⟨-, I, ℬ, hI, hc, hd, hb⟩ := csInf_mem h4
  choose f hf hfV hfU using fun i => exists_fun_of_discrete (hc i) (hd i) (V ([] : List J))
  refine not_cover aleph0_le_continuum hJ (hI.trans h1) f hf hfV fun z hz => ?_
  obtain ⟨U, hU, hzU, hUV⟩ := hb.exists_subset_of_mem_open hz (isOpen_V _)
  obtain ⟨i, hi⟩ := mem_iUnion.1 hU
  exact ⟨i, hfU i U hi hUV z hzU⟩

end TopologyByExample.OpenProblems.Resolved.MetrizabilityDegree
