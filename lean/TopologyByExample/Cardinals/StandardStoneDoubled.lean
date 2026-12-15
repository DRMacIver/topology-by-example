/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneTrace
public import TopologyByExample.Cardinals.StandardStoneUniform
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Two Cantor copies attached to an ultrafilter

For every duplicate choose a basic neighbourhood missing its corresponding
base point. Any one basic neighbourhood works for only countably many
duplicates. Combining the basic neighbourhood with a Cantor basic open
therefore gives an injection from the Cantor set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace Doubled

open Filter TopologicalSpace

/-- The Cantor set used by the two layers. -/
abbrev C := ℕ → Bool

theorem mk_c : #C = 𝔠 := by
  rw [show C = (ℕ → Bool) from rfl, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0]

theorem c_basis : ∃ B : Set (Set C), IsTopologicalBasis B ∧ #B ≤ ℵ₀ :=
  (weight_le_iff le_rfl).mp (weight_eq_aleph0_iff.mpr inferInstance).le

/-- A local base in which the open members are indexed by a small set. -/
def HasBase (X : Type) [TopologicalSpace X] (x : X) (κ : Cardinal.{0}) : Prop :=
  ∃ B : Set (Set X), (∀ b ∈ B, IsOpen b ∧ x ∈ b) ∧
    (∀ U, IsOpen U → x ∈ U → ∃ b ∈ B, b ⊆ U) ∧ #B ≤ κ

/-- The local data of the two doubled Cantor examples. -/
structure Diagram (X I : Type) [TopologicalSpace X] (p : Ultrafilter I) where
  /-- The ultrafilter copy. -/
  d : I → X
  /-- The base Cantor copy. -/
  b : C → X
  /-- The duplicate Cantor copy. -/
  t : C → X
  /-- Other points form a countable set with countable local bases. -/
  R : Set X
  small : R.Countable
  extra : ∀ x ∈ R, HasBase X x ℵ₀
  cover : ∀ x, x ∈ R ∨ x ∈ range d ∨ x ∈ range b ∨ x ∈ range t
  hi : Function.Injective d
  bi : Function.Injective b
  ti : Function.Injective t
  ne : ∀ z, b z ≠ t z
  open_d : ∀ A ∈ p, IsOpen (d '' A)
  mem_d : ∀ U : Set X, IsOpen U → (∃ i, d i ∈ U) → d ⁻¹' U ∈ p
  open_b : IsOpenMap b
  cont_b : Continuous b
  mem_t : ∀ U : Set X, IsOpen U → ∀ z, t z ∈ U →
    ∃ V : Set C, IsOpen V ∧ z ∈ V ∧ t '' V ⊆ U ∧ b '' (V \ {z}) ⊆ U ∧ d ⁻¹' U ∈ p
  open_t : ∀ A ∈ p, ∀ V : Set C, IsOpen V → ∀ z,
    IsOpen (d '' A ∪ t '' V ∪ b '' (V \ {z}))

variable {X I : Type} [TopologicalSpace X] {p : Ultrafilter I}

namespace Diagram

variable (s : Diagram X I p)

include s in
theorem size (hi : #I ≤ 𝔠) : #X = 𝔠 := by
  refine le_antisymm ?_ (mk_c.ge.trans (mk_le_of_injective s.bi))
  have hs : Set.univ ⊆ s.R ∪ (range s.d ∪ (range s.b ∪ range s.t)) := fun x _ ↦ s.cover x
  have hu (A B : Set X) (ha : #A ≤ 𝔠) (hb : #B ≤ 𝔠) : #↥(A ∪ B) ≤ 𝔠 :=
    (mk_union_le _ _).trans ((add_le_add ha hb).trans_eq (add_eq_self aleph0_le_continuum))
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hs).trans (hu _ _
    ((le_aleph0_iff_set_countable.mpr s.small).trans aleph0_le_continuum)
    (hu _ _ (mk_range_le.trans hi) (hu _ _ (mk_range_le.trans_eq mk_c)
      (mk_range_le.trans_eq mk_c))))

include s in
theorem continuum_le_weight [T1Space X] : 𝔠 ≤ weight X := by
  obtain ⟨B, hb, hc⟩ := c_basis
  obtain ⟨W, hw, hs⟩ := exists_basis_mk_le_weight X
  have he (z : C) : ∃ w : W, ∃ v : B, z ∈ v.val ∧ s.b z ∉ w.val ∧
      s.b '' (v.val \ {z}) ⊆ w.val := by
    obtain ⟨w, hm, hz, hsub⟩ := hw.exists_subset_of_mem_open
      (show s.t z ∈ ({s.b z}ᶜ : Set X) from (s.ne z).symm) isClosed_singleton.isOpen_compl
    obtain ⟨V, hv, hx, -, hp, -⟩ := s.mem_t _ (hw.isOpen hm) z hz
    obtain ⟨v, hbv, hxv, hV⟩ := hb.exists_subset_of_mem_open hx hv
    exact ⟨⟨w, hm⟩, ⟨v, hbv⟩, hxv, fun h ↦ hsub h rfl,
      (image_mono (sdiff_subset_sdiff hV Subset.rfl)).trans hp⟩
  choose w v hz hn hsub using he
  have hf : Function.Injective (fun z ↦ (w z, v z)) := by
    intro y z h
    have hw : w y = w z := congrArg Prod.fst h
    have hv : v y = v z := congrArg Prod.snd h
    by_contra hne
    exact hn y (hw.symm ▸ hsub z (mem_image_of_mem _ ⟨hv ▸ hz y, hne⟩))
  refine mk_c.ge.trans ((mk_le_of_injective hf).trans ?_)
  rw [mk_prod, lift_id, lift_id]
  have hk := aleph0_le_weight X
  exact (mul_le_mul' hs (hc.trans hk)).trans_eq (mul_eq_self hk)

include s in
theorem piCharacter [Nonempty I] (hp : (p : Filter I) ≤ cofinite) :
    ultraCharacter p ≤ Cardinals.piCharacter X := by
  apply ultraCharacter_le_piCharacter_of_trace hp s.hi s.open_d
  intro V ho hn hsub
  obtain ⟨x, hx⟩ := hn
  obtain ⟨i, rfl⟩ := hsub hx
  exact s.mem_d _ ho ⟨i, hx⟩

include s in
theorem networkWeight (hi : ℵ₀ ≤ #I) : Cardinals.networkWeight X ≤ #I := by
  obtain ⟨B, hb, hc⟩ := c_basis
  let N := (fun x ↦ ({x} : Set X)) '' (s.R ∪ range s.d) ∪
    (Set.image s.b '' B ∪ Set.image s.t '' B)
  rw [networkWeight_le_iff hi]
  refine ⟨N, ?_, ?_⟩
  · intro x U ho hx
    rcases s.cover x with h | h | ⟨z, rfl⟩ | ⟨z, rfl⟩
    · exact ⟨_, Or.inl (mem_image_of_mem _ (Or.inl h)), mem_singleton x,
        singleton_subset_iff.mpr hx⟩
    · exact ⟨_, Or.inl (mem_image_of_mem _ (Or.inr h)), mem_singleton x,
        singleton_subset_iff.mpr hx⟩
    · obtain ⟨v, hm, hz, hv⟩ := hb.exists_subset_of_mem_open
        (show z ∈ s.b ⁻¹' U from hx) (ho.preimage s.cont_b)
      exact ⟨_, Or.inr (Or.inl (mem_image_of_mem _ hm)), mem_image_of_mem _ hz,
        image_subset_iff.mpr hv⟩
    obtain ⟨V, hv, hz, hs, -, -⟩ := s.mem_t _ ho z hx
    obtain ⟨v, hm, hz, hv⟩ := hb.exists_subset_of_mem_open hz hv
    exact ⟨_, Or.inr (Or.inr (mem_image_of_mem _ hm)), mem_image_of_mem _ hz,
      (image_mono hv).trans hs⟩
  have hu (A B : Set (Set X)) (ha : #A ≤ #I) (hb : #B ≤ #I) : #↥(A ∪ B) ≤ #I :=
    (mk_union_le _ _).trans ((add_le_add ha hb).trans_eq (add_eq_self hi))
  refine hu _ _ (mk_image_le.trans ?_) (hu _ _ (mk_image_le.trans (hc.trans hi))
    (mk_image_le.trans (hc.trans hi)))
  exact (mk_union_le _ _).trans ((add_le_add
    ((le_aleph0_iff_set_countable.mpr s.small).trans hi) mk_range_le).trans_eq (add_eq_self hi))

end Diagram

end Doubled

end TopologyByExample.Cardinals.Standard
