/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactCharacter

/-!
# Retaining arbitrarily late tests on almost every row

To exclude α₁.₅ it suffices to leave infinitely many test positions in all
but finitely many basis rows. Tests are continuous Boolean characters.
Requiring arbitrarily late positions allows finite sets to be added for free.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F)

/-- The row has arbitrarily late units detected by characters killing P. -/
def Available (P : Set K) (i : ℕ) : Prop :=
  ∀ m : ℕ, ∃ j ≥ m, ∃ d : Char, Continuous d ∧ (∀ x ∈ P, d x = 0) ∧ d (unit (i, j)) ≠ 0

/-- All but finitely many rows are available. -/
def Wide (P : Set K) : Prop := ∀ᶠ i in atTop, Available P i

/-- Every finite union of prescribed sets leaves almost all rows available. -/
def Tall (A : Set (Set K)) : Prop := ∀ H ⊆ A, H.Finite → Wide (⋃₀ H)

variable {P Q : Set K} {i : ℕ} {A : Set (Set K)}

theorem Available.mono (h : Available P i) (hq : Q ⊆ P) : Available Q i := by
  intro m
  obtain ⟨j, hj, d, hd, hk, hn⟩ := h m
  exact ⟨j, hj, d, hd, fun x hx ↦ hk x (hq hx), hn⟩

theorem Available.insert (h : Available P i) (x : K) : Available (insert x P) i := by
  intro m
  obtain ⟨j, hj, d, hd, hk, hn⟩ := h m
  by_cases hx : d x = 0
  · exact ⟨j, hj, d, hd, forall_mem_insert.mpr ⟨hx, hk⟩, hn⟩
  have hi : Injective (fun j : ℕ ↦ (i, j)) := fun _ _ h ↦ (Prod.mk.inj h).2
  have ht := (hd.tendsto' 0 0 (map_zero _)).comp (null_units.comp hi.tendsto_cofinite)
  rw [Nat.cofinite_eq_atTop] at ht
  have he : ∀ᶠ k in atTop, d (unit (i, k)) = 0 :=
    ht (show {(0 : F)} ∈ 𝓝 (0 : F) from by rw [nhds_discrete]; exact mem_pure.mpr rfl)
  obtain ⟨l, hl⟩ := eventually_atTop.1 he
  obtain ⟨k, hk', c, hc, hy, hn'⟩ := h (max l m)
  have hkm := (le_max_right l m).trans hk'
  by_cases hx' : c x = 0
  · exact ⟨k, hkm, c, hc, forall_mem_insert.mpr ⟨hx', hy⟩, hn'⟩
  refine ⟨k, hkm, c - d, hc.sub hd, forall_mem_insert.mpr ⟨?_, ?_⟩, ?_⟩
  · rw [AddMonoidHom.sub_apply, RamseyGroup.eq_one hx', RamseyGroup.eq_one hx, sub_self]
  · intro y h
    rw [AddMonoidHom.sub_apply, hy y h, hk y h, sub_self]
  rw [AddMonoidHom.sub_apply, hl k ((le_max_left l m).trans hk'), sub_zero]
  exact hn'

theorem Available.finite (h : Available P i) (hq : Q.Finite) : Available (P ∪ Q) i := by
  induction Q, hq using Set.Finite.induction_on with
  | empty => simpa using h
  | @insert x S _ _ ih => rw [union_insert]; exact ih.insert x

theorem Tall.controlled (hg : Tall A) (h : Controlled A P) : Wide P := by
  obtain ⟨H, ha, hh, E, he, ht⟩ := h
  filter_upwards [hg H ha hh] with i hi
  intro m
  obtain ⟨j, hj, d, hd, hk, hn⟩ := hi.finite he m
  exact ⟨j, hj, d, hd, ht d hd hk, hn⟩

theorem Wide.misses (h : Wide P) :
    ∀ᶠ i in atTop, ∀ m : ℕ, ∃ j ≥ m, unit (i, j) ∉ P := by
  filter_upwards [h] with i hi
  intro m
  obtain ⟨j, hj, _, _, hk, hn⟩ := hi m
  exact ⟨j, hj, fun hm ↦ hn (hk _ hm)⟩

theorem tall_rows : Tall (range row) := by
  intro H hh hf
  have : Finite H := hf
  choose n hn using fun P : H ↦ hh P.property
  have hr : (range n)ᶜ ∈ (atTop : Filter ℕ) := by
    rw [← Nat.cofinite_eq_atTop]
    exact (finite_range n).compl_mem_cofinite
  filter_upwards [hr] with i hi
  intro m
  refine ⟨m, le_rfl, read (i, m), continuous_read _, ?_, ?_⟩
  · intro x hx
    obtain ⟨s, hs, hx⟩ := mem_sUnion.mp hx
    rw [← show row (n ⟨s, hs⟩) = s from hn _] at hx
    obtain ⟨m, rfl⟩ := hx
    rw [read_unit, ite_eq_right]
    exact fun he ↦ hi ⟨⟨s, hs⟩, congrArg Prod.fst he⟩
  rw [read_unit, ite_eq_left rfl]
  decide

end TopologyByExample.Alpha.CompactRamsey
