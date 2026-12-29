/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BranchSelections.Compat
public import TopologyByExample.OpenProblems.Resolved.BranchSelections.Sections
public import TopologyByExample.OpenProblems.Resolved.BranchSelections.Tests

/-!
# Realizing a proper weak selection on a separable extension

Join the given space to two copies of its prefix space. The first comparison
recovers the original compact sets. Comparing the two copies by agreement
recovers their compact branch neighbourhoods. Isolated points and the three
summands are tested by a countable discrete summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.BranchSelections

open RecentProgress3Part2 Sum


open TopologyByExample.PsiSpace

variable {X P : Type} [TopologicalSpace X] [TopologicalSpace P]

private def units (a : ℕ → X) : Option ℕ → Set X
  | none => univ
  | some n => {a n}

private theorem clopen_units [T2Space X] (a : ℕ → X)
    (ha : ∀ n, IsOpen ({a n} : Set X)) (t : Option ℕ) : IsClopen (units a t) := by
  cases t with
  | none => exact isClopen_univ
  | some n => exact ⟨isClosed_singleton, ha n⟩

private theorem clopen_l {A : Set X} (h : IsClopen A) :
    IsClopen ((inl : X → X ⊕ P) '' A) :=
  ⟨isClosedMap_inl _ h.1, isOpenMap_inl _ h.2⟩

private theorem clopen_r {A : Set P} (h : IsClopen A) :
    IsClopen ((inr : P → X ⊕ P) '' A) :=
  ⟨isClosedMap_inr _ h.1, isOpenMap_inr _ h.2⟩

private theorem clopen_inl {C : Set (X × P)} (hc : IsClopen C) :
    IsClopen (Prod.map id (inl : P → P ⊕ P) '' C) :=
  ⟨(IsClosedEmbedding.id.prodMap IsClosedEmbedding.inl).isClosedMap _ hc.1,
   (IsOpenEmbedding.id.prodMap IsOpenEmbedding.inl).isOpenMap _ hc.2⟩

private theorem junction [T2Space X] [T2Space P] (p : Pick X) (q : Pick P)
    (C : Set (X × P)) (H : Set (P × P)) (hc : IsClopen C) (hh : IsClopen H)
    (a : ℕ → X) (b : ℕ → P) (ha : ∀ n, IsOpen ({a n} : Set X))
    (hb : ∀ n, IsOpen ({b n} : Set P))
    (hx : ∀ x, x ∈ range a ∨ ∃ y, (x, y) ∈ C ∧ IsCompact {z | (z, y) ∈ C})
    (hp : ∀ x, x ∈ range b ∨ ∃ y, (x, y) ∈ H ∧ IsCompact {z | (z, y) ∈ H})
    (hs : ∀ x y, (x, y) ∈ H ↔ (y, x) ∈ H) :
    HasProperlyContWeakSelection ((X ⊕ P ⊕ P) ⊕ ℕ) := by
  let e (x : X) : X ⊕ P ⊕ P := inl x
  let f (y : P) : X ⊕ P ⊕ P := inr (inl y)
  let g (y : P) : X ⊕ P ⊕ P := inr (inr y)
  let A : Option ℕ ⊕ Option ℕ ⊕ Option ℕ → Set (X ⊕ P ⊕ P)
    | .inl t => e '' units a t
    | .inr (.inl t) => f '' units b t
    | .inr (.inr t) => g '' units b t
  let B := Prod.map id (inl : P → P ⊕ P) '' C
  let r := q.join q H hh
  let w := p.join r B (clopen_inl hc)
  have he : Continuous e := continuous_inl
  have hf : Continuous f := continuous_inr.comp continuous_inl
  have hg : Continuous g := continuous_inr.comp continuous_inr
  apply w.add_tests (range A) (countable_range _)
  · rintro _ ⟨t | (t | t), rfl⟩
    · exact clopen_l (clopen_units a ha t)
    · simpa only [image_image] using
        clopen_r (X := X) (clopen_l (P := P) (clopen_units b hb t))
    · simpa only [image_image] using
        clopen_r (X := X) (clopen_r (X := P) (clopen_units b hb t))
  have cut (j : Option ℕ ⊕ Option ℕ ⊕ Option ℕ) {x} (hk : IsCompact (A j))
      (h : x ∈ A j) : ∃ U ∈ range A, ∃ V, x ∈ V ∧ IsCompact V ∧ w.Cut U V :=
    ⟨_, mem_range_self j, _, h, hk, Or.inl rfl⟩
  rintro (x | (x | x))
  · rcases hx x with ⟨n, rfl⟩ | ⟨y, hy, hk⟩
    · exact cut (inl (some n)) (isCompact_singleton.image he) ⟨_, rfl, rfl⟩
    refine ⟨_, mem_range_self (inl none), e '' {z | (z, y) ∈ C}, ⟨x, hy, rfl⟩, hk.image he,
      Or.inr ⟨f y, Or.inl ?_⟩⟩
    ext (z|z)
    · have hm : e z ∈ w.left (f y) ↔ (z, y) ∈ C := by
        change inl z ∈ (p.join r B (clopen_inl hc)).left (inr (inl y)) ↔ _
        rw [Pick.left_join]
        simp [B, Prod.map]
      change e z ∈ e '' _ ↔ e z ∈ e '' univ ∩ _
      rw [mem_inter_iff, hm]
      simp [e]
    · simp [A, e]
  · rcases hp x with ⟨n, rfl⟩ | ⟨y, hy, hk⟩
    · exact cut (inr (inl (some n))) (isCompact_singleton.image hf) ⟨_, rfl, rfl⟩
    refine ⟨_, mem_range_self (inr (inl none)), f '' {z | (z, y) ∈ H}, ⟨x, hy, rfl⟩,
      hk.image hf, Or.inr ⟨g y, Or.inl ?_⟩⟩
    ext (z | (z | z))
    · simp [A, f]
    · have hm : f z ∈ w.left (g y) ↔ (z, y) ∈ H := by
        have hr : inl z ∈ r.left (inr y) ↔ (z, y) ∈ H := Pick.left_join _ _ _ _ _ _
        simpa [f, g, w, Pick.left, Pick.join] using hr
      change f z ∈ f '' _ ↔ f z ∈ f '' univ ∩ _
      rw [mem_inter_iff, hm]
      simp [f]
    · simp [A, f]
  · rcases hp x with ⟨n, rfl⟩ | ⟨y, hy, hk⟩
    · exact cut (inr (inr (some n))) (isCompact_singleton.image hg) ⟨_, rfl, rfl⟩
    refine ⟨_, mem_range_self (inr (inr none)), g '' {z | (z, y) ∈ H}, ⟨x, hy, rfl⟩,
      hk.image hg, Or.inr ⟨f y, Or.inr ?_⟩⟩
    ext (z | (z | z))
    · simp [A, g]
    · simp [A, g]
    · have hm : g z ∈ w.right (f y) ↔ (z, y) ∈ H := by
        have hr : inr z ∈ r.right (inl y) ↔ (y, z) ∈ H := Pick.right_join _ _ _ _ _ _
        rw [hs z y]
        simpa [f, g, w, Pick.right, Pick.join] using hr
      change g z ∈ g '' _ ↔ g z ∈ g '' univ ∩ _
      rw [mem_inter_iff, hm]
      simp [g]

/-- A separable locally compact first-countable Hausdorff space with a
continuous weak selection embeds into one with a proper selection if its
nonisolated points have compact neighbourhoods admitting the prescribed
clopen tests. -/
theorem extension [T2Space X] [TopologicalSpace.SeparableSpace X]
    [FirstCountableTopology X] [LocallyCompactSpace X] {I : Type} {K : I → Set X}
    (t : Tests K) (hx : HasWeakSelection X) (a : ℕ → X)
    (ha : ∀ n, IsOpen ({a n} : Set X)) (hk : ∀ i, IsCompact (K i))
    (hcover : ∀ x, x ∈ range a ∨ ∃ i, x ∈ K i) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), T2Space Z ∧ TopologicalSpace.SeparableSpace Z ∧
      FirstCountableTopology Z ∧ LocallyCompactSpace Z ∧ HasProperlyContWeakSelection Z ∧
      ∃ e : X → Z, Continuous e ∧ Injective e := by
  obtain ⟨S, C, hc, he⟩ := Prefix.realize t
  obtain ⟨f, hf, hf'⟩ := hx
  obtain ⟨g, hg, hg'⟩ := Prefix.has_pick S
  let P := Prefix.Tree S
  have : T2Space P := Prefix.hausdorff S
  have : TopologicalSpace.SeparableSpace P := Prefix.separable S
  refine ⟨(X ⊕ P ⊕ P) ⊕ ℕ, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ?_, fun x => inl (inl x), continuous_inl.comp continuous_inl,
    inl_injective.comp inl_injective⟩
  refine junction ⟨f, hf, hf'⟩ ⟨g, hg, hg'⟩ C _ hc (Prefix.clopen_agree S)
    a nat ha isOpen_singleton_nat ?_ ?_ Prefix.agree_comm
  · intro x
    rcases hcover x with h | ⟨i, hi⟩
    · exact Or.inl h
    obtain ⟨y, hy⟩ := he i
    refine Or.inr ⟨y, (hy x).mpr hi, ?_⟩
    rw [show {z | (z, y) ∈ C} = K i from Set.ext hy]
    exact hk _
  · intro x
    rcases Prefix.cases_tree x with ⟨n, rfl⟩ | ⟨s, rfl⟩
    · exact Or.inl (mem_range_self _)
    · exact Or.inr ⟨Prefix.tip s, (Prefix.agree_tip _ _).mpr rfl, Prefix.compact_section _⟩

end TopologyByExample.OpenProblems.Resolved.BranchSelections
