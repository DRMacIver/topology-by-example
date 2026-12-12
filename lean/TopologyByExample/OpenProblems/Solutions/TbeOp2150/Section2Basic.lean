/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.System

/-!
# Basic combinatorics of Simon systems

Elementary lemmas about a `SimonSystem`: the limit description of membership, separation of
levels by the sets `A φ`, freeness of the points, moving membership up and down the levels, and
the level closures `InCl m`. We also record two counting lemmas about the continuum-sized index
set of OK families.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters

/-- A nonempty list is a list followed by one more entry. -/
theorem exists_eq_append_singleton {χ : List ℕ} {n : ℕ} (h : χ.length = n + 1) :
    ∃ ψ j, ψ.length = n ∧ χ = ψ ++ [j] := by
  rcases List.eq_nil_or_concat χ with rfl | ⟨l, b, rfl⟩
  · simp at h
  · exact ⟨l, b, by simpa using h, by simp⟩

namespace SimonSystem

variable (S : SimonSystem)

/-- Sets in an index ultrafilter are infinite. -/
theorem infinite_of_mem_y {φ : List ℕ} {s : Set ℕ} (hs : s ∈ S.y φ) : s.Infinite := by
  intro hfin
  have : sᶜ ∈ S.y φ := S.y_free φ (by simpa [mem_cofinite] using hfin)
  exact (S.y φ).compl_notMem_iff.mpr hs this

/-- (L1) Membership in a point is decided by the limit of its children. -/
theorem mem_x_iff {φ : List ℕ} {F : Set ℕ} :
    F ∈ S.x φ ↔ {j | F ∈ S.x (φ ++ [j])} ∈ S.y φ := by
  refine ⟨S.lim φ F, fun h ↦ ?_⟩
  by_contra hF
  have h2 := S.lim φ Fᶜ (Ultrafilter.compl_mem_iff_notMem.mpr hF)
  obtain ⟨j, hj1, hj2⟩ := Ultrafilter.nonempty_of_mem (inter_mem h h2)
  exact Ultrafilter.compl_notMem_iff.mpr hj1 hj2

/-- Children of the same parent have disjoint separating sets inside each child. -/
theorem A_not_mem_of_ne {φ ψ : List ℕ} (hl : φ.length = ψ.length) (hne : φ ≠ ψ) :
    S.A φ ∉ S.x ψ := fun h ↦ by
  obtain ⟨n, h1, h2⟩ := Ultrafilter.nonempty_of_mem (inter_mem h (S.mem_A ψ))
  exact Set.disjoint_left.mp (S.A_disjoint φ ψ hl hne) h1 h2

/-- (L2) A separating set of a sequence at least as long lies only in its own point. -/
theorem eq_of_A_mem {φ ψ : List ℕ} (hl : φ.length ≤ ψ.length) (h : S.A ψ ∈ S.x φ) :
    φ = ψ := by
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hl
  induction d generalizing φ with
  | zero =>
    by_contra hne
    exact S.A_not_mem_of_ne (by omega) (Ne.symm hne) h
  | succ d ih =>
    have hΓ := S.infinite_of_mem_y (S.lim φ _ h)
    obtain ⟨j, hj, j', hj', hne⟩ := hΓ.nontrivial
    have e1 := ih (φ := φ ++ [j]) (by simp; omega) hj (by simp; omega)
    have e2 := ih (φ := φ ++ [j']) (by simp; omega) hj' (by simp; omega)
    exact absurd (List.append_inj_right' (e1.trans e2.symm) rfl) (by simpa using hne)

/-- The points are distinct. -/
theorem x_injective : Function.Injective S.x := by
  intro φ ψ h
  rcases le_total φ.length ψ.length with hl | hl
  · exact S.eq_of_A_mem hl (h ▸ S.mem_A ψ)
  · exact (S.eq_of_A_mem hl (h ▸ S.mem_A φ)).symm

/-- (L3) Every point is a free ultrafilter. -/
theorem x_free (φ : List ℕ) : (S.x φ : Filter ℕ) ≤ cofinite := by
  rcases (S.x φ).le_cofinite_or_eq_pure with h | ⟨n, hn⟩
  · exact h
  exfalso
  have hmem : ({n} : Set ℕ) ∈ S.x φ := by simp [hn]
  obtain ⟨j, hj, j', hj', hne⟩ := (S.infinite_of_mem_y (S.lim φ _ hmem)).nontrivial
  have key : ∀ i, {n} ∈ S.x (φ ++ [i]) → n ∈ S.A (φ ++ [i]) := fun i hi ↦ by
    obtain ⟨k, hk1, hk2⟩ := Ultrafilter.nonempty_of_mem (inter_mem hi (S.mem_A (φ ++ [i])))
    rw [mem_singleton_iff.mp hk1] at hk2
    exact hk2
  exact Set.disjoint_left.mp (S.A_disjoint (φ ++ [j]) (φ ++ [j']) (by simp) (by simpa using hne))
    (key j hj) (key j' hj')

/-- (L4) A set in every point of level `m` lies in every point of level at most `m`. -/
theorem mem_of_forall_level {m : ℕ} {U : Set ℕ} (h : ∀ ψ : List ℕ, ψ.length = m → U ∈ S.x ψ)
    {χ : List ℕ} (hχ : χ.length ≤ m) : U ∈ S.x χ := by
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hχ
  induction k generalizing χ with
  | zero => exact h χ (by omega)
  | succ k ih =>
    rw [S.mem_x_iff]
    refine mem_of_superset univ_mem fun j _ ↦ ?_
    exact ih (by simp; omega) (by simp; omega)

/-- (L5) A set in a point of level at most `m` lies in some point of level `m`. -/
theorem exists_level_of_mem {m : ℕ} {Q : Set ℕ} {χ : List ℕ} (hχ : χ.length ≤ m)
    (hQ : Q ∈ S.x χ) : ∃ ψ : List ℕ, ψ.length = m ∧ Q ∈ S.x ψ := by
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hχ
  induction k generalizing χ with
  | zero => exact ⟨χ, by omega, hQ⟩
  | succ k ih =>
    obtain ⟨j, hj⟩ := Ultrafilter.nonempty_of_mem (S.lim χ Q hQ)
    exact ih (χ := χ ++ [j]) (by simp; omega) hj (by simp; omega)

/-- `u` lies in the closure of the points of level `m`. -/
def InCl (m : ℕ) (u : Ultrafilter ℕ) : Prop :=
  ∀ Q ∈ u, ∃ ψ : List ℕ, ψ.length = m ∧ Q ∈ S.x ψ

/-- The level closures increase. -/
theorem InCl.mono {S : SimonSystem} {m m' : ℕ} {u : Ultrafilter ℕ} (h : S.InCl m u)
    (hm : m ≤ m') : S.InCl m' u := fun Q hQ ↦ by
  obtain ⟨ψ, hψ, hQψ⟩ := h Q hQ
  exact S.exists_level_of_mem (hψ ▸ hm) hQψ

/-- A point of level at most `m` lies in the closure of level `m`. -/
theorem inCl_x {m : ℕ} {χ : List ℕ} (hχ : χ.length ≤ m) : S.InCl m (S.x χ) :=
  fun _ hQ ↦ S.exists_level_of_mem hχ hQ

/-- (L6) A point of the closure of level `m` containing `A ψ`, `ψ` of level `m`, is `x ψ`. -/
theorem eq_of_inCl_of_A_mem {m : ℕ} {u : Ultrafilter ℕ} (hu : S.InCl m u) {ψ : List ℕ}
    (hψ : ψ.length = m) (hA : S.A ψ ∈ u) : u = S.x ψ := by
  refine (Ultrafilter.coe_le_coe.mp fun Q hQ ↦ ?_).symm
  obtain ⟨ψ', hψ', hmem⟩ := hu _ (inter_mem hQ hA)
  have := S.eq_of_A_mem (by omega) (mem_of_superset hmem inter_subset_right)
  subst this
  exact mem_of_superset hmem inter_subset_left

/-- The part of `A φ` outside the separating sets of the children indexed by `J`. -/
def B (φ : List ℕ) (J : Set ℕ) : Set ℕ := S.A φ \ ⋃ j ∈ J, S.A (φ ++ [j])

/-- (L7) If `J` is not in `y φ`, then `B φ J` belongs to `x φ`. -/
theorem B_mem {φ : List ℕ} {J : Set ℕ} (hJ : J ∉ S.y φ) : S.B φ J ∈ S.x φ := by
  rw [S.mem_x_iff]
  refine mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr hJ) fun j hj ↦ ?_
  refine mem_of_superset (S.mem_A (φ ++ [j])) fun n hn ↦ ⟨S.A_child φ j hn, ?_⟩
  simp only [mem_iUnion, not_exists]
  intro j' hj' hn'
  have hne : φ ++ [j] ≠ φ ++ [j'] := by
    intro h
    simp only [List.append_cancel_left_eq, List.cons.injEq, and_true] at h
    exact hj (h ▸ hj')
  exact Set.disjoint_left.mp (S.A_disjoint _ _ (by simp) hne) hn hn'

/-- The set `B ψ J` is not in the point of a removed child. -/
theorem B_not_mem {ψ : List ℕ} {J : Set ℕ} {j : ℕ} (hj : j ∈ J) :
    S.B ψ J ∉ S.x (ψ ++ [j]) := fun h ↦ by
  obtain ⟨n, h1, h2⟩ := Ultrafilter.nonempty_of_mem (inter_mem h (S.mem_A (ψ ++ [j])))
  exact h1.2 (mem_biUnion hj h2)

/-- A separating set of a sequence of the parent's length in a child point is the parent's. -/
theorem eq_parent {ψ φ : List ℕ} {j : ℕ} (hl : φ.length = ψ.length)
    (h : S.A φ ∈ S.x (ψ ++ [j])) : φ = ψ := by
  by_contra hne
  obtain ⟨n, h1, h2⟩ := Ultrafilter.nonempty_of_mem (inter_mem h (S.mem_A (ψ ++ [j])))
  exact Set.disjoint_left.mp (S.A_disjoint φ ψ hl hne) h1 (S.A_child ψ j h2)

/-- The closure of the points: ultrafilters all of whose sets lie in some point. -/
def Y : Set (Ultrafilter ℕ) := {u | ∀ Q ∈ u, ∃ φ, Q ∈ S.x φ}

/-- A family of ultrafilters is nowhere dense in the closure of the points, in the form used
here: every set of a point shrinks to a set of a point lying in no member of the family. -/
def ND (C : Set (Ultrafilter ℕ)) : Prop :=
  ∀ (φ : List ℕ) (Q : Set ℕ), Q ∈ S.x φ → ∃ ψ, ∃ Q' ⊆ Q, Q' ∈ S.x ψ ∧ ∀ v ∈ C, Q' ∉ v

/-- Subfamilies of nowhere dense families are nowhere dense. -/
theorem ND.mono {S : SimonSystem} {C C' : Set (Ultrafilter ℕ)} (h : S.ND C) (hC : C' ⊆ C) :
    S.ND C' := fun φ Q hQ ↦ by
  obtain ⟨ψ, Q', hQ', hmem, hv⟩ := h φ Q hQ
  exact ⟨ψ, Q', hQ', hmem, fun v hv' ↦ hv v (hC hv')⟩

end SimonSystem

/-- A family of continuum-many indices cannot be covered by a countable set. -/
theorem exists_index_not_mem {s : Set LinkedMatrix.Index} (hs : s.Countable) : ∃ α, α ∉ s := by
  by_contra! h
  have hu : s = univ := eq_univ_of_forall h
  have : Countable LinkedMatrix.Index := countable_univ_iff.mp (hu ▸ hs)
  have h1 := Cardinal.mk_le_aleph0_iff.mpr this
  rw [LinkedMatrix.cardinal_index] at h1
  exact absurd Cardinal.aleph0_lt_continuum (not_lt.mpr h1)

/-- If each member of a countable family of ultrafilters contains `W α` for fewer than a fixed
number of indices `α`, some `W α` lies in no member of the family. -/
theorem exists_index_avoiding_of_bound {W : LinkedMatrix.Index → Set ℕ}
    {C : Set (Ultrafilter ℕ)} (hC : C.Countable)
    (hb : ∀ c ∈ C, ∃ N : ℕ, ∀ E : Finset LinkedMatrix.Index, N ≤ E.card →
      (∀ α ∈ E, W α ∈ c) → False) :
    ∃ α, ∀ c ∈ C, W α ∉ c := by
  have hfin : ∀ c ∈ C, {α | W α ∈ c}.Finite := fun c hc ↦ by
    obtain ⟨N, hN⟩ := hb c hc
    by_contra hinf
    obtain ⟨t, ht, htc⟩ := Set.Infinite.exists_subset_card_eq hinf N
    exact hN t htc.ge fun α hα ↦ ht hα
  obtain ⟨α, hα⟩ := exists_index_not_mem (hC.biUnion fun c hc ↦ (hfin c hc).countable)
  refine ⟨α, fun c hc hW ↦ hα ?_⟩
  exact mem_biUnion hc hW

/-- If `V` has finite excess over `U` and every member of a countable family of free
ultrafilters misses some `U k`, then some `V α` lies in no member of the family. -/
theorem exists_index_avoiding {V : LinkedMatrix.Index → Set ℕ} {U : ℕ → Set ℕ}
    (hV : ∀ E : Finset LinkedMatrix.Index, E.Nonempty →
      (finiteIntersection V E \ decreasingSequence U E.card).Finite)
    {C : Set (Ultrafilter ℕ)} (hC : C.Countable) (hfree : ∀ c ∈ C, (c : Filter ℕ) ≤ cofinite)
    (hmiss : ∀ c ∈ C, ∃ k, U k ∉ c) : ∃ α, ∀ c ∈ C, V α ∉ c := by
  refine exists_index_avoiding_of_bound hC fun c hc ↦ ?_
  obtain ⟨k, hk⟩ := hmiss c hc
  refine ⟨k + 1, fun E hE hEc ↦ hk ?_⟩
  have hne : E.Nonempty := Finset.card_pos.mp (by omega)
  have hI : finiteIntersection V E ∈ c := (biInter_finset_mem E).mpr hEc
  have hexc : (finiteIntersection V E \ decreasingSequence U E.card)ᶜ ∈ c :=
    hfree c hc ((hV E hne).compl_mem_cofinite)
  refine mem_of_superset (inter_mem hI hexc) fun n ⟨h1, h2⟩ ↦ ?_
  have : n ∈ decreasingSequence U E.card := by
    by_contra h3
    exact h2 ⟨h1, h3⟩
  exact mem_iInter₂.mp this k (by omega)

/-- A countable family of ultrafilters, each containing for every `k` a set with property
`P k`, can be served by a single sequence of sets. -/
theorem exists_seq_cover {D : Set (Ultrafilter ℕ)} (hD : D.Countable)
    (P : ℕ → Set ℕ → Prop) (Q0 : Set ℕ) (hQ0 : ∀ k, P k Q0)
    (h : ∀ d ∈ D, ∀ k, ∃ Q, P k Q ∧ Q ∈ d) :
    ∃ Q : ℕ → Set ℕ, (∀ k, P k (Q k)) ∧ ∀ d ∈ D, ∃ k, Q k ∈ d := by
  rcases D.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ ↦ Q0, fun k ↦ hQ0 k, by simp⟩
  obtain ⟨e, rfl⟩ := hD.exists_eq_range hne
  choose Q hQ1 hQ2 using fun k ↦ h (e k) (mem_range_self k) k
  exact ⟨Q, hQ1, by
    rintro _ ⟨k, rfl⟩
    exact ⟨k, hQ2 k⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2150
