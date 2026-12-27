/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
import Mathlib.Data.Set.Finite.Lattice

/-!
# Small suborders of σ-centred preorders

Closing a singleton under a choice of upper bounds and the given dense extensions
preserves σ-centredness and density on restriction. For at most `κ` dense sets, the
resulting suborder has size at most `max ℵ₀ κ`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Set Order

namespace TopologyByExample.SetTheory.Bell

variable {P ι : Type}

private theorem closure_finite [Nonempty P] (b : Finset P → P) (e : ι → P → P) :
    ∃ S : Set P, S.Nonempty ∧ #S ≤ max ℵ₀ #ι ∧
      (∀ F : Finset P, (F : Set P) ⊆ S → b F ∈ S) ∧ ∀ i p, p ∈ S → e i p ∈ S := by
  classical
  let κ := max ℵ₀ #ι
  have hκ : ℵ₀ ≤ κ := le_max_left _ _
  let step (A : Set P) := A ∪ range (fun F : Finset A ↦ b (F.image Subtype.val)) ∪
    range (fun x : ι × A ↦ e x.1 x.2)
  have hstep (A : Set P) (hA : #A ≤ κ) : #(step A) ≤ κ := by
    have hf : #(Finset A) ≤ κ := (mk_le_of_surjective List.toFinset_surjective).trans
      ((mk_list_le_max A).trans (max_le hκ hA))
    have he : #(ι × A) ≤ κ := by
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' (show #ι ≤ κ from le_max_right _ _) hA).trans_eq (mul_eq_self hκ)
    exact (mk_union_le _ _).trans ((add_le_add
      ((mk_union_le _ _).trans ((add_le_add hA (mk_range_le.trans hf)).trans_eq
        (add_eq_self hκ))) (mk_range_le.trans he)).trans_eq (add_eq_self hκ))
  let p₀ := Classical.arbitrary P
  let A : ℕ → Set P := Nat.rec {p₀} (fun _ ↦ step)
  have hA (n : ℕ) : #↥(A n) ≤ κ := by
    induction n with
    | zero => exact (le_aleph0_iff_set_countable.2 (countable_singleton p₀)).trans hκ
    | succ n ih => exact hstep (A n) ih
  have hmon : Monotone A := monotone_nat_of_le_succ fun _ _ h ↦ Or.inl (Or.inl h)
  refine ⟨⋃ n, A n, ⟨p₀, mem_iUnion.2 ⟨0, mem_singleton p₀⟩⟩, ?_, ?_, ?_⟩
  · refine (mk_iUnion_le A).trans ?_
    rw [mk_nat]
    exact (mul_le_mul' hκ (ciSup_le' hA)).trans_eq (mul_eq_self hκ)
  · intro F hF
    obtain ⟨n, hn⟩ := hmon.directed_le.exists_mem_subset_of_finset_subset_biUnion hF
    let f (x : F) : A n := ⟨x.val, hn x.property⟩
    have eq : (F.attach.image f).image Subtype.val = F := by
      rw [Finset.image_image]
      exact Finset.attach_image_val
    exact mem_iUnion.2 ⟨n + 1, Or.inl (Or.inr ⟨F.attach.image f, congrArg b eq⟩)⟩
  · intro i p hp
    obtain ⟨n, hn⟩ := mem_iUnion.1 hp
    exact mem_iUnion.2 ⟨n + 1, Or.inr ⟨(i, ⟨p, hn⟩), rfl⟩⟩

variable [Preorder P] [Nonempty P]

/-- Simultaneously reflect the σ-centred cover and the cofinality requirements. -/
theorem suborder (hc : IsSigmaCentred P) (D : ι → Set P) (hd : ∀ i, IsCofinal (D i)) :
    ∃ S : Set P, S.Nonempty ∧ #S ≤ max ℵ₀ #ι ∧ IsSigmaCentred S ∧
      ∀ i, IsCofinal (Subtype.val ⁻¹' D i : Set S) := by
  classical
  have bound (F : Finset P) : ∃ p : P, (∃ q, ∀ x ∈ F, x ≤ q) → ∀ x ∈ F, x ≤ p := by
    by_cases h : ∃ q, ∀ x ∈ F, x ≤ q
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    exact ⟨Classical.arbitrary P, fun he ↦ (h he).elim⟩
  choose b hb using bound
  choose e he hle using fun i p ↦ hd i p
  obtain ⟨S, hne, hm, hbS, heS⟩ := closure_finite b e
  refine ⟨S, hne, hm, ?_, fun i p ↦ ⟨⟨e i p, heS i _ p.property⟩, he i p, hle i p⟩⟩
  obtain ⟨C, hC, hcent, hcov⟩ := hc
  refine ⟨(fun c ↦ (Subtype.val ⁻¹' c : Set S)) '' C, hC.image _, ?_, ?_⟩
  · rintro _ ⟨c, h, rfl⟩ F hF
    let G := F.image (Subtype.val : S → P)
    have hg (x : P) (hx : x ∈ G) : x ∈ S ∧ x ∈ c := by
      obtain ⟨y, hy, rfl⟩ := Finset.mem_image.1 hx
      exact ⟨y.property, hF hy⟩
    exact ⟨⟨b G, hbS G fun x hx ↦ (hg x hx).1⟩, fun x hx ↦
      hb G (hcent c h G fun y hy ↦ (hg y hy).2) _ (Finset.mem_image_of_mem _ hx)⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨c, h, hx⟩ := mem_sUnion.1 (show x.val ∈ ⋃₀ C from hcov.symm ▸ mem_univ x.val)
    exact mem_sUnion.2 ⟨_, mem_image_of_mem _ h, hx⟩

end TopologyByExample.SetTheory.Bell
