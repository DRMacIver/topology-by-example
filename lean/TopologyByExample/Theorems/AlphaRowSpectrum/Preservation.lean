/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Extra
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Preserving cofinite amalgamation on row-finite sets

First get a row-finite upper bound modulo finite without any
convergence requirement. Then fewer than the bounding number of
the new tests can have any effect. Intersect the upper bounds for
the original tests and for these exceptional new tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.Alpha.RowSpectrum

open TopologyByExample.Alpha.Matrix Triple CardinalCharacteristics

variable {E : Set (Set ℕ)} {f : Set ℕ → ℕ → ℕ} {T : Set (Set D)}

/-- Upper bound modulo finite for the added tests. -/
theorem Sparse.upper (hf : Sparse f) {t : ℕ → Set D}
    (ht : ∀ n i, (row i ∩ t n).Finite) (he : ∀ n, Avoids (extraTests E f) (t n)) :
    ∃ A : Set D, Avoids (extraTests E f) A ∧ ∀ n, (t n \ A).Finite := by
  obtain ⟨U, hu, hd⟩ := trim ht
  let K := {R | Triple.Orthogonal E R ∧ (U ∩ high f R).Infinite}
  have hk : #K < boundingNumber :=
    (mk_le_mk_of_subset (show K ⊆ {R | (U ∩ high f R).Infinite} from fun _ h ↦ h.2)).trans_lt
      (hf _ hu)
  have hm (R : K) (n) : (t n \ (high f R.val)ᶜ).Finite := by
    rw [sdiff_compl]
    exact he n _ ⟨fun i ↦ (ht n i).subset (inter_subset_inter Subset.rfl inter_subset_left),
      R.val, R.property.1, inter_subset_right⟩ |>.subset fun a ha ↦ ⟨ha.1, ha⟩
  obtain ⟨A, -, ha, hb⟩ := WideDiscrete.thin (fun _ ↦ to_countable _) _ hm hk
  refine ⟨U ∩ A, ?_, fun n ↦ ((hd n).union (ha n)).subset ?_⟩
  · rintro C ⟨-, R, hr, hc⟩
    by_cases hi : (U ∩ high f R).Infinite
    · have he := hb ⟨R, hr, hi⟩
      rw [sdiff_compl] at he
      exact he.subset fun _ h ↦ ⟨h.1.2, hc h.2⟩
    exact (not_infinite.mp hi).subset fun _ h ↦ ⟨h.1.1, hc h.2⟩
  exact fun _ h ↦ or_iff_not_imp_left.mpr fun hn ↦
    ⟨h.1, fun he ↦ h.2 ⟨by_contra fun h' ↦ hn ⟨h.1, h'⟩, he⟩⟩

/-- Thus the old and new tests can be met together. -/
theorem Sparse.base (hf : Sparse f) (hb : BaseOne (Raw.origin T) row) :
    BaseOne (Raw.origin (T ∪ extraTests E f)) row := by
  intro t ht hd
  have he (i) := (Raw.converges _ _).mp (ht i).2.2
  have ho : Rows (Raw.origin T) t := fun i ↦ ⟨(ht i).1, (ht i).2.1,
    (Raw.converges _ _).mpr fun _ h ↦ he i _ (.inl h)⟩
  obtain ⟨U, hu, hm⟩ := hb _ ho hd
  obtain ⟨A, ha, hh⟩ := hf.upper (E := E) hd (fun i _ h ↦ he i _ (.inr h))
  refine ⟨U ∩ A, (Raw.converges _ _).mpr ?_, fun n ↦ ((hm n).union (hh n)).subset ?_⟩
  · rintro C (hc | hc)
    · exact ((Raw.converges _ _).mp hu C hc).subset fun _ h ↦ ⟨h.1.1, h.2⟩
    exact (ha C hc).subset fun _ h ↦ ⟨h.1.2, h.2⟩
  exact fun _ h ↦ or_iff_not_imp_left.mpr fun hn ↦
    ⟨h.1, fun he ↦ h.2 ⟨by_contra fun h' ↦ hn ⟨h.1, h'⟩, he⟩⟩

end TopologyByExample.Alpha.RowSpectrum
