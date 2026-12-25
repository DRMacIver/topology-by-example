/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.Below
public import TopologyByExample.Forcing.CaptureBorelStep.Preserve
public import TopologyByExample.Forcing.CaptureTheta.Extension

/-!
# The `Θ_{i, n}` inductive state across a wide iteration

We bundle the four induction statements of `notes/forcing/eight-models/extensions.md`
at a completed cut `i` of a wide iteration `C : Plan M.carrier true`:

1. `CutState`: carries `iter : C.Iter f i`, `safe : CaptureWide.Safe iter`,
   `tower : ThetaTower M X` with `tower.order 0 = iter.poset`, and
   `sections` in every `iter.poset`-generic extension.
2. Immediate corollaries: `CutState.traceCCC` (from `ThetaTower.traceCCC`),
   `CutState.aleph1_eq` (from `ThetaTower.aleph1_eq`), and `CutState.ccc`
   (from `safe.ccc`).
3. `CutState.at_limit`: builds the `CutState` at a limit cut `δ` from safe
   prefixes, the limit `ThetaTower` (whose `ccc n` follows from
   `CaptureWide.limit_ccc`), and `sections_union_countable_of_sub`
   (`extensions.md` lines 361–377).
4. `CutState.at_successor`: advances `CutState` across any `WideStep`
   (fan, Case 1 `S` tree, or Case 2 `C_l ↾ B` Borel cone).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureWideModels

variable {M : CTM.{u}} {C : Plan M.carrier true} {G : Set ZFSet.{u}}
  {i j δ f X : ZFSet.{u}}

/-- The `extensions.md` induction invariant at cut `i` of a wide iteration. -/
structure CutState (M : CTM.{u}) (X : ZFSet.{u}) (C : Plan M.carrier true)
    (f i : ZFSet.{u}) where
  /-- The iteration prefix through cut `i`. -/
  iter : C.Iter f i
  /-- Safety (closed presentation + ccc) of `iter`. -/
  safe : Safe iter
  /-- The tower of extra-vertex ccc orders `Θ_{i, n}` over `M`. -/
  tower : ThetaTower M X
  /-- Identification of the zero-vertex order `Θ_{i, 0}` with `iter.poset`. -/
  base_eq : tower.order 0 = iter.poset
  /-- `CaptureTraces.Sections` holds in every `iter.poset`-generic extension. -/
  sections : ∀ (G : Set ZFSet.{u}) (hg : IsGeneric iter.poset G),
    CaptureTraces.Sections (M.extend _ hg).carrier X

namespace CutState

/-- The prefix order `iter.poset` satisfies `HasCCC`. -/
theorem ccc (st : CutState M X C f i) : HasCCC M.carrier st.iter.poset :=
  st.safe.ccc

/-- `ω₁` is preserved in every `iter.poset`-generic extension. -/
theorem aleph1_eq (st : CutState M X C f i) (hg : IsGeneric st.iter.poset G) :
    aleph1In (M.extend _ hg).carrier = aleph1In M.carrier := by
  have haux : ∀ (P : ForcingPoset M.carrier) (hG : IsGeneric P G),
      P = st.tower.order 0 → aleph1In (M.extend P hG).carrier = aleph1In M.carrier := by
    intro P hG hP
    subst hP
    exact st.tower.aleph1_eq hG
  exact haux st.iter.poset hg st.base_eq.symm

/-- `TraceCCC` holds in every `iter.poset`-generic extension (via `ThetaTower.traceCCC`). -/
theorem traceCCC (st : CutState M X C f i) (hg : IsGeneric st.iter.poset G) :
    TraceCCC (M.extend _ hg).carrier X := by
  have haux : ∀ (P : ForcingPoset M.carrier) (hG : IsGeneric P G),
      P = st.tower.order 0 → TraceCCC (M.extend P hG).carrier X := by
    intro P hG hP
    subst hP
    exact st.tower.traceCCC hG
  exact haux st.iter.poset hg st.base_eq.symm

/-- Advance a `CutState` to a successor stage `insert j j` given a `WideStep`,
a lifted/shifted `ThetaTower`, and the successor `Sections` preservation. -/
@[nolint defsWithUnderscore]
def at_successor (iter : C.Iter f (insert j j)) (hs : WideStep iter X)
    (hprev : CutState M X C f j) (hprep : Prepared iter)
    (tower : ThetaTower M X) (h0 : tower.order 0 = iter.poset)
    (hsec : ∀ (G : Set ZFSet.{u}) (hg : IsGeneric iter.poset G),
      CaptureTraces.Sections (M.extend _ hg).carrier X) :
    CutState M X C f (insert j j) where
  iter := iter
  safe := ⟨hprep, wideStep_ccc hs hprev.ccc⟩
  tower := tower
  base_eq := h0
  sections := hsec

/-- Advance a `CutState` to a limit cut `δ` using `CaptureWide.limit_ccc`,
the limit `ThetaTower`, and `sections_union_countable_of_sub` (`extensions.md`
lines 361–377). -/
@[nolint defsWithUnderscore]
def at_limit (iter : C.Iter f δ) (h0δ : ∅ ∈ δ)
    (hlim : ∀ k ∈ δ, insert k k ∈ δ)
    (hprep : Prepared iter)
    (hsafe : ∀ k, ∀ hk : k ∈ δ, Safe (iter.stage k hk))
    (tower : ThetaTower M X) (h0 : tower.order 0 = iter.poset)
    (hX : X ∈ M.carrier)
    (hcover : ∀ (G : Set ZFSet.{u}) (hg : IsGeneric iter.poset G)
      (n : ZFSet.{u}), n ∈ ZFSet.omega →
      ∀ (A : ZFSet.{u}), A ∈ borel (M.extend _ hg).carrier X (more n) →
      ∃ I ∈ (M.extend _ hg).carrier, IsCountableIn (M.extend _ hg).carrier I ∧
        ∃ Y : ZFSet.{u} → ZFSet.{u},
          (∀ k ∈ I, Y k ∈ (M.extend _ hg).carrier) ∧
          Definable2 (M.extend _ hg).carrier (fun k y ↦ y = Y k) ∧
          (∀ k ∈ I, Y k ⊆ X) ∧
          (∀ k ∈ I, IsCountableIn (M.extend _ hg).carrier (Y k)) ∧
          ∀ t ∈ tuples (M.extend _ hg).carrier X (more n), t ∈ A →
            ∃ k ∈ I, ∃ u ∈ A, Same n t u ∧
              (apply u n ∈ Y k ∨ ∃ r ∈ n, apply u n = apply t r)) :
    CutState M X C f δ where
  iter := iter
  safe := ⟨hprep, wide_limit_ccc iter h0δ hlim hsafe⟩
  tower := tower
  base_eq := h0
  sections := fun G hg n hn A hA ↦ by
    have hsub : M.carrier ⊆ (M.extend iter.poset hg).carrier :=
      subset_genericExtension iter.poset hg.one_mem
    have hAsub := borel_sub (V := (M.extend iter.poset hg).carrier)
      (hsub hX) (hsub (trans omega_mem (next_nat hn))) hA
    obtain ⟨I, hIm, hIc, Y, hYm, hYd, hYs, hYcnt, hhit⟩ := hcover G hg n hn A hA
    exact sections_union_countable_of_sub hIm hIc (hsub hX) hAsub hYm hYd hYs hYcnt hhit

end CutState

end TopologyByExample.Forcing.CaptureTheta
