/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsStrongSystem

/-!
# Simultaneous limits of the selected tuples

The left tests are the row-finite sets almost missing each left support.
On the right we take precisely the left supports as tests. Along the new
blocks a right neighbourhood can thus omit much of only finitely many
blocks. A left neighbourhood already contains cofinitely much of each.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.Alpha.Crossed.Strong

open TopologyByExample.Alpha.Matrix

variable {I : Type} {F : Supports I} {x : Tuple} {s : Array}

/-- Tests for the two topologies. -/
def tests (F : Supports I) : Bool → Set (Set D)
  | false => {A | RowFinite A ∧ ∀ i, (A ∩ F false i).Finite}
  | true => range (F false)

/-- A set containing almost all of each admissible set. -/
def Good (F : Supports I) (b : Bool) (U : Set D) : Prop :=
  ∀ A, Avoids (tests F b) A → (A \ U).Finite

/-- Each row is admissible on both sides. -/
theorem Complete.rows_pass (H : Complete F) (b : Bool) (n) :
    Avoids (tests F b) (row n) := by
  cases b
  · exact fun _ h ↦ h.1 n
  rintro _ ⟨i, rfl⟩
  exact H.rows false i n

/-- Every support is a test on the opposite side. -/
theorem Complete.opposite (H : Complete F) (b : Bool) (i : I) : F (!b) i ∈ tests F b := by
  cases b
  · exact ⟨H.rows true i, fun j ↦ by rw [inter_comm]; exact H.orth j i⟩
  exact mem_range_self i

/-- Every support is admissible on its own side. -/
theorem Complete.pass (H : Complete F) (b : Bool) (i) :
    Avoids (tests F b) (F b i) := by
  cases b
  · intro T h
    rw [inter_comm]
    exact h.2 i
  rintro _ ⟨j, rfl⟩
  rw [inter_comm]
  exact H.orth j i

private theorem almost_all (H : Complete F) {j : ℕ → I} (hj : Injective j)
    {b : Bool} {U : Set D} (hu : Good F b U) :
    ∀ᶠ n in atTop, (F false (j n) \ U).Finite := by
  cases b
  · exact Eventually.of_forall fun _ ↦ hu _ (H.pass false _)
  obtain ⟨T, ht, he⟩ := H.cover Uᶜ (fun n ↦ (hu _ (H.rows_pass true n)).subset
    fun _ h ↦ h) (fun i ↦ (hu _ (H.pass true i)).subset fun _ h ↦ ⟨h.2, h.1⟩)
  have h : ∀ᶠ n in atTop, j n ∉ T := by
    rw [← Nat.cofinite_eq_atTop]
    exact (ht.preimage hj.injOn).eventually_cofinite_notMem
  refine h.mono fun n hn ↦ ?_
  have hf := ht.biUnion fun i hi ↦ H.ad (show j n ≠ i from fun e ↦ hn (e ▸ hi))
  apply (he.union hf).subset
  intro d hd
  by_cases hm : d ∈ ⋃ i ∈ T, F false i
  · obtain ⟨i, hi, hdi⟩ := mem_iUnion₂.mp hm
    exact .inr (mem_iUnion₂.mpr ⟨i, hi, hd.1, hdi⟩)
  exact .inl ⟨hd.2, hm⟩

/-- The iterated cofinite filter on a paired copy of the natural numbers. -/
noncomputable def blocks : Filter ℕ := Filter.bind atTop fun a ↦ Filter.map (Nat.pair a) atTop

/-- A condition holding on the iterated cofinite filter holds somewhere. -/
theorem blocks_exists {p : ℕ → Prop} (h : ∀ᶠ n in blocks, p n) : ∃ n, p n := by
  change ∀ᶠ a in atTop, ∀ᶠ b in atTop, p (Nat.pair a b) at h
  obtain ⟨a, ha⟩ := h.exists
  obtain ⟨b, hb⟩ := ha.exists
  exact ⟨_, hb⟩

private theorem tends (a : ℕ) : Tendsto (Nat.pair a) atTop atTop :=
  tendsto_atTop_mono (Nat.right_le_pair a) tendsto_id

private theorem le_atTop : blocks ≤ atTop :=
  bind_le (Eventually.of_forall fun a ↦ tends a)

private theorem finite_exceptions {L : Filter ℕ} {u : ℕ → D} {x : D}
    {B U : Set D} (ht : ∀ d, ∀ᶠ n in L, PowerMatrices.Near {d} x (u n))
    (hx : x ∈ U) (hf : (B \ U).Finite) (hb : ∀ᶠ n in L, u n ∈ B) :
    ∀ᶠ n in L, u n ∈ U := by
  filter_upwards [hf.eventually_all.mpr (fun d _ ↦ ht d), hb] with n hn hB
  by_contra h
  rcases hn (u n) ⟨hB, h⟩ with e | ⟨-, h'⟩
  · exact h (e ▸ hx)
  exact h' rfl

/-- On each coordinate every neighbourhood of the intended value eventually
contains the selected value, in the sense of the iterated cofinite filter. -/
theorem Complete.limit (H : Complete F) (hs : Feasible F x s) :
    ∃ v : ℕ → ℕ × ℕ, StrictMono (fun n ↦ (v n).1) ∧
      ∀ (i : Coord) (U : Set D), x i ∈ U → (x i = (0, 0) → Good F i.2 U) →
        ∀ᶠ n in blocks, s (v n) i ∈ U := by
  obtain ⟨j, hj, v, hv, ht, hp⟩ := H.resolve x s hs
  refine ⟨v, hv, fun i U hu hgood ↦ ?_⟩
  by_cases hx : x i = (0, 0)
  · have h := hgood hx
    rcases hp i with ⟨B, hb, hB⟩ | hb
    · refine (finite_exceptions (u := fun n ↦ s (v n) i) (ht i) hu ?_ hB).filter_mono le_atTop
      rcases hb with rfl | ⟨n, rfl⟩ | ⟨k, rfl⟩
      · exact (finite_singleton _).sdiff
      · exact h _ (H.rows_pass _ n)
      exact h _ (H.pass _ k)
    change ∀ᶠ a in atTop, ∀ᶠ b in atTop, s (v (Nat.pair a b)) i ∈ U
    exact (almost_all H hj h).mono fun a ha ↦
      finite_exceptions (u := fun b ↦ s (v (Nat.pair a b)) i)
        (fun d ↦ (tends a).eventually (ht i d)) hu ha (hb a)
  exact ((ht i (0, 0)).filter_mono le_atTop).mono fun n hn ↦
    (show s (v n) i = x i from hn.resolve_right fun h ↦ hx h.1) ▸ hu

end TopologyByExample.Alpha.Crossed.Strong
