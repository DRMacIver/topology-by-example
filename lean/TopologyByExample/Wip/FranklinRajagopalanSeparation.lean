/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Spaces.FranklinRajagopalanPower
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Wip.SeparationOperators
public import TopologyByExample.Wip.SeparationWellOrder

/-!
# Separation axioms for the Franklin–Rajagopalan space and its relatives

The Franklin–Rajagopalan space `FR` (see `TopologyByExample.FranklinRajagopalan`) is normal but
not perfectly normal, and it is not completely normal whenever `𝔠 < 2 ^ 𝔱` (for instance under
`𝔱 = 𝔠`, and so under the continuum hypothesis). Its countable power is regular and completely
regular but neither completely normal nor perfectly normal; whether it is normal is left open
here.

## Normality

Every strictly increasing sequence of indices converges to its supremum, which is an index since
countable sets of indices are bounded. So of two disjoint closed sets at most one has unboundedly
many indices: otherwise choose indices alternately from the two, increasing, and their common
limit lies in both. A closed set `A` whose indices lie below `α` is compact: only finitely many of
its natural numbers lie outside `cotower α`, since infinitely many would have a subsequence
converging to an index of `A`, which has `downSet α` as a neighbourhood. So `A` lies in the compact
set `downSet α` together with finitely many points. A compact set and a disjoint closed set in a
regular space have disjoint neighbourhoods.

## Perfect normality

The indices form a closed copy of the well order `𝔱`, whose countable subsets are bounded; such a
well order is not perfectly normal, and perfect normality passes to subspaces.

## Complete normality

The successor indices form a discrete subspace of cardinality `𝔱` of a separable space; in a
separable completely normal space every discrete subspace `D` has `2 ^ #D ≤ 𝔠`.

For the countable power we use Katětov's argument in the product of the first two coordinates:
the indices in the first, and a sequence of natural numbers converging to an index in the second.

## Main statements

* `TopologyByExample.FranklinRajagopalan.instNormalSpace`: `FR` is normal.
* `TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace`: `FR` is not perfectly normal.
* `TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum`: if `FR` is completely
  normal then `2 ^ 𝔱 ≤ 𝔠`; consequently
  `TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_continuum_lt` and
  `TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_of_towerNumber_eq_continuum`.
* `TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace` and
  `TopologyByExample.FranklinRajagopalanPower.not_perfectlyNormalSpace`.
* The sums of `FR` and of its countable power with the one-point compactification of the rational
  sequence topology: `TopologyByExample.FranklinRajagopalan.instNormalSpaceSumOnePoint`,
  `TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_sum_onePoint`,
  `TopologyByExample.FranklinRajagopalanPower.normalSpace_sum_onePoint_iff`, and the like.

## References

* E. K. van Douwen, *The integers and topology*, in *Handbook of Set-Theoretic Topology*
  (K. Kunen, J. E. Vaughan, eds.), North-Holland, 1984, Example 7.1 (pp. 133–134).

## Tags

Franklin–Rajagopalan space, normal, completely normal, perfectly normal, tower number

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Order Cardinal
open scoped TopologyByExample

namespace TopologyByExample.FranklinRajagopalan

/-! ### Increasing sequences of indices -/

/-- If each `S n` is a cofinal set of indices, there is a strictly increasing sequence with
`c n ∈ S n`. -/
theorem exists_strictMono_forall_mem {S : ℕ → Set Index} (h : ∀ n α, ∃ j ∈ S n, α < j) :
    ∃ c : ℕ → Index, StrictMono c ∧ ∀ n, c n ∈ S n := by
  choose f hfS hf using h
  obtain ⟨x₀⟩ := (inferInstance : Nonempty Index)
  let c : ℕ → Index := fun n ↦ Nat.rec (f 0 x₀) (fun n d ↦ f (n + 1) d) n
  refine ⟨c, strictMono_nat_of_lt_succ fun n ↦ hf (n + 1) (c n), fun n ↦ ?_⟩
  cases n <;> exact hfS _ _

/-- A strictly increasing sequence of indices converges to its supremum `s`, which is not a
successor. -/
theorem exists_tendsto_of_strictMono {c : ℕ → Index} (hc : StrictMono c) :
    ∃ s, (∀ k, s ≠ succ k) ∧ Tendsto (fun n ↦ index (c n)) atTop (𝓝 (index s)) := by
  obtain ⟨b, hb⟩ := exists_forall_lt_of_countable_towerLength (countable_range c)
  have hne : (upperBounds (range c)).Nonempty := ⟨b, fun _ hj ↦ (hb _ hj).le⟩
  set s := wellFounded_lt.min _ hne
  have hs : s ∈ upperBounds (range c) := wellFounded_lt.min_mem _ hne
  have hlt (n : ℕ) : c n < s := (hc n.lt_succ_self).trans_le (hs ⟨n + 1, rfl⟩)
  have hgt {g : Index} (hg : g < s) : ∃ n, g < c n := by
    have : g ∉ upperBounds (range c) := fun h ↦ wellFounded_lt.not_lt_min _ h hg
    simp only [mem_upperBounds, mem_range, forall_exists_index, forall_apply_eq_imp_iff,
      not_forall, not_le] at this
    exact this
  refine ⟨s, fun k hk ↦ ?_, (hasBasis_nhds_index s).tendsto_right_iff.2 fun p hp ↦ ?_⟩
  · obtain ⟨n, hn⟩ := hgt (hk ▸ lt_succ k)
    exact (hlt n).not_ge (hk ▸ succ_le_of_lt hn)
  · have : ∃ n₀, p.1 < c n₀ := by
      induction hq : p.1 with
      | bot => exact ⟨0, WithBot.bot_lt_coe _⟩
      | coe γ =>
        rw [hq] at hp
        obtain ⟨n, hn⟩ := hgt (WithBot.coe_lt_coe.1 hp)
        exact ⟨n, WithBot.coe_lt_coe.2 hn⟩
    obtain ⟨n₀, hn₀⟩ := this
    filter_upwards [eventually_ge_atTop n₀] with n hn
    exact index_mem_basic.2 ⟨hn₀.trans_le (WithBot.coe_le_coe.2 (hc.monotone hn)), (hlt n).le⟩

/-- If each `S n` is a cofinal set of indices, there is a strictly increasing sequence with
`c n ∈ S n`, converging to an index that is not a successor. -/
theorem exists_tendsto_of_forall_exists_gt {S : ℕ → Set Index} (h : ∀ n α, ∃ j ∈ S n, α < j) :
    ∃ c : ℕ → Index, (∀ n, c n ∈ S n) ∧ ∃ s, (∀ k, s ≠ succ k) ∧
      Tendsto (fun n ↦ index (c n)) atTop (𝓝 (index s)) := by
  obtain ⟨c, hc, hcS⟩ := exists_strictMono_forall_mem h
  exact ⟨c, hcS, exists_tendsto_of_strictMono hc⟩

/-- A basic neighbourhood of a successor index `succ k` contains no other index. -/
theorem eq_succ_of_index_mem_basic {k j : Index} {F : Finset ℕ}
    (h : index j ∈ basic k (succ k) F) : j = succ k := by
  rw [index_mem_basic, WithBot.coe_lt_coe] at h
  exact le_antisymm h.2 (succ_le_of_lt h.1)

/-! ### Normality -/

/-- A closed set whose indices are all at most `α` is compact: it lies in `downSet α` together
with finitely many natural numbers. -/
theorem isCompact_of_isClosed_of_forall_le {A : Set FranklinRajagopalan} (hA : IsClosed A)
    {α : Index} (h : ∀ j, index j ∈ A → j ≤ α) : IsCompact A := by
  set S := {n | nat n ∈ A ∧ n ∉ cotower α}
  have hS : S.Finite := by
    by_contra hS
    let v : ℕ → ℕ := fun k ↦ (Set.Infinite.natEmbedding S hS k : ℕ)
    have hvinj : Function.Injective v := fun a b hab ↦
      (Set.Infinite.natEmbedding S hS).injective (Subtype.ext hab)
    have hvS (k : ℕ) : v k ∈ S := (Set.Infinite.natEmbedding S hS k).property
    obtain ⟨i, φ, -, ht⟩ := exists_tendsto_nat (v := v) fun m ↦
      (finite_singleton m).preimage hvinj.injOn
    have hi : index i ∈ A := hA.mem_of_tendsto ht (.of_forall fun k ↦ (hvS _).1)
    obtain ⟨k, hk⟩ := (ht.eventually ((isOpen_downSet α).mem_nhds
      (index_mem_downSet.2 (h i hi)))).exists
    exact (hvS (φ k)).2 (nat_mem_downSet.1 hk)
  refine (isCompact_downSet α).union (hS.image nat).isCompact |>.of_isClosed_subset hA
    fun x hx ↦ ?_
  cases x with
  | nat n =>
    by_cases hn : n ∈ cotower α
    · exact Or.inl (nat_mem_downSet.2 hn)
    · exact Or.inr ⟨n, ⟨hx, hn⟩, rfl⟩
  | index j => exact Or.inl (index_mem_downSet.2 (h j hx))

/-- Of two disjoint closed sets, at least one has its indices bounded: otherwise indices chosen
alternately from the two, increasing, converge to an index lying in both. -/
theorem exists_forall_le_of_disjoint {A B : Set FranklinRajagopalan} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) :
    (∃ α, ∀ j, index j ∈ A → j ≤ α) ∨ ∃ α, ∀ j, index j ∈ B → j ≤ α := by
  by_contra hcon
  simp only [not_or, not_exists, not_forall, not_le, exists_prop] at hcon
  obtain ⟨hA', hB'⟩ := hcon
  obtain ⟨c, hcS, s, -, ht⟩ := exists_tendsto_of_forall_exists_gt
    (S := fun n ↦ if Even n then index ⁻¹' A else index ⁻¹' B) fun n α ↦ by
      split_ifs
      · exact hA' α
      · exact hB' α
  have hmem (C : Set FranklinRajagopalan) (hC : IsClosed C) (f : ℕ → ℕ)
      (hf : Tendsto f atTop atTop) (hfC : ∀ k, index (c (f k)) ∈ C) : index s ∈ C :=
    hC.mem_of_tendsto (ht.comp hf) (.of_forall hfC)
  refine disjoint_left.1 hAB
    (hmem A hA (fun k ↦ 2 * k) (StrictMono.tendsto_atTop fun a b h ↦ by omega) fun k ↦ ?_)
    (hmem B hB (fun k ↦ 2 * k + 1) (StrictMono.tendsto_atTop fun a b h ↦ by omega) fun k ↦ ?_)
  · simpa [even_two_mul] using hcS (2 * k)
  · simpa [Nat.not_even_two_mul_add_one] using hcS (2 * k + 1)

/-- The Franklin–Rajagopalan space is regular, being locally compact and Hausdorff. -/
instance instRegularSpace : RegularSpace FranklinRajagopalan := inferInstance

/-- **The Franklin–Rajagopalan space is normal.** Of two disjoint closed sets one has bounded
indices, so is compact, and a compact set and a disjoint closed set in a regular space have
disjoint neighbourhoods. -/
instance instNormalSpace : NormalSpace FranklinRajagopalan where
  normal A B hA hB hAB := by
    rcases exists_forall_le_of_disjoint hA hB hAB with ⟨α, h⟩ | ⟨α, h⟩
    · exact SeparatedNhds.of_isCompact_isClosed (isCompact_of_isClosed_of_forall_le hA h) hB hAB
    · exact (SeparatedNhds.of_isCompact_isClosed (isCompact_of_isClosed_of_forall_le hB h) hA
        hAB.symm).symm

/-- The Franklin–Rajagopalan space is T₀. -/
example : T0Space FranklinRajagopalan := inferInstance

/-- The Franklin–Rajagopalan space is T₁. -/
example : T1Space FranklinRajagopalan := inferInstance

/-- The Franklin–Rajagopalan space is Urysohn. -/
instance instT25Space : T25Space FranklinRajagopalan := inferInstance

/-- The Franklin–Rajagopalan space is completely regular. -/
instance instCompletelyRegularSpace : CompletelyRegularSpace FranklinRajagopalan :=
  inferInstance

/-! ### Perfect normality -/

/-- **The Franklin–Rajagopalan space is not perfectly normal**: its indices form a closed copy of
the well order `𝔱`, in which countable sets are bounded, and such a well order is not perfectly
normal. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace FranklinRajagopalan := fun _ ↦ by
  let := Preorder.topology Index
  have : OrderTopology Index := ⟨rfl⟩
  exact not_perfectlyNormalSpace_of_bddAbove_of_countable
    (fun _ hs ↦ isTower_shiftedTower.bddAbove_of_countable hs)
    isClosedEmbedding_index.isInducing.perfectlyNormalSpace

/-! ### Complete normality -/

/-- The successor indices form a discrete subspace. -/
theorem discreteTopology_range_index_succ :
    DiscreteTopology (range fun k : Index ↦ index (succ k)) := by
  rw [← isDiscrete_iff_discreteTopology, isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨k, rfl⟩
  refine ⟨basic k (succ k) ∅, isOpen_basic _ _ _, subset_antisymm ?_ ?_⟩
  · rintro _ ⟨hx, j, rfl⟩
    simp only at hx ⊢
    rw [mem_singleton_iff, eq_succ_of_index_mem_basic hx]
  · rintro _ rfl
    exact ⟨index_mem_basic_self (WithBot.coe_lt_coe.2 (lt_succ k)) _, k, rfl⟩

/-- **If the Franklin–Rajagopalan space is completely normal, then `2 ^ 𝔱 ≤ 𝔠`.** The successor
indices form a discrete subspace of cardinality `𝔱` of a separable space. -/
theorem two_pow_towerNumber_le_continuum (h : CompletelyNormalSpace FranklinRajagopalan) :
    2 ^ 𝔱 ≤ 𝔠 := by
  have := discreteTopology_range_index_succ
  have hmk : #(range fun k : Index ↦ index (succ k)) = 𝔱 := by
    rw [mk_range_eq (fun k : Index ↦ index (succ k))
        (index_injective.comp (succ_strictMono (α := Index)).injective),
      mk_toType_towerLength]
  exact hmk ▸ two_pow_mk_le_continuum_of_completelyNormalSpace

/-- If `𝔠 < 2 ^ 𝔱`, the Franklin–Rajagopalan space is not completely normal. -/
theorem not_completelyNormalSpace_of_continuum_lt (h : 𝔠 < 2 ^ 𝔱) :
    ¬CompletelyNormalSpace FranklinRajagopalan := fun hcn ↦
  h.not_ge (two_pow_towerNumber_le_continuum hcn)

/-- If `𝔱 = 𝔠` (for instance under the continuum hypothesis, or Martin's axiom), the
Franklin–Rajagopalan space is not completely normal. -/
theorem not_completelyNormalSpace_of_towerNumber_eq_continuum (h : 𝔱 = 𝔠) :
    ¬CompletelyNormalSpace FranklinRajagopalan :=
  not_completelyNormalSpace_of_continuum_lt (h ▸ cantor 𝔱)

/-- Under the continuum hypothesis the Franklin–Rajagopalan space is not completely normal. -/
theorem not_completelyNormalSpace_of_continuum_eq_aleph_one (h : Cardinal.continuum.{0} = ℵ₁) :
    ¬CompletelyNormalSpace FranklinRajagopalan :=
  not_completelyNormalSpace_of_towerNumber_eq_continuum
    (le_antisymm towerNumber_le_continuum (h.le.trans aleph_one_le_towerNumber))

end TopologyByExample.FranklinRajagopalan

namespace TopologyByExample.FranklinRajagopalanPower

open FranklinRajagopalan

/-- The countable power of the Franklin–Rajagopalan space is Urysohn. -/
example : T25Space (ℕ → FranklinRajagopalan) := inferInstance

/-- The countable power of the Franklin–Rajagopalan space is regular. -/
example : RegularSpace (ℕ → FranklinRajagopalan) := inferInstance

/-- The countable power of the Franklin–Rajagopalan space is completely regular. -/
example : CompletelyRegularSpace (ℕ → FranklinRajagopalan) := inferInstance

/-- **The countable power of the Franklin–Rajagopalan space is not completely normal**, by
Katětov's argument in the first two coordinates. Let `u n` be natural numbers converging to an
index `w`, and let `s` be the set of points whose first coordinate is a successor index and whose
second is `w`, and `t` the set of points whose first coordinate is an index that is not a
successor and whose second is not `w`. These are separated. If open sets `U ⊇ s` and `V ⊇ t`
were disjoint, then for each `n` the set `W n` of indices `β` with `(β, u m) ∈ U` for all `m ≥ n`
would be bounded (an increasing sequence in it converges to a non-successor `l`, and `(l, u n)`
lies in `V`); but every successor lies in some `W n`, and a successor above all the bounds does
not. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace (ℕ → FranklinRajagopalan) := by
  intro hcn
  obtain ⟨i, φ, -, hu⟩ := exists_tendsto_nat (v := id) fun m ↦
    (finite_singleton m).preimage Function.injective_id.injOn
  set u : ℕ → FranklinRajagopalan := fun k ↦ nat (φ k)
  set w := index i
  have huw (n : ℕ) : u n ≠ w := nat_ne_index _ _
  let P : FranklinRajagopalan → FranklinRajagopalan → ℕ → FranklinRajagopalan :=
    fun β γ j ↦ if j = 1 then γ else β
  have hP₀ : ∀ β γ, P β γ 0 = β := fun _ _ ↦ ite_eq_right zero_ne_one
  have hP₁ : ∀ β γ, P β γ 1 = γ := fun _ _ ↦ ite_eq_left rfl
  have hPc₁ : ∀ γ, Continuous fun β ↦ P β γ := fun γ ↦ continuous_pi fun j ↦ by
    by_cases h : j = 1
    · simp only [P, h, ite_true]
      exact continuous_const
    · simp only [P, h, ite_false]
      exact continuous_id
  have hPc₂ : ∀ β, Continuous (P β) := fun β ↦ continuous_pi fun j ↦ by
    by_cases h : j = 1
    · simp only [P, h, ite_true]
      exact continuous_id
    · simp only [P, h, ite_false]
      exact continuous_const
  let s := {x : ℕ → FranklinRajagopalan | (∃ k, x 0 = index (succ k)) ∧ x 1 = w}
  let t := {x : ℕ → FranklinRajagopalan | (∃ j, x 0 = index j ∧ ∀ k, j ≠ succ k) ∧ x 1 ≠ w}
  have hst : Disjoint (closure s) t := by
    have : closure s ⊆ {x | x 1 = w} :=
      closure_minimal (fun x hx ↦ hx.2) (isClosed_eq (continuous_apply 1) continuous_const)
    exact disjoint_left.2 fun x hx hxt ↦ hxt.2 (this hx)
  have hts : Disjoint s (closure t) := by
    refine disjoint_left.2 fun x hx hxt ↦ ?_
    obtain ⟨⟨k, hk⟩, -⟩ := hx
    have ho : IsOpen ((fun y : ℕ → FranklinRajagopalan ↦ y 0) ⁻¹' basic k (succ k) ∅) :=
      (isOpen_basic _ _ _).preimage (continuous_apply 0)
    have hxo : x ∈ (fun y : ℕ → FranklinRajagopalan ↦ y 0) ⁻¹' basic k (succ k) ∅ := by
      rw [mem_preimage, hk]
      exact index_mem_basic_self (WithBot.coe_lt_coe.2 (lt_succ k)) _
    obtain ⟨y, hy, ⟨j, hj, hjs⟩, -⟩ := mem_closure_iff_nhds.1 hxt _ (ho.mem_nhds hxo)
    rw [mem_preimage, hj] at hy
    exact hjs k (eq_succ_of_index_mem_basic hy)
  obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (hcn.completely_normal hst hts)
  let W : ℕ → Set Index := fun n ↦ {β | ∀ m ≥ n, P (index β) (u m) ∈ U}
  have hW (k : Index) : ∃ n, succ k ∈ W n :=
    eventually_atTop.1 <| ((hPc₂ (index (succ k))).tendsto w).comp hu |>.eventually <|
      hU.mem_nhds (hsU ⟨⟨k, by rw [hP₀]⟩, hP₁ _ w⟩)
  have hWb (n : ℕ) : ∃ b, ∀ β ∈ W n, β ≤ b := by
    by_contra hcon
    simp only [not_exists, not_forall, not_le, exists_prop] at hcon
    obtain ⟨c, hcW, l, hl, ht⟩ := exists_tendsto_of_forall_exists_gt (S := fun _ ↦ W n)
      fun _ ↦ hcon
    have hlV : P (index l) (u n) ∈ V := htV ⟨⟨l, by rw [hP₀], hl⟩, by rw [hP₁]; exact huw n⟩
    obtain ⟨m, hm⟩ := (ht.eventually ((hV.preimage (hPc₁ (u n))).mem_nhds hlV)).exists
    exact disjoint_left.1 hUV (hcW m n le_rfl) hm
  choose b hb using hWb
  obtain ⟨b', hb'⟩ := exists_forall_lt_of_countable_towerLength (countable_range b)
  obtain ⟨n, hn⟩ := hW b'
  exact (lt_succ b').not_ge ((hb n _ hn).trans (hb' _ (mem_range_self n)).le)

/-- The countable power of the Franklin–Rajagopalan space is not perfectly normal, since the space
is not. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace (ℕ → FranklinRajagopalan) := fun _ ↦
  FranklinRajagopalan.not_perfectlyNormalSpace perfectlyNormalSpace_of_perfectlyNormalSpace_pi_nat

/-! ### The sum with the one-point compactification of the rational sequence topology -/

/-- The sum of the countable power with the one-point compactification of the rational sequence
topology is completely regular. -/
example : CompletelyRegularSpace ((ℕ → FranklinRajagopalan) ⊕ OnePoint RationalSequence) :=
  inferInstance

/-- The sum of the countable power with the one-point compactification of the rational sequence
topology is normal exactly when the countable power is, the compactification being compact
Hausdorff. -/
theorem normalSpace_sum_onePoint_iff :
    NormalSpace ((ℕ → FranklinRajagopalan) ⊕ OnePoint RationalSequence) ↔
      NormalSpace (ℕ → FranklinRajagopalan) :=
  normalSpace_sum_iff.trans (and_iff_left inferInstance)

/-- The sum of the countable power with the one-point compactification of the rational sequence
topology is not completely normal. -/
theorem not_completelyNormalSpace_sum_onePoint :
    ¬CompletelyNormalSpace ((ℕ → FranklinRajagopalan) ⊕ OnePoint RationalSequence) := fun h ↦
  not_completelyNormalSpace (completelyNormalSpace_sum_iff.1 h).1

/-- The sum of the countable power with the one-point compactification of the rational sequence
topology is not perfectly normal. -/
theorem not_perfectlyNormalSpace_sum_onePoint :
    ¬PerfectlyNormalSpace ((ℕ → FranklinRajagopalan) ⊕ OnePoint RationalSequence) := fun h ↦
  not_perfectlyNormalSpace (perfectlyNormalSpace_sum_iff.1 h).1

end TopologyByExample.FranklinRajagopalanPower

namespace TopologyByExample.FranklinRajagopalan

/-! ### The sum with the one-point compactification of the rational sequence topology -/

/-- The one-point compactification of the rational sequence topology is normal, being compact
Hausdorff. -/
example : NormalSpace (OnePoint RationalSequence) := inferInstance

/-- The one-point compactification of the rational sequence topology is not completely normal: it
contains the rational sequence topology, which is not normal. -/
theorem not_completelyNormalSpace_onePoint_rationalSequence :
    ¬CompletelyNormalSpace (OnePoint RationalSequence) :=
  TopologyByExample.not_completelyNormalSpace_onePoint RationalSequence.not_normalSpace

/-- The sum of the Franklin–Rajagopalan space with the one-point compactification of the rational
sequence topology is normal. -/
instance instNormalSpaceSumOnePoint :
    NormalSpace (FranklinRajagopalan ⊕ OnePoint RationalSequence) := inferInstance

/-- The sum of the Franklin–Rajagopalan space with the one-point compactification of the rational
sequence topology is completely regular. -/
example : CompletelyRegularSpace (FranklinRajagopalan ⊕ OnePoint RationalSequence) :=
  inferInstance

/-- The sum of the Franklin–Rajagopalan space with the one-point compactification of the rational
sequence topology is not completely normal, since the compactification is not. -/
theorem not_completelyNormalSpace_sum_onePoint :
    ¬CompletelyNormalSpace (FranklinRajagopalan ⊕ OnePoint RationalSequence) := fun h ↦
  not_completelyNormalSpace_onePoint_rationalSequence (completelyNormalSpace_sum_iff.1 h).2

/-- The sum of the Franklin–Rajagopalan space with the one-point compactification of the rational
sequence topology is not perfectly normal. -/
theorem not_perfectlyNormalSpace_sum_onePoint :
    ¬PerfectlyNormalSpace (FranklinRajagopalan ⊕ OnePoint RationalSequence) := fun h ↦
  not_perfectlyNormalSpace (perfectlyNormalSpace_sum_iff.1 h).1

end TopologyByExample.FranklinRajagopalan
