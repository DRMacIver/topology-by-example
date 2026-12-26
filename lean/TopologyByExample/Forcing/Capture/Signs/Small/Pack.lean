/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Core

/-!
# Coding finite sets by hereditarily finite sets

The direct image of a finite set along an injection retains both containment
and cardinal inequalities. We use von Neumann ordinals for numerical indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

variable {α : Type*} {f : α → ZFSet.{u}} {s t : Finset α} {a : α} {x : ZFSet.{u}} {n : ℕ}

/-- The set of codes of a finite collection. -/
def pack (f : α → ZFSet.{u}) (s : Finset α) : ZFSet.{u} :=
  ZFSet.range (fun i : s ↦ f i.val)

theorem mem_pack : x ∈ pack f s ↔ ∃ a ∈ s, f a = x := by
  simp [pack]

theorem mem_pack_of_mem (f : α → ZFSet.{u}) (ha : a ∈ s) : f a ∈ pack f s :=
  mem_pack.mpr ⟨a, ha, rfl⟩

theorem mem_pack_iff (h : Function.Injective f) : f a ∈ pack f s ↔ a ∈ s :=
  ⟨fun ha ↦ by
    obtain ⟨b, hb, he⟩ := mem_pack.mp ha
    exact h he ▸ hb, mem_pack_of_mem f⟩

theorem pack_toSet (f : α → ZFSet.{u}) (s : Finset α) :
    {x | x ∈ pack f s} = f '' (s : Set α) := Set.ext fun _ ↦ mem_pack

theorem pack_finite (f : α → ZFSet.{u}) (s : Finset α) : {x | x ∈ pack f s}.Finite :=
  (pack_toSet f s).symm ▸ s.finite_toSet.image f

theorem pack_size (h : Function.Injective f) (s : Finset α) : size (pack f s) = s.card := by
  rw [size, pack_toSet, h.encard_image, Set.encard_coe_eq_coe_finsetCard]

theorem pack_mono (f : α → ZFSet.{u}) (h : s ⊆ t) : pack f s ⊆ pack f t := by
  intro x hx
  obtain ⟨a, ha, rfl⟩ := mem_pack.mp hx
  exact mem_pack_of_mem f (h ha)

theorem pack_subset (h : Function.Injective f) : pack f s ⊆ pack f t ↔ s ⊆ t :=
  ⟨fun hs _ ha ↦ (mem_pack_iff h).mp (hs (mem_pack_of_mem f ha)), pack_mono f⟩

theorem pack_inj (h : Function.Injective f) : Function.Injective (pack f) := by
  intro s t he
  exact Finset.Subset.antisymm ((pack_subset h).mp (by rw [he]))
    ((pack_subset h).mp (by rw [he]))

theorem subset_pack (hc : x ⊆ pack f s) : ∃ t ⊆ s, pack f t = x := by
  classical
  refine ⟨_, Finset.filter_subset (fun a ↦ f a ∈ x) s, ZFSet.ext fun y ↦ ?_⟩
  rw [mem_pack]
  constructor
  · rintro ⟨a, ha, rfl⟩
    exact (Finset.mem_filter.mp ha).2
  intro hy
  obtain ⟨a, ha, rfl⟩ := mem_pack.mp (hc hy)
  exact ⟨_, Finset.mem_filter.mpr ⟨ha, hy⟩, rfl⟩

@[simp] theorem pack_empty (f : α → ZFSet.{u}) : pack f ∅ = ∅ := by
  ext; simp [mem_pack]

theorem pack_nonempty : (∃ x, x ∈ pack f s) ↔ s.Nonempty := by
  simp only [mem_pack]
  exact ⟨fun ⟨_, a, ha, _⟩ ↦ ⟨a, ha⟩, fun ⟨a, ha⟩ ↦ ⟨_, a, ha, rfl⟩⟩

theorem pack_in (hf : ∀ a ∈ s, f a ∈ V) : pack f s ∈ V := by
  obtain ⟨A, hA, he⟩ := finite_mem (V := V) (pack_finite f s) (by
    intro x hx
    obtain ⟨a, ha, rfl⟩ := mem_pack.mp hx
    exact hf a ha)
  exact (show A = pack f s from ZFSet.ext he) ▸ hA

theorem pack_mem (h : Domain S) (hf : ∀ a ∈ s, f a ∈ S) : pack f s ∈ S := by
  refine h.finite (pack_finite f s) fun x hx ↦ ?_
  obtain ⟨a, ha, rfl⟩ := mem_pack.mp hx
  exact hf a ha

/-- The code of one position. -/
def pos (a : Fin n) : ZFSet.{u} := zfNat a.val

theorem pos_inj : Function.Injective (pos.{u} (n := n)) :=
  fun _ _ h ↦ Fin.ext (PartitionForcing.zfNat_injective h)

theorem pos_mem (a : Fin n) : pos.{u} a ∈ zfNat n := zfNat_mem_iff.mpr a.isLt

theorem pos_omega (a : Fin n) : pos.{u} a ∈ ZFSet.omega := zfNat_mem_omega _

theorem mem_pos : x ∈ zfNat n ↔ ∃ a : Fin n, pos a = x := by
  constructor
  · intro hx
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
    exact ⟨⟨k, zfNat_mem_iff.mp hx⟩, rfl⟩
  · rintro ⟨a, rfl⟩
    exact pos_mem a

theorem pack_univ (n : ℕ) : pack pos.{u} (Finset.univ : Finset (Fin n)) = zfNat n := by
  ext; simp [mem_pack, mem_pos]

theorem pack_sub (s : Finset (Fin n)) : pack pos.{u} s ⊆ zfNat n := by
  rw [← pack_univ]
  exact pack_mono pos (Finset.subset_univ _)

theorem subset_pos (hc : x ⊆ zfNat n) : ∃ t : Finset (Fin n), pack pos t = x := by
  rw [← pack_univ] at hc
  obtain ⟨t, _, ht⟩ := subset_pack hc
  exact ⟨t, ht⟩

theorem pack_pos_in (s : Finset (Fin n)) : pack pos s ∈ V :=
  pack_in fun i _ ↦ trans omega_mem (pos_omega i)

end TopologyByExample.Forcing.CaptureSmall
