/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapGlue
import TopologyByExample.OpenProblems.Resolved.EfdClass
import Mathlib.Tactic

/-!
# The two fixed ternary covers and their arbitrarily long essential extensions

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open Attach Lists

variable {Y : Type} [TopologicalSpace Y]

/-- A ternary open cover. -/
def Valid (U : Fin 3 → Set Y) : Prop := (∀ i, IsOpen (U i)) ∧ ⋃ i, U i = univ

/-- A disjoint refinement on the indicated open domain. -/
def Play (U : Fin 3 → Set Y) (P : Set Y) : Prop :=
  IsOpen P ∧ ∃ r : Y → Fin 3, ∀ p ∈ P, p ∈ U (r p) ∧ ∀ᶠ x in 𝓝 p, r x = r p

/-- Two fixed tests with essential extensions of unbounded finite length. -/
def Challenge (Y : Type) [TopologicalSpace Y] : Prop :=
  ∃ U V : Fin 3 → Set Y, Valid U ∧ Valid V ∧ U ≠ V ∧
    ∀ n : ℕ, ∃ W : Fin n → Fin 3 → Set Y, (∀ i, Valid (W i)) ∧ Function.Injective W ∧
      (∀ i, W i ≠ U ∧ W i ≠ V) ∧
      ∀ (P Q : Set Y) (R : Fin n → Set Y), Play U P → Play V Q → (∀ i, Play (W i) (R i)) →
        ∃ x, x ∉ P ∪ Q ∧ ∀ i, x ∉ R i

private theorem Play.sides {X : Type} [TopologicalSpace X] {u : X → I} {b : X → Y}
    (hb : Continuous b) {W : Fin 3 → Set Y}
    (hl : ∀ x, b x ∈ W 0 → u x ≠ 1) (hr : ∀ x, b x ∈ W 1 → u x ≠ 0)
    (he : ∀ x, b x ∉ W 2) {P : Set Y} (h : Play W P) :
    ∃ S T : Set X, Sides u S T ∧ b ⁻¹' P ⊆ S ∪ T := by
  obtain ⟨hp, r, hh⟩ := h
  let D (i : Fin 3) := {x | b x ∈ P ∧ r (b x) = i}
  have hd (i : Fin 3) : IsOpen (D i) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨hx, rfl⟩
    exact inter_mem ((hp.preimage hb).mem_nhds hx) (hb.continuousAt.eventually (hh _ hx).2)
  refine ⟨D 0, D 1, ⟨hd _, hd _, disjoint_left.mpr (fun x h k ↦
    zero_ne_one (h.2.symm.trans k.2)), fun x hx ↦ hl x ?_, fun x hx ↦ hr x ?_⟩, ?_⟩
  · exact hx.2 ▸ (hh _ hx.1).1
  · exact hx.2 ▸ (hh _ hx.1).1
  · intro x hx
    have h := (hh (b x) hx).1
    generalize ha : r (b x) = i at h
    fin_cases i
    · exact .inl ⟨hx, ha⟩
    · exact .inr ⟨hx, ha⟩
    · exact (he x h).elim

variable {X : ℕ → Type} [∀ n, TopologicalSpace (X n)] {g : ∀ n, X n → Z}
  {u : ∀ n, Fin n → X n → I}

private theorem play_region {U : Fin 3 → Set Z} (hg : ∀ n, Continuous (g n))
    {P : Set (Space g)} (h : Play (fun i ↦ proj g ⁻¹' U i) P) (n : ℕ) :
    Region (g n) U (Attach.block g n ⁻¹' P) := by
  obtain ⟨ho, r, hr⟩ := h
  have hb := Attach.continuous_block hg n
  exact ⟨ho.preimage hb, r ∘ Attach.block g n, fun p hp ↦
    ⟨(hr _ hp).1, hb.continuousAt.eventually (hr _ hp).2⟩⟩

private theorem live {A : Type} [TopologicalSpace A] [NormalSpace A] {f : A → Z}
    {n : ℕ} {v : Fin n → A → I} (hf : Continuous f) (hv : ∀ i, Continuous (v i))
    (ht : Test v (embed (pull f obstruction))) : Nonempty A := by
  obtain ⟨a, -⟩ := ht.misses hf hv (R := ∅) (S := ∅)
    ⟨isOpen_empty, fun _ ↦ 0, by simp⟩ ⟨isOpen_empty, fun _ ↦ 0, by simp⟩
    (P := fun _ ↦ ∅) (Q := fun _ ↦ ∅) (fun _ ↦ by simp [Sides])
  exact ⟨a⟩

/-- The extra third set tags the ith coordinate by a clopen block disjoint from
the block on which this coordinate is tested. -/
def tailCover (g : ∀ n, X n → Z) (u : ∀ n, Fin n → X n → I) (n : ℕ) (i : Fin n) :
    Fin 3 → Set (Space g) :=
  ![(Attach.block g n '' (u n i ⁻¹' {1}))ᶜ,
    (Attach.block g n '' (u n i ⁻¹' {0}))ᶜ, range (Attach.block g i.val)]

variable [∀ n, CompactSpace (X n)] [∀ n, T2Space (X n)]

private theorem valid_tail (hg : ∀ n, Continuous (g n)) (hu : ∀ n i, Continuous (u n i))
    (n : ℕ) (i : Fin n) : Valid (tailCover g u n i) := by
  have hc := (isClosedEmbedding_block hg n).isClosedMap
  constructor
  · intro j
    fin_cases j
    · exact (hc _ (isClosed_singleton.preimage (hu n i))).isOpen_compl
    · exact (hc _ (isClosed_singleton.preimage (hu n i))).isOpen_compl
    · exact (isClopen_range_block hg i.val).isOpen
  · apply iUnion_eq_univ_iff.mpr
    intro x
    by_cases h : x ∈ tailCover g u n i 0
    · exact ⟨_,h⟩
    refine ⟨1, ?_⟩
    obtain ⟨p, hp, rfl⟩ := not_not.mp h
    rintro ⟨q, hq, e⟩
    obtain rfl := block_injective g _ e
    exact zero_ne_one ((show u n i q = 0 from hq).symm.trans hp)

/-- The obstruction survives globally with the two fixed covers pulled back
from the six sheets and the wall tests supported on individual blocks. -/
theorem challenge (hg : ∀ n, Continuous (g n)) (hu : ∀ n i, Continuous (u n i))
    (ht : ∀ n, Test (u n) (embed (pull (g n) obstruction))) : Challenge (Space g) := by
  let U := fun i ↦ proj g ⁻¹' rows i
  let V := fun i ↦ proj g ⁻¹' cols i
  refine ⟨U,V,⟨fun i ↦ (open_rows i).preimage (continuous_proj _),
    iUnion_eq_univ_iff.mpr fun x ↦ cover_rows _⟩,
    ⟨fun i ↦ (open_cols i).preimage (continuous_proj _),
    iUnion_eq_univ_iff.mpr fun x ↦ cover_cols _⟩, ?_, fun n ↦
    ⟨tailCover g u n, valid_tail hg hu n, ?_, ?_, ?_⟩⟩
  · let x := Attach.base g (cell (0,0) (corners 1))
    have h : x ∈ U 1 := by
      change 0 < project (Prod.fst ∘ path 0) (corners 1) 1
      simp [project, corners, path]
    have h' : x ∉ V 1 := by
      change ¬ 0 < project (Prod.snd ∘ path 0) (corners 1) 1
      simp [project, corners, path]
    exact fun e ↦ h' (e ▸ h)
  · intro i j e
    obtain ⟨x⟩ := live (hg i) (hu i) (ht i)
    have a : Attach.block g i.val x ∈ tailCover g u n i 2 := ⟨_,rfl⟩
    rw [e] at a
    obtain ⟨y,hy⟩ := a
    exact Fin.ext (block_index g hy.symm)
  · intro i
    let x := Attach.base g (cell (0,0) (corners 4))
    have h : x ∈ U 2 := by
      change 0 < project (Prod.fst ∘ path 0) (corners 4) 2
      simp [project, corners, path]
    have h' : x ∈ V 2 := by
      change 0 < project (Prod.snd ∘ path 0) (corners 4) 2
      simp [project, corners, path]
    have a : x ∉ tailCover g u n i 2 := by
      rintro ⟨y,hy⟩
      exact block_ne_base g _ _ _ hy
    exact ⟨fun e ↦ a (e.symm ▸ h), fun e ↦ a (e.symm ▸ h')⟩
  · intro P Q R hp hq hr
    choose S T hst hc using fun i ↦ (hr i).sides (W := tailCover g u n i)
      (u := u n i)
      (Attach.continuous_block hg n)
      (fun x h e ↦ h ⟨x,e,rfl⟩) (fun x h e ↦ h ⟨x,e,rfl⟩)
      (fun x ⟨y,hy⟩ ↦ i.isLt.ne (block_index g hy))
    obtain ⟨x,hx,ha⟩ := (ht n).misses (hg n) (hu n)
      (play_region hg hp n) (play_region hg hq n) hst
    exact ⟨_, hx, fun i h ↦ ha i (hc i h)⟩

/-- The common compact metrizable example. -/
theorem compactum : ∃ (Y : Type) (_ : TopologicalSpace Y),
    CompactSpace Y ∧ MetrizableSpace Y ∧ Step (univ : Set Y) Limit ∧ Challenge Y := by
  choose A t f v hc he hf hv hs ht using fun n ↦ cylinders n n
  have hm : ∀ n, MetrizableSpace (A n) := fun n ↦ (he n).finite.1
  have : ∀ n, T2Space (A n) := fun n ↦ by
    let _ := metrizableSpaceMetric (A n)
    infer_instance
  have := EfdClass.metrizableSpace_onePoint (Y := A)
  have : CompactSpace (Space f) := Attach.compactSpace hf
  refine ⟨Space f, inferInstance, this, ?_, upper hf he hs, challenge hf hv ht⟩
  infer_instance

end TopologyByExample.OpenProblems.Resolved.Gap
