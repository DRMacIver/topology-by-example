/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.Cofinality
public import TopologyByExample.Forcing.TreePoset.Iso
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Isomorphic models with separated indices

Choose the models and the two indices in the original universe by
the continuum hypothesis. Each index is a limit of uncountable
cofinality since a countable cofinal set in a model would fix the
index under the isomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePairing

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration

variable {Λ : Layout M} {κ : ZFSet.{u}}

/-- The two isomorphic models and the corresponding separated indices. -/
structure Pair (V : Set ZFSet.{u}) [TransitiveModel V] (θ K N h i j : ZFSet.{u}) : Prop where
  iso : IsoPair V θ K N h
  fixed : ∀ x ∈ K, x ∈ N → apply h x = x
  first : i ∈ aleph2In V
  second : j ∈ aleph2In V
  lt : i ∈ j
  left : i ∈ K
  right : j ∈ N
  map : apply h i = j
  init : ∀ x, (x ∈ K ∧ x ∈ i) ↔ (x ∈ N ∧ x ∈ j)
  below : ∀ x ∈ K, x ∈ aleph2In V → x ∈ j

/-- All countably many parameters may be included in both models. -/
theorem exists_pair (hc : CHIn V) (hx : X ∈ V) (hs : IsCountableIn V X) :
    ∃ θ K N h i j, Pair V θ K N h i j ∧ X ⊆ K ∧ X ⊆ N ∧
      aleph2In V ∈ K ∧ aleph2In V ∈ N := by
  have hm := aleph2In_mem (M := V)
  have hb := insert_mem hm hx
  obtain ⟨θ, ht, hr, hh, hv⟩ := exists_regular_uncountable_cardinal_with hb
  have hu := heredCardLtIn_isTransitive ht hr.1
  have hv' := hu _ hv (ZFSet.mem_insert _ _)
  obtain ⟨i, hi, j, hj, hij, K, -, N, -, h, hm', hk, hn, h₁, h₂, hi', hj', he,
    h₃, hf, hin, hl⟩ := exists_isomorphic_submodels_of_ch hc ht hb
      (fun _ hy ↦ hu _ hv hy) (isCountableIn_insert hm hx hs)
      ⟨_, ZFSet.mem_insert _ _⟩ (fun _ hy ↦ hu _ hv' hy)
  exact ⟨_, _, _, _, _, _, ⟨⟨ht, hr, hh, hk, hn, hm', he⟩, hf, hi, hj, hij, hi', hj',
    h₃, hin, hl⟩, fun _ hy ↦ h₁ (ZFSet.mem_insert_of_mem _ hy),
    fun _ hy ↦ h₂ (ZFSet.mem_insert_of_mem _ hy), h₁ (ZFSet.mem_insert _ _),
    h₂ (ZFSet.mem_insert _ _)⟩

namespace Pair

variable (H₀ : Pair V θ K N h i j)
include H₀

/-- Every ordinal of the first model below its index belongs to both models. -/
theorem same (hx : x ∈ K) (hi : x ∈ i) : x ∈ N := ((H₀.init x).mp ⟨hx, hi⟩).1

/-- Any common cut below the second uncountable cardinal precedes the first index. -/
theorem common (hx : x ∈ K) (hy : x ∈ N) (hκ : x ∈ aleph2In V) : x ∈ i :=
  ((H₀.init x).mpr ⟨hy, H₀.below x hx hκ⟩).2

/-- Initial segments of the models at either separated index agree. -/
theorem equal : K ∩ i = N ∩ j :=
  ZFSet.ext fun x ↦ ZFSet.mem_inter.trans ((H₀.init x).trans ZFSet.mem_inter.symm)

/-- Initial segments also agree at common cuts. -/
theorem same_below (ha : a ∈ K) (hb : a ∈ N) (hκ : a ∈ aleph2In V) :
    K ∩ a = N ∩ a := by
  have ho := isOrdinal_aleph2In (M := V)
  ext x
  rw [ZFSet.mem_inter, ZFSet.mem_inter]
  exact ⟨fun h ↦ ⟨H₀.same h.1 ((ho.mem H₀.first).mem_trans h.2 (H₀.common ha hb hκ)), h.2⟩,
    fun h ↦ ⟨((H₀.init _).mpr ⟨h.1,
      (ho.mem H₀.second).mem_trans h.2 (H₀.below _ ha hκ)⟩).1, h.2⟩⟩

/-- A countable element of the first model below the index is fixed pointwise. -/
theorem fixed_set (hx : x ∈ K) (hc : IsCountableIn V x) (hs : x ⊆ i) : apply h x = x := by
  have hK := H₀.iso.model₁.countable_subset hx hc
  have he (y) (hy : y ∈ x) := H₀.fixed y (hK hy) (H₀.same (hK hy) (hs hy))
  ext y
  rw [H₀.iso.mem_image hx hc]
  exact ⟨fun ⟨z, hz, he'⟩ ↦ he'.symm ▸ (he z hz).symm ▸ hz, fun hy ↦ ⟨y, hy, he _ hy⟩⟩

/-- The first index has no countable cofinal subset. -/
theorem long : ¬Short V i := by
  intro hs
  obtain ⟨x, hx, hi, hc, he⟩ :=
    short_in H₀.iso.model₁ H₀.left hs
  have h' : apply h i = ZFSet.sUnion (apply h x) :=
    (H₀.iso.transfer_list (PureDelta0.isSUnion 1 0) [i, x]
      (by simp [H₀.left, hx]) hx).mp he
  rw [H₀.map, H₀.fixed_set hx hc hi, ← he] at h'
  exact ZFSet.mem_irrefl _ (h' ▸ H₀.lt)

/-- The first index is a nonzero limit. -/
theorem limit : Limit i := by
  rcases CaptureStages.split (isOrdinal_aleph2In.mem H₀.first) with he | ⟨k, he, -⟩ | hl
  · have hv : ∅ ∈ N := elemSubmodel_empty_mem H₀.iso.mem H₀.iso.regular H₀.iso.omega
      H₀.iso.right.2.2 ⟨_, H₀.right⟩
    have hi := H₀.fixed i H₀.left (he.symm ▸ hv)
    exact (ZFSet.mem_irrefl _ (hi ▸ H₀.map ▸ H₀.lt)).elim
  · have hk := (isOrdinal_aleph2In.mem H₀.first).mem
      (show k ∈ i by rw [he]; exact ZFSet.mem_insert _ _)
    have hki : k ∈ i := by rw [he]; exact ZFSet.mem_insert _ _
    have hkm : k ∈ K := by
      rw [← CaptureStages.previous hk, ← he]
      exact H₀.iso.model₁.sUnion_mem H₀.left
    have hv : apply h i = insert (apply h k) (apply h k) :=
      (H₀.iso.transfer_list (PureDelta0.isSucc 1 0) [i, k]
        (by simp [H₀.left, hkm]) hkm).mp he
    rw [H₀.map, H₀.fixed _ hkm (H₀.same hkm hki), ← he] at hv
    exact (ZFSet.mem_irrefl _ (hv ▸ H₀.lt)).elim
  exact hl

end Pair

end TopologyByExample.Forcing.CapturePairing
