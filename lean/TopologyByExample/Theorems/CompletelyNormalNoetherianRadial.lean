/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.SetTheory.Ordinal.Rank

/-!
# Completely normal Noetherian spaces are radial

Let `x` lie in the closure of `A`. Closed sets satisfy the descending chain condition, so among
the closures of the sets `A ∩ U`, for open neighbourhoods `U` of `x`, there is a minimal one,
`closure (A ∩ U₀)`; then `B = A ∩ U₀` lies in the closure of `A ∩ U` for every open neighbourhood
`U` of `x`. If some `b ∈ B` has `x` in the closure of `{b}`, the one-point set `{b}` converges to
`x`. Otherwise complete normality, applied to the separated sets `{b}` and `{x}`, puts every
`b ∈ B` in the closure of `{x}`, and then, applied to two points of `B`, shows that the closures
of the points of `B` form a chain. That chain is well-ordered by inclusion, again by the
descending chain condition; one point of `B` for each closure, ordered by the closures, is a
well-ordered subset of `A` converging to `x`.

The declarations are in the namespace `TopologyByExample.CompletelyNormalNoetherianRadial`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompletelyNormalNoetherianRadial

variable {X : Type*} [TopologicalSpace X]

/-- In a Noetherian space, a nonempty set of points whose closures form a chain, meeting every
open neighbourhood of `x`, contains a well-ordered subset converging to `x`. -/
theorem exists_wellOrdered_tendsto_of_chain [NoetherianSpace X] {B : Set X} {x : X}
    (hne : B.Nonempty) (hchain : ∀ b ∈ B, ∀ b' ∈ B, b ∈ closure {b'} ∨ b' ∈ closure {b})
    (hmeet : ∀ U, IsOpen U → x ∈ U → (U ∩ B).Nonempty) :
    ∃ (S : Set X) (_ : Nonempty S) (_ : LinearOrder S) (_ : WellFoundedLT S),
      S ⊆ B ∧ Tendsto (Subtype.val : S → X) atTop (𝓝 x) := by
  classical
  have hwfc : WellFoundedLT (Closeds X) :=
    ((noetherianSpace_tfae X).out 1 2).mp ‹NoetherianSpace X›
  have hwf : WellFounded ((· < ·) : Closeds X → Closeds X → Prop) := wellFounded_lt
  let c : X → Closeds X := fun b ↦ ⟨closure {b}, isClosed_closure⟩
  let rep : Closeds X → X := fun C ↦ if h : ∃ b ∈ B, c b = C then h.choose else x
  have hrep : ∀ b ∈ B, rep (c b) ∈ B ∧ c (rep (c b)) = c b := by
    intro b hb
    have h : ∃ b' ∈ B, c b' = c b := ⟨b, hb, rfl⟩
    simp only [rep, h, ↓reduceDIte]
    exact h.choose_spec
  let S : Set X := rep '' (c '' B)
  have hSB : S ⊆ B := by
    rintro _ ⟨_, ⟨b, hb, rfl⟩, rfl⟩
    exact (hrep b hb).1
  have hSrep : ∀ s ∈ S, rep (c s) = s := by
    rintro _ ⟨_, ⟨b, hb, rfl⟩, rfl⟩
    rw [(hrep b hb).2]
  have hcinj : ∀ s ∈ S, ∀ s' ∈ S, c s = c s' → s = s' := fun s hs s' hs' h ↦ by
    rw [← hSrep s hs, ← hSrep s' hs', h]
  have hcle : ∀ b ∈ B, ∀ b' ∈ B, c b ≤ c b' ∨ c b' ≤ c b := by
    intro b hb b' hb'
    rcases hchain b hb b' hb' with h | h
    · left
      change closure {b} ⊆ closure {b'}
      exact closure_minimal (singleton_subset_iff.2 h) isClosed_closure
    · right
      change closure {b'} ⊆ closure {b}
      exact closure_minimal (singleton_subset_iff.2 h) isClosed_closure
  let g : S → Ordinal := fun s ↦ WellFounded.rank (· < ·) (c s)
  have hglt : ∀ s s' : S, c s < c s' → g s < g s' := fun s s' h ↦ WellFounded.rank_lt_of_rel h
  have hgle : ∀ s s' : S, g s ≤ g s' → c s ≤ c s' := by
    intro s s' h
    rcases hcle s (hSB s.property) s' (hSB s'.property) with h' | h'
    · exact h'
    · rcases h'.lt_or_eq with h'' | h''
      · exact absurd (hglt s' s h'') (not_lt.2 h)
      · exact h''.ge
  have hginj : Function.Injective g := by
    intro s s' h
    exact Subtype.ext (hcinj s s.property s' s'.property
      (le_antisymm (hgle s s' h.le) (hgle s' s h.ge)))
  let lo : LinearOrder S := LinearOrder.lift' g hginj
  obtain ⟨b₀, hb₀⟩ := hne
  have hS0 : Nonempty S := ⟨⟨rep (c b₀), c b₀, ⟨b₀, hb₀, rfl⟩, rfl⟩⟩
  refine ⟨S, hS0, lo, ?_, hSB, ?_⟩
  · exact (InvImage.wf g Ordinal.lt_wf).mono fun a b h ↦ by
      have h' := lt_iff_le_not_ge.1 h
      exact lt_of_le_not_ge h'.1 h'.2
  rw [(nhds_basis_opens x).tendsto_right_iff]
  rintro U ⟨hxU, hUo⟩
  obtain ⟨b, hbU, hbB⟩ := hmeet U hUo hxU
  let s : S := ⟨rep (c b), c b, ⟨b, hbB, rfl⟩, rfl⟩
  have hbs : b ∈ closure {(s : X)} := by
    have h : closure {(s : X)} = closure {b} :=
      congrArg (fun C : Closeds X ↦ (C : Set X)) (hrep b hbB).2
    rw [h]
    exact subset_closure rfl
  rw [eventually_atTop]
  refine ⟨s, fun s' hs' ↦ ?_⟩
  have hcs : c s ≤ c s' := hgle s s' hs'
  have hbs' : b ∈ closure {(s' : X)} := (hcs : closure {(s : X)} ⊆ closure {(s' : X)}) hbs
  obtain ⟨y, hyU, rfl⟩ := mem_closure_iff.1 hbs' U hUo hbU
  exact hyU

/-- Every completely normal Noetherian space is radial. -/
theorem radialSpace_of_completelyNormal_of_noetherian [CompletelyNormalSpace X]
    [NoetherianSpace X] : RadialSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  have hwfc : WellFoundedLT (Closeds X) :=
    ((noetherianSpace_tfae X).out 1 2).mp ‹NoetherianSpace X›
  let F : Set (Closeds X) :=
    {C | ∃ U, IsOpen U ∧ x ∈ U ∧ (C : Set X) = closure (A ∩ U)}
  have hFne : F.Nonempty := ⟨⟨closure (A ∩ univ), isClosed_closure⟩, univ, isOpen_univ,
    mem_univ x, rfl⟩
  obtain ⟨Z, ⟨U₀, hU₀o, hxU₀, hZ⟩, hZmin⟩ := (wellFounded_lt (α := Closeds X)).has_min F hFne
  set B := A ∩ U₀ with hBdef
  have hkey : ∀ U, IsOpen U → x ∈ U → B ⊆ closure (A ∩ U) := by
    intro U hUo hxU
    let C : Closeds X := ⟨closure (A ∩ (U ∩ U₀)), isClosed_closure⟩
    have hCF : C ∈ F := ⟨U ∩ U₀, hUo.inter hU₀o, ⟨hxU, hxU₀⟩, rfl⟩
    have hCZ : C ≤ Z := by
      change closure (A ∩ (U ∩ U₀)) ⊆ (Z : Set X)
      rw [hZ]
      exact closure_mono (inter_subset_inter_right _ inter_subset_right)
    have hCZ' : C = Z := by
      by_contra hne
      exact hZmin C hCF (lt_of_le_of_ne hCZ hne)
    intro b hb
    have hbZ : b ∈ (Z : Set X) := by rw [hZ]; exact subset_closure hb
    rw [← hCZ'] at hbZ
    exact closure_mono (inter_subset_inter_right _ inter_subset_left) hbZ
  have hmeetB : ∀ U, IsOpen U → x ∈ U → (U ∩ B).Nonempty := by
    intro U hUo hxU
    obtain ⟨y, hyU₀, hyA⟩ := mem_closure_iff.1 hx (U ∩ U₀) (hUo.inter hU₀o) ⟨hxU, hxU₀⟩
    exact ⟨y, hyU₀.1, hyA, hyU₀.2⟩
  -- Two points neither of which is in the closure of the other have disjoint neighbourhoods.
  have hsep : ∀ a b : X, a ∉ closure {b} → b ∉ closure {a} →
      ∃ s ∈ 𝓝 a, ∃ t ∈ 𝓝 b, Disjoint s t := by
    intro a b hab hba
    have h := CompletelyNormalSpace.completely_normal (s := {a}) (t := {b})
      (disjoint_singleton_right.2 hba) (disjoint_singleton_left.2 hab)
    rw [nhdsSet_singleton, nhdsSet_singleton, Filter.disjoint_iff] at h
    exact h
  by_cases hcase : ∃ b ∈ B, x ∈ closure {b}
  · obtain ⟨b, hbB, hxb⟩ := hcase
    obtain ⟨S, h1, h2, h3, hSb, hS⟩ := exists_wellOrdered_tendsto_of_chain (B := {b}) (x := x)
      (singleton_nonempty b) (fun b₁ h₁ b₂ h₂ ↦ by
        rw [mem_singleton_iff] at h₁ h₂
        subst h₁ h₂
        exact Or.inl (subset_closure rfl))
      (fun U hUo hxU ↦ by
        obtain ⟨y, hyU, rfl⟩ := mem_closure_iff.1 hxb U hUo hxU
        exact ⟨y, hyU, rfl⟩)
    exact ⟨S, h1, h2, h3, hSb.trans (singleton_subset_iff.2 hbB.1), hS⟩
  · push Not at hcase
    have hBx : ∀ b ∈ B, b ∈ closure {x} := by
      intro b hb
      by_contra hbx
      obtain ⟨s, hs, t, ht, hst⟩ := hsep b x hbx (hcase b hb)
      obtain ⟨U, hUt, hUo, hxU⟩ := mem_nhds_iff.1 ht
      obtain ⟨y, hys, hyA⟩ := mem_closure_iff_nhds.1 (hkey U hUo hxU hb) s hs
      exact hst.ne_of_mem hys (hUt hyA.2) rfl
    have hchain : ∀ b ∈ B, ∀ b' ∈ B, b ∈ closure {b'} ∨ b' ∈ closure {b} := by
      intro b hb b' hb'
      by_contra! h
      obtain ⟨s, hs, t, ht, hst⟩ := hsep b b' h.1 h.2
      obtain ⟨_, hxs, rfl⟩ := mem_closure_iff_nhds.1 (hBx b hb) s hs
      obtain ⟨_, hxt, rfl⟩ := mem_closure_iff_nhds.1 (hBx b' hb') t ht
      exact hst.ne_of_mem hxs hxt rfl
    obtain ⟨S, h1, h2, h3, hSb, hS⟩ :=
      exists_wellOrdered_tendsto_of_chain
        (by obtain ⟨y, -, hy⟩ := hmeetB univ isOpen_univ (mem_univ x); exact ⟨y, hy⟩)
        hchain hmeetB
    exact ⟨S, h1, h2, h3, hSb.trans inter_subset_left, hS⟩

end TopologyByExample.CompletelyNormalNoetherianRadial
