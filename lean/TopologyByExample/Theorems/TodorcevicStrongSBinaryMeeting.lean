/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSClosureStrips

/-!
# The meeting lemma for an arbitrary binary-coded ordinal family

An injective binary code need not be the unbounded scale itself. The scale
still gives arbitrarily large simultaneous evaluations, and finitely many
binary prefixes give a constant prefix on an unbounded subfamily. The ambient
closure supplies the earlier tuple with that prefix. This proves the meeting
property used for the arbitrary-real-set refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.TodorcevicStrongS

/-- Regard a binary sequence family as a natural-number sequence family. -/
def binaryCode (u : OmegaOne → ℕ → Bool) (a : OmegaOne) (n : ℕ) : ℕ := (u a n).toNat

/-- Passing from binary values to natural values preserves injectivity. -/
theorem injective_binaryCode {u : OmegaOne → ℕ → Bool} (hu : Function.Injective u) :
    Function.Injective (binaryCode u) := by
  intro a b h
  apply hu
  funext n
  have hn := congrFun h n
  change (u a n).toNat = (u b n).toNat at hn
  cases h₁ : u a n <;> cases h₂ : u b n <;> simp_all

/-- A finite label is constant on a subfamily with unbounded natural values. -/
theorem exists_unbounded_finite_fiber {J K : Type*} [Finite K]
    (S : Set J) (r : J → ℕ) (label : J → K) (hr : ¬BddAbove (r '' S)) :
    ∃ k, ¬BddAbove (r '' {x ∈ S | label x = k}) := by
  classical
  let : Fintype K := Fintype.ofFinite K
  by_contra! h
  choose b hb using h
  apply hr
  refine ⟨Finset.univ.sup b, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  exact (hb (label x) (mem_image_of_mem r ⟨hx, rfl⟩)).trans
    (Finset.le_sup (Finset.mem_univ _))

/-- Binary-coded cofinal closure tuples meet the actual H sets with any prescribed prefix. -/
theorem exists_binary_meeting_of_countable_closure {ι : Type*} [Finite ι] [Nonempty ι]
    (u : OmegaOne → ℕ → Bool) (hu : Function.Injective u)
    (g : OmegaOne → ℕ → ℕ) (hmono : ∀ a, StrictMono (g a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, g a n < g b n)
    (hunbounded : CardinalCharacteristics.IsUnbounded (range g))
    (D F : Set (ι → OmegaOne)) (hDc : D.Countable)
    (hF : CofinalOn (fun x : ι → OmegaOne ↦ x) F)
    (hclosure : tupleCode (binaryCode u) '' F ⊆ closure (tupleCode (binaryCode u) '' D))
    (nreq : ℕ) :
    ∃ d ∈ D, ∃ y ∈ F, (∀ i, d i ∈ meetingSet (binaryCode u) g (y i)) ∧
      ∀ i n, n < nreq → binaryCode u (d i) n = binaryCode u (y i) n := by
  classical
  let : Fintype ι := Fintype.ofFinite ι
  obtain ⟨c, hc⟩ := exists_strict_bound_countable_tuples hDc
  let S₀ := {x ∈ F | ∀ i, c < x i}
  have h₀ : CofinalOn (fun x : ι → OmegaOne ↦ x) S₀ := hF.tail c
  obtain ⟨e, h₁⟩ := h₀.fixed_codes c (fun _ hx i ↦ (hx.2 i).le)
  let S₁ := {x ∈ S₀ | ∀ i, codeRestriction c (x i) = e i}
  change CofinalOn (fun x : ι → OmegaOne ↦ x) S₁ at h₁
  obtain ⟨i₀, m₀, h₂⟩ := h₁.uniform_minimum g hinc
  let S₂ := {x ∈ S₁ | ∀ i n, m₀ ≤ n → g (x i₀) n ≤ g (x i) n}
  change CofinalOn (fun x : ι → OmegaOne ↦ x) S₂ at h₂
  let M := max m₀ nreq
  obtain ⟨t₀, h₃⟩ := h₂.fixed_prefixes g M
  let S₃ := {x ∈ S₂ | ∀ i, ∀ k : Fin M, g (x i) k = t₀ i k}
  change CofinalOn (fun x : ι → OmegaOne ↦ x) S₃ at h₃
  obtain ⟨N, hNraw⟩ := exists_unbounded_evaluation
    (h₃.unbounded_scale_coordinate g hinc hunbounded i₀)
  have hN : ¬BddAbove ((fun x : ι → OmegaOne ↦ g (x i₀) N) '' S₃) := by
    simpa only [image_image] using hNraw
  have hMN : M ≤ N := by
    by_contra! hn
    apply hN
    refine ⟨t₀ i₀ ⟨N, hn⟩, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    exact (hx.2 i₀ ⟨N, hn⟩).le
  let label (x : ι → OmegaOne) : ι → Fin N → Bool := fun i k ↦ u (x i) k
  obtain ⟨t, ht⟩ := exists_unbounded_finite_fiber S₃
    (fun x : ι → OmegaOne ↦ g (x i₀) N) label hN
  let S₄ := {x ∈ S₃ | label x = t}
  have hw (R : ℕ) : ∃ x ∈ S₄, ∀ i, R < g (x i) N := by
    obtain ⟨z, hz, hRz⟩ := not_bddAbove_iff.1 ht R
    obtain ⟨x, hx, rfl⟩ := hz
    refine ⟨x, hx, fun i ↦ hRz.trans_le ?_⟩
    exact hx.1.1.2 i N ((le_max_left _ _).trans hMN)
  have h₄F : S₄ ⊆ F := fun _ hx ↦ hx.1.1.1.1.1
  have hprefix (x : ι → OmegaOne) (hx : x ∈ S₄) (i : ι) (k : Fin N) :
      binaryCode u (x i) k = (t i k).toNat :=
    congrArg Bool.toNat (congrFun (congrFun hx.2 i) k)
  obtain ⟨x, hx, _⟩ := hw 0
  obtain ⟨d, hd, hpd⟩ := exists_tuple_prefix_of_mem_closure (binaryCode u)
    (hclosure (mem_image_of_mem _ (h₄F hx))) (fun _ ↦ N)
    (fun i k ↦ (t i k).toNat) (hprefix x hx)
  obtain ⟨y, hy, hlarge⟩ := hw (Finset.univ.sup (fun i ↦ e i ⟨d i, hc d hd i⟩))
  have hdy (i : ι) : d i < y i := (hc d hd i).trans (hy.1.1.1.1.2 i)
  have hdiff (i : ι) : N ≤ PiNat.firstDiff (binaryCode u (d i)) (binaryCode u (y i)) := by
    apply (PiNat.mem_cylinder_iff_le_firstDiff ((injective_binaryCode hu).ne (hdy i).ne) N).1
    intro k hk
    exact (hpd i ⟨k, hk⟩).trans (hprefix y hy i ⟨k, hk⟩).symm
  refine ⟨d, hd, y, h₄F hy, ?_, ?_⟩
  · intro i
    refine ⟨hdy i, ?_⟩
    have he : ordinalCode (y i) (d i) = e i ⟨d i, hc d hd i⟩ :=
      congrFun (hy.1.1.1.2 i) ⟨d i, hc d hd i⟩
    rw [he]
    exact ((Finset.le_sup (Finset.mem_univ i)).trans (hlarge i).le).trans
      ((hmono (y i)).monotone (hdiff i))
  · intro i k hk
    have hkN : k < N := hk.trans_le ((le_max_right _ _).trans hMN)
    exact (hpd i ⟨k, hkN⟩).trans (hprefix y hy i ⟨k, hkN⟩).symm

/-- The binary-coded meeting conclusion holds for arbitrary ambient-closure families. -/
theorem closureMeeting_binary {ι : Type*} [Finite ι] [Nonempty ι]
    (u : OmegaOne → ℕ → Bool) (hu : Function.Injective u)
    (g : OmegaOne → ℕ → ℕ) (hmono : ∀ a, StrictMono (g a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, g a n < g b n)
    (hunbounded : CardinalCharacteristics.IsUnbounded (range g)) :
    Space.HasClosureMeeting (ι := ι) (binaryCode u) g := by
  intro D F hF hclosure nreq
  obtain ⟨D₀, hD₀D, hD₀c, hD₀⟩ := exists_countable_ambient_dense_tuples (binaryCode u)
    (injective_binaryCode hu) D
  have hclosure₀ : tupleCode (binaryCode u) '' F ⊆ closure (tupleCode (binaryCode u) '' D₀) :=
    hclosure.trans ((closure_mono hD₀).trans_eq closure_closure)
  obtain ⟨d, hd, y, hy, hm, hp⟩ := exists_binary_meeting_of_countable_closure u hu g hmono hinc
    hunbounded D₀ F hD₀c hF hclosure₀ nreq
  exact ⟨d, hD₀D hd, y, hy, hm, hp⟩

/-- Binary-coded ordinal families satisfy the shared finite-power closure-strip interface. -/
theorem closureStripControl_binary (u : OmegaOne → ℕ → Bool) (hu : Function.Injective u)
    (g : OmegaOne → ℕ → ℕ) (hmono : ∀ a, StrictMono (g a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, g a n < g b n)
    (hunbounded : CardinalCharacteristics.IsUnbounded (range g)) :
    Space.HasClosureStripControl (binaryCode u) g :=
  Space.closureStripControl_of_meeting (binaryCode u) g
    (fun _ _ _ ↦ closureMeeting_binary u hu g hmono hinc hunbounded)

end TopologyByExample.TodorcevicStrongS
