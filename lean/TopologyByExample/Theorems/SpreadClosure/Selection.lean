/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LayerSelection

/-!
# Simultaneous labellings of compact extremally disconnected spaces

An infinite compact Hausdorff extremally disconnected space of
size two to the continuum can be partitioned into as many layers
as it has points. Every infinite set accumulates in every layer.
Use the large accumulation sets from LayerSelection together with
the fresh-point recursion for Novák spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

/-- Choose distinct representatives for a family of full-sized sets. -/
theorem representatives {X I : Type} [Infinite X] (hi : #I ≤ #X)
    (A : I → Set X) (ha : ∀ i, #X ≤ #(A i)) :
    ∃ e : I ↪ X, ∀ i, e i ∈ A i := by
  let J := NovakRecursion.Index #X
  have hj : #I ≤ #J := hi.trans_eq (mk_ord_toType #X).symm
  let j : I ↪ J := hj.some
  let C := Function.extend j A (fun _ ↦ univ)
  have he (i : I) : C (j i) = A i := j.injective.extend_apply _ _ _
  have hc (k : J) : #X ≤ #(C k) := by
    by_cases h : ∃ i, j i = k
    · obtain ⟨i,rfl⟩ := h
      rw [he]
      exact ha i
    simp [C,h]
  let e := NovakRecursion.points #X (aleph0_le_mk X) id C hc
  have hi : Injective e := NovakRecursion.points_injective _ _ _ _ _
  refine ⟨⟨e ∘ j,hi.comp j.injective⟩,fun i ↦ ?_⟩
  rw [← he i]
  exact (NovakRecursion.points_spec #X (aleph0_le_mk X) id C hc (j i)).1

variable {K P : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [ExtremallyDisconnected K] [Infinite K]

/-- Every infinite set accumulates in every fibre of one labelling. -/
theorem spread_labels [Nonempty P] (hk : #K = 2 ^ 𝔠) (hp : #P ≤ #K) :
    ∃ ℓ : K → P, Spread ℓ := by
  let I := (ℕ ↪ K) × P
  have hm : #(ℕ ↪ K) ≤ #K := by
    refine (mk_le_of_injective (f := fun s : ℕ ↪ K ↦ (s : ℕ → K))
      (fun _ _ h ↦ Embedding.ext (congrFun h))).trans_eq ?_
    rw [mk_arrow,hk,mk_nat,lift_id,lift_id,← power_mul,continuum_mul_aleph0]
  have hi : #I ≤ #K := by
    change #((ℕ ↪ K) × P) ≤ _
    rw [mk_prod,lift_id,lift_id]
    exact (mul_le_mul' hm hp).trans_eq (mul_eq_self (aleph0_le_mk K))
  let A (i : I) := {x : K | AccPt x (𝓟 (range i.1))}
  obtain ⟨e,he⟩ := representatives hi A fun i ↦ hk.trans_le
    (LayerSelection.two_pow_le_accPt (infinite_range_of_injective i.1.injective))
  let ℓ := Function.extend e Prod.snd (fun _ ↦ Classical.arbitrary P)
  refine ⟨ℓ,⟨fun S hs p ↦ ?_⟩⟩
  let s : ℕ ↪ K := (hs.natEmbedding S).trans (Embedding.subtype fun x ↦ x ∈ S)
  have hm : range s ⊆ S := by
    rintro _ ⟨n,rfl⟩
    exact (hs.natEmbedding S n).property
  exact ⟨e (s,p),e.injective.extend_apply _ _ _,
    (show AccPt (e (s,p)) (𝓟 (range s)) from he (s,p)).mono (principal_mono.mpr hm)⟩

end TopologyByExample.SpreadClosure
