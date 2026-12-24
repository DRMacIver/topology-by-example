/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.LimitReadTab
public import TopologyByExample.Forcing.CaptureWideModels.PairLimitEmbed
public import TopologyByExample.Forcing.CaptureWideModels.PairInduced
public import TopologyByExample.Forcing.CaptureWideModels.WideLimitState
public import TopologyByExample.Forcing.CaptureWideModels.WideStepFan
public import TopologyByExample.Forcing.CaptureWideModels.WideStepTree

/-!
# Limit-stage tower bundle for `PairIter` at `cf(δ) = ω`

We assemble the verified limit-stage modules (`LimitCodes`, `LimitReadTab`,
`PairLimitEmbed`, `PairInduced`, `PairDirectSystem`, `WideLimitState`) into
a single cohesive bundle `PairLimitBundle` over a `WideSource`:

1. `PairLimitBundle.ccc`: `HasCCC s.middle.carrier (I n).poset` for all `n`
   (via `pairIter_limit_ccc_of_books`), and hence `HasCCC` for `roPoset (I n).poset`
   (via `CaptureTheta.ro_ccc`).
2. `PairLimitBundle.proj`: `HasProjection (roPoset (I n).poset) (roPoset (I (n + k)).poset)`
   from `PairIter.completeEmbed_of_pad` and `PairIter.roProj_of_padEmbed`.
3. `PairLimitBundle.read_table`: uniform internal reading table on `(I n).poset`
   from `PairIter.exists_limit_read_table`.
4. `PairLimitBundle.sections`: `CaptureTraces.Sections` at the limit cut `δ`
   from `PairIter.sections_at_limit`.
5. `PairLimitBundle.localizes`: single ground list covering countably many
   earlier-cut lists via `PairIter.localizes_at_limit`.
6. `PairLimitBundle.traceCCC`: `TraceCCC` in every `(I 0).poset`-generic
   extension from a limit `ThetaTower` based at `(I 0).poset`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CapturePatterns CaptureStart
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep

/-- Coherent family of `PairIter` books over `extraZero c n` at a limit ordinal
`δ ⊆ s.base.κ`, equipped with the verified limit-stage data (`Safe` prefixes,
base-padding embeddings, single-coordinate reading tables, and limit covering). -/
structure PairLimitData (s : WideSource.{u}) (c : Construction s.middle.carrier)
    (δ : ZFSet.{u}) where
  /-- Base wide iteration book at cut `δ` supplying `CaptureWide.Prepared`. -/
  baseBook : ZFSet.{u}
  /-- Base wide iteration at cut `δ`. -/
  baseIter : s.base.Iter baseBook δ
  /-- Nonempty cut hypothesis. -/
  zero_mem : (∅ : ZFSet.{u}) ∈ δ
  /-- Limit ordinal hypothesis. -/
  is_limit : ∀ k ∈ δ, insert k k ∈ δ
  /-- Preparation of the empty prefix of `baseIter`. -/
  prepared_zero : CaptureWide.Prepared (baseIter.stage _ zero_mem)
  /-- Extra-vertex iteration books for each arity `n : ℕ`. -/
  books : ℕ → ZFSet.{u}
  /-- Valid `PairIter` over `extraZero c n` for each arity `n : ℕ`. -/
  iters : ∀ n : ℕ, PairIter s.base (extraZero c n) (books n) δ
  /-- Every proper prefix stage of every `iters n` is `Safe`. -/
  safe_stages : ∀ (n : ℕ) (j : ZFSet.{u}) (hj : j ∈ δ), ((iters n).stage j hj).Safe
  /-- Base complete embedding `extraZero c n → extraZero c (n + k)`. -/
  baseEmbed : ∀ n k : ℕ, CompleteEmbedding (extraZero c n) (extraZero c (n + k))
  /-- Forward monotonicity of `PairTest` along `baseEmbed`. -/
  test_mono : ∀ n k : ℕ, ∀ j ∈ δ, ∀ a ∈ (extraZero c n).P, ∀ u e e',
    PairTest (books n) j a u e e' →
    PairTest (books (n + k)) j (apply (baseEmbed n k).fn a) u e e'
  /-- Preservation of incompatibility along `padGraph`. -/
  incompat_pres : ∀ n k : ℕ, ∀ x ∈ (iters n).poset.P, ∀ y ∈ (iters n).poset.P,
    ¬ (iters n).poset.Compat x y →
    ¬ (iters (n + k)).poset.Compat
      (apply (PairIter.padGraph (iters n) (iters (n + k)) (baseEmbed n k).fn) x)
      (apply (PairIter.padGraph (iters n) (iters (n + k)) (baseEmbed n k).fn) y)
  /-- Predensity/reduction for `padGraph` (supplied by `completeEmbed_predense_of_rank`). -/
  reduction_pres : ∀ n k : ℕ, ∀ y ∈ (iters (n + k)).poset.P,
    ∃ x ∈ (iters n).poset.P,
      ∀ z ∈ (iters n).poset.P, (iters n).poset.Le z x →
        (iters (n + k)).poset.Compat
          (apply (PairIter.padGraph (iters n) (iters (n + k)) (baseEmbed n k).fn) z) y

namespace PairLimitData

variable {s : WideSource.{u}} {c : Construction s.middle.carrier} {δ : ZFSet.{u}}

/-- Every extra-vertex limit order `(L.iters n).poset` satisfies `HasCCC`
via `pairIter_limit_ccc_of_books` (no `qccc` on `C.sys.tail ∅` required). -/
theorem ccc (L : PairLimitData s c δ) (n : ℕ) :
    HasCCC s.middle.carrier (L.iters n).poset :=
  pairIter_limit_ccc_of_books (L.iters n) L.baseIter L.zero_mem L.is_limit
    L.prepared_zero (L.safe_stages n)

/-- Every regular-open completion `roPoset (L.iters n).poset` satisfies `HasCCC`. -/
theorem ro_ccc (L : PairLimitData s c δ) (n : ℕ) :
    HasCCC s.middle.carrier (roPoset (L.iters n).poset) :=
  CaptureTheta.ro_ccc (L.ccc n)

/-- The canonical complete embedding `(L.iters n).poset ↪ (L.iters (n + k)).poset`
induced by `baseEmbed n k`. -/
def embed (L : PairLimitData s c δ) (n k : ℕ) :
    CompleteEmbedding (L.iters n).poset (L.iters (n + k)).poset :=
  PairIter.completeEmbed_of_pad (L.iters n) (L.iters (n + k)) (L.baseEmbed n k)
    (L.test_mono n k) (L.incompat_pres n k) (L.reduction_pres n k)

/-- The exact forcing projection between regular-open completions
`roPoset (L.iters (n + k)).poset → roPoset (L.iters n).poset`. -/
theorem ro_proj (L : PairLimitData s c δ) (n k : ℕ) :
    HasProjection (roPoset (L.iters n).poset) (roPoset (L.iters (n + k)).poset)
      (roProjGraph (L.embed n k)) :=
  PairIter.roProj_of_padEmbed (L.iters n) (L.iters (n + k)) (L.embed n k)

/-- The canonical generic `n`-tuple name in `(L.iters n).poset`. -/
def zName (L : PairLimitData s c δ) (n : ℕ) : ZFSet.{u} :=
  (L.iters n).sacksZName

/-- `zName` is a valid `(L.iters n).poset`-name. -/
theorem zName_isName (L : PairLimitData s c δ) (n : ℕ) :
    Name (L.iters n).poset (L.zName n) :=
  (L.iters n).sacksZName_isName

/-- `zName` evaluates to an `n`-tuple of Cantor reals in every generic extension. -/
theorem zName_mem_tuples (L : PairLimitData s c δ) (n : ℕ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (L.iters n).poset G) :
    val G (L.zName n) ∈
      tuples (s.middle.extend (L.iters n).poset hG).carrier
        (cantorRealsIn (s.middle.extend (L.iters n).poset hG).carrier) (zfNat n) :=
  (L.iters n).sacksZName_mem_tuples hG

/-- Uniform internal reading table on `(L.iters n).poset` over `W₀`, assembled
from a base reading table on `extraZero c n` and a single-coordinate table via
`PairIter.exists_limit_read_table`. -/
theorem read_table (L : PairLimitData s c δ) {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    {n : ℕ} (hn : 0 < n) (hMW₀ : s.middle.carrier ⊆ W₀)
    {f_base f_coord : ZFSet.{u}}
    (hfb_m : f_base ∈ W₀)
    (hfb_f : ZFSet.IsFunc (extraZero c n).P (powersetIn W₀ (codeBase (zfNat n))) f_base)
    (hfb_ev : ∀ a ∈ (extraZero c n).P,
      ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_base a) A)
    (hfc_m : f_coord ∈ W₀)
    (hfc_f : ZFSet.IsFunc (L.iters n).poset.P (powersetIn W₀ (codeBase (zfNat n))) f_coord)
    (hfc_ev : ∀ q ∈ (L.iters n).poset.P,
      ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_coord q) A)
    (hagree_pair : ∀ a ∈ (extraZero c n).P, ∀ u ∈ s.base.pool δ, ∀ k ∈ dom u,
      ∀ {b v}, b ∈ (extraZero c n).P → v ∈ s.base.pool δ →
      (L.iters n).poset.Compat (ZFSet.pair b v) (ZFSet.pair a (restrict u (insert k k))) →
      ∀ x y, ZFSet.pair k x ∈ guide v s.base.indices →
        ZFSet.pair k y ∈ guide u s.base.indices → x = y) :
    ∃ f_read ∈ W₀,
      ZFSet.IsFunc (L.iters n).poset.P (powersetIn W₀ (codeBase (zfNat n))) f_read ∧
      (∀ q ∈ (L.iters n).poset.P,
        ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) A) ∧
      ∀ G, ∀ hG : IsGeneric (L.iters n).poset G,
        W₀ ⊆ (s.middle.extend (L.iters n).poset hG).carrier →
        ∀ z ∈ tuples (s.middle.extend (L.iters n).poset hG).carrier
          (cantorRealsIn (s.middle.extend (L.iters n).poset hG).carrier) (zfNat n),
        (∀ a ∈ (extraZero c n).P, ZFSet.pair a ∅ ∈ G ↔
          evalCodeOn (s.middle.extend (L.iters n).poset hG).carrier n (apply f_base a) z) →
        (∀ a ∈ (extraZero c n).P, ∀ u ∈ s.base.pool δ, ∀ j ∈ dom u,
          ZFSet.pair a (restrict u (insert j j)) ∈ G ↔
            evalCodeOn (s.middle.extend (L.iters n).poset hG).carrier n
              (apply f_coord (ZFSet.pair a (restrict u (insert j j)))) z) →
        ∀ q ∈ (L.iters n).poset.P,
          q ∈ G ↔ evalCodeOn (s.middle.extend (L.iters n).poset hG).carrier n
            (apply f_read q) z :=
  (L.iters n).exists_limit_read_table hn hMW₀ hfb_m hfb_f hfb_ev hfc_m hfc_f hfc_ev hagree_pair

/-- `CaptureTraces.Sections` at the limit cut `δ` from countable-cofinality
hitting sets. -/
theorem sections (L : PairLimitData s c δ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (L.iters 0).poset G)
    {J : ZFSet.{u}} (hJ : J ∈ (s.middle.extend (L.iters 0).poset hG).carrier)
    (hJc : IsCountableIn (s.middle.extend (L.iters 0).poset hG).carrier J)
    (hcov : ∀ m ∈ ZFSet.omega.{u},
      ∀ A ∈ borel (s.middle.extend (L.iters 0).poset hG).carrier c.X (more m),
        ∃ Y : ZFSet.{u} → ZFSet.{u},
          (∀ k ∈ J, Y k ∈ (s.middle.extend (L.iters 0).poset hG).carrier) ∧
          Definable2 (s.middle.extend (L.iters 0).poset hG).carrier (fun k y ↦ y = Y k) ∧
          (∀ k ∈ J, Y k ⊆ c.X) ∧
          (∀ k ∈ J, IsCountableIn (s.middle.extend (L.iters 0).poset hG).carrier (Y k)) ∧
          ∀ t ∈ tuples (s.middle.extend (L.iters 0).poset hG).carrier c.X (more m), t ∈ A →
            ∃ k ∈ J, ∃ u ∈ A, Same m t u ∧
              (apply u m ∈ Y k ∨ ∃ r ∈ m, apply u m = apply t r)) :
    CaptureTraces.Sections (s.middle.extend (L.iters 0).poset hG).carrier c.X :=
  (L.iters 0).sections_at_limit c.mem_X hG hJ hJc hcov

/-- Localization at the limit cut `δ`: combines countably many ground lists
into a single ground list in `s.middle.carrier`. -/
theorem localizes (L : PairLimitData s c δ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (L.iters 0).poset G)
    (hfix : FixedCounts s.middle.carrier (s.middle.extend (L.iters 0).poset hG).carrier)
    {J A : ZFSet.{u}} {Y : ZFSet.{u} → ZFSet.{u}}
    (hJ : J ∈ s.middle.carrier) (hJc : IsCountableIn s.middle.carrier J)
    (hA : A ∈ s.middle.carrier)
    (hY_def : Definable2 (s.middle.extend (L.iters 0).poset hG).carrier fun k y ↦ y = Y k)
    (hY_mem : ∀ k ∈ J, Y k ∈ (s.middle.extend (L.iters 0).poset hG).carrier)
    (hY_sub : ∀ k ∈ J, Y k ⊆ A)
    (hY_cnt : ∀ k ∈ J, IsCountableIn (s.middle.extend (L.iters 0).poset hG).carrier (Y k)) :
    ∃ U ∈ s.middle.carrier, U ⊆ A ∧ IsCountableIn s.middle.carrier U ∧
      ∀ k ∈ J, Y k ⊆ U :=
  (L.iters 0).localizes_at_limit hG hfix hJ hJc hA hY_def hY_mem hY_sub hY_cnt

/-- `TraceCCC` in every `(L.iters 0).poset`-generic extension from a limit
`ThetaTower` based at `(L.iters 0).poset`. -/
theorem traceCCC (L : PairLimitData s c δ) (T : ThetaTower s.middle c.X)
    (hbase : T.order 0 = (L.iters 0).poset) {G : Set ZFSet.{u}}
    (hG : IsGeneric (L.iters 0).poset G) :
    TraceCCC (s.middle.extend (L.iters 0).poset hG).carrier c.X := by
  have hG' : IsGeneric (T.order 0) G := hbase.symm ▸ hG
  have htr := T.traceCCC hG'
  have hcast : ∀ {P Q : ForcingPoset s.middle.carrier} (h : P = Q)
      (h1 : IsGeneric P G) (h2 : IsGeneric Q G),
      (s.middle.extend P h1).carrier = (s.middle.extend Q h2).carrier := by
    intro P Q h _ _; subst h; rfl
  have hcast_tr : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → TraceCCC W₁ c.X → TraceCCC W₂ c.X := by
    intro _ _ _ _ h; subst h; exact id
  exact hcast_tr (hcast hbase hG' hG) htr

end PairLimitData

end TopologyByExample.Forcing.CaptureWideModels
