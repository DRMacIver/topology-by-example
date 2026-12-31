/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Geometric

/-!
# Connected halves from a two-colouring

If a connected closed set is split into closed pieces meeting in a
nonempty connected seam, each piece is itself connected. A locally
constant colouring off the seam produces two such closed pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {A B C : Set X}

theorem joined_half (ha : IsClosed A) (hb : IsClosed B) (hs : IsConnected (A ∪ B))
    (hc : IsConnected (A ∩ B)) : IsConnected A := by
  refine ⟨hc.nonempty.mono inter_subset_left, isPreconnected_closed_iff.mpr ?_⟩
  have aux (U V : Set X) (hu : IsClosed U) (hv : IsClosed V) (ha' : A ⊆ U ∪ V)
      (hx : (A ∩ U).Nonempty) (hy : (A ∩ V).Nonempty) (hn : ¬(A ∩ B ∩ V).Nonempty) :
      (A ∩ (U ∩ V)).Nonempty := by
    have ht : A ∪ B ⊆ (A ∩ U ∪ B) ∪ (A ∩ V) := by grind
    obtain ⟨x, -, h₁, h₂⟩ := isPreconnected_closed_iff.mp hs.isPreconnected _ _
      ((ha.inter hu).union hb) (ha.inter hv) ht
      (hx.mono (by grind)) (hy.mono (by grind))
    rcases h₁ with h₁ | h₁
    · exact ⟨x, h₁.1, h₁.2, h₂.2⟩
    exact (hn ⟨x, ⟨h₂.1, h₁⟩, h₂.2⟩).elim
  intro U V hu hv h' hx hy
  by_cases h₁ : (A ∩ B ∩ U).Nonempty
  · by_cases h₂ : (A ∩ B ∩ V).Nonempty
    · exact (isPreconnected_closed_iff.mp hc.isPreconnected U V hu hv
        (inter_subset_left.trans h') h₁ h₂).mono (by grind)
    exact aux U V hu hv h' hx hy h₂
  rw [inter_comm U V]
  exact aux V U hv hu (by rwa [union_comm]) hy hx h₁

/-- Two compact connected halves meeting along the common part. -/
structure Split (S C A B : Set X) : Prop where
  left : IsCompact A
  right : IsCompact B
  left_connected : IsConnected A
  right_connected : IsConnected B
  union : A ∪ B = S
  inter : A ∩ B = C

theorem Split.swap (h : Split S C A B) : Split S C B A :=
  ⟨h.right, h.left, h.right_connected, h.left_connected, (union_comm ..).trans h.union,
    (inter_comm ..).trans h.inter⟩

theorem Split.subset (h : Split S C A B) : A ⊆ S := h.union ▸ subset_union_left

theorem Split.into (h : Split S C A B) : C ⊆ A := h.inter ▸ inter_subset_left

theorem Split.away (h : Split S C A B) (hx : x ∈ A) (hn : x ∉ C) :
    ∀ᶠ y in 𝓝 x, y ∈ S ↔ y ∈ A := by
  have hb : x ∉ B := fun h' ↦ hn (h.inter ▸ ⟨hx, h'⟩)
  filter_upwards [h.right.isClosed.isOpen_compl.mem_nhds hb] with y hy
  rw [← h.union, mem_union, or_iff_left hy]

/-- The prescribed side of a cut on a neighbourhood of its seam. -/
def Beside (S C V A : Set X) : Prop :=
  ∀ x ∈ C, ∀ᶠ y in 𝓝 x, y ∈ A ↔ y ∈ S ∧ y ∈ V

theorem halves (hs : IsCompact S) (hj : IsConnected S) (hc : IsCompact C)
    (hk : IsConnected C) (ht : C ⊆ S) {V : Set X} (hv : C ⊆ V)
    (p : X → Bit) (hl : ∀ x ∈ S, x ∉ C → ∀ᶠ y in 𝓝 x, y ∈ S → p y = p x)
    (hn : ∀ x ∈ C, ∀ᶠ y in 𝓝 x, y ∈ S → (p y = 1 ↔ y ∈ V)) :
    ∃ A B, Split S C A B ∧ Beside S C V A ∧ Beside S C (C ∪ Vᶜ) B := by
  let F (t : Bit) := {x | x ∈ S ∧ (x ∈ C ∨ p x = t)}
  have he (x : X) (t : Bit) : x ∈ F t ↔ x ∈ S ∧ (x ∈ C ∨ p x = t) := Iff.rfl
  have hf (t : Bit) : IsCompact (F t) := by
    refine hs.of_isClosed_subset ?_ (fun _ hx ↦ hx.1)
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    by_cases h' : x ∈ S
    · have ha : x ∉ C := fun hz ↦ hx ⟨h', .inl hz⟩
      filter_upwards [hl _ h' ha, hc.isClosed.isOpen_compl.mem_nhds ha] with y hy hy'
      rintro ⟨hy'', hb | hb⟩
      · exact hy' hb
      exact hx ⟨h', .inr ((hy hy'').symm.trans hb)⟩
    exact mem_of_superset (hs.isClosed.isOpen_compl.mem_nhds h') fun _ hy hz ↦ hy hz.1
  have hbit : ∀ b : Bit, b = 0 ∨ b = 1 := by decide
  have hu : F 1 ∪ F 0 = S := by ext x; rw [mem_union, he, he]; have := hbit (p x); grind
  have hi : F 1 ∩ F 0 = C := by ext x; rw [mem_inter_iff, he, he]; grind
  have ha := joined_half (hf 1).isClosed (hf 0).isClosed (hu.symm ▸ hj) (hi.symm ▸ hk)
  have hb := joined_half (hf 0).isClosed (hf 1).isClosed
    (by rwa [union_comm, hu]) (by rwa [inter_comm, hi])
  refine ⟨_, _, ⟨hf 1, hf 0, ha, hb, hu, hi⟩, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · filter_upwards [hn x hx] with y hy
    rw [he]
    grind
  filter_upwards [hn x hx] with y hy
  rw [he, mem_union, mem_compl_iff]
  have := hbit (p y)
  grind

end TopologyByExample.FixedPointIndex.Cubical
