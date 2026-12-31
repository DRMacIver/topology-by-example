/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CohenRowTraces.Play
public import TopologyByExample.Theorems.HurewiczGroupable
import all TopologyByExample.Theorems.HurewiczGroupable

/-!
# Representatives for a countable family of open sets

Under the trace principle, Rothberger selection and boundedness of countable
covers rule out an ω₂-sequence escaping all earlier membership patterns.
Coding the finite sets of indices omitted by a term of the sequence gives the
rows to which the principle applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Cardinal Ordinal Set Filter

namespace TopologyByExample.CoverGames

open SelectionPrinciples SetTheory.CohenRowTraces

variable {X : Type*} [TopologicalSpace X]

private theorem no_escaping_sequence (ht : Traces) (hr : Wins .point .one .sequence X)
    (hb : BoundedCovers X) (hne : Nonempty X)
    (U : ℕ → Set X) (ho : ∀ j, IsOpen (U j)) (p : Index → X)
    (hp : ∀ x, ∃ γ, ∀ i > γ, ∃ j, x ∈ U j ∧ p i ∉ U j) : False := by
  classical
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat (Finset ℕ)
  let A (i : Index) := c '' {F : Finset ℕ | ∀ j ∈ F, p i ∉ U j}
  obtain ⟨L, hL, hcof, htest⟩ := ht A
  have hl : L.Nonempty := by
    by_contra hempty
    obtain ⟨i, hi⟩ := htest (fun _ ↦ ∅) (fun E hE ↦ (hempty ⟨E, hE⟩).elim)
    obtain ⟨j, -, hj⟩ := hi 0
    exact hj
  obtain ⟨E, rfl⟩ := hL.exists_eq_range hl
  have play (n : ℕ) := exists_cofinal_play hr hne U ho p hp
    {i | A i ⊆ E n} (hcof _ (mem_range_self n))
  choose y hy hmiss using play
  obtain ⟨b, hbound⟩ := hb (fun m j ↦ U (y m.unpair.1 j)) (fun _ _ ↦ ho _) (fun _ ↦ hy _)
  let F (m : ℕ) := (Finset.range (b m + 1)).image (y m.unpair.1)
  have hE (m : ℕ) : c (F m) ∈ E m.unpair.1 := by
    obtain ⟨i, hi, h⟩ := hmiss m.unpair.1 (b m + 1)
    apply hi
    refine ⟨F m, fun j hj ↦ ?_, rfl⟩
    obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hj
    exact h k (Finset.mem_range.mp hk)
  let W (k : ℕ) := (fun m ↦ c (F m)) '' Ici k
  obtain ⟨i, hi⟩ := htest W (by
    rintro _ ⟨n, rfl⟩ k
    refine ⟨_, ?_, mem_image_of_mem _ (show Nat.pair n k ∈ Ici k from Nat.right_le_pair _ _)⟩
    simpa only [Nat.unpair_pair] using hE (Nat.pair n k))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hbound (p i))
  obtain ⟨_, hA, m, hm, rfl⟩ := hi N
  obtain ⟨G, hG, he⟩ := hA
  obtain rfl : G = F m := hc he
  obtain ⟨j, hj, hu⟩ := hN m hm
  exact hG _ (Finset.mem_image_of_mem _ (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))) hu

/-- At most ℵ₁ points suffice to represent membership in a given countable family
of open sets. Every point lies in all the sets containing some representative. -/
theorem exists_open_representatives (h : Hypothesis) (hr : Wins .point .one .sequence X)
    (hb : BoundedCovers X) (hne : Nonempty X) (U : ℕ → Set X) (ho : ∀ j, IsOpen (U j)) :
    ∃ (I : Type) (p : I → X), #I ≤ ℵ₁ ∧
      ∀ x, ∃ i, ∀ j, p i ∈ U j → x ∈ U j := by
  classical
  have hi : #Index = ℵ_ 2 := by rw [mk_toType, card_omega]
  obtain ⟨e⟩ : Nonempty (Index ≃ Set ℕ) := Cardinal.eq.mp (by rw [hi, ← h.2.1]; simp)
  let f (x : X) := {j | x ∈ U j}
  let q (i : Index) := Function.invFun f (e i)
  have hq (x : X) : f (q (e.symm (f x))) = f x := by
    simp only [q, Equiv.apply_symm_apply]
    exact Function.invFun_eq (mem_range_self x)
  by_contra hn
  have bad (γ : Index) : ∃ x, ∀ i < γ, ∃ j, q i ∈ U j ∧ x ∉ U j := by
    by_contra! h'
    refine hn ⟨Iio γ, fun i ↦ q i.val, ?_, fun x ↦ ?_⟩
    · have hlt : #(Iio γ) < ℵ_ 2 :=
        (mk_Iio_lt γ (by rw [hi, type_toType, ord_aleph])).trans_eq hi
      apply Order.lt_succ_iff.mp
      rwa [succ_aleph, one_add_one_eq_two]
    obtain ⟨i, hi, hq'⟩ := h' x
    exact ⟨⟨i, hi⟩, hq'⟩
  choose p hp using bad
  refine no_escaping_sequence h.1 hr hb hne U ho p fun x ↦ ⟨e.symm (f x), fun i hi' ↦ ?_⟩
  obtain ⟨j, hj, hno⟩ := hp i _ hi'
  refine ⟨j, ?_, hno⟩
  change j ∈ f x
  rw [← hq x]
  exact hj

end TopologyByExample.CoverGames
