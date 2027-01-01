/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.Interpolation
public import TopologyByExample.Theorems.AlphaArity.UniformPatterns

/-!
# Distinct homeomorphism types for every permitted product pattern

One may ask that all factors be pairwise nonhomeomorphic. The only
extra condition is the cardinality bound on the number of countable
spaces. Use auxiliary rules whose binary products with the original
factors detect their indices, without changing the original pattern.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Arity

open CardinalCharacteristics

/-- A countable witness is countably infinite, since α₃ holds vacuously
in any finite space. -/
theorem Witness.infinite {X : Type*} [TopologicalSpace X] (h : Witness X) : Infinite X := by
  constructor
  intro hf
  apply h.not_three
  constructor
  intro _ _ hs
  exact ((hs 0).2.1 (Set.toFinite _)).elim

variable {V : Type}

private def code {X : Type} [TopologicalSpace X] (e : X ≃ ℕ) :=
  {A | IsOpen (e ⁻¹' A)}

private theorem along {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {e : X ≃ ℕ} {f : Y ≃ ℕ} (he : code e = code f) : Continuous (e.trans f.symm) := by
  refine continuous_def.mpr fun U hu ↦ ?_
  have h : f.symm ⁻¹' U ∈ code f := by
    change IsOpen ((f.symm ∘ f) ⁻¹' U)
    rwa [Equiv.symm_comp_self, preimage_id]
  rw [← he] at h
  exact h

/-- At most 2^𝔠 countably infinite spaces can be pairwise nonhomeomorphic. -/
theorem countable_bound {X : V → Type} [∀ v, TopologicalSpace (X v)]
    [∀ v, Countable (X v)] [∀ v, Infinite (X v)]
    (h : Pairwise fun a b ↦ ¬Nonempty (X a ≃ₜ X b)) : #V ≤ 2 ^ 𝔠 := by
  have hn (v) : Nonempty (X v ≃ ℕ) := Cardinal.eq.mp ((mk_eq_aleph0 _).trans mk_nat.symm)
  let e (v) := (hn v).some
  have hi : Injective (fun v ↦ code (e v)) := by
    intro a b hab
    exact by_contra fun he ↦ h he ⟨⟨(e a).trans (e b).symm, along hab, along hab.symm⟩⟩
  simpa only [mk_set, mk_nat, two_power_aleph0] using mk_le_of_injective hi

namespace Uniform

variable {J : Type} {d : Branch → V → Branch} {e : Branch → Branch × Branch}
    {R : V → Rule}

private def tagged (d : Branch → V → Branch) (e : Branch → Branch × Branch)
    (R : V → Rule) (v : V) : Rule :=
  fun b t ↦ R v b (e t).1 ∧ d (e t).2 v = ∅

private def probe (d : Branch → V → Branch) (e : Branch → Branch × Branch)
    (w : V) : Rule :=
  fun _ t ↦ d (e t).2 w ≠ ∅

private theorem tagged_total (hd : Interpolates d) (he : Surjective e)
    (hr : ∀ v, Total (R v)) (v : V) : Total (tagged d e R v) := by
  intro b
  obtain ⟨y, hy⟩ := hr v b
  obtain ⟨t, ht⟩ := hd {v} (mk_le_aleph0.trans_lt aleph0_lt_continuum) (fun _ ↦ ∅)
  obtain ⟨u, hu⟩ := he (y, t)
  refine ⟨u, ?_⟩
  unfold tagged
  rw [hu]
  exact ⟨hy, ht _ rfl⟩

private theorem tagged_iff (hd : Interpolates d) (he : Surjective e)
    (R : V → Rule) (f : J → V) (hj : #J < 𝔠) :
    Compatible (tagged d e R ∘ f) ↔ Compatible (R ∘ f) := by
  constructor
  · intro h b
    obtain ⟨t, ht⟩ := h b
    exact ⟨(e t).1, fun j ↦ (ht j).1⟩
  intro h b
  obtain ⟨y, hy⟩ := h b
  obtain ⟨t, ht⟩ := hd (range f) (mk_range_le.trans_lt hj) (fun _ ↦ ∅)
  obtain ⟨u, hu⟩ := he (y, t)
  refine ⟨u, fun j ↦ ?_⟩
  change tagged d e R (f j) (b j) u
  unfold tagged
  rw [hu]
  exact ⟨hy j, ht _ (mem_range_self j)⟩

private def pair (r s : Rule) : Fin 2 → Rule :=
  fun i ↦ if i.val = 0 then r else s

private theorem detects (hd : Interpolates d) (he : Surjective e)
    (hr : ∀ v, Total (R v)) (v w : V) :
    Compatible (pair (tagged d e R v) (probe d e w)) ↔ v ≠ w := by
  classical
  constructor
  · rintro h rfl
    obtain ⟨t, ht⟩ := h fun _ ↦ ∅
    exact (show probe d e v ∅ t from ht 1) (show tagged d e R v ∅ t from ht 0).2
  intro hn b
  obtain ⟨y, hy⟩ := hr v (b 0)
  let g (u : V) : Branch := if u = v then ∅ else univ
  obtain ⟨t, ht⟩ := hd {v, w} (mk_le_aleph0.trans_lt aleph0_lt_continuum) g
  obtain ⟨u, hu⟩ := he (y, t)
  refine ⟨u, fun i ↦ ?_⟩
  fin_cases i
  · change tagged d e R v (b 0) u
    unfold tagged
    rw [hu]
    exact ⟨hy, (ht v (by simp)).trans (by simp [g])⟩
  change probe d e w (b 1) u
  unfold probe
  rw [hu]
  simp [ht w (by simp), g, hn.symm]

/-- The exact additional condition for pairwise nonhomeomorphic witnesses
is the number of homeomorphism types of countable spaces. -/
theorem classify_distinct (h : pseudoIntersectionNumber = 𝔠) (Q : ∀ J : Type, (J → V) → Prop) :
    (∃ (X : V → Type) (_ : ∀ v, TopologicalSpace (X v)), (∀ v, Witness (X v)) ∧
      (Pairwise fun a b ↦ ¬Nonempty (X a ≃ₜ X b)) ∧
      ∀ (J : Type) (f : J → V), Outcome J (∀ j, X (f j)) (Q J f)) ↔
      #V ≤ 2 ^ 𝔠 ∧ Representable Q := by
  constructor
  · rintro ⟨X, t, hw, hd, hp⟩
    have hc (v) := (hw v).countable
    have hi (v) := (hw v).infinite
    exact ⟨countable_bound hd, (classify h _).mp ⟨X, t, hw, hp⟩⟩
  rintro ⟨hv, R, hr, hq⟩
  obtain ⟨e, he⟩ := codes (X := Branch × Branch)
    (by rw [mk_prod, lift_id, Branch, mk_set_nat, continuum_mul_self])
  obtain ⟨d, hd⟩ := interpolation h hv
  obtain ⟨X, t, hw, hp⟩ := realize_rules h
  let T := tagged d e R
  let P := probe d e
  have test (v w : V) : Space .four (X (T v) × X (P w)) ↔ v ≠ w := by
    let S := pair (T v) (P w)
    exact (space_iff (Homeomorph.piFinTwo fun i ↦ X (S i))).symm.trans
      ((hp (Fin 2) S).four.trans
        ((and_iff_right (mk_le_aleph0.trans_lt aleph0_lt_continuum)).trans (detects hd he hr v w)))
  refine ⟨fun v ↦ X (T v), fun _ ↦ t _, fun v ↦ hw _ (tagged_total hd he hr v), ?_, fun J f ↦ ?_⟩
  · rintro a b hab ⟨g⟩
    have hf := (space_iff (g.prodCongr (Homeomorph.refl (X (P b))))).mp ((test a b).mpr hab)
    exact (test b b).mp hf rfl
  exact (hp J (T ∘ f)).congr
    ((and_congr_right fun hj ↦ tagged_iff hd he R f hj).trans (hq J f).symm)

end Uniform

end TopologyByExample.Alpha.Arity
