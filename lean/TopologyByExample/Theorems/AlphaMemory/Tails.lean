/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMemory.Points
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Responding with a whole tail

The input at each stage can be any sequence tending to the given
point. Sequences may repeat terms and the rows may overlap. The
responder chooses one cutoff. Compare eventual containment of the
entire tails with convergence of their union.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Memory

open Choice

variable {X : Type*} [TopologicalSpace X] {x : X} {R : ℕ → ℕ → Prop}

/-- One input sequence, including the possibility of constant sequences. -/
abbrev Row (x : X) := {a : ℕ → X // Tendsto a atTop (𝓝 x)}

/-- A cutoff rule that forces the tails uniformly into every
neighbourhood. -/
def Uniform (R : ℕ → ℕ → Prop) (x : X) : Prop :=
  ∃ σ : ℕ → (ℕ → Row x) → ℕ, Uses R σ ∧
    ∀ (a : ℕ → Row x) U, U ∈ 𝓝 x → ∀ᶠ n in atTop, ∀ k ≥ σ n a, (a n).val k ∈ U

/-- A cutoff rule that forces the union to converge as a set. -/
def Union (R : ℕ → ℕ → Prop) (x : X) : Prop :=
  ∃ σ : ℕ → (ℕ → Row x) → ℕ, Uses R σ ∧
    ∀ a : ℕ → Row x, Converges x (⋃ n, (a n).val '' Ici (σ n a))

/-- A prediction based only on the permitted past can be met by
a tail of any input sequence. -/
theorem Batches.uniform (h : Batches R x) : Uniform R x := by
  obtain ⟨W, he, hm, hw⟩ := h
  have hcut (V : {V // Meets x V}) (a : Row x) :
      ∃ d, ∀ k ≥ d, a.val k ∈ V.val := eventually_atTop.mp (meets_iff.mp V.property _ a.property)
  choose d hd using hcut
  let U (n) (a : ℕ → Row x) : {V // Meets x V} := ⟨W n (fun i ↦ (a i).val), hm _ _⟩
  refine ⟨fun n a ↦ d (U n a) (a n), fun n a b hn hab ↦ ?_, fun a V hv ↦ ?_⟩
  · exact congr_arg₂ d (Subtype.ext (he n _ _ fun i hi hr ↦
      congr_arg Subtype.val (hab i hi hr))) hn
  exact (hw (fun i ↦ (a i).val) V hv).mono fun n h' k hk ↦
    h' ⟨mem_range_self _, hd _ _ k hk⟩

private theorem pick {σ : ℕ → (ℕ → Row x) → ℕ} (hs : Uses R σ) :
    ∃ τ : ℕ → (ℕ → Offer x) → X, Uses R τ ∧ (∀ n a, τ n a ∈ (a n).val) ∧
      ∀ a, ∃ b : ℕ → Row x, ∀ n, τ n a = (b n).val (σ n b) := by
  choose f hf ht using fun A : Offer x ↦ A.property
  let b (a : ℕ → Offer x) (i) : Row x := ⟨f (a i), ht _⟩
  refine ⟨fun n a ↦ f (a n) (σ n (b a)), fun n a a' hn he ↦ ?_,
    fun _ _ ↦ hf _ _, fun a ↦ ⟨b a, fun _ ↦ rfl⟩⟩
  have eq (i) (h : a i = a' i) : b a i = b a' i := Subtype.ext (congr_arg f h)
  exact congr_arg₂ f hn (hs n _ _ (eq n hn) (fun i hi hr ↦ eq i (he i hi hr)))

/-- The first retained entry gives a single point strategy. -/
theorem Uniform.sequence (h : Uniform R x) : Sequence R x := by
  obtain ⟨σ, hs, hw⟩ := h
  obtain ⟨τ, ht, hm, he⟩ := pick hs
  refine ⟨τ, ht, hm, fun a ↦ tendsto_def.mpr fun U hu ↦ ?_⟩
  obtain ⟨b, hb⟩ := he a
  exact (hw b U hu).mono fun i hi ↦ mem_of_eq_of_mem (hb i) (hi _ le_rfl)

/-- For convergence of sets, the same first-entry rule suffices. -/
theorem Union.ranges (h : Union R x) : Ranges R x := by
  obtain ⟨σ, hs, hw⟩ := h
  obtain ⟨τ, ht, hm, he⟩ := pick hs
  refine ⟨τ, ht, hm, fun a ↦ ?_⟩
  obtain ⟨b, hb⟩ := he a
  exact (hw b).subset (range_subset_iff.mpr fun n ↦
    mem_iUnion.mpr ⟨n, σ n b, mem_Ici.mpr le_rfl, (hb n).symm⟩)

/-- Uniform containment implies convergence of the union, since
each of the finitely many early rows converges. -/
theorem Uniform.union (h : Uniform R x) : Union R x := by
  obtain ⟨σ, hs, hw⟩ := h
  refine ⟨σ, hs, fun a U hu ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hw a U hu)
  refine ((finite_Iio N).biUnion fun n _ ↦
    converges_range_of_tendsto (a n).property U hu).subset ?_
  rintro z ⟨hz, hn⟩
  obtain ⟨n, k, hk, rfl⟩ := mem_iUnion.mp hz
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun h ↦ hn (hN n h k hk), mem_range_self _, hn⟩

/-- Markov control of the range suffices for convergence of the
union of retained tails. -/
theorem union_of_rangeMarkov (R : ℕ → ℕ → Prop) (h : RangeMarkov x) : Union R x := by
  obtain ⟨V, hv, he⟩ := h.near
  have hex (n) (a : Row x) : ∃ d, ∀ k ≥ d, ∀ i ∈ Iic n, a.val k ∈ V i :=
    eventually_atTop.mp ((eventually_all_finite (finite_Iic n)).mpr fun i _ ↦
      meets_iff.mp (hv i) _ a.property)
  choose d hd using hex
  refine ⟨fun n a ↦ d n (a n), fun n _ _ hn _ ↦ congr_arg (d n) hn, fun a U hu ↦ ?_⟩
  obtain ⟨i, hi⟩ := he U hu
  have hf := (finite_Iio i).biUnion fun n _ ↦ converges_range_of_tendsto (a n).property U hu
  refine (hi.union hf).subset ?_
  rintro z ⟨hz, hn⟩
  obtain ⟨n, k, hk, rfl⟩ := mem_iUnion.mp hz
  rcases le_or_gt i n with h | h
  · exact .inl ⟨hd n _ k hk i h, hn⟩
  exact .inr (mem_iUnion₂.mpr ⟨n, h, mem_range_self _, hn⟩)

end TopologyByExample.Alpha.Memory
