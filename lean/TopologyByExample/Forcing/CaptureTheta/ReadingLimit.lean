/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.TowerLimit
public import TopologyByExample.Forcing.CaptureTheta.LimitStep
public import TopologyByExample.Forcing.CaptureTheta.DirectLimitClosure

/-!
# Countable-cofinality limit `StrongThetaTower` and `CutState`

We assemble the concrete `cf(δ) = ω` limit-stage closure theorems from
`TowerLimit.lean`, `LimitStep.lean`, `DirectLimit.lean`, and
`GoodModel.lean` (`notes/forcing/eight-models/extensions.md` lines 317–377):

1. `limit_strongThetaTower`: constructs a `StrongThetaTower M X` at a limit
   cut `δ` from a tower of ccc posets `order n`, projections `forget n k`,
   coherent right-paddings `embed n k`, and cofinal quotient links
   (with `evalSet`/stage-wise quotient maps).
2. `limit_cutState_of_wide`: packages `CaptureWide.limit_ccc`, a limit
   `StrongThetaTower`, and `limit_sections_countable_cof` into a complete
   `CutState M X C f δ` at any `cf(δ) = ω` limit cut of a wide iteration.
3. `cofinal_good_model_and_generic`: combines `exists_good_cut_model` with
   `limit_rank_meets_antichain` to record the exact master-condition +
   rank-descent pattern for induced generics at `cf(δ) = ω` limits.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true} {G : Set ZFSet.{u}}
  {X δ f θ N D p₀ : ZFSet.{u}}

/-- Assemble a `StrongThetaTower M X` at a limit cut `δ` from ccc limit orders
`order n`, forcing projections `forget n k`, adjoint right-paddings `embed n k`,
and the quotient link at each base arity `n : ℕ`. -/
@[nolint defsWithUnderscore]
def limit_strongThetaTower
    (order : ℕ → ForcingPoset M.carrier)
    (forget : ℕ → ℕ → ZFSet.{u})
    (ccc : ∀ n, HasCCC M.carrier (order n))
    (proj : ∀ n k, HasProjection (order n) (order (n + k)) (forget n k))
    (quotient : ∀ (n : ℕ) (G : Set ZFSet.{u}) (hG : IsGeneric (order n) G) (k : ℕ),
      ∃ e ∈ (M.extend (order n) hG).carrier,
        ZFSet.IsFunc (positives (M.extend (order n) hG).carrier X (zfNat k))
          (quotientCarrier (order n) (order (n + k)) (forget n k) G) e ∧
        ∀ A ∈ positives (M.extend (order n) hG).carrier X (zfNat k),
          ∀ B ∈ positives (M.extend (order n) hG).carrier X (zfNat k),
            (quotientPoset (order n) (order (n + k)) (forget n k) (proj n k) hG).Compat
              (apply e A) (apply e B) →
            Positive (M.extend (order n) hG).carrier X (zfNat k) (A ∩ B))
    (embed : ℕ → ℕ → ZFSet.{u} → ZFSet.{u})
    (embed_mem : ∀ n k p, p ∈ (order n).P → embed n k p ∈ (order (n + k)).P)
    (embed_mono : ∀ n k p q, (order n).Le p q →
      (order (n + k)).Le (embed n k p) (embed n k q))
    (embed_def : ∀ n k, Definable2 M.carrier fun p q ↦ p ∈ (order n).P ∧ q = embed n k p)
    (embed_add : ∀ n k r p, p ∈ (order n).P →
      embed n (k + r) p = embed (n + k) r (embed n k p))
    (forget_embed : ∀ n k p, p ∈ (order n).P → apply (forget n k) (embed n k p) = p)
    (pull_cone : ∀ n k b p, b ∈ (order (n + k)).P → p ∈ (order n).P →
      (order n).Le (apply (forget n k) b) p → (order (n + k)).Le b (embed n k p)) :
    StrongThetaTower M X where
  order := order
  forget := forget
  ccc := ccc
  proj := proj
  quotient := quotient
  embed := embed
  embed_mem := embed_mem
  embed_mono := embed_mono
  embed_def := embed_def
  embed_add := embed_add
  forget_embed := forget_embed
  pull_cone := pull_cone

/-- Assemble a `CutState M X C f δ` at a `cf(δ) = ω` limit cut of a wide
iteration using `CaptureWide.limit_ccc`, a `StrongThetaTower M X`, and
`limit_sections_countable_cof`. -/
@[nolint defsWithUnderscore]
def limit_cutState_of_wide (I : C.Iter f δ)
    (hX : X ∈ M.carrier)
    (h0 : ∅ ∈ δ) (hl : ∀ k ∈ δ, insert k k ∈ δ)
    (hs : ∀ j, ∀ h : j ∈ δ, Safe (I.stage j h))
    (hprep : Prepared I)
    (T : StrongThetaTower M X) (hbase : T.order 0 = I.poset)
    (hcov : ∀ (G : Set ZFSet.{u}) (hg : IsGeneric I.poset G),
      ∃ J ∈ (M.extend I.poset hg).carrier, IsCountableIn (M.extend I.poset hg).carrier J ∧
        ∀ n ∈ ZFSet.omega.{u},
          ∀ A ∈ borel (M.extend I.poset hg).carrier X (more n),
            ∃ Y : ZFSet.{u} → ZFSet.{u},
              (∀ j ∈ J, Y j ∈ (M.extend I.poset hg).carrier) ∧
              Definable2 (M.extend I.poset hg).carrier (fun j y ↦ y = Y j) ∧
              (∀ j ∈ J, Y j ⊆ X) ∧
              (∀ j ∈ J, IsCountableIn (M.extend I.poset hg).carrier (Y j)) ∧
              ∀ t ∈ tuples (M.extend I.poset hg).carrier X (more n), t ∈ A →
                ∃ j ∈ J, ∃ u ∈ A, Same n t u ∧
                  (apply u n ∈ Y j ∨ ∃ r ∈ n, apply u n = apply t r)) :
    CutState M X C f δ :=
  limit_cut_state I h0 hl hs hprep T.toThetaTower hbase fun G hg ↦ by
    obtain ⟨J, hJm, hJc, hJcov⟩ := hcov G hg
    exact limit_sections_countable_cof hX hg hJm hJc hJcov

/-- Master-condition + rank-descent witness for induced generics at a
`cf(δ) = ω` limit cut (`extensions.md` lines 320–349): finds a master
condition `q ≤ p₀` for `CaptureWide.distinguished hD` over `N ≺ H(θ)^M`
and proves any ranked maximal antichain `A` of `P` is densely met. -/
theorem cofinal_good_model_and_generic {P : ForcingPoset M.carrier}
    {A : Set ZFSet.{u}} {rank : ZFSet.{u} → ZFSet.{u}}
    (hD : D ∈ M.carrier)
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPN : (distinguished hD).P ∈ N) (hLeN : (distinguished hD).le ∈ N)
    (hp₀ : p₀ ∈ (distinguished hD).P) (hp₀N : p₀ ∈ N)
    (hstep : ∀ p ∈ P.P, ∀ β, rank p = β →
      (∃ r ∈ P.P, P.Le r p ∧ ∃ a ∈ A, P.Compat r a) ∨
      ∃ q ∈ P.P, P.Le q p ∧ rank q ∈ β) :
    (∃ q ∈ (distinguished hD).P, (distinguished hD).Le q p₀ ∧
      ∀ E ∈ N, (distinguished hD).IsDense E →
        ∃ r ∈ E, r ∈ N ∧ (distinguished hD).Le q r) ∧
    (∀ p ∈ P.P, ∃ r ∈ P.P, P.Le r p ∧ ∃ a ∈ A, P.Compat r a) :=
  ⟨exists_good_cut_model hD hθM hθReg hEl hPN hLeN hp₀ hp₀N,
   limit_rank_meets_antichain hstep⟩

/-- Every function `x : ω → δ` into a limit ordinal `δ ∈ M.carrier` stays
strictly below `δ` along with its successors. -/
theorem cofinal_seq_mem_limit {δ : ZFSet.{u}} (hδM : δ ∈ M.carrier)
    (hl : ∀ k ∈ δ, insert k k ∈ δ) {x : ZFSet.{u}}
    (hx : x ∈ funsIn M.carrier ZFSet.omega.{u} δ) :
    ∀ n ∈ ZFSet.omega.{u}, apply x n ∈ δ ∧ insert (apply x n) (apply x n) ∈ δ := by
  obtain ⟨_, hxf⟩ := (mem_funsIn omega_mem hδM).mp hx
  intro n hn
  have hmem := apply_mem_codomain hxf hn
  exact ⟨hmem, hl _ hmem⟩

end TopologyByExample.Forcing.CaptureTheta
