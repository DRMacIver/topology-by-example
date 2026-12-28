/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.StrongExtraEvaluation
import Mathlib.Tactic.Choose

/-!
# Adding a countable subset cannot give maximal resolvability

Suppose that after adding a countable set to the rows there are
uncountably many disjoint dense pieces. Colour these pieces red and
blue, with uncountably many of each colour. For any finite pattern
and any countable list of rows, choose a piece of the desired colour
missing both the list and the added points. It meets the cylinder of
the pattern, so the colouring splits the matrix.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology
open Cardinal hiding univ
open TopologyByExample.OpenProblems.Opit2Ch01To17

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.StrongExtra

variable {A : Set (Set Row)} {N : Set (A → Bool)}

/-- A cube subspace containing all the rows. -/
abbrev Space (A : Set (Set Row)) (N : Set (A → Bool)) :=
  ↥(range (point A) ∪ N : Set (A → Bool))

/-- The inclusion of the rows. -/
def rowIn (N : Set (A → Bool)) (x : Row) : Space A N :=
  ⟨point A x, .inl (mem_range_self x)⟩

/-- Every nonempty open set contains at least ℵ₁ points. -/
theorem dispersion (hc : range col ⊆ A) (ha : Rich A) {U : Set (Space A N)}
    (ho : IsOpen U) (hu : U.Nonempty) : ℵ₁ ≤ #U := by
  rw [aleph_one_le_iff, ← not_le, mk_le_aleph0_iff]
  intro h
  have he : Function.Injective (rowIn N) :=
    fun _ _ he => point_injective hc (congrArg Subtype.val he)
  have ht : (rowIn N ⁻¹' U).Countable := (show U.Countable from h).preimage he
  obtain ⟨V, hv, heq⟩ := isOpen_induced_iff.mp ho
  obtain ⟨y, hy⟩ := hu
  obtain ⟨x, hx, hx'⟩ := hit ha hv ⟨y.val, show y ∈ Subtype.val ⁻¹' V by rwa [heq]⟩ _ ht
  apply hx
  change rowIn N x ∈ U
  rw [← heq]
  exact hx'

private theorem clean_piece {Y : Type} (F : Index → Set Y)
    (hd : Pairwise fun i j => Disjoint (F i) (F j)) {T : Set Y} (ht : T.Countable) :
    ∃ i, Disjoint (F i) T := by
  by_contra! h
  choose y hy hT using fun i => not_disjoint_iff.mp (h i)
  have hinj : Function.Injective (fun i => (⟨y i, hT i⟩ : T)) := by
    intro i j he
    have he' : y i = y j := congrArg Subtype.val he
    by_contra hn
    exact disjoint_left.mp (hd hn) (hy i) (he'.symm ▸ hy j)
  exact index_uncountable.not_ge ((mk_le_of_injective hinj).trans (mk_le_aleph0_iff.mpr ht))

/-- A countable addition to a maximal matrix still admits no family of
ℵ₁ disjoint dense sets. -/
theorem not_maximal (hc : range col ⊆ A) (ha : Maximal Rich A) (hn : N.Countable) :
    ¬ IsMaximallyResolvable (Space A N) := by
  rintro ⟨κ, _, ⟨U, ho, hu, hk⟩, D, hD, hd⟩
  have hk' : ℵ₁ ≤ #κ := (dispersion hc ha.1 ho hu).trans hk
  obtain ⟨e⟩ : Nonempty ((Index × Bool) ↪ κ) := by
    apply (le_def _ _).mp
    rw [mk_prod, lift_id, lift_id, index_size]
    exact (mul_le_of_le aleph0_lt_aleph_one.le le_rfl
      ((mk_le_aleph0 (α := Bool)).trans aleph0_lt_aleph_one.le)).trans hk'
  let B := {x : Row | ∃ i, rowIn N x ∈ D (e (i, true))}
  apply no_split ha B
  intro s hs b T ht r
  let W : Set (Space A N) := Subtype.val ⁻¹' N ∪ rowIn N '' T
  have hw : W.Countable := (hn.preimage Subtype.val_injective).union (ht.image _)
  obtain ⟨i, hi⟩ := clean_piece (fun i => D (e (i, r)))
    (fun _ _ hij => hd (fun h => hij (congrArg Prod.fst (e.injective h)))) hw
  have hopen : IsOpen ((Subtype.val : Space A N → _) ⁻¹' cylinder A s b) :=
    (cylinder_open s b).preimage continuous_subtypeVal
  obtain ⟨z, _, hz⟩ := ha.1 s hs b ∅ countable_empty
  obtain ⟨y, hy, hyD⟩ := dense_iff_inter_open.mp (hD (e (i, r))) _ hopen
    ⟨rowIn N z, (mem_cylinder hs).mpr hz⟩
  have hyW := disjoint_left.mp hi hyD
  obtain ⟨x, hx⟩ := y.property.resolve_right (fun hn' => hyW (.inl hn'))
  have hxy : rowIn N x = y := Subtype.ext hx
  subst y
  refine ⟨x, fun hx' => hyW (.inr ⟨x, hx', rfl⟩), ?_, (mem_cylinder hs).mp hy⟩
  cases r with
  | true =>
    have hmem : x ∈ B := ⟨i, hyD⟩
    simp [bit, hmem]
  | false =>
    have hnot : x ∉ B := by
      rintro ⟨j, hj⟩
      exact disjoint_left.mp (hd (e.injective.ne (by simp : (i, false) ≠ (j, true)))) hyD hj
    simp [bit, hnot]

end TopologyByExample.OpenProblems.Resolved.StrongExtra
