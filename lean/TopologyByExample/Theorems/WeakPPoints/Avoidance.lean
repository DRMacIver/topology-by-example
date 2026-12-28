/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.HatPoint

/-!
# Separating the small initial sections of uniform ultrafilters

Basic clopen tests can first exclude any finite set of other ultrafilters.
For an infinite cardinal θ, assuming separation for all smaller cardinalities,
arrange tests excluding each initial section of size below θ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter

variable {κ θ : Cardinal.{0}} {X Y : Type}

/-- A basic clopen neighborhood of `p` misses `S`. -/
def Avoids (p : Uniform X κ) (S : Set (Uniform X κ)) : Prop :=
  ∃ B : Set X, B ∈ p.val ∧ ∀ q ∈ S, B ∉ q.val

variable {p : Uniform X κ} {S : Set (Uniform X κ)}

theorem mem_of_almost {V W : Set X} (hv : V ∈ p.val) (hw : Below κ (V \ W)) :
    W ∈ p.val := by
  by_contra hn
  exact hw.ne (p.property _ ((p.val.sdiff_mem_iff).mpr ⟨hv, hn⟩))

theorem avoids_finite (hs : S.Finite) (hp : p ∉ S) : Avoids p S := by
  have h (q : S) : ∃ B : Set X, B ∈ p.val ∧ B ∉ q.val.val := by
    by_contra! he
    have heq : q.val = p := Subtype.ext
      (Ultrafilter.eq_of_le (show (q.val.val : Filter X) ≤ (p.val : Filter X)
        from fun _ ht ↦ he _ ht))
    exact hp (heq ▸ q.property)
  choose B hb hn using h
  have : Finite S := hs
  refine ⟨⋂ q, B q, (iInter_mem (f := (p.val : Filter X))).mpr hb, fun q hq h ↦ ?_⟩
  exact hn ⟨q, hq⟩ (mem_of_superset (f := (q.val : Filter X)) h (iInter_subset B ⟨q, hq⟩))

theorem smaller_tests (hθ : ℵ₀ ≤ θ) (hp : p ∉ S) (e : S ↪ Index κ)
    (h : ∀ T : Set (Uniform X κ), #T < θ → p ∉ T → Avoids p T) :
    ∃ B : Index κ → Set X, (∀ i, B i ∈ p.val) ∧
      ∀ i, #(Iio i) < θ → ∀ q : S, e q ≤ i → B i ∉ q.val.val := by
  have ht (i : Index κ) : ∃ V : Set X, V ∈ p.val ∧
      (#(Iio i) < θ → ∀ q : S, e q ≤ i → V ∉ q.val.val) := by
    by_cases hi : #(Iio i) < θ
    · have hc : #(Iic i) < θ := by
        rw [← insert_Iio, mk_insert self_notMem_Iio]
        exact add_one_lt_of_lt hθ hi
      let T := Subtype.val '' (e ⁻¹' Iic i)
      have hs : #T < θ := ((Below.preimage hc e.injective).image Subtype.val)
      have hn : p ∉ T := by
        rintro ⟨q, _, he⟩
        exact hp (he ▸ q.property)
      obtain ⟨V, hv, he⟩ := h T hs hn
      exact ⟨V, hv, fun _ q hq ↦ he _ ⟨q, hq, rfl⟩⟩
    · exact ⟨univ, univ_mem (f := (p.val : Filter X)), fun ht ↦ (hi ht).elim⟩
  choose B hb he using ht
  exact ⟨B, hb, he⟩

/-- A union of at most θ sets, each of size at most θ, misses a label of θ⁺. -/
theorem uncovered (hθ : ℵ₀ ≤ θ) (hy : #Y ≤ θ)
    (F : Y → Set (Label θ)) (hf : ∀ y, #(F y) ≤ θ) :
    ∃ a, ∀ y, a ∉ F y := by
  by_contra! he
  have hs : (univ : Set (Label θ)) ⊆ ⋃ y, F y := fun a _ ↦ mem_iUnion.mpr (he a)
  have hn := (mk_le_mk_of_subset hs).trans ((mk_iUnion_le F).trans
    (mul_le_of_le hθ hy (ciSup_le' hf)))
  rw [mk_univ, mk_index] at hn
  exact (lt_succ θ).not_ge hn

end TopologyByExample.WeakPPoints
