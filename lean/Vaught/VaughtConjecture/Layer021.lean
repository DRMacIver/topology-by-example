/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Data.Set.Finite.Range
public import VaughtConjecture.Layer017

/-!
# `VaughtConjecture.Layer021`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CappedDonorFace
section _Consolidated_001

/-! # Literal common faces

The face identification of the capped-donor reference data (`CappedDonor.Ref.face`, with its
lawfulness transport `face_respects`) derived from **literal face restrictions**: when the
request scheme `P` restricted along `fP` and the private scheme `C` restricted along `fC` are the
same domain `F` (as `SemScheme`s), the lower sets `(fP[univ], KA)` of `P` and `(fC[univ], KA)`
of `C` are identified through `F` (`commonFace`), and restricted lawfulness transports along the
identification in both directions (`commonFace_respects`), by the existing transport of respect
along a face restriction (`RespectsSemanticsBelow.restrictFace` / `.of_restrictFace`) and the
transport along an equality of domains (`castBelow_respects`).  The underlying cell of the
identification is computed by `commonFace_val`; the identification preserves grades
(`commonFace_grade`) and the identifications at two grades agree on a common cell
(`commonFace_val_congr`), which is what makes it a graded identification of the whole literal
root; labels transport along an equality of stage types by `StageType.label_castCell`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open CellScheme.restrictFace

/-- Labels transport along an equality of stage types. -/
theorem StageType.label_castCell {α : Ordinal.{0}} {n : ℕ} {X Y : S α n} (h : X = Y)
    (c : Cell X.scheme.scheme) :
    Y.label (SemScheme.castCell (congrArg StageType.scheme h) c) = X.label c := by
  subst h; rfl

namespace CappedDonor

/-- Transport of a lower set along an equality of domains. -/
def castBelow {n : ℕ} {X Y : SemScheme n} (h : X = Y) (BJ : Finset (Fin n) × ℕ) :
    X.scheme.below BJ ≃ Y.scheme.below BJ :=
  Equiv.cast (congrArg (fun Z : SemScheme n => Z.scheme.below BJ) h)

theorem castBelow_val {n : ℕ} {X Y : SemScheme n} (h : X = Y) (BJ : Finset (Fin n) × ℕ)
    (d : X.scheme.below BJ) : (castBelow h BJ d).1 = SemScheme.castCell h d.1 := by
  subst h; rfl

theorem castBelow_castBelow_symm {n : ℕ} {X Y : SemScheme n} (h : X = Y)
    (BJ : Finset (Fin n) × ℕ) (d : Y.scheme.below BJ) :
    castBelow h BJ (castBelow h.symm BJ d) = d := by
  subst h; rfl

theorem castBelow_symm_castBelow {n : ℕ} {X Y : SemScheme n} (h : X = Y)
    (BJ : Finset (Fin n) × ℕ) (d : X.scheme.below BJ) :
    castBelow h.symm BJ (castBelow h BJ d) = d := by
  subst h; rfl

theorem castBelow_symm {n : ℕ} {X Y : SemScheme n} (h : X = Y) (BJ : Finset (Fin n) × ℕ) :
    (castBelow h BJ).symm = castBelow h.symm BJ := by
  subst h; rfl

/-- Restricted lawfulness transports along an equality of domains. -/
theorem castBelow_respects {n : ℕ} {X Y : SemScheme n} (h : X = Y) (BJ : Finset (Fin n) × ℕ)
    (r : Y.scheme.below BJ → ExtOrd) :
    RespectsSemanticsBelow Y.rows BJ r ↔
      RespectsSemanticsBelow X.rows BJ (fun d => r (castBelow h BJ d)) := by
  subst h; exact Iff.rfl

/-- Transport of a cell along an equality of domains keeps its grade. -/
theorem castCell_grade {n : ℕ} {X Y : SemScheme n} (h : X = Y) (c : Cell X.scheme) :
    Y.scheme.grade (SemScheme.castCell h c) = X.scheme.grade c := by
  subst h; rfl

section CommonFace

variable {n nP J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J} {F : SemScheme n}
  (fP : Fin n ↪ Fin (nP + 1)) (hvP : Finset.univ.image fP ∈ P.scheme.plan)
  (hP : P.restrictFace fP hvP = F)
  (fC : Fin n ↪ Fin J) (hvC : Finset.univ.image fC ∈ C.scheme.plan)
  (hC : C.restrictFace fC hvC = F) (KA : ℕ)

/-- The face bijection on the request side. -/
noncomputable abbrev bP :
    (P.restrictFace fP hvP).scheme.below (Finset.univ, KA) ≃
      P.scheme.below (Finset.univ.image fP, KA) :=
  belowEquiv P.scheme fP hvP (BJ' := (Finset.univ, KA)) (BJ := (Finset.univ.image fP, KA)) rfl

/-- The face bijection on the private side. -/
noncomputable abbrev bC :
    (C.restrictFace fC hvC).scheme.below (Finset.univ, KA) ≃
      C.scheme.below (Finset.univ.image fC, KA) :=
  belowEquiv C.scheme fC hvC (BJ' := (Finset.univ, KA)) (BJ := (Finset.univ.image fC, KA)) rfl

/-- **The identification of the two copies of a literally common face**: through the common
restriction `F`, along the bijections `belowEquiv` of the face restrictions. -/
noncomputable def commonFace :
    P.scheme.below (Finset.univ.image fP, KA) ≃ C.scheme.below (Finset.univ.image fC, KA) :=
  (bP fP hvP KA).symm.trans
    ((castBelow hP (Finset.univ, KA)).trans
      ((castBelow hC.symm (Finset.univ, KA)).trans (bC fC hvC KA)))

theorem commonFace_apply (a : P.scheme.below (Finset.univ.image fP, KA)) :
    commonFace fP hvP hP fC hvC hC KA a =
      bC fC hvC KA (castBelow hC.symm (Finset.univ, KA)
        (castBelow hP (Finset.univ, KA) ((bP fP hvP KA).symm a))) := rfl

theorem commonFace_symm_apply (e : C.scheme.below (Finset.univ.image fC, KA)) :
    (commonFace fP hvP hP fC hvC hC KA).symm e =
      bP fP hvP KA (castBelow hP.symm (Finset.univ, KA)
        (castBelow hC (Finset.univ, KA) ((bC fC hvC KA).symm e))) := by
  simp only [commonFace, Equiv.symm_trans_apply, Equiv.symm_symm, castBelow_symm]

/-- The underlying cell of the identification. -/
theorem commonFace_val (a : P.scheme.below (Finset.univ.image fP, KA)) :
    (commonFace fP hvP hP fC hvC hC KA a).1 =
      toCell C.scheme fC hvC (SemScheme.castCell hC.symm (SemScheme.castCell hP
        ((bP fP hvP KA).symm a).1)) := by
  change (toCell C.scheme fC hvC (castBelow hC.symm (Finset.univ, KA)
    (castBelow hP (Finset.univ, KA) ((bP fP hvP KA).symm a))).1) = _
  rw [castBelow_val, castBelow_val]

/-- The identification preserves grades. -/
theorem commonFace_grade (a : P.scheme.below (Finset.univ.image fP, KA)) :
    C.scheme.grade (commonFace fP hvP hP fC hvC hC KA a).1 = P.scheme.grade a.1 := by
  rw [commonFace_val]
  change (C.restrictFace fC hvC).scheme.grade (SemScheme.castCell hC.symm
    (SemScheme.castCell hP ((bP fP hvP KA).symm a).1)) = _
  rw [castCell_grade, castCell_grade]
  exact congrArg P.scheme.grade (toCell_belowEquiv_symm_val P.scheme fP hvP
    (BJ' := (Finset.univ, KA)) (BJ := (Finset.univ.image fP, KA)) rfl a)

/-- The identifications at two grades agree on a common cell. -/
theorem commonFace_val_congr {KA' : ℕ} (a : P.scheme.below (Finset.univ.image fP, KA))
    (a' : P.scheme.below (Finset.univ.image fP, KA')) (h : a.1 = a'.1) :
    (commonFace fP hvP hP fC hvC hC KA a).1 = (commonFace fP hvP hP fC hvC hC KA' a').1 := by
  have e1 : toCell P.scheme fP hvP ((bP fP hvP KA).symm a).1 = a.1 :=
    toCell_belowEquiv_symm_val P.scheme fP hvP (BJ' := (Finset.univ, KA))
      (BJ := (Finset.univ.image fP, KA)) rfl a
  have e2 : toCell P.scheme fP hvP ((bP fP hvP KA').symm a').1 = a'.1 :=
    toCell_belowEquiv_symm_val P.scheme fP hvP (BJ' := (Finset.univ, KA'))
      (BJ := (Finset.univ.image fP, KA')) rfl a'
  have e : ((bP fP hvP KA).symm a).1 = ((bP fP hvP KA').symm a').1 :=
    toCell_injective P.scheme fP hvP (e1.trans (h.trans e2.symm))
  rw [commonFace_val, commonFace_val, e]

/-- **Restricted lawfulness transports along the identification**, in both directions. -/
theorem commonFace_respects (r : C.scheme.below (Finset.univ.image fC, KA) → ExtOrd) :
    RespectsSemanticsBelow C.rows (Finset.univ.image fC, KA) r ↔
      RespectsSemanticsBelow P.rows (Finset.univ.image fP, KA)
        (fun a => r (commonFace fP hvP hP fC hvC hC KA a)) := by
  constructor
  · intro hr
    have h1 := hr.restrictFace (f := fC) (hr := hvC) (BJ' := (Finset.univ, KA)) rfl
    have h2 := (castBelow_respects hC.symm (Finset.univ, KA) _).mp h1
    have h3 := (castBelow_respects hP (Finset.univ, KA) _).mp h2
    have h4 := h3.of_restrictFace (f := fP) (hr := hvP) (BJ' := (Finset.univ, KA)) rfl
    exact h4
  · intro hr
    have h1 : RespectsSemanticsBelow (P.restrictFace fP hvP).rows (Finset.univ, KA)
        (fun d => r (commonFace fP hvP hP fC hvC hC KA (bP fP hvP KA d))) :=
      hr.restrictFace (f := fP) (hr := hvP) (BJ' := (Finset.univ, KA)) rfl
    have e1 : (fun d => r (commonFace fP hvP hP fC hvC hC KA (bP fP hvP KA
        (castBelow hP.symm (Finset.univ, KA) (castBelow hP (Finset.univ, KA) d))))) =
        fun d => r (commonFace fP hvP hP fC hvC hC KA (bP fP hvP KA d)) :=
      funext fun d => by rw [castBelow_symm_castBelow]
    have h2 : RespectsSemanticsBelow F.rows (Finset.univ, KA)
        (fun d => r (commonFace fP hvP hP fC hvC hC KA
          (bP fP hvP KA (castBelow hP.symm (Finset.univ, KA) d)))) := by
      refine (castBelow_respects hP (Finset.univ, KA) _).mpr ?_
      rw [e1]
      exact h1
    have e2 : (fun d => r (commonFace fP hvP hP fC hvC hC KA (bP fP hvP KA
        (castBelow hP.symm (Finset.univ, KA) (castBelow hC (Finset.univ, KA)
          (castBelow hC.symm (Finset.univ, KA) d)))))) =
        fun d => r (commonFace fP hvP hP fC hvC hC KA
          (bP fP hvP KA (castBelow hP.symm (Finset.univ, KA) d))) :=
      funext fun d => by rw [castBelow_castBelow_symm]
    have h3 : RespectsSemanticsBelow (C.restrictFace fC hvC).rows (Finset.univ, KA)
        (fun d => r (commonFace fP hvP hP fC hvC hC KA (bP fP hvP KA
          (castBelow hP.symm (Finset.univ, KA) (castBelow hC (Finset.univ, KA) d))))) := by
      refine (castBelow_respects hC.symm (Finset.univ, KA) _).mpr ?_
      rw [e2]
      exact h2
    have h4 : RespectsSemanticsBelow C.rows (Finset.univ.image fC, KA)
        (fun e => r (commonFace fP hvP hP fC hvC hC KA (bP fP hvP KA
          (castBelow hP.symm (Finset.univ, KA) (castBelow hC (Finset.univ, KA)
            ((bC fC hvC KA).symm e)))))) :=
      h3.of_restrictFace (f := fC) (hr := hvC) (BJ' := (Finset.univ, KA)) rfl
    have he : (fun e => r (commonFace fP hvP hP fC hvC hC KA (bP fP hvP KA
        (castBelow hP.symm (Finset.univ, KA) (castBelow hC (Finset.univ, KA)
          ((bC fC hvC KA).symm e)))))) = r := by
      funext e
      rw [← commonFace_symm_apply fP hvP hP fC hvC hC KA e, Equiv.apply_symm_apply]
    rw [← he]
    exact h4

end CommonFace

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CommonChartSupply
section _Consolidated_002

/-! # Common source charts and their one-step supply

The small vocabulary shared by the direct selected-chart consumer
(`Knight/SelectedCommonCharts.lean`) and the historical fair-chain consumer
(`Knight/CommonChartChain.lean`), placed below both so that the direct consumer does not import
the chain module.

* `CommonChartNode` — one common full source chart, with no higher-stage witness attached;
* `CommonChartExtension` / `CommonChartStepSupply` — one density witness absorbing a requested
  point, and forcing-lite local density of all common charts;
* `GoodCommonChartExtension` / `RestrictedCommonChartStepSupply Good` — the
  construction-selected restriction: density is required only below good charts, and the
  extension stays good.

The declarations were moved verbatim from `Knight/CommonChartChain.lean`, which re-exports this
module; their names and signatures are unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w

namespace KnightRealization

variable {M₁ M₂ : Type w}
variable {α : LimitStage}
variable {A₁ : KnightRealization α M₁} {A₂ : KnightRealization α M₂}

/-- One common full source chart, with no higher-stage witness attached. -/
structure CommonChartNode where
  arity : ℕ
  tuple₁ : Fin arity ↪ M₁
  tuple₂ : Fin arity ↪ M₂
  type : S α.1 arity
  eval₁ : A₁.eval tuple₁ = some type
  eval₂ : A₂.eval tuple₂ = some type

/-- One density witness below a common chart: extend both coordinate tuples
and absorb whichever side's point is currently scheduled. -/
structure CommonChartExtension
    (nd : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (z : M₁ ⊕ M₂) where
  next : CommonChartNode (A₁ := A₁) (A₂ := A₂)
  emb : Fin nd.arity ↪ Fin next.arity
  trans₁ : emb.trans next.tuple₁ = nd.tuple₁
  trans₂ : emb.trans next.tuple₂ = nd.tuple₂
  serves_left : ∀ x, z = Sum.inl x → ∃ i, next.tuple₁ i = x
  serves_right : ∀ y, z = Sum.inr y → ∃ i, next.tuple₂ i = y

/-- Forcing-lite producer interface: every finite common chart has an
extension meeting either next carrier requirement. -/
def CommonChartStepSupply : Prop :=
  ∀ (nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)) (z : M₁ ⊕ M₂),
    Nonempty (CommonChartExtension nd z)

/-- A density witness which stays inside a declared construction-reached
subclass.  This is the useful weak-amalgamation shape: no claim is made about
arbitrary common charts outside `Good`. -/
structure GoodCommonChartExtension
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop)
    (nd : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (z : M₁ ⊕ M₂) where
  extension : CommonChartExtension nd z
  good_next : Good extension.next

/-- Construction-relative forcing interface.  Density is required only below
nodes satisfying the invariant which defines the selected closed subcategory. -/
def RestrictedCommonChartStepSupply
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop) : Prop :=
  ∀ (nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)), Good nd →
    ∀ z : M₁ ⊕ M₂, Nonempty (GoodCommonChartExtension Good nd z)

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.FiniteCutReceiving
section _Consolidated_003

/-! # Finite-cut receiving: the observation interface

This is the existing receiving predicate, moved unchanged below its producers and
applications. Cutoffs are observations; no claim that arbitrary capping preserves
lawfulness is made. Exact consistency separately supplies literal root retention.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight
open TypeTower StageType KnightRealization Value ExtOrd
universe w
variable {α : LimitStage} {M : Type w}

/-- **Finite-cut receiving** (FC): over a realized root `t ↦ p`, a legal one-point candidate `P`
over `p`, and a proper cutoff `δ` below the stage, some actual coface `q` over `t` on the exact
scheme of `P` agrees with `P` below `δ`. -/
def FiniteCutReceiving (R : KnightRealization α M) : Prop :=
  ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
    ∀ (P : S α.1 (n + 1)), IsCoface p P →
      ∀ δ : ExtOrd, ⊥ < δ → δ < ofOrd α.1 →
        ∃ (y : M) (hy : y ∉ Set.range t) (q : S α.1 (n + 1)), R.eval (snoc t y hy) = some q ∧
          ∃ h : q.scheme = P.scheme,
            ∀ d, min (q.label d) δ = min (P.label (SemScheme.castCell h d)) δ

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.FiniteTupleGeometry
section _Consolidated_004

/-! # Finite tuple and padded-face geometry

Factorization, append embeddings and designated faces, independent of request enumeration
and infinite runs. All occurrence equations retain their original names and definitions.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight
open TypeTower Value ExtOrd
universe w
namespace FixedHeight
open KnightRealization
variable {M : Type w} {β : LimitStage}

/-- Factors through an injective tuple are unique. -/
theorem emb_factor_unique {n N : ℕ} {t : Fin n ↪ M} {w : Fin N ↪ M}
    {f g : Fin n ↪ Fin N} (hf : f.trans w = t) (hg : g.trans w = t) : f = g := by
  refine Function.Embedding.ext fun i => w.injective ?_
  have h1 : w (f i) = t i := congrArg (fun e : Fin n ↪ M => e i) hf
  have h2 : w (g i) = t i := congrArg (fun e : Fin n ↪ M => e i) hg
  exact h1.trans h2.symm

/-- A face of a factoring tuple factors through the composite. -/
theorem trans_factor {k n N : ℕ} {t : Fin n ↪ M} {w : Fin N ↪ M} {g : Fin n ↪ Fin N}
    (hg : g.trans w = t) (f : Fin k ↪ Fin n) : (f.trans g).trans w = f.trans t := by
  ext i
  exact congrArg (fun e : Fin n ↪ M => e (f i)) hg

/-- An embedding avoiding the last index factors through the initial segment. -/
theorem exists_factor_castSucc {k n : ℕ} (g : Fin k ↪ Fin (n + 1))
    (hg : Fin.last n ∉ Set.range g) :
    ∃ g₀ : Fin k ↪ Fin n, g = g₀.trans Fin.castSuccEmb := by
  have hne : ∀ i, g i ≠ Fin.last n := fun i h => hg ⟨i, h⟩
  refine ⟨⟨fun i => (g i).castPred (hne i), fun i j hij => ?_⟩, ?_⟩
  · apply g.injective
    have := congrArg Fin.castSucc hij
    simpa [Fin.castSucc_castPred] using this
  · ext i
    exact congrArg Fin.val (Fin.castSucc_castPred (g i) (hne i)).symm

/-- The face of the one-point extension over the face `g` of the base: `extendFace g` maps
`i < n` to `(g i).castSucc` and the new last index to the new last index — the embedding
along which a coface of the master restricts to a coface of the face. -/
def extendFace {n N : ℕ} (g : Fin n ↪ Fin N) : Fin (n + 1) ↪ Fin (N + 1) :=
  ⟨Fin.snoc (fun i => (g i).castSucc) (Fin.last N),
    Fin.snoc_injective_of_injective (Fin.castSucc_injective N |>.comp g.injective)
      (fun ⟨i, hi⟩ => (Fin.castSucc_lt_last (g i)).ne hi)⟩

@[simp] theorem extendFace_castSucc {n N : ℕ} (g : Fin n ↪ Fin N) (i : Fin n) :
    extendFace g (Fin.castSucc i) = (g i).castSucc := by
  simp [extendFace]

@[simp] theorem extendFace_last {n N : ℕ} (g : Fin n ↪ Fin N) :
    extendFace g (Fin.last n) = Fin.last N := by
  simp [extendFace]

/-- The `extendFace` equation on concatenations: extending the master event tuple restricts
along `extendFace g` to the extension of the face tuple. -/
theorem extendFace_trans_snoc {n N : ℕ} (g : Fin n ↪ Fin N) {w : Fin N ↪ M} {y : M}
    (hyw : y ∉ Set.range w) (hyt : y ∉ Set.range (g.trans w)) :
    (extendFace g).trans (snoc w y hyw) = snoc (g.trans w) y hyt := by
  ext i
  induction i using Fin.lastCases with
  | last => simp [snoc]
  | cast i => simp [snoc]

/-- The padded event tuple: the master `w` followed by the fresh block `ys`. -/
def appendEmb {N m : ℕ} (w : Fin N ↪ M) (ys : Fin m ↪ M)
    (hdisj : ∀ j, ys j ∉ Set.range w) : Fin (N + m) ↪ M :=
  ⟨Fin.append w ys, by
    intro a b hab
    induction a using Fin.addCases with
    | left i =>
      induction b using Fin.addCases with
      | left i' =>
        rw [Fin.append_left, Fin.append_left] at hab
        rw [w.injective hab]
      | right j' =>
        rw [Fin.append_left, Fin.append_right] at hab
        exact absurd ⟨i, hab⟩ (hdisj j')
    | right j =>
      induction b using Fin.addCases with
      | left i' =>
        rw [Fin.append_right, Fin.append_left] at hab
        exact absurd ⟨i', hab.symm⟩ (hdisj j)
      | right j' =>
        rw [Fin.append_right, Fin.append_right] at hab
        rw [ys.injective hab]⟩

@[simp] theorem appendEmb_castAdd {N m : ℕ} (w : Fin N ↪ M) (ys : Fin m ↪ M)
    (hdisj : ∀ j, ys j ∉ Set.range w) (i : Fin N) :
    appendEmb w ys hdisj (Fin.castAdd m i) = w i :=
  Fin.append_left _ _ i

@[simp] theorem appendEmb_natAdd {N m : ℕ} (w : Fin N ↪ M) (ys : Fin m ↪ M)
    (hdisj : ∀ j, ys j ∉ Set.range w) (j : Fin m) :
    appendEmb w ys hdisj (Fin.natAdd N j) = ys j :=
  Fin.append_right _ _ j

/-- The master is the initial face of the padded event tuple. -/
theorem castAddEmb_trans_appendEmb {N m : ℕ} (w : Fin N ↪ M) (ys : Fin m ↪ M)
    (hdisj : ∀ j, ys j ∉ Set.range w) :
    (Fin.castAddEmb m).trans (appendEmb w ys hdisj) = w := by
  ext i
  exact appendEmb_castAdd w ys hdisj i

/-- An embedding avoiding the fresh block factors through the initial segment. -/
theorem exists_factor_castAdd {j N m : ℕ} (g : Fin j ↪ Fin (N + m))
    (hg : ∀ i, (g i).val < N) :
    ∃ g₀ : Fin j ↪ Fin N, g = g₀.trans (Fin.castAddEmb m) := by
  refine ⟨⟨fun i => ⟨(g i).val, hg i⟩, fun i i' hii => ?_⟩, ?_⟩
  · have hii' : (⟨(g i).val, hg i⟩ : Fin N) = ⟨(g i').val, hg i'⟩ := hii
    exact g.injective (Fin.ext (congrArg (Fin.val : Fin N → ℕ) hii'))
  · ext i
    rfl

/-- The designated extended face of a `k`-padded one-point master extension: `i < n` goes to
`g i` in the initial block, the new last index to the new last index (the designated
coordinate, AFTER the padding block). -/
def extendFacePad (k : ℕ) {n N : ℕ} (g : Fin n ↪ Fin N) :
    Fin (n + 1) ↪ Fin (N + (k + 1)) where
  toFun := Fin.snoc (fun i => Fin.castAdd (k + 1) (g i)) (Fin.last (N + k))
  inj' := Fin.snoc_injective_of_injective
    (fun a b hab => g.injective
      (Fin.ext (congrArg (Fin.val : Fin (N + (k + 1)) → ℕ) hab)))
    (fun ⟨i, hi⟩ => by
      have h1 : (Fin.castAdd (k + 1) (g i)).val < N := Fin.castAdd_lt _ (g i)
      have hi' : Fin.castAdd (k + 1) (g i) = Fin.last (N + k) := hi
      rw [hi'] at h1
      simp only [Fin.val_last] at h1
      omega)

@[simp] theorem extendFacePad_castSucc (k : ℕ) {n N : ℕ} (g : Fin n ↪ Fin N) (i : Fin n) :
    extendFacePad k g (Fin.castSucc i) = Fin.castAdd (k + 1) (g i) := by
  simp [extendFacePad]

@[simp] theorem extendFacePad_last (k : ℕ) {n N : ℕ} (g : Fin n ↪ Fin N) :
    extendFacePad k g (Fin.last n) = Fin.last (N + k) := by
  simp [extendFacePad]

/-- The old face factors the padded face through the initial segment. -/
theorem castSuccEmb_trans_extendFacePad (k : ℕ) {n N : ℕ} (g : Fin n ↪ Fin N) :
    Fin.castSuccEmb.trans (extendFacePad k g) = g.trans (Fin.castAddEmb (k + 1)) := by
  ext i
  exact congrArg Fin.val (extendFacePad_castSucc k g i)

/-- The padded face of the padded event tuple is the one-point extension of the face tuple
at the designated coordinate. -/
theorem extendFacePad_trans_appendEmb {k n N : ℕ} (g : Fin n ↪ Fin N) {w : Fin N ↪ M}
    {ys : Fin (k + 1) ↪ M} (hdisj : ∀ j, ys j ∉ Set.range w)
    (hyt : ys (Fin.last k) ∉ Set.range (g.trans w)) :
    (extendFacePad k g).trans (appendEmb w ys hdisj) =
      snoc (g.trans w) (ys (Fin.last k)) hyt := by
  ext i
  induction i using Fin.lastCases with
  | last =>
    change appendEmb w ys hdisj (extendFacePad k g (Fin.last n)) = _
    rw [extendFacePad_last]
    have hlast : Fin.last (N + k) = Fin.natAdd N (Fin.last k) := by
      ext
      simp
    rw [hlast, appendEmb_natAdd]
    simp [snoc]
  | cast i =>
    change appendEmb w ys hdisj (extendFacePad k g (Fin.castSucc i)) = _
    rw [extendFacePad_castSucc, appendEmb_castAdd]
    simp [snoc]
/-- Zero padding: `extendFacePad 0` is `extendFace`. -/
theorem extendFacePad_zero {n N : ℕ} (g : Fin n ↪ Fin N) :
    extendFacePad 0 g = extendFace g := by
  ext i
  induction i using Fin.lastCases with
  | last =>
    change (extendFacePad 0 g (Fin.last n)).val = (extendFace g (Fin.last n)).val
    rw [extendFacePad_last, extendFace_last]
    rfl
  | cast i =>
    change (extendFacePad 0 g (Fin.castSucc i)).val = (extendFace g (Fin.castSucc i)).val
    rw [extendFacePad_castSucc, extendFace_castSucc]
    rfl

end FixedHeight
end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.ModelMap
section _Consolidated_005

/-! # Modelhood transports along a bijection of carriers (#46 probe, prerequisite; #73 audit)

`TypeTower/Basic.lean` (#111) transports the two consistency predicates and the two covering
predicates of a realization along an isomorphism of carriers (`IsIso.isExactParentConsistent`,
…), and shows that a realization isomorphic to `R` *is* a push-forward `R.map e`
(`IsIso.map_eq`).  What was missing — named by the #73 audit, and the prerequisite of the #46
bounded limit probe — is the same transport for the four existential-closure clauses of
Def. 3.2.1, i.e. for full modelhood: `KnightRealization.IsModel.map`.

Each clause is an existential over tuples and points of the carrier whose stage-type content
(family membership, the coface equation) does not mention the carrier at all, so the witnesses
push through `e : M ≃ N` verbatim: the tuple `t` of `N` pulls back to `t ∘ e⁻¹`, the clause at
`R` produces `y ∉ range (t ∘ e⁻¹)` and a stage type `q`, and `e y ∉ range t` realizes the same
`q` over `t` in `R.map e` (`RealizesSome.map`, from the concatenation identity
`snoc_trans_symm`: `(t⌢(e y)) ∘ e⁻¹ = (t ∘ e⁻¹)⌢y`).

Consequence (stated as `isModelClass_map` / `prolongsToIn_isModelClass_iff_on` in
`Knight/ProlongationNormalization.lean`, where the target class `IsModelClass` lives): the
model class is closed under push-forward, so by `prolongsToIn_iff_prolongsToOnIn` every certified
link
`ProlongsToIn IsModel` normalizes to Knight's literal Def. 5.1.1 shape — an actual model **on
the carrier of the source** whose reduct **equals** the source.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w w'

namespace KnightRealization

variable {α : LimitStage} {M : Type w} {N : Type w'} {n : ℕ}

/-- If `y` avoids the pulled-back tuple `t ∘ e⁻¹`, then `e y` avoids `t`. -/
theorem not_mem_range_trans_of_not_mem {e : M ≃ N} {t : Fin n ↪ N} {y : M}
    (hy : y ∉ Set.range (t.trans e.symm.toEmbedding)) : e y ∉ Set.range t := by
  rintro ⟨i, hi⟩
  exact hy ⟨i, by simp [Function.Embedding.trans_apply, hi]⟩

/-- Concatenation commutes with pulling back along `e⁻¹`:
`(t⌢(e y)) ∘ e⁻¹ = (t ∘ e⁻¹)⌢y`. -/
theorem snoc_trans_symm (e : M ≃ N) (t : Fin n ↪ N) {y : M}
    (hy : y ∉ Set.range (t.trans e.symm.toEmbedding)) :
    (snoc t (e y) (not_mem_range_trans_of_not_mem hy)).trans e.symm.toEmbedding =
      snoc (t.trans e.symm.toEmbedding) y hy := by
  ext i
  refine Fin.lastCases ?_ (fun j => ?_) i
  · simp
  · simp

/-- **Realized families push forward along a bijection of carriers**: if `R` realizes some
member of `U` over the pulled-back tuple `t ∘ e⁻¹` as a coface of `p`, then `R.map e` realizes
the same member over `t`.  The stage-type data (`q ∈ U`, `IsCoface p q`) is untouched: only
the witnesses move, through `e`. -/
theorem RealizesSome.map {R : KnightRealization α M} (e : M ≃ N) {t : Fin n ↪ N}
    {p : S α.1 n} {U : Set (S α.1 (n + 1))}
    (h : R.RealizesSome (t.trans e.symm.toEmbedding) p U) :
    RealizesSome (R.map e) t p U := by
  obtain ⟨y, hy, q, hqU, hqc, hq⟩ := h
  refine ⟨e y, not_mem_range_trans_of_not_mem hy, q, hqU, hqc, ?_⟩
  rw [Realization.map_eval, snoc_trans_symm e t hy, hq]

/-- **Modelhood transports along a bijection of carriers** (the missing lemma of the #73
audit; the prerequisite of the #46 limit probe): the push-forward `R.map e` of a model is a
model.  Clauses (2)/(3) are the generic #111 transports; the four existential-closure clauses
push their witnesses through `e` (`RealizesSome.map`). -/
theorem IsModel.map {R : KnightRealization α M} (h : R.IsModel) (e : M ≃ N) :
    IsModel (R.map e) where
  nonempty := h.nonempty.map e
  consistent :=
    Realization.IsIso.isExactParentConsistent (Realization.isIso_map e R) h.consistent
  covering :=
    Realization.IsIso.isInitialSegmentCovering (Realization.isIso_map e R) h.covering
  genSat t p hp D hD := by
    rw [Realization.map_eval] at hp
    exact (h.genSat _ p hp D hD).map e
  bottomPattern t p hp D hD q' hq' hext := by
    rw [Realization.map_eval] at hp
    exact (h.bottomPattern _ p hp D hD q' hq' hext).map e
  uniformity t p hp γ hγ hγα := by
    rw [Realization.map_eval] at hp
    exact (h.uniformity _ p hp γ hγ hγα).map e
  highGradeDominance t p hp γ hγα := by
    rw [Realization.map_eval] at hp
    exact (h.highGradeDominance _ p hp γ hγα).map e

/-- Modelhood transports along any isomorphism of realizations (`IsIso.map_eq`: an isomorphic
realization *is* a push-forward). -/
theorem IsIso.isModel {R : KnightRealization α M} {R' : KnightRealization α N} {e : M ≃ N}
    (hi : R.IsIso R' e) (h : R.IsModel) : IsModel R' :=
  hi.map_eq ▸ h.map e

/-- Modelhood of the push-forward is modelhood (`map_symm_map`). -/
theorem isModel_map_iff {R : KnightRealization α M} (e : M ≃ N) :
    IsModel (R.map e) ↔ R.IsModel :=
  ⟨fun h => Realization.map_symm_map e R ▸ h.map e.symm, fun h => h.map e⟩

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_005
