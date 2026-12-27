/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwoPointExtension.Basis

/-!
# Two disjoint closed sets escaping a compact exhaustion

The complements of both prescribed sets must extend beyond each
compact set. Alternately choose points from the two complements,
strictly increasing their ranks in the exhaustion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwoPointExtension

open Set Filter Topology TopologicalSpace

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A subset not contained in any compact set of the ambient space. -/
def Escapes (S : Set X) : Prop :=
  ∀ K : Set X, IsCompact K → ∃ x ∈ S, x ∉ K

theorem Escapes.mono {S T : Set X} (h : Escapes S) (hs : S ⊆ T) : Escapes T := by
  intro K hk
  obtain ⟨x, hx, hy⟩ := h K hk
  exact ⟨x, hs hx, hy⟩

theorem Escapes.noncompact {S : Set X} (h : Escapes S) : NoncompactSpace S := by
  constructor
  intro hc
  obtain ⟨x, hx, hy⟩ := h S (isCompact_iff_compactSpace.mpr ⟨hc⟩)
  exact hy hx

variable (E : CompactExhaustion X)

theorem escaping_range (f : ℕ → X) (hf : ∀ n, f n ∉ E n) :
    Escapes (range f) := by
  intro K hk
  obtain ⟨n, hn⟩ := E.exists_superset_of_isCompact hk
  exact ⟨_, mem_range_self n, fun h ↦ hf n (hn h)⟩

theorem closed_range [T1Space X] (f : ℕ → X) (hf : ∀ n, f n ∉ E n) :
    IsClosed (range f) := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
  obtain ⟨n, hn⟩ := E.exists_mem_nhds x
  have hm : x ∈ (f '' Iio n)ᶜ := fun h ↦ hx (image_subset_range f _ h)
  have ho := ((finite_Iio n).image f).isClosed.isOpen_compl
  filter_upwards [hn, ho.mem_nhds hm] with y hy hy'
  rintro ⟨i, rfl⟩
  rcases lt_or_ge i n with hi | hi
  · exact hy' ⟨i, hi, rfl⟩
  exact hf i (E.subset hi hy)

theorem alternating (V : ℕ → Set X) (hv : ∀ i, Escapes (V i)) :
    ∃ f : ℕ → X, Function.Injective f ∧ (∀ i, f i ∈ V i) ∧ ∀ i, f i ∉ E i := by
  choose r hr using E.exists_mem
  choose g hg he using fun n k ↦ hv n (E k) (E.isCompact k)
  let f : ℕ → X := Nat.rec (g 0 0) (fun n x ↦ g (n + 1) (max (n + 1) (r x)))
  have hi : StrictMono (r ∘ f) := by
    apply strictMono_nat_of_lt_succ
    intro n
    apply lt_of_not_ge
    intro h
    exact he (n + 1) (max (n + 1) (r (f n)))
      (E.subset (h.trans (le_max_right _ _)) (hr (f (n + 1))))
  refine ⟨f, fun _ _ h ↦ hi.injective (congrArg r h), ?_, ?_⟩
  · rintro (_ | i)
    · exact hg 0 0
    exact hg _ (max (i + 1) (r (f i)))
  rintro (_ | i)
  · exact he 0 0
  exact fun h ↦ he _ (max (i + 1) (r (f i))) (E.subset (le_max_left _ _) h)

end TopologyByExample.TwoPointExtension
