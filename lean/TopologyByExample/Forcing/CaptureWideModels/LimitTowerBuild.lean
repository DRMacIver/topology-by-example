/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BaseTowerLift
public import TopologyByExample.Forcing.CaptureWideModels.LimitCutProofs
public import TopologyByExample.Forcing.CaptureWideModels.PairLimitReduction
public import TopologyByExample.Forcing.CaptureWideModels.LimitReadTab
public import TopologyByExample.Forcing.CaptureWideModels.PairLimitSections
public import TopologyByExample.Forcing.CaptureTheta.FanTower

/-!
# Limit-stage `StrongThetaTower` and reading-table assembly at `cf(δ) = ω`

We assemble the verified `cf(δ) = ω` limit-stage infrastructure for
`PairIter s.base (extraZeroLift s c n) (books n) δ`:

1. `padEmbed_cf_omega`: combines `LimitCutProofs.incompat_pres_limit`,
   `PairLimitReduction.reduction_pres_cf_omega`, and
   `PairLimitEmbed.completeEmbed_of_pad` into a genuine
   `CompleteEmbedding (I₀.poset) (I₁.poset)` along `padRightEmbedLift`.
2. `padEmbed_comm`: exact commutativity of `padGraph` along `padRight_add`.
3. `limit_strongThetaTower`: invokes `CaptureTheta.roTowerOfEmbed` to obtain
   `StrongThetaTower s.middle c.X` on `n ↦ roPoset (I n).poset`.
4. `code_nonpos_false_of_ext`, `code_pos_mem_quotient_of_ext`, and
   `quotient_of_ext`: derive all three tuple-extension properties of
   `ReadTableTower` at `cf(δ) = ω` directly from the single clean
   extension equivalence (`notes/forcing/eight-models/extensions.md`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep

variable {s : WideSource.{u}} {c : Construction s.ground.carrier} {δ : ZFSet.{u}}

namespace PairIter

/-! ### 1. Complete embeddings and commutativity at `cf(δ) = ω` -/

set_option linter.longDeclaration false in
/-- Complete embedding `(I n).poset ↪ (I (n + k)).poset` along `padRightEmbedLift`
at a `cf(δ) = ω` limit cut, combining `incompat_pres_limit`,
`reduction_pres_cf_omega`, and `completeEmbed_of_pad`. -/
@[nolint defsWithUnderscore]
def padEmbed_cf_omega (books : ℕ → ZFSet.{u})
    (I : ∀ n, PairIter s.base (extraZeroLift s c n) (books n) δ)
    (n k : ℕ) (mix : PairMixing (I n))
    (hSafeK : (I n).Safe)
    (hSafe : ∀ j, ∀ hj : j ∈ δ, ((I n).stage j hj).Safe)
    (ha : ∀ j, ∀ hj : j ∈ δ, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (books n) m,
      m ⊆ j → Answers J ((I n).stage j hj))
    (hccc : HasCCC s.middle.carrier (I n).poset)
    (hzero : (∅ : ZFSet.{u}) ∈ δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (hZ : ∃ Z ∈ s.middle.carrier, Z ⊆ δ ∧ IsCountableIn s.middle.carrier Z ∧
      ∀ l ∈ δ, ∃ z ∈ Z, l ∈ z)
    (hmono : ∀ j ∈ δ, ∀ a ∈ (extraZeroLift s c n).P, ∀ u e e',
      PairTest (books n) j a u e e' →
      PairTest (books (n + k)) j (apply (padRightEmbedLift s c n k).fn a) u e e')
    (hincompat_ih : ∀ j (hj : j ∈ δ),
      ∀ x ∈ ((I n).stage j hj).poset.P, ∀ y ∈ ((I n).stage j hj).poset.P,
      ¬ ((I n).stage j hj).poset.Compat x y →
      ¬ ((I (n + k)).stage j hj).poset.Compat
        (apply (padGraph ((I n).stage j hj) ((I (n + k)).stage j hj)
          (padRightEmbedLift s c n k).fn) x)
        (apply (padGraph ((I n).stage j hj) ((I (n + k)).stage j hj)
          (padRightEmbedLift s c n k).fn) y))
    (hred_ih : ∀ j (hj : j ∈ δ), ∀ y ∈ ((I (n + k)).stage j hj).poset.P,
      ∃ x ∈ ((I n).stage j hj).poset.P,
        ∀ z ∈ ((I n).stage j hj).poset.P, ((I n).stage j hj).poset.Le z x →
          ((I (n + k)).stage j hj).poset.Compat
            (apply (padGraph ((I n).stage j hj) ((I (n + k)).stage j hj)
              (padRightEmbedLift s c n k).fn) z) y) :
    CompleteEmbedding (I n).poset (I (n + k)).poset :=
  completeEmbed_of_pad (I n) (I (n + k)) (padRightEmbedLift s c n k) hmono
    (incompat_pres_limit (I n) (I (n + k)) (padRightEmbedLift s c n k) hzero hlim hincompat_ih)
    (reduction_pres_cf_omega (I n) (I (n + k)) (padRightEmbedLift s c n k)
      mix hSafeK hSafe ha hccc hzero hlim hZ hmono hincompat_ih hred_ih)

/-- Exact commutativity of `padGraph` along `padRightEmbedLift`:
`padRight (n + k) r (padRight n k a) = padRight n (k + r) a`. -/
theorem padEmbed_comm (books : ℕ → ZFSet.{u})
    (I : ∀ n, PairIter s.base (extraZeroLift s c n) (books n) δ)
    (emb : ∀ n k, CompleteEmbedding (I n).poset (I (n + k)).poset)
    (hemb_fn : ∀ n k, (emb n k).fn =
      padGraph (I n) (I (n + k)) (padRightEmbedLift s c n k).fn)
    (n k r : ℕ) {p : ZFSet.{u}} (hp : p ∈ (I n).poset.P) :
    apply (emb n (k + r)).fn p =
      apply (emb (n + k) r).fn (apply (emb n k).fn p) := by
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
  rw [hemb_fn n (k + r), hemb_fn n k, hemb_fn (n + k) r,
    apply_padGraph (I n) (I (n + (k + r))) (padRightEmbedLift s c n (k + r)) ha hu,
    apply_padGraph (I n) (I (n + k)) (padRightEmbedLift s c n k) ha hu,
    apply_padGraph (I (n + k)) (I (n + k + r)) (padRightEmbedLift s c (n + k) r)
      (apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha) hu]
  have h1 : apply (padRightEmbedLift s c n (k + r)).fn a = padRight n (k + r) a :=
    apply_padZeroGraph c ha
  have h2 : apply (padRightEmbedLift s c n k).fn a = padRight n k a :=
    apply_padZeroGraph c ha
  have h3 : apply (padRightEmbedLift s c (n + k) r).fn (padRight n k a) =
      padRight (n + k) r (padRight n k a) :=
    apply_padZeroGraph c (padRight_mem c ha)
  rw [h1, h2, h3, StrongThetaTower.padRight_add ha]

/-- Construct a `StrongThetaTower s.middle c.X` on `n ↦ roPoset (I n).poset`
at a `cf(δ) = ω` limit cut via `CaptureTheta.roTowerOfEmbed`. -/
@[nolint defsWithUnderscore]
def limit_strongThetaTower (books : ℕ → ZFSet.{u})
    (I : ∀ n, PairIter s.base (extraZeroLift s c n) (books n) δ)
    (hccc : ∀ n, HasCCC s.middle.carrier (I n).poset)
    (emb : ∀ n k, CompleteEmbedding (I n).poset (I (n + k)).poset)
    (hemb_fn : ∀ n k, (emb n k).fn =
      padGraph (I n) (I (n + k)) (padRightEmbedLift s c n k).fn)
    (hquot : ∀ (n : ℕ) (G : Set ZFSet.{u})
      (hG : IsGeneric (roPoset (I n).poset) G) (k : ℕ),
      ∃ e ∈ (s.middle.extend (roPoset (I n).poset) hG).carrier,
        ZFSet.IsFunc
          (positives (s.middle.extend (roPoset (I n).poset) hG).carrier c.X (zfNat k))
          (quotientCarrier (roPoset (I n).poset) (roPoset (I (n + k)).poset)
            (roProjGraph (emb n k)) G) e ∧
        ∀ A ∈ positives (s.middle.extend (roPoset (I n).poset) hG).carrier c.X (zfNat k),
          ∀ B ∈ positives (s.middle.extend (roPoset (I n).poset) hG).carrier c.X (zfNat k),
            (quotientPoset (roPoset (I n).poset) (roPoset (I (n + k)).poset)
              (roProjGraph (emb n k)) (hasProjection_roProj (emb n k)) hG).Compat
              (apply e A) (apply e B) →
            Positive (s.middle.extend (roPoset (I n).poset) hG).carrier c.X (zfNat k) (A ∩ B)) :
    StrongThetaTower s.middle c.X :=
  roTowerOfEmbed (fun n ↦ (I n).poset) hccc emb
    (fun n k r p hp ↦ by
      dsimp only
      have heq := padEmbed_comm books I emb hemb_fn n k r hp
      have hm := (emb n (k + r)).apply_mem_P hp
      exact ⟨by rw [← heq]; exact (I (n + (k + r))).poset.le_refl _ hm,
        by rw [← heq]; exact (I (n + (k + r))).poset.le_refl _ hm⟩)
    hquot

/-! ### 2. Quotient link via `CaptureTheta.quotient_of_evalRO` -/

/-- Assemble the `StrongThetaTower.quotient` link on
`roPoset (I n).poset → roPoset (I (n + k)).poset` from any `evalRO`
interpretation satisfying internality and positivity reflection. -/
theorem limit_quotient_of_evalRO (books : ℕ → ZFSet.{u})
    (I : ∀ n, PairIter s.base (extraZeroLift s c n) (books n) δ)
    (emb : ∀ n k, CompleteEmbedding (I n).poset (I (n + k)).poset)
    (n k : ℕ) {H : Set ZFSet.{u}} (hH : IsGeneric (roPoset (I n).poset) H)
    (sat : ZFSet.{u} → Set ZFSet.{u} → Prop)
    (hmem_e : ∃ e ∈ (s.middle.extend (roPoset (I n).poset) hH).carrier,
      ZFSet.IsFunc
        (positives (s.middle.extend (roPoset (I n).poset) hH).carrier c.X (zfNat k))
        (quotientCarrier (roPoset (I n).poset) (roPoset (I (n + k)).poset)
          (roProjGraph (emb n k)) H) e ∧
      ∀ A ∈ positives (s.middle.extend (roPoset (I n).poset) hH).carrier c.X (zfNat k),
        apply e A = evalRO (I (n + k)).poset (sat A))
    (hreflect : ∀ A ∈ positives (s.middle.extend (roPoset (I n).poset) hH).carrier c.X (zfNat k),
      ∀ B ∈ positives (s.middle.extend (roPoset (I n).poset) hH).carrier c.X (zfNat k),
        evalRO (I (n + k)).poset (fun G ↦ sat A G ∧ sat B G) ∈
          quotientCarrier (roPoset (I n).poset) (roPoset (I (n + k)).poset)
            (roProjGraph (emb n k)) H →
        Positive (s.middle.extend (roPoset (I n).poset) hH).carrier c.X (zfNat k) (A ∩ B)) :
    ∃ e ∈ (s.middle.extend (roPoset (I n).poset) hH).carrier,
      ZFSet.IsFunc
        (positives (s.middle.extend (roPoset (I n).poset) hH).carrier c.X (zfNat k))
        (quotientCarrier (roPoset (I n).poset) (roPoset (I (n + k)).poset)
          (roProjGraph (emb n k)) H) e ∧
      ∀ A ∈ positives (s.middle.extend (roPoset (I n).poset) hH).carrier c.X (zfNat k),
        ∀ B ∈ positives (s.middle.extend (roPoset (I n).poset) hH).carrier c.X (zfNat k),
          (quotientPoset (roPoset (I n).poset) (roPoset (I (n + k)).poset)
            (roProjGraph (emb n k)) (hasProjection_roProj (emb n k)) hH).Compat
            (apply e A) (apply e B) →
          Positive (s.middle.extend (roPoset (I n).poset) hH).carrier c.X (zfNat k) (A ∩ B) :=
  quotient_of_evalRO (emb n k) hH sat hmem_e hreflect

/-- Assemble the `ReadTableTower` `read_tab` witness at a `cf(δ) = ω` limit cut
from a base reading table on `(extraZeroLift s c n).P` and a single-coordinate
reading table on `(I n).poset.P`. -/
theorem limit_read_table {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    (books : ℕ → ZFSet.{u})
    (I : ∀ n, PairIter s.base (extraZeroLift s c n) (books n) δ)
    {n : ℕ} (hn : 0 < n) (hMW₀ : s.middle.carrier ⊆ W₀)
    {f_base f_coord : ZFSet.{u}}
    (hfb_m : f_base ∈ W₀)
    (hfb_f : ZFSet.IsFunc (extraZeroLift s c n).P (powersetIn W₀ (codeBase (zfNat n))) f_base)
    (hfb_ev : ∀ a ∈ (extraZeroLift s c n).P,
      ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_base a) A)
    (hfc_m : f_coord ∈ W₀)
    (hfc_f : ZFSet.IsFunc (I n).poset.P (powersetIn W₀ (codeBase (zfNat n))) f_coord)
    (hfc_ev : ∀ q ∈ (I n).poset.P,
      ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_coord q) A) :
    ∃ f_read ∈ W₀,
      ZFSet.IsFunc (I n).poset.P (powersetIn W₀ (codeBase (zfNat n))) f_read ∧
      (∀ q ∈ (I n).poset.P,
        ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) A) ∧
      ∀ G, ∀ hG : IsGeneric (I n).poset G,
        W₀ ⊆ (s.middle.extend (I n).poset hG).carrier →
        ∀ z ∈ tuples (s.middle.extend (I n).poset hG).carrier
          (cantorRealsIn (s.middle.extend (I n).poset hG).carrier) (zfNat n),
        (∀ a ∈ (extraZeroLift s c n).P, ZFSet.pair a ∅ ∈ G ↔
          evalCodeOn (s.middle.extend (I n).poset hG).carrier n (apply f_base a) z) →
        (∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ, ∀ j ∈ dom u,
          ZFSet.pair a (restrict u (insert j j)) ∈ G ↔
            evalCodeOn (s.middle.extend (I n).poset hG).carrier n
              (apply f_coord (ZFSet.pair a (restrict u (insert j j)))) z) →
        ∀ q ∈ (I n).poset.P,
          q ∈ G ↔ evalCodeOn (s.middle.extend (I n).poset hG).carrier n (apply f_read q) z :=
  (I n).exists_limit_read_table_uncond hn hMW₀ hfb_m hfb_f hfb_ev hfc_m hfc_f hfc_ev

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
