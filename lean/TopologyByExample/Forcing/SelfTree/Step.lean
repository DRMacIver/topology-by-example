/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.SelfTree.Limit
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Requirements on a level of the tree

At a nonzero limit, a diamond guess predense in the previous levels must be met
by each member of the new level. At any height closed under successors we require
projection and lifting within the level. At successors we take all immediate
extensions, and at zero just the empty sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SelfTree

open TransitiveModel SouslinPair


variable {M : Set ZFSet.{u}} [TransitiveModel M] {α β γ δ P Q D S X Y A : ZFSet.{u}}
  {x y t z s r q p a b v w : ZFSet.{u}}
variable {e L : ZFSet.{u}}

/-- A node whose code was guessed. -/
@[expose] def Marked (D e α a : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ apply D α, ZFSet.pair a ξ ∈ e

/-- The structural requirements on the new level `L` above the tree `P`. -/
@[expose] def Shape (M : Set ZFSet.{u}) [TransitiveModel M] (α P L : ZFSet.{u}) : Prop :=
  IsCountableIn M L ∧ L ≠ ∅ ∧
  (∀ b ∈ L, Bin α b ∧ (∀ β ∈ α, ∃ t ∈ P, Bin β t ∧ t ⊆ b) ∧
    ∀ p ∈ P, ∃ c ∈ L, c = patch p b) ∧
  (∀ β ∈ α, α = insert β β → ∀ t ∈ P, Bin β t → ∀ a ∈ zfNat.{u} 2,
    insert (ZFSet.pair β a) t ∈ L) ∧
  ((∀ β ∈ α, insert β β ∈ α) →
    (∀ b ∈ L, ∃ c ∈ L, Reads M c b) ∧
    ∀ b ∈ L, ∀ q ∈ P, ∀ a ∈ P, Reads M a q → a ⊆ b → ∃ c ∈ L, q ⊆ c ∧ Reads M b c)

/-- The sealing requirement. -/
@[expose] def Seal (D e α P L : ZFSet.{u}) : Prop :=
  α ≠ ∅ → (∀ β ∈ α, insert β β ∈ α) →
  (∀ x ∈ P, ∃ a ∈ P, Marked D e α a ∧ (a ⊆ x ∨ x ⊆ a)) →
    ∀ b ∈ L, ∃ a ∈ P, Marked D e α a ∧ a ⊆ b

/-- One step with the given diamond guess. -/
@[expose] def Step (M : Set ZFSet.{u}) [TransitiveModel M] (D e α P L : ZFSet.{u}) : Prop :=
  Shape M α P L ∧ Seal D e α P L

/-- The step is definable. -/
theorem definable_step (hD : D ∈ M) (he : e ∈ M) :
    Definable3 M (Step M D e) := by
  have hb := definable_bin (M := M)
  have hp := definable_patch (M := M)
  have hr := definable_reads (M := M)
  have hc := definable1_isCountableIn (M := M)
  have h₁ : Definable3 M (Shape M) := by unfold Shape; zfdef [hb, hp, hr, hc]
  have h₂ : Definable3 M (Seal D e) := by unfold Seal Marked; zfdef
  exact h₁.and h₂

/-- The zero level. -/
theorem step_zero (D e : ZFSet.{u}) :
    ∃ L ∈ M, Step M D e ∅ ∅ L := by
  have he₀ := empty_mem M
  have h : ∀ b ∈ ({∅} : ZFSet.{u}), b = ∅ := fun _ hb ↦ ZFSet.mem_singleton.mp hb
  refine ⟨_, singleton_mem he₀, ⟨isCountableIn_singleton he₀, ?_, fun b hb ↦ ?_,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ ↦ ⟨fun b hb ↦ ?_,
      fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩, fun h ↦ (h rfl).elim⟩
  · exact fun hn ↦ ZFSet.notMem_empty _ (hn ▸ (ZFSet.mem_singleton.mpr rfl :
      (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u})))
  · exact ⟨h b hb ▸ empty_bin, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  exact ⟨∅, ZFSet.mem_singleton.mpr rfl, (h b hb).symm ▸ empty_reads⟩

/-- A level at a nonzero limit, sealing the guessed nodes if they are predense. -/
theorem Lower.step (H : Lower M δ P) (hD : D ∈ M) (he : e ∈ M) :
    ∃ L ∈ M, Step M D e δ P L := by
  have hδ := trans aleph1In_mem H.ht
  have hP := H.mem
  let A := ZFSet.sep (fun x ↦ ∃ a ∈ P, Marked D e δ a ∧ a ⊆ x) P
  have hA : A ∈ M := sep_mem_of_definable (by unfold Marked; zfdef) hP
  obtain ⟨𝒟, T, hd⟩ : ∃ 𝒟, Tests M P 𝒟 ∧ (DenseIn P A → A ∈ 𝒟) := by
    by_cases hd : DenseIn P A
    · obtain ⟨𝒟, T, ha⟩ := H.exists_tests hA hd
      exact ⟨𝒟, T, fun _ ↦ ha⟩
    obtain ⟨𝒟, T, -⟩ := H.exists_tests hP ⟨subset_rfl, fun p hp ↦ ⟨p, hp, subset_rfl⟩⟩
    exact ⟨𝒟, T, fun h ↦ (hd h).elim⟩
  obtain ⟨L, hL, hc, ⟨b, hb⟩, hg, hp, hr, hl⟩ := H.level T
  refine ⟨L, hL, ⟨hc, fun he ↦ ZFSet.notMem_empty _ (he ▸ hb), fun x hx ↦
    ⟨(hg x hx).1, (hg x hx).2.1, fun p h ↦ ⟨_, hp _ hx _ h, rfl⟩⟩,
    fun β hβ he ↦ ?_, fun _ ↦ ⟨hr, hl⟩⟩, fun _ _ h x hx ↦ ?_⟩
  · have h' := H.lim.2.2 β hβ
    rw [he] at h'
    exact (ZFSet.mem_irrefl _ h').elim
  have hd' : DenseIn P A := by
    refine ⟨ZFSet.sep_subset, fun q hq ↦ ?_⟩
    obtain ⟨a, ha, hm, hs | hs⟩ := h _ hq
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, a, ha, hm, hs⟩, subset_rfl⟩
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, a, ha, hm, subset_rfl⟩, hs⟩
  obtain ⟨q, hq, hqx⟩ := (hg x hx).2.2 A (hd hd')
  obtain ⟨-, a, ha, hm, hs⟩ := ZFSet.mem_sep.mp hq
  exact ⟨a, ha, hm, hs.trans hqx⟩

end TopologyByExample.Forcing.SelfTree
