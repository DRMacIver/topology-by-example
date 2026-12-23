/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.GoodModel
public import TopologyByExample.Forcing.CaptureTheta.ExtraModel

/-!
# The extension property and induced-generic combinators

We formalize the core abstract combinators for Statements 2, 3, and 4
of `notes/forcing/eight-models/extensions.md`:

1. `ExtensionProp`: states that a projection `π : Q → P` between
   extra-vertex orders matches existence of fresh distinct witnesses
   outside every countable exclusion set (`extensions.md` lines 31–44).
2. `extension_step_borel`: the two-model witness composition lemma for a
   `C_l` successor step (`extensions.md` lines 290–300).
3. `extension_compose`: composition of `ExtensionProp` across an
   intermediate forcing projection `R → Q → P`.
4. `sections_union_countable_of_sub`: taking the countable union of ground
   hitting sets across countably many cuts `i ∈ N ∩ δ` yields a single
   countable hitting set for `Sections` at a limit (`extensions.md`
   lines 361–377).
5. `exists_compat_of_rank`: well-founded rank descent reaches a direct
   compatibility witness in `A` (at rank `0`) once each positive rank has a
   strengthening of strictly smaller rank (`extensions.md` lines 331–349).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]

/-- The abstract extension property (`extensions.md` lines 31–44) for a
projection `π` sending an event `b` on `Q` to an event `πb` on `P`, relative
to a family of countable exclusion sets `Excl` and a witness predicate `Sat`
for fresh tuples `y ∈ Y`. -/
def ExtensionProp {X Y : Type*} (πb : X → Prop) (Sat : X → Y → Prop)
    (Avoids : Y → Set Y → Prop) (Excl : Set (Set Y)) : Prop :=
  ∀ x, πb x ↔ ∀ D ∈ Excl, ∃ y, Avoids y D ∧ Sat x y

/-- Forward implication of `ExtensionProp`: if every exclusion set admits a
fresh witness, then the projection holds. -/
theorem extension_forward {X Y : Type*} {πb : X → Prop} {Sat : X → Y → Prop}
    {Avoids : Y → Set Y → Prop} {Excl : Set (Set Y)}
    (h : ∀ x, (∀ D ∈ Excl, ∃ y, Avoids y D ∧ Sat x y) → πb x)
    {x : X} (hw : ∀ D ∈ Excl, ∃ y, Avoids y D ∧ Sat x y) : πb x :=
  h x hw

/-- Two-model composition lemma for the extension property at a `C_l` step
(`extensions.md` lines 290–300): given a positive condition `A(z)` forcing
`D(x, z)`, picking `z₀ ∈ A` outside `M'` gives `D(x, z₀)`, the first
extension property over `M` gives `y` outside `M' ∪ {z₀}` with `R(x, y, z₀)`,
and the second extension property over `M'` turns `z₀` into a witness that
`A(z) ∧ R(x, y, z)` is positive. -/
theorem extension_step_borel {Y Z : Type*}
    {A : Z → Prop} {D : Z → Prop} {R : Y → Z → Prop}
    {PosZ : (Z → Prop) → Prop}
    {M'Y : Set Y} {M'Z : Set Z}
    (hA_gives_z₀ : ∃ z₀ ∉ M'Z, A z₀ ∧ D z₀)
    (hext_M : ∀ z₀, D z₀ → ∃ y ∉ M'Y, R y z₀)
    (hext_M' : ∀ y ∉ M'Y, (∃ z₀ ∉ M'Z, A z₀ ∧ R y z₀) →
      PosZ (fun z ↦ A z ∧ R y z)) :
    ∃ y ∉ M'Y, PosZ (fun z ↦ A z ∧ R y z) := by
  obtain ⟨z₀, hz₀, hAz₀, hDz₀⟩ := hA_gives_z₀
  obtain ⟨y, hy, hRyz₀⟩ := hext_M z₀ hDz₀
  exact ⟨y, hy, hext_M' y hy ⟨z₀, hz₀, hAz₀, hRyz₀⟩⟩

/-- Composition of the extension property across an intermediate step
(`extensions.md` line 354): if `π₁ b` holds at `x` iff there is a fresh `y`
with `π₂ b` at `(x, y)`, and `π₂ b` holds at `(x, y)` iff there is a fresh `z`
with `b` at `(x, y, z)`, then `π₁ b` holds at `x` iff there is a fresh pair
`(y, z)` with `b` at `(x, y, z)`. -/
theorem extension_compose {X Y Z : Type*}
    {π₁ : X → Prop} {π₂ : X → Y → Prop} {b : X → Y → Z → Prop}
    {D_Y : Set Y} {D_Z : Y → Set Z}
    (h₁ : ∀ x, π₁ x ↔ ∃ y ∉ D_Y, π₂ x y)
    (h₂ : ∀ x y, π₂ x y ↔ ∃ z ∉ D_Z y, b x y z) (x : X) :
    π₁ x ↔ ∃ y ∉ D_Y, ∃ z ∉ D_Z y, b x y z :=
  (h₁ x).trans (exists_congr fun y ↦ and_congr_right fun _ ↦ h₂ x y)

/-- Taking the union of ground hitting sets across a countable family of cuts
`I ⊆ δ` yields a single countable hitting set in `V` (`extensions.md`
lines 361–377), assuming `A ⊆ tuples V X (more n)`. -/
theorem sections_union_countable_of_sub {I X n A : ZFSet.{u}}
    (hI : I ∈ V) (hIc : IsCountableIn V I) (hX : X ∈ V)
    (hAsub : A ⊆ tuples V X (more n))
    {Y : ZFSet.{u} → ZFSet.{u}}
    (hY_mem : ∀ i ∈ I, Y i ∈ V)
    (hY_def : Definable2 V fun i y ↦ y = Y i)
    (hY_sub : ∀ i ∈ I, Y i ⊆ X)
    (hY_cnt : ∀ i ∈ I, IsCountableIn V (Y i))
    (hhit : ∀ t ∈ tuples V X (more n), t ∈ A →
      ∃ i ∈ I, ∃ u ∈ A, Same n t u ∧
        (apply u n ∈ Y i ∨ ∃ j ∈ n, apply u n = apply t j)) :
    ∃ Z ∈ V, Z ⊆ X ∧ IsCountableIn V Z ∧ Hits n A Z := by
  obtain ⟨f, hfM, hff, hfr⟩ := exists_selector_of_definable hI (powersetIn_mem hX)
    (P := fun i y ↦ y = Y i) hY_def
    fun i hi ↦ ⟨Y i, (mem_powersetIn hX).mpr ⟨hY_mem i hi, hY_sub i hi⟩, rfl⟩
  let Z := ZFSet.sUnion (ran f)
  have hZm : Z ∈ V := sUnion_mem (ran_mem hfM)
  have hZsub : Z ⊆ X := by
    intro x hx
    obtain ⟨y, hy, hxy⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨i, hi⟩ := mem_ran.mp hy
    have hiI := (ZFSet.pair_mem_prod.mp (hff.1 hi)).1
    have hyeq : y = Y i := by
      rw [← apply_eq_of_mem (isFunction_of_isFunc hff) hi]; exact hfr i hiI
    exact hY_sub i hiI (hyeq ▸ hxy)
  have hZcnt : IsCountableIn V Z :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hfM)
      (countable_range hI hIc hfM hff)
      fun y hy ↦ by
        obtain ⟨i, hi⟩ := mem_ran.mp hy
        have hiI := (ZFSet.pair_mem_prod.mp (hff.1 hi)).1
        have hyeq : y = Y i := by
          rw [← apply_eq_of_mem (isFunction_of_isFunc hff) hi]; exact hfr i hiI
        exact hyeq ▸ hY_cnt i hiI
  refine ⟨Z, hZm, hZsub, hZcnt, fun t ht ↦ ?_⟩
  obtain ⟨i, hi, u, hu, hsame, hcase⟩ := hhit t (hAsub ht) ht
  refine ⟨u, hu, hsame, hcase.imp_left fun hmem ↦ ZFSet.mem_sUnion.mpr ⟨Y i, ?_, hmem⟩⟩
  exact mem_ran.mpr ⟨i, hfr i hi ▸ graph hff hi⟩

/-- Well-founded rank-descent lemma for meeting a model maximal antichain
at a limit stage (`extensions.md` lines 331–349): given a transitive ordering
`Le` on a condition predicate `P`, if every condition `p` of rank `β` either
extends to a condition `r ≤ p` compatible with some `a ∈ A` or has a
strengthening `q ≤ p` of strictly smaller rank `rank q ∈ β`, then every
condition `p` has a strengthening `r ≤ p` compatible with some `a ∈ A`. -/
theorem exists_compat_of_rank {P : ZFSet.{u} → Prop}
    {Le : ZFSet.{u} → ZFSet.{u} → Prop} {A : Set ZFSet.{u}}
    {Compat : ZFSet.{u} → ZFSet.{u} → Prop}
    {rank : ZFSet.{u} → ZFSet.{u}}
    (hle_trans : ∀ r q p, Le r q → Le q p → Le r p)
    (hstep : ∀ p, P p → ∀ β, rank p = β →
      (∃ r, P r ∧ Le r p ∧ ∃ a ∈ A, Compat r a) ∨
      ∃ q, P q ∧ Le q p ∧ rank q ∈ β) :
    ∀ p, P p → ∃ r, P r ∧ Le r p ∧ ∃ a ∈ A, Compat r a := by
  have hmain : ∀ β, ∀ p, P p → rank p = β →
      ∃ r, P r ∧ Le r p ∧ ∃ a ∈ A, Compat r a := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro p hp hβ
      rcases hstep p hp β hβ with hhit | ⟨q, hq, hqp, hqβ⟩
      · exact hhit
      · obtain ⟨r, hr, hrq, hcomp⟩ := ih (rank q) hqβ q hq rfl
        exact ⟨r, hr, hle_trans r q p hrq hqp, hcomp⟩
  exact fun p hp ↦ hmain (rank p) p hp rfl

end TopologyByExample.Forcing.CaptureTheta
