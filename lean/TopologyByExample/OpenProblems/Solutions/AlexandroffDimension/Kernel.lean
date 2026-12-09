/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimension.Tail

/-!
# Alexandroff `T₀`-spaces with `Ind = m` and exactly `n` closed sets of maximal `Ind_F`

For an Alexandroff space `X` with `Ind(X) = m` let `C(X)` be the family of closed sets `F` with
`Ind_F(X) = m`. We show that the comb with a tail `Tail m c` (see `Tail.lean`) has
`|C(X)| = c + 1` when `m ≥ 2` (`card_kernel`) and `|C(X)| = c + 2` when `m = 1`
(`card_kernel_one`). Hence every pair `(m, n)` of positive integers other than `(1, 1)` is
realised (`exists_of_two_le`, `exists_of_two_le_card`); the pair `(1, 1)` is impossible.

For `m ≥ 2` the members of `C(X)` are the closed sets whose only tooth is `p m`, that is the
sets `G t = {p m} ∪ {r k : k < t}` for `t ≤ c`: they all have the same upper closure, whose
frontier is the comb of one dimension less, and any other tooth `p i` in `F` makes the frontier
of the upper closure have height `≤ i - 1 ≤ m - 2`. For `m = 1` one also has `{p 0}`.

The family was found by the agents by computer search over small finite posets (exhaustive
enumeration of posets up to isomorphism, with a program computing the dimension functions as
defined in this library), and then proved in general here. The question is Question 3.38 of
the survey *Dimension theory and Alexandroff topological spaces* by D. N. Georgiou, Y. Hattori,
A. C. Megaritis and F. Sereti (Questions and Answers in General Topology 42 (2024)); no
published answer was found by one bibliographic search. Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AlexPoset

namespace Tail

variable {m c : ℕ}

/-- The closed set `{p m} ∪ {r k : k < t}`. -/
def G (m c t : ℕ) : Set (Tail m c) :=
  {x | x = p (Fin.last m) ∨ ∃ k : Fin c, x = r k ∧ (k : ℕ) < t}

/-- Teeth of `G t`. -/
@[simp] theorem p_mem_G {i : Fin (m + 1)} {t : ℕ} : p i ∈ G m c t ↔ i = Fin.last m := by
  simp [G]

/-- No spine point lies in `G t`. -/
@[simp] theorem q_notMem_G {j : Fin m} {t : ℕ} : q j ∉ G m c t := by
  simp [G]

/-- Tail points of `G t`. -/
@[simp] theorem r_mem_G {k : Fin c} {t : ℕ} : r k ∈ G m c t ↔ (k : ℕ) < t := by
  simp [G]

/-- `G t` is closed. -/
theorem isClosed_G (t : ℕ) : IsClosed (G m c t) := by
  refine isClosed_iff.2 fun a b hba ha => ?_
  cases a with
  | p i =>
    rw [eq_of_le_p hba]
    exact ha
  | q j => exact absurd ha q_notMem_G
  | r k =>
    rw [r_mem_G] at ha
    cases b with
    | p i =>
      rw [p_mem_G]
      exact Fin.ext (p_le_r.1 hba)
    | q j => exact absurd hba not_q_le_r
    | r k' =>
      rw [r_mem_G]
      exact lt_of_le_of_lt (Fin.le_def.1 (r_le_r.1 hba)) ha

/-- `t ↦ G t` is injective on `t ≤ c`. -/
theorem G_injective : Function.Injective fun t : Fin (c + 1) => G m c t := by
  have key : ∀ t t' : Fin (c + 1), G m c t = G m c t' → (t : ℕ) ≤ t' := by
    intro t t' h
    by_contra hlt
    have hmem : r ⟨t', by omega⟩ ∈ G m c t := r_mem_G.2 (by simp; omega)
    rw [h, r_mem_G] at hmem
    exact lt_irrefl _ hmem
  intro t t' h
  exact Fin.ext (le_antisymm (key t t' h) (key t' t h.symm))

/-- For `m ≥ 1`, the closed sets whose only tooth is `p m` are the sets `G t`, `t ≤ c`. -/
theorem shape_iff (hm : 1 ≤ m) {F : Set (Tail m c)} (hF : IsClosed F) :
    (p (Fin.last m) ∈ F ∧ ∀ i : Fin (m + 1), (i : ℕ) < m → p i ∉ F) ↔
      ∃ t : Fin (c + 1), F = G m c t := by
  constructor
  · rintro ⟨hlast, hp⟩
    have hS : IsLowerSet {k : Fin c | r k ∈ F} := fun a b hab ha =>
      isClosed_iff.1 hF (r_le_r.2 hab) ha
    have key : ∀ t : Fin (c + 1), (∀ k : Fin c, r k ∈ F ↔ (k : ℕ) < t) → F = G m c t := by
      intro t ht
      ext x
      cases x with
      | p i =>
        rw [p_mem_G]
        constructor
        · intro hi
          by_contra hne
          exact hp i (by
            have := Fin.val_lt_last hne
            simpa using this) hi
        · rintro rfl
          exact hlast
      | q j =>
        refine iff_of_false (fun hj => hp 0 (by simp; omega) ?_) q_notMem_G
        exact isClosed_iff.1 hF (show (p 0 : Tail m c) ≤ q j by simp) hj
      | r k => rw [r_mem_G]; exact ht k
    rcases hS.eq_univ_or_Iio with h | ⟨a, h⟩
    · refine ⟨Fin.last c, key _ fun k => ?_⟩
      have hk : k ∈ {k : Fin c | r k ∈ F} := h ▸ mem_univ k
      simpa using hk
    · refine ⟨⟨a, by omega⟩, key _ fun k => ?_⟩
      have h' := Set.ext_iff.1 h k
      rw [mem_ofPred_eq, mem_Iio] at h'
      exact h'.trans Fin.lt_def
  · rintro ⟨t, rfl⟩
    refine ⟨p_mem_G.2 rfl, fun i hi hmem => ?_⟩
    rw [p_mem_G] at hmem
    subst hmem
    rw [Fin.val_last] at hi
    exact lt_irrefl _ hi

/-- A tooth outside `G t` other than `p m` is not in the upper closure of `G t`. -/
theorem p_notMem_upperClosure_G {i : Fin (m + 1)} (hi : (i : ℕ) < m) (t : ℕ) :
    p i ∉ (upperClosure (G m c t) : Set (Tail m c)) := by
  intro h
  obtain ⟨a, ha, hai⟩ := mem_upperClosure.1 h
  rw [eq_of_le_p hai, p_mem_G] at ha
  subst ha
  rw [Fin.val_last] at hi
  exact lt_irrefl _ hi

/-! ### `m ≥ 2` -/

/-- For `m ≥ 2`, `C(Tail m c)` consists of the sets `G t`, `t ≤ c`. -/
theorem kernel_eq (hm : 2 ≤ m) :
    {F : Set (Tail m c) | IsClosed F ∧ LargeIndAtClosedLe m (Tail m c) F ∧
      ¬ LargeIndAtClosedLe (m - 1) (Tail m c) F} = range fun t : Fin (c + 1) => G m c t := by
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 2 := ⟨m - 2, by omega⟩
  have hsub : k + 2 - 1 = k + 1 := rfl
  ext F
  simp only [mem_ofPred_eq, mem_range, hsub, largeIndAtClosedLe_succ_iff]
  constructor
  · rintro ⟨hF, -, hn⟩
    have hlast : p (Fin.last (k + 2)) ∈ F := by
      by_contra hlast
      by_cases h : ∃ i, p i ∈ F
      · obtain ⟨i, hi⟩ := h
        have hne : i ≠ Fin.last (k + 2) := fun h' => hlast (h' ▸ hi)
        have := Fin.val_lt_last hne
        exact hn (frontier_largeInd_le hF hi (by omega))
      · exact hn (frontier_largeInd_le_of_forall hF (fun i hi => h ⟨i, hi⟩) k)
    obtain ⟨t, rfl⟩ := (shape_iff (by omega) hF).1 ⟨hlast, fun i hi hiF =>
      hn (frontier_largeInd_le hF hiF (by omega))⟩
    exact ⟨t, rfl⟩
  · rintro ⟨t, rfl⟩
    refine ⟨isClosed_G t, ?_, ?_⟩
    · have := largeIndAtClosedLe_of_largeInd (by omega)
        (largeInd_le (m := k + 2) (c := c) (by omega)) (isClosed_G (t : ℕ))
      simpa only [largeIndAtClosedLe_succ_iff] using this
    · set W := (upperClosure (G (k + 2) c t) : Set (Tail (k + 2) c))
      have hv : q (Fin.last (k + 1)) ∈ W :=
        mem_upperClosure.2 ⟨p (Fin.last (k + 2)), p_mem_G.2 rfl, by simp⟩
      have hpW : ∀ i, p ⟨min i (k + 1), by omega⟩ ∈ frontier W := by
        intro i
        rw [mem_frontier_iff (upperClosure _).upper]
        refine ⟨p_notMem_upperClosure_G (by simp only; omega) t, _, hv, ?_⟩
        simp only [p_le_q, Fin.val_last]
        omega
      have hqW : ∀ j, q ⟨min (j - 1) k, by omega⟩ ∈ frontier W := by
        intro j
        rw [mem_frontier_iff (upperClosure _).upper]
        refine ⟨fun h => ?_, _, hv, by simp only [q_le_q, Fin.le_def, Fin.val_last]; omega⟩
        obtain ⟨a, ha, haj⟩ := mem_upperClosure.1 h
        cases a with
        | p i =>
          rw [p_mem_G] at ha
          subst ha
          simp only [p_le_q, Fin.val_last] at haj
          omega
        | q _ => exact q_notMem_G ha
        | r _ => exact not_r_le_q haj
      refine not_largeInd_subtype_of_config k _ _ _ hpW hqW ⟨?_, ?_, ?_, ?_, ?_⟩
      · intro i _ a ha
        exact eq_of_le_p ha
      · intro i hi j hj h
        have := congrArg Fin.val (p_le_p.1 h.le)
        simp only at this
        omega
      · intro i j h1 h2 h3
        simp only [p_le_q]
        omega
      · intro i j h1 h2 h3 h
        simp only [p_le_q] at h
        omega
      · intro j j' h1 h2 h3
        simp only [q_le_q, Fin.le_def]
        omega

/-- For `m ≥ 2`, `|C(Tail m c)| = c + 1`. -/
theorem card_kernel (hm : 2 ≤ m) :
    #{F : Set (Tail m c) | IsClosed F ∧ LargeIndAtClosedLe m (Tail m c) F ∧
      ¬ LargeIndAtClosedLe (m - 1) (Tail m c) F} = ((c + 1 : ℕ) : Cardinal.{0}) := by
  rw [kernel_eq hm, Cardinal.mk_range_eq _ G_injective, Cardinal.mk_fin]

/-! ### `m = 1` -/

/-- The members of `C(Tail 1 c)`: `{p 0}` and the sets `G t`. -/
def H (c : ℕ) : Option (Fin (c + 1)) → Set (Tail 1 c)
  | none => {p 0}
  | some t => G 1 c t

/-- `H` is injective. -/
theorem H_injective : Function.Injective (H c) := by
  have hne : ∀ t : Fin (c + 1), ({p 0} : Set (Tail 1 c)) ≠ G 1 c t := by
    intro t h
    have : p (Fin.last 1) ∈ ({p 0} : Set (Tail 1 c)) := h ▸ p_mem_G.2 rfl
    simp at this
  rintro (_ | t) (_ | t') h
  · rfl
  · exact absurd h (hne t')
  · exact absurd h.symm (hne t)
  · exact congrArg some (G_injective h)

/-- For `m = 1`, `C(Tail 1 c)` consists of `{p 0}` and the sets `G t`, `t ≤ c`. -/
theorem kernel_eq_one :
    {F : Set (Tail 1 c) | IsClosed F ∧ LargeIndAtClosedLe 1 (Tail 1 c) F ∧
      ¬ LargeIndAtClosedLe (1 - 1) (Tail 1 c) F} = range (H c) := by
  have hsub : 1 - 1 = 0 := rfl
  have h01 : ∀ i : Fin 2, i = 0 ∨ i = Fin.last 1 := by
    intro i
    rcases i with ⟨_ | _ | _, hi⟩
    · exact Or.inl rfl
    · exact Or.inr rfl
    · omega
  have hlast0 : (Fin.last 1 : Fin 2) ≠ 0 := by decide
  ext F
  simp only [mem_ofPred_eq, mem_range, hsub, largeIndAtClosedLe_zero_iff]
  constructor
  · rintro ⟨hF, -, hn⟩
    by_cases h0 : p 0 ∈ F <;> by_cases h1 : p (Fin.last 1) ∈ F
    · refine absurd ?_ hn
      have : (upperClosure F : Set (Tail 1 c)) = univ := by
        refine eq_univ_of_forall fun x => mem_upperClosure.2 ?_
        cases x with
        | p i => rcases h01 i with rfl | rfl <;> exact ⟨_, ‹_›, le_rfl⟩
        | q j => exact ⟨p 0, h0, by simp⟩
        | r k => exact ⟨p (Fin.last 1), h1, by simp⟩
      rw [this, frontier_univ]
    · refine ⟨none, ?_⟩
      ext x
      simp only [H, mem_singleton_iff]
      cases x with
      | p i =>
        rcases h01 i with rfl | rfl
        · simpa using h0
        · simpa [hlast0] using h1
      | q j =>
        refine iff_of_false (by simp) (fun hj => h1 ?_)
        exact isClosed_iff.1 hF (show (p (Fin.last 1) : Tail 1 c) ≤ q j by simp) hj
      | r k =>
        refine iff_of_false (by simp) (fun hk => h1 ?_)
        exact isClosed_iff.1 hF (show (p (Fin.last 1) : Tail 1 c) ≤ r k by simp) hk
    · obtain ⟨t, rfl⟩ := (shape_iff le_rfl hF).1 ⟨h1, fun i hi => by
        rw [show i = 0 from Fin.ext (by simp; omega)]
        exact h0⟩
      exact ⟨some t, rfl⟩
    · exact absurd (frontier_upperClosure_eq_empty hF fun i => by
        rcases h01 i with rfl | rfl <;> assumption) hn
  · rintro ⟨o, rfl⟩
    have hcl : IsClosed (H c o) := by
      cases o with
      | none =>
        refine isClosed_iff.2 fun a b hba ha => ?_
        simp only [H, mem_singleton_iff] at ha ⊢
        subst ha
        exact eq_of_le_p hba
      | some t => exact isClosed_G t
    refine ⟨hcl, largeIndAtClosedLe_of_largeInd one_pos (largeInd_le le_rfl) hcl, ?_⟩
    refine Set.ne_empty_iff_nonempty.2 ?_
    cases o with
    | none =>
      refine ⟨p (Fin.last 1), ?_⟩
      rw [mem_frontier_iff (upperClosure _).upper]
      refine ⟨fun h => ?_, q 0, mem_upperClosure.2 ⟨p 0, rfl, by simp⟩, by simp⟩
      obtain ⟨a, ha, hai⟩ := mem_upperClosure.1 h
      rw [eq_of_le_p hai, H, mem_singleton_iff] at ha
      exact hlast0 (Tail.p.inj ha)
    | some t =>
      refine ⟨p 0, ?_⟩
      rw [mem_frontier_iff (upperClosure _).upper]
      exact ⟨p_notMem_upperClosure_G (by simp) t, q 0,
        mem_upperClosure.2 ⟨p (Fin.last 1), p_mem_G.2 rfl, by simp⟩, by simp⟩

/-- For `m = 1`, `|C(Tail 1 c)| = c + 2`. -/
theorem card_kernel_one :
    #{F : Set (Tail 1 c) | IsClosed F ∧ LargeIndAtClosedLe 1 (Tail 1 c) F ∧
      ¬ LargeIndAtClosedLe (1 - 1) (Tail 1 c) F} = ((c + 2 : ℕ) : Cardinal.{0}) := by
  rw [kernel_eq_one, Cardinal.mk_range_eq _ H_injective, Cardinal.mk_option, Cardinal.mk_fin]
  push_cast
  ring

end Tail

/-! ### The realisation theorems -/

/-- For `m ≥ 2` and `n ≥ 1` there is an Alexandroff `T₀`-space with `Ind = m` and exactly `n`
closed sets `F` with `Ind_F = m`: the statement of
`QagtPartQ3.GeorgiouAlexandroffT0LargeIndGeTwoExactKernelCard`. -/
theorem exists_of_two_le (m n : ℕ) (hm : 2 ≤ m) (hn : 0 < n) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsAlexandroffSpace X ∧ T0Space X ∧ ExactLargeInd m X ∧
      #{F : Set X | IsClosed F ∧ LargeIndAtClosedLe m X F ∧
        ¬ LargeIndAtClosedLe (m - 1) X F} = (n : Cardinal.{0}) := by
  refine ⟨Tail m (n - 1), inferInstance, isAlexandroffSpace, inferInstance,
    Tail.exactLargeInd (by omega), ?_⟩
  rw [Tail.card_kernel hm, Nat.sub_add_cancel hn]

/-- For `m ≥ 1` and `n ≥ 2` there is an Alexandroff `T₀`-space with `Ind = m` and exactly `n`
closed sets `F` with `Ind_F = m`: the statement of
`QagtPartQ3.GeorgiouAlexandroffT0LargeIndExactKernelCardGeTwo`. -/
theorem exists_of_two_le_card (m n : ℕ) (hm : 0 < m) (hn : 2 ≤ n) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsAlexandroffSpace X ∧ T0Space X ∧ ExactLargeInd m X ∧
      #{F : Set X | IsClosed F ∧ LargeIndAtClosedLe m X F ∧
        ¬ LargeIndAtClosedLe (m - 1) X F} = (n : Cardinal.{0}) := by
  rcases Nat.lt_or_ge m 2 with h | h
  · obtain rfl : m = 1 := by omega
    refine ⟨Tail 1 (n - 2), inferInstance, isAlexandroffSpace, inferInstance,
      Tail.exactLargeInd le_rfl, ?_⟩
    rw [Tail.card_kernel_one, Nat.sub_add_cancel hn]
  · exact exists_of_two_le m n h (by omega)

end TopologyByExample.OpenProblems.Solutions.AlexPoset
