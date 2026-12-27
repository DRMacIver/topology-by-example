/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Polynomial

/-!
# Initial values of a parametrized recurrence

Assemble finitely many evaluation arrows by direct sum. Their target
has class the sum of the successive character twists of the source of
the polynomial. The arrows record the first entries exactly, regardless
of the relations among these entries.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Bundle.Arrow

/-- Pair linear maps with common domain. -/
def pair {P : Bundle X} (f : P.Arrow E) (g : P.Arrow F) : P.Arrow (E.add F) where
  a x := (f.a x).prod (g.a x)
  cont := continuous_clm_apply.mpr fun _ ↦
    (f.cont.clm_apply continuous_const).prodMk (g.cont.clm_apply continuous_const)
  maps x v h := Prod.ext (f.maps x v h) (g.maps x v h)
  equiv k x v h := Prod.ext (f.equiv k x v h) (g.equiv k x v h)

theorem iso_of_bijective (f : E.Arrow F) (hi : f.Mono)
    (hs : ∀ x w, F.p x w = w → ∃ v, E.p x v = v ∧ f.a x v = w) : E.Iso F := by
  refine (Bridge.ofMono f hi ?_).iso
  intro x
  have h : Surjective (f.onFibre x) := by
    intro w
    obtain ⟨v, hv, e⟩ := hs x w (fixed w)
    exact ⟨⟨v, hv⟩, Subtype.ext e⟩
  exact (LinearEquiv.ofBijective (f.onFibre x) ⟨hi.inj x, h⟩).finrank_eq

end Bundle.Arrow

namespace Poly.Param

variable {T : Poly χ E F} {P : Bundle X} (s : T.Param P)

/-- The first n slots of the parametrization. -/
theorem slots (n : ℕ) :
    ∃ (R : Bundle X) (f : P.Arrow R), k R = ∑ i ∈ Finset.range n, twist (χ ^ i) (k E) ∧
      (∀ x v, f.a x v = 0 → ∀ i < n, (s.value i).a x v = 0) ∧
      ∀ x w, R.p x w = w → ∃ u : ℕ → E.V, (∀ i, E.p x (u i) = u i) ∧
        ∀ v, (∀ i < n, (s.value i).a x v = u i) → f.a x v = w := by
  induction n with
  | zero =>
    let f : P.Arrow (Bundle.zero X) :=
      ⟨fun _ ↦ 0, continuous_const, fun _ _ _ ↦ rfl, fun _ _ _ _ ↦ rfl⟩
    refine ⟨_, f, by rw [k_zero, Finset.range_zero, Finset.sum_empty],
      fun _ _ _ _ hi ↦ (Nat.not_lt_zero _ hi).elim, fun x w hw ↦ ?_⟩
    exact ⟨fun _ ↦ 0, fun _ ↦ map_zero _, fun _ _ ↦ hw⟩
  | succ n ih =>
    obtain ⟨R, f, he, hi, ho⟩ := ih
    refine ⟨_, f.pair (s.value n), by rw [k_add, he, Finset.sum_range_succ, twist_k],
      fun x v hv i hin ↦ ?_, ?_⟩
    · rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hin) with h | rfl
      · exact hi x v (congrArg Prod.fst hv) i h
      · exact congrArg Prod.snd hv
    · rintro x ⟨w,b⟩ h
      obtain ⟨u, hu, hx⟩ := ho x w (Bundle.left h)
      refine ⟨fun i ↦ if i = n then b else u i, fun i ↦ ?_, fun v hv ↦ ?_⟩
      · by_cases e : i = n
        · simpa [e] using (show E.p x b = b from Bundle.right h)
        · simpa [e] using hu i
      · refine Prod.ext (hx v fun i hi ↦ ?_) ?_
        · simpa [hi.ne] using hv i (by omega)
        · change (s.value n).a x v = b
          simpa using hv n (by omega)

end Poly.Param

end TopologyByExample.MaltsevCompact.K
