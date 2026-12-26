/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.HorizontalProfile
public import TopologyByExample.Forcing.Bridge.BorelIn
public import TopologyByExample.Forcing.Layer007
import TopologyByExample.Forcing.Universe.Partition

/-!
# Universe-polymorphic first-order formula for the horizontal cardinal profile

We encode the conjunction `HorProfile V` of:
1. `¬ BorelIn V`
2. `MeagreCoveringEqAleph1In V`
3. `¬ BoundingNumberEqAleph1In V`
4. `¬ SplittingNumberEqAleph1In V`
5. `ContinuumEqAleph2In V`
6. `HasInjectionIn V (alephNatIn V 3) (powersetIn V (aleph1In V))`

as a single closed `ZFFormula` valid in every transitive model `V : Set ZFSet.{u}` at any
universe `u`. Moreover, we show:
- `HorProfile V` implies the full 9-property non-tree cell
  `(withTree true false true true false true false false).Cell V`.
- Under `HorizontalProfile.reals_eq_of_nice_name`, `HorProfile` transfers from
  `M_even[H_real]` to `M_prep[H_real]`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel PureDelta0 UniverseProfile CaptureStart

/-- The six-part cardinal profile of the horizontal model (which entails the full
nine-property non-tree cell of `withoutTree true false true true false true false false`). -/
structure HorProfile (V : Set ZFSet.{u}) [TransitiveModel V] : Prop where
  /-- Borel's conjecture fails. -/
  not_borel : ¬ BorelIn V
  /-- The meagre covering number equals `ℵ₁`. -/
  covering : MeagreCoveringEqAleph1In V
  /-- The bounding number is strictly larger than `ℵ₁`. -/
  not_bounding : ¬ BoundingNumberEqAleph1In V
  /-- The splitting number is strictly larger than `ℵ₁`. -/
  not_splitting : ¬ SplittingNumberEqAleph1In V
  /-- The continuum equals `ℵ₂`. -/
  continuum : ContinuumEqAleph2In V
  /-- `2^ℵ₁ ≥ ℵ₃`. -/
  aleph3_inj : HasInjectionIn V (alephNatIn V 3) (powersetIn V (aleph1In V))

/-- `HorProfile V` entails the full nine-property non-tree cell of `withTree`. -/
theorem HorProfile.cell {V : Set ZFSet.{u}} [TransitiveModel V] (h : HorProfile V) :
    (withTree true false true true false true false false).Cell V := by
  have hc := mt chIn_implies_boundingNumberEqAleph1In h.not_bounding
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In h.not_bounding
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In h.not_bounding
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hpow : ¬ PowerAleph1EqContinuumIn V := fun hp ↦ by
    have h1 := hasInjectionIn_trans (alephNatIn_mem 3) (powersetIn_mem aleph1In_mem)
      (powersetIn_mem omega_mem) h.aleph3_inj hp
    have h2 := hasInjectionIn_trans (alephNatIn_mem 3) (powersetIn_mem omega_mem)
      aleph2In_mem h1 h.continuum.2
    exact not_hasInjectionIn_cardSuccIn (M := V) aleph2In_mem h2
  constructor <;>
    simp [withTree, hc, hpow, h.not_splitting, h.not_bounding, hd, h.covering, hn,
      h.not_borel, hP]

/-! ### Universe-polymorphic `PureFormula` building blocks -/

/-- Bounded definition of `IsInjection (ρ a) (ρ b) (ρ f)`. -/
private theorem injD0 (a b f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ a) (ρ b) (ρ f)) := by
  refine ((isFunc a b f).and (ball a (ball (a + 1) (ball (b + 2)
    ((pair_mem 2 0 (f + 3)).imp ((pair_mem 1 0 (f + 3)).imp (eq 2 1))))))).of_iff fun _ ↦ ?_
  simp only [envCons_zero, envCons_succ, IsInjection]

/-- `PureFormula` definition of `HasInjectionIn T (ρ a) (ρ b)`. -/
private theorem hasInjF (a b : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ HasInjectionIn T (ρ a) (ρ b)) := by
  refine (PureFormula.ex (injD0 (a + 1) (b + 1) 0).toPureFormula).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, HasInjectionIn]

/-- `ρ a` is the cardinal successor of `ρ w` in `T`. -/
private theorem isCardSuccF (w a : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      ZFSet.IsOrdinal (ρ a) ∧ ¬ HasInjectionIn T (ρ a) (ρ w) ∧
      ∀ b ∈ ρ a, HasInjectionIn T b (ρ w)) := by
  refine ((isOrdinal a).toPureFormula.and
    ((hasInjF a w).not.and (PureFormula.ball a (hasInjF 0 (w + 1))))).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]

/-- `ρ P` equals `powersetIn T (ρ a)`. -/
private theorem isPowF (a P : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      ∀ x ∈ T, x ∈ ρ P ↔ x ⊆ ρ a) := by
  refine (PureFormula.all ((mem 0 (P + 1)).iff (subset 0 (a + 1))).toPureFormula).of_iff
    fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]

/-- `ρ W` equals `funsIn T (ρ a) (ρ b)`. -/
private theorem isFunsF (a b W : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      ∀ f ∈ T, f ∈ ρ W ↔ ZFSet.IsFunc (ρ a) (ρ b) f) := by
  refine (PureFormula.all ((mem 0 (W + 1)).iff (isFunc (a + 1) (b + 1) 0)).toPureFormula).of_iff
    fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]

/-- Bounded `Sparse` predicate for nowhere-dense trees in `2^{<ω}`. -/
private def SparseAt (S t : ZFSet.{u}) : Prop :=
  t ⊆ S ∧ ∀ s ∈ S, ∃ u ∈ S, s ⊆ u ∧ u ∉ t

/-- Bounded `Branch` predicate for membership in `[t]`. -/
private def BranchAt (S x t : ZFSet.{u}) : Prop :=
  ∀ s ∈ S, s ⊆ x → s ∈ t

private theorem sparseD0 (S T : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ SparseAt (ρ S) (ρ T)) := by
  refine ((subset T S).and (ball S (bex (S + 1) ((subset 1 0).and (mem 0 (T + 2)).not)))).of_iff
    fun _ ↦ ?_
  simp only [envCons_zero, envCons_succ, SparseAt]

private theorem branchD0 (S x T : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ BranchAt (ρ S) (ρ x) (ρ T)) := by
  refine (ball S ((subset 0 (x + 1)).imp (mem 0 (T + 1)))).of_iff fun _ ↦ ?_
  simp only [envCons_zero, envCons_succ, BranchAt]

private def CovAt (T : Set ZFSet.{u}) (a₁ C S : ZFSet.{u}) : Prop :=
  ∃ F ∈ T, HasInjectionIn T F a₁ ∧ (∀ t ∈ F, SparseAt S t) ∧
    ∀ x ∈ C, ∃ t ∈ F, BranchAt S x t

private theorem coveringF (a₁ C S : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ CovAt T (ρ a₁) (ρ C) (ρ S)) := by
  refine (PureFormula.ex ((hasInjF 0 (a₁ + 1)).and
    ((ball 0 (sparseD0 (S + 2) 0)).and
      (ball (C + 1) (bex 1 (branchD0 (S + 3) 1 0)))).toPureFormula)).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, CovAt]

private def EvLeAt (w f g : ZFSet.{u}) : Prop :=
  ∃ N ∈ w, ∀ n ∈ w, N ⊆ n →
    ∀ x ∈ w, ZFSet.pair n x ∈ f → ∀ y ∈ w, ZFSet.pair n y ∈ g → x ⊆ y

private theorem evLeD0 (w f g : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ EvLeAt (ρ w) (ρ f) (ρ g)) := by
  refine (bex w (ball (w + 1) ((subset 1 0).imp (ball (w + 2) ((pair_mem 1 0 (f + 3)).imp
    (ball (w + 3) ((pair_mem 2 0 (g + 4)).imp (subset 1 0)))))))).of_iff fun _ ↦ ?_
  simp only [envCons_zero, envCons_succ, EvLeAt]

private def BoundAt (T : Set ZFSet.{u}) (w a₁ W : ZFSet.{u}) : Prop :=
  ∃ F ∈ T, HasInjectionIn T F a₁ ∧ F ⊆ W ∧ ∀ g ∈ W, ∃ f ∈ F, ¬ EvLeAt w f g

private theorem boundingF (w a₁ W : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ BoundAt T (ρ w) (ρ a₁) (ρ W)) := by
  refine (PureFormula.ex ((hasInjF 0 (a₁ + 1)).and
    (((subset 0 (W + 1)).and (ball (W + 1)
      (bex 1 (evLeD0 (w + 3) 0 1).not))).toPureFormula))).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, BoundAt]

private def InfAt (w a : ZFSet.{u}) : Prop :=
  a ⊆ w ∧ ∀ k ∈ w, ∃ n ∈ a, k ∈ n

private theorem infD0 (w a : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ InfAt (ρ w) (ρ a)) := by
  refine ((subset a w).and (ball w (bex (a + 1) (mem 1 0)))).of_iff fun _ ↦ ?_
  simp only [envCons_zero, envCons_succ, InfAt]

private def SplitAt (T : Set ZFSet.{u}) (w a₁ P₀ : ZFSet.{u}) : Prop :=
  ∃ F ∈ T, (∀ s ∈ F, InfAt w s) ∧ HasInjectionIn T F a₁ ∧
    ∀ a ∈ P₀, InfAt w a →
      ∃ s ∈ F, (∀ k ∈ w, ∃ n ∈ a, k ∈ n ∧ n ∈ s) ∧
        ∀ k ∈ w, ∃ n ∈ a, k ∈ n ∧ n ∉ s

private theorem splittingF (w a₁ P₀ : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ SplitAt T (ρ w) (ρ a₁) (ρ P₀)) := by
  refine (PureFormula.ex (((ball 0 (infD0 (w + 2) 0)).toPureFormula).and
    ((hasInjF 0 (a₁ + 1)).and
      (ball (P₀ + 1) ((infD0 (w + 2) 0).imp (bex 1
        ((ball (w + 3) (bex 2 ((mem 1 0).and (mem 0 2)))).and
          (ball (w + 3) (bex 2 ((mem 1 0).and (mem 0 2).not))))))).toPureFormula))).of_iff
    fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, SplitAt]

private def SmallAt (w x : ZFSet.{u}) : Prop :=
  ∀ i ∈ w, ∀ v ∈ w, ZFSet.pair i v ∈ x → v ⊆ i

private def MatchAt (w x y i : ZFSet.{u}) : Prop :=
  ∀ v ∈ w, ZFSet.pair i v ∈ x → ZFSet.pair i v ∈ y

private def NestedAt (w X : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ y ∈ X, ∀ i ∈ w, ∀ j ∈ w, i ⊆ j → MatchAt w x y j → MatchAt w x y i

private def HitAt (w x f g h n : ZFSet.{u}) : Prop :=
  ∀ i ∈ w, ZFSet.pair n i ∈ f → ∀ v ∈ w, ZFSet.pair i v ∈ x →
    ZFSet.pair n v ∈ g ∨ ZFSet.pair n v ∈ h

private def PredAt (w W X : ZFSet.{u}) : Prop :=
  ∀ f ∈ W, ∃ g ∈ W, ∃ h ∈ W, ∀ x ∈ X, ∀ N ∈ w, ∃ n ∈ w, N ⊆ n ∧ HitAt w x f g h n

private def BorelAt (T : Set ZFSet.{u}) (w a₁ W : ZFSet.{u}) : Prop :=
  ∀ X ∈ T, X ⊆ W → HasInjectionIn T X a₁ →
    (∀ x ∈ X, SmallAt w x) → NestedAt w X → PredAt w W X → HasInjectionIn T X w

private theorem smallD0 (w x : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ SmallAt (ρ w) (ρ x)) := by
  refine (ball w (ball (w + 1) ((pair_mem 1 0 (x + 2)).imp (subset 0 1)))).of_iff fun _ ↦ ?_
  simp only [envCons_zero, envCons_succ, SmallAt]

private theorem matchD0 (w x y i : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ MatchAt (ρ w) (ρ x) (ρ y) (ρ i)) := by
  refine (ball w ((pair_mem (i + 1) 0 (x + 1)).imp (pair_mem (i + 1) 0 (y + 1)))).of_iff fun _ ↦ ?_
  simp only [envCons_zero, envCons_succ, MatchAt]

private theorem nestedD0 (w X : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ NestedAt (ρ w) (ρ X)) := by
  refine (ball X (ball (X + 1) (ball (w + 2) (ball (w + 3) ((subset 1 0).imp
    ((matchD0 (w + 4) 3 2 0).imp (matchD0 (w + 4) 3 2 1))))))).of_iff fun _ ↦ ?_
  simp only [envCons_zero, envCons_succ, NestedAt]

private theorem hitD0 (w x f g h n : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ HitAt (ρ w) (ρ x) (ρ f) (ρ g) (ρ h) (ρ n)) := by
  refine (ball w ((pair_mem (n + 1) 0 (f + 1)).imp (ball (w + 1)
    ((pair_mem 1 0 (x + 2)).imp ((pair_mem (n + 2) 0 (g + 2)).or
      (pair_mem (n + 2) 0 (h + 2))))))).of_iff fun _ ↦ ?_
  simp only [envCons_zero, envCons_succ, HitAt]

private theorem predD0 (w W X : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ PredAt (ρ w) (ρ W) (ρ X)) := by
  refine (ball W (bex (W + 1) (bex (W + 2) (ball (X + 3) (ball (w + 4) (bex (w + 5)
    ((subset 1 0).and (hitD0 (w + 6) 2 5 4 3 0)))))))).of_iff fun _ ↦ ?_
  simp only [envCons_zero, envCons_succ, PredAt]

private theorem borelF (w a₁ W : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ BorelAt T (ρ w) (ρ a₁) (ρ W)) := by
  refine (PureFormula.all ((subset 0 (W + 1)).toPureFormula.imp
    ((hasInjF 0 (a₁ + 1)).imp
      ((ball 0 (smallD0 (w + 2) 0)).toPureFormula.imp
        ((nestedD0 (w + 1) 0).toPureFormula.imp
          ((predD0 (w + 1) (W + 1) 0).toPureFormula.imp
            (hasInjF 0 (w + 1)))))))).of_iff fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, BorelAt]

/-- Helper: output equality equivalence for internal functions. -/
private theorem out_iff {f x : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
    (hx : x ∈ ZFSet.omega) (P : ZFSet.{u} → Prop) :
    (∀ y ∈ ZFSet.omega, ZFSet.pair x y ∈ f → P y) ↔ P (apply f x) := by
  obtain ⟨y, hy, huniq⟩ := hf.2 x hx
  have hap : apply f x = y := apply_eq_of_mem (isFunction_of_isFunc hf) hy
  rw [hap]
  exact ⟨fun h ↦ h y (ZFSet.pair_mem_prod.mp (hf.1 hy)).2 hy,
    fun h y' _ hy' ↦ (huniq y' hy').symm ▸ h⟩

/-- The body of the horizontal profile sentence parameterized by the 10 canonical sets. -/
private def HorBody (T : Set ZFSet.{u}) (w a₁ a₂ a₃ P₀ P₁ W C S : ZFSet.{u}) : Prop :=
  ¬ BorelAt T w a₁ W ∧ CovAt T a₁ C S ∧ ¬ BoundAt T w a₁ W ∧ ¬ SplitAt T w a₁ P₀ ∧
    HasInjectionIn T a₂ P₀ ∧ HasInjectionIn T P₀ a₂ ∧ HasInjectionIn T a₃ P₁

private theorem horBodyF : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    HorBody T (ρ 9) (ρ 8) (ρ 7) (ρ 6) (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 0)) :=
  (borelF 9 8 2).not.and ((coveringF 8 1 0).and ((boundingF 9 8 2).not.and
    ((splittingF 9 8 4).not.and ((hasInjF 7 4).and ((hasInjF 4 7).and (hasInjF 6 3))))))

/-- Expanded `PureFormula` binding all 10 canonical sets. -/
private def HorExpanded (T : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧
  ∃ a₁ ∈ T, (ZFSet.IsOrdinal a₁ ∧ ¬ HasInjectionIn T a₁ w ∧
    ∀ b ∈ a₁, HasInjectionIn T b w) ∧
  ∃ a₂ ∈ T, (ZFSet.IsOrdinal a₂ ∧ ¬ HasInjectionIn T a₂ a₁ ∧
    ∀ b ∈ a₂, HasInjectionIn T b a₁) ∧
  ∃ a₃ ∈ T, (ZFSet.IsOrdinal a₃ ∧ ¬ HasInjectionIn T a₃ a₂ ∧
    ∀ b ∈ a₃, HasInjectionIn T b a₂) ∧
  ∃ b ∈ T, b = zfNat 2 ∧
  ∃ P₀ ∈ T, (∀ x ∈ T, x ∈ P₀ ↔ x ⊆ w) ∧
  ∃ P₁ ∈ T, (∀ x ∈ T, x ∈ P₁ ↔ x ⊆ a₁) ∧
  ∃ W ∈ T, (∀ f ∈ T, f ∈ W ↔ ZFSet.IsFunc w w f) ∧
  ∃ C ∈ T, (∀ f ∈ T, f ∈ C ↔ ZFSet.IsFunc w b f) ∧
  ∃ S ∈ T, (∀ s ∈ T, s ∈ S ↔ ∃ n ∈ w, ZFSet.IsFunc n b s) ∧
  HorBody T w a₁ a₂ a₃ P₀ P₁ W C S

private theorem horExpandedF :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun _ ↦ HorExpanded T) := by
  have hS : PureFormula (fun T ρ ↦
      (∀ s ∈ T, s ∈ ρ 0 ↔ ∃ n ∈ ρ 9, ZFSet.IsFunc n (ρ 5) s) ∧
      HorBody T (ρ 9) (ρ 8) (ρ 7) (ρ 6) (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 0)) :=
    ((PureFormula.all ((mem 0 1).iff (bex 10 (isFunc 0 7 1))).toPureFormula).of_iff
      fun _ _ _ _ ↦ by simp only [envCons_zero, envCons_succ]).and horBodyF
  have hC := (isFunsF 8 4 0).and (PureFormula.ex hS)
  have hW := (isFunsF 7 7 0).and (PureFormula.ex hC)
  have hP₁ := (isPowF 5 0).and (PureFormula.ex hW)
  have hP₀ := (isPowF 5 0).and (PureFormula.ex hP₁)
  have hb := (isNat 2 0).toPureFormula.and (PureFormula.ex hP₀)
  have ha₃ := (isCardSuccF 1 0).and (PureFormula.ex hb)
  have ha₂ := (isCardSuccF 1 0).and (PureFormula.ex ha₃)
  have ha₁ := (isCardSuccF 1 0).and (PureFormula.ex ha₂)
  refine (PureFormula.ex ((isOmega 0).toPureFormula.and (PureFormula.ex ha₁))).of_iff
    fun _ _ _ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, HorExpanded]

/-- Helper: equivalence between `HorBody` on the canonical sets and `HorProfile T`. -/
private theorem horBody_iff {T : Set ZFSet.{u}} [TransitiveModel T] :
    HorBody T ZFSet.omega (aleph1In T) (aleph2In T) (alephNatIn T 3)
      (powersetIn T ZFSet.omega) (powersetIn T (aleph1In T))
      (omegaFunsIn T) (cantorRealsIn T) rndBinSeqs ↔ HorProfile T := by
  have hB : BorelAt T ZFSet.omega (aleph1In T) (omegaFunsIn T) ↔ BorelIn T := by
    refine forall_congr' fun X ↦ imp_congr_right fun _ ↦ imp_congr_right fun hX ↦
      imp_congr_right fun _ ↦ imp_congr ?_ (imp_congr ?_ (imp_congr ?_ Iff.rfl))
    · refine forall₂_congr fun x hx ↦ forall₂_congr fun i hi ↦ ?_
      exact out_iff (mem_omegaFunsIn.mp (hX hx)).2 hi (fun v ↦ v ⊆ i)
    · refine forall₂_congr fun x hx ↦ forall₂_congr fun y hy ↦ forall₂_congr fun i hi ↦
        forall₂_congr fun j hj ↦ imp_congr_right fun _ ↦ ?_
      have hm {k} (hk : k ∈ ZFSet.omega) : MatchAt ZFSet.omega x y k ↔ apply x k = apply y k := by
        rw [MatchAt, out_iff (mem_omegaFunsIn.mp (hX hx)).2 hk]
        exact ⟨fun h ↦ (apply_eq_of_mem
            (isFunction_of_isFunc (mem_omegaFunsIn.mp (hX hy)).2) h).symm,
          fun he ↦ he ▸ pair_apply_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp (hX hy)).2)
            ((dom_eq_of_isFunc (mem_omegaFunsIn.mp (hX hy)).2).symm ▸ hk)⟩
      exact imp_congr (hm hj) (hm hi)
    · refine forall₂_congr fun f hf ↦ exists_congr fun g ↦ and_congr_right fun hg ↦
        exists_congr fun h ↦ and_congr_right fun hh ↦ forall₂_congr fun x hx ↦
        forall₂_congr fun N _ ↦ exists_congr fun n ↦ and_congr_right fun hn ↦
        and_congr_right fun _ ↦ ?_
      rw [HitAt, out_iff (mem_omegaFunsIn.mp hf).2 hn]
      have hfi := apply_mem_codomain (mem_omegaFunsIn.mp hf).2 hn
      rw [out_iff (mem_omegaFunsIn.mp (hX hx)).2 hfi]
      have hgv {v} : ZFSet.pair n v ∈ g ↔ v = apply g n :=
        ⟨fun hv ↦ (apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hg).2) hv).symm,
          fun he ↦ he ▸ pair_apply_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hg).2)
            ((dom_eq_of_isFunc (mem_omegaFunsIn.mp hg).2).symm ▸ hn)⟩
      have hhv {v} : ZFSet.pair n v ∈ h ↔ v = apply h n :=
        ⟨fun hv ↦ (apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hh).2) hv).symm,
          fun he ↦ he ▸ pair_apply_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hh).2)
            ((dom_eq_of_isFunc (mem_omegaFunsIn.mp hh).2).symm ▸ hn)⟩
      rw [hgv, hhv]
  have hbd : BoundAt T ZFSet.omega (aleph1In T) (omegaFunsIn T) ↔
      BoundingNumberEqAleph1In T := by
    refine exists_congr fun F ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun hF ↦ forall₂_congr fun g hg ↦ exists_congr fun f ↦
      and_congr_right fun hf ↦ not_congr <| exists_congr fun N ↦ and_congr_right fun _ ↦
      forall₂_congr fun n hn ↦ imp_congr_right fun _ ↦ ?_
    rw [out_iff (mem_omegaFunsIn.mp (hF hf)).2 hn, out_iff (mem_omegaFunsIn.mp hg).2 hn]
  have hsp : SplitAt T ZFSet.omega (aleph1In T) (powersetIn T ZFSet.omega) ↔
      SplittingNumberEqAleph1In T := by
    refine exists_congr fun F ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ forall₂_congr fun a ha ↦ imp_congr_right fun _ ↦
      exists_congr fun s ↦ and_congr_right fun _ ↦ ?_
    have haw := ((mem_powersetIn omega_mem).mp ha).2
    refine and_congr ?_ ?_
    · have hsub_i : a ∩ s ⊆ ZFSet.omega := fun _ h ↦ haw (ZFSet.mem_inter.mp h).1
      exact (iff_of_eq rfl).trans ⟨fun h ↦ ⟨hsub_i, fun k hk ↦
          let ⟨n, hn, hk', hns⟩ := h k hk; ⟨n, ZFSet.mem_inter.mpr ⟨hn, hns⟩, hk'⟩⟩,
        fun ⟨_, h⟩ k hk ↦
          let ⟨n, hn, hk'⟩ := h k hk
          ⟨n, (ZFSet.mem_inter.mp hn).1, hk', (ZFSet.mem_inter.mp hn).2⟩⟩
    · have hsub_d : a \ s ⊆ ZFSet.omega := fun _ h ↦ haw (ZFSet.mem_sdiff.mp h).1
      exact (iff_of_eq rfl).trans ⟨fun h ↦ ⟨hsub_d, fun k hk ↦
          let ⟨n, hn, hk', hns⟩ := h k hk; ⟨n, ZFSet.mem_sdiff.mpr ⟨hn, hns⟩, hk'⟩⟩,
        fun ⟨_, h⟩ k hk ↦
          let ⟨n, hn, hk'⟩ := h k hk
          ⟨n, (ZFSet.mem_sdiff.mp hn).1, hk', (ZFSet.mem_sdiff.mp hn).2⟩⟩
  constructor
  · rintro ⟨h1, h2, h3, h4, h5, h6, h7⟩
    exact ⟨mt hB.mpr h1, h2, mt hbd.mpr h3, mt hsp.mpr h4, ⟨h5, h6⟩, h7⟩
  · intro h
    exact ⟨mt hB.mp h.not_borel, h.covering, mt hbd.mp h.not_bounding, mt hsp.mp h.not_splitting,
      h.continuum.1, h.continuum.2, h.aleph3_inj⟩

/-- `HorExpanded V` is equivalent to `HorProfile V` in any transitive model. -/
private theorem horExpanded_iff {V : Set ZFSet.{u}} [TransitiveModel V] :
    HorExpanded V ↔ HorProfile V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have ha1 : aleph1In V ∈ V := aleph1In_mem
  have ha2 : aleph2In V ∈ V := aleph2In_mem
  have ha3 : alephNatIn V 3 ∈ V := alephNatIn_mem 3
  have hb : zfNat.{u} 2 ∈ V := trans hw (zfNat_mem_omega 2)
  have hP0 : powersetIn V ZFSet.omega ∈ V := powersetIn_mem hw
  have hP1 : powersetIn V (aleph1In V) ∈ V := powersetIn_mem ha1
  have hW : omegaFunsIn V ∈ V := omegaFunsIn_mem
  have hC : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hS : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  constructor
  · rintro ⟨_, -, rfl, a₁, -, ⟨o₁, n₁, m₁⟩, a₂, -, ⟨o₂, n₂, m₂⟩, a₃, -, ⟨o₃, n₃, m₃⟩,
      _, -, rfl, P₀, hP0m, eP0, P₁, hP1m, eP1, W, hWm, eW, C, hCm, eC, S, hSm, eS, hbody⟩
    have ea1 : a₁ = aleph1In V := eq_cardSuccIn_of_char hw o₁ n₁ m₁
    subst ea1
    have ea2 : a₂ = aleph2In V := eq_cardSuccIn_of_char ha1 o₂ n₂ m₂
    subst ea2
    have ea3 : a₃ = alephNatIn V 3 := eq_cardSuccIn_of_char ha2 o₃ n₃ m₃
    subst ea3
    have eqP0 : P₀ = powersetIn V ZFSet.omega := ZFSet.ext fun x ↦ by
      rw [mem_powersetIn hw]
      exact ⟨fun h ↦ ⟨trans hP0m h, (eP0 x (trans hP0m h)).mp h⟩,
        fun ⟨hm, hs⟩ ↦ (eP0 x hm).mpr hs⟩
    have eqP1 : P₁ = powersetIn V (aleph1In V) := ZFSet.ext fun x ↦ by
      rw [mem_powersetIn ha1]
      exact ⟨fun h ↦ ⟨trans hP1m h, (eP1 x (trans hP1m h)).mp h⟩,
        fun ⟨hm, hs⟩ ↦ (eP1 x hm).mpr hs⟩
    have eqW : W = omegaFunsIn V := ZFSet.ext fun f ↦ by
      rw [mem_omegaFunsIn]
      exact ⟨fun h ↦ ⟨trans hWm h, (eW f (trans hWm h)).mp h⟩,
        fun ⟨hm, hf⟩ ↦ (eW f hm).mpr hf⟩
    have eqC : C = cantorRealsIn V := ZFSet.ext fun f ↦ by
      rw [mem_cantorRealsIn]
      exact ⟨fun h ↦ ⟨trans hCm h, (eC f (trans hCm h)).mp h⟩,
        fun ⟨hm, hf⟩ ↦ (eC f hm).mpr hf⟩
    have eqS : S = rndBinSeqs.{u} := ZFSet.ext fun s ↦
      ⟨fun h ↦ mem_finSeqs.mpr ((eS s (trans hSm h)).mp h),
       fun h ↦ (eS s (trans rndBinSeqs_mem h)).mpr (mem_finSeqs.mp h)⟩
    subst eqP0; subst eqP1; subst eqW; subst eqC; subst eqS
    exact horBody_iff.mp hbody
  · intro h
    refine ⟨_, hw, rfl,
      _, ha1, ⟨isOrdinal_cardSuccIn hw, not_hasInjectionIn_cardSuccIn hw,
        fun _ hβ ↦ hasInjectionIn_of_mem_cardSuccIn hw hβ⟩,
      _, ha2, ⟨isOrdinal_cardSuccIn ha1, not_hasInjectionIn_cardSuccIn ha1,
        fun _ hβ ↦ hasInjectionIn_of_mem_cardSuccIn ha1 hβ⟩,
      _, ha3, ⟨isOrdinal_cardSuccIn ha2, not_hasInjectionIn_cardSuccIn ha2,
        fun _ hβ ↦ hasInjectionIn_of_mem_cardSuccIn ha2 hβ⟩,
      _, hb, rfl,
      _, hP0, fun _ hx ↦ by rw [mem_powersetIn hw, and_iff_right hx],
      _, hP1, fun _ hx ↦ by rw [mem_powersetIn ha1, and_iff_right hx],
      _, hW, fun _ hx ↦ by rw [mem_omegaFunsIn, and_iff_right hx],
      _, hC, fun _ hx ↦ by rw [mem_cantorRealsIn, and_iff_right hx],
      _, hS, fun _ _ ↦ mem_finSeqs,
      horBody_iff.mpr h⟩

/-- `HorExpanded (H(θ)^V)` is equivalent to `HorProfile V` for sufficiently large regular `θ`. -/
private theorem horExpanded_space_iff {V : Set ZFSet.{u}} [TransitiveModel V] {θ : ZFSet.{u}}
    (hθ : θ ∈ V) (hreg : IsRegularCardinalIn V θ) (h3θ : alephNatIn V 3 ∈ θ)
    (hP1H : powersetIn V (aleph1In V) ∈ heredCardLtIn V θ)
    (hP0H : powersetIn V ZFSet.omega ∈ heredCardLtIn V θ)
    (hPSH : powersetIn V rndBinSeqs.{u} ∈ heredCardLtIn V θ)
    (hWH : omegaFunsIn V ∈ heredCardLtIn V θ)
    (hCH : cantorRealsIn V ∈ heredCardLtIn V θ)
    (hSH : rndBinSeqs.{u} ∈ heredCardLtIn V θ) :
    HorExpanded { z | z ∈ heredCardLtIn V θ } ↔ HorProfile V := by
  let H : Set ZFSet.{u} := { z | z ∈ heredCardLtIn V θ }
  have htr : IsTransitiveClass H := fun _ _ hy hx ↦ heredCardLtIn_isTransitive hθ hreg.1 _ hy hx
  have hsubH {x y : ZFSet.{u}} (hx : x ∈ V) (hy : y ∈ H) (hxy : x ⊆ y) : x ∈ H :=
    subset_mem_heredCardLtIn_of_mem hθ hreg.1 hx hy hxy
  have hdown {x y : ZFSet.{u}} (hy : y ∈ H) (hxy : x ∈ y) : x ∈ H := htr hy hxy
  have htoV {x : ZFSet.{u}} (hx : x ∈ H) : x ∈ V := ((mem_heredCardLtIn hθ hreg.1).mp hx).1
  have hwθ : ZFSet.omega.{u} ∈ θ :=
    hreg.1.1.mem_trans omega_mem_aleph1In
      (hreg.1.1.mem_trans aleph1In_mem_aleph2In
        (hreg.1.1.mem_trans (mem_cardSuccIn_of_isOrdinal aleph2In_mem isOrdinal_aleph2In) h3θ))
  have ha1θ : aleph1In V ∈ θ :=
    hreg.1.1.mem_trans aleph1In_mem_aleph2In
      (hreg.1.1.mem_trans (mem_cardSuccIn_of_isOrdinal aleph2In_mem isOrdinal_aleph2In) h3θ)
  have ha2θ : aleph2In V ∈ θ :=
    hreg.1.1.mem_trans (mem_cardSuccIn_of_isOrdinal aleph2In_mem isOrdinal_aleph2In) h3θ
  have hωH : ZFSet.omega.{u} ∈ H :=
    (mem_heredCardLtIn hθ hreg.1).mpr ⟨omega_mem, _, hwθ,
      hasInjectionIn_of_subset (tc_mem omega_mem)
        (tc_subset_of_isTransitive (fun _ h ↦ h) isOrdinal_omega.isTransitive)⟩
  have ha1H : aleph1In V ∈ H :=
    (mem_heredCardLtIn hθ hreg.1).mpr ⟨aleph1In_mem, _, ha1θ,
      hasInjectionIn_of_subset (tc_mem aleph1In_mem)
        (tc_subset_of_isTransitive (fun _ h ↦ h) isOrdinal_aleph1In.isTransitive)⟩
  have ha2H : aleph2In V ∈ H :=
    (mem_heredCardLtIn hθ hreg.1).mpr ⟨aleph2In_mem, _, ha2θ,
      hasInjectionIn_of_subset (tc_mem aleph2In_mem)
        (tc_subset_of_isTransitive (fun _ h ↦ h) isOrdinal_aleph2In.isTransitive)⟩
  have ha3H : alephNatIn V 3 ∈ H :=
    (mem_heredCardLtIn hθ hreg.1).mpr ⟨alephNatIn_mem 3, _, h3θ,
      hasInjectionIn_of_subset (tc_mem (alephNatIn_mem 3))
        (tc_subset_of_isTransitive (fun _ h ↦ h) (isCardinalIn_alephNatIn 3).1.isTransitive)⟩
  have hbH : zfNat.{u} 2 ∈ H := hdown hωH (zfNat_mem_omega 2)
  have hprod {a b : ZFSet.{u}} (ha : a ∈ H) (hb : b ∈ H) : ZFSet.prod a b ∈ H :=
    prod_mem_heredCardLtIn hθ hreg hwθ ha hb
  have hinj_iff {a b : ZFSet.{u}} (ha : a ∈ H) (hb : b ∈ H) :
      HasInjectionIn H a b ↔ HasInjectionIn V a b :=
    ⟨fun ⟨f, hfH, hf⟩ ↦ ⟨f, htoV hfH, hf⟩,
     fun ⟨f, hfV, hf⟩ ↦ ⟨f, hsubH hfV (hprod ha hb) hf.1.1, hf⟩⟩
  have hinj_sub_iff {a b : ZFSet.{u}} (ha : a ∈ H) (hb : b ∈ H)
      {x : ZFSet.{u}} (hxV : x ∈ V) (hxa : x ⊆ a) :
      HasInjectionIn H x b ↔ HasInjectionIn V x b :=
    hinj_iff (hsubH hxV ha hxa) hb
  have hcard_iff {a b : ZFSet.{u}} (ha : a ∈ H) (hb : b ∈ H) :
      (ZFSet.IsOrdinal b ∧ ¬ HasInjectionIn H b a ∧ ∀ c ∈ b, HasInjectionIn H c a) ↔
      (ZFSet.IsOrdinal b ∧ ¬ HasInjectionIn V b a ∧ ∀ c ∈ b, HasInjectionIn V c a) :=
    and_congr_right fun _ ↦ and_congr (not_congr (hinj_iff hb ha))
      (forall₂_congr fun c hc ↦ hinj_iff (hdown hb hc) ha)
  have hcov_iff : CovAt H (aleph1In V) (cantorRealsIn V) rndBinSeqs.{u} ↔
      MeagreCoveringEqAleph1In V := by
    refine ⟨fun ⟨F, hFH, hFsz, hFsp, hFcov⟩ ↦
        ⟨F, htoV hFH, (hinj_iff hFH ha1H).mp hFsz, hFsp, hFcov⟩,
      fun ⟨F, hFV, hFsz, hFsp, hFcov⟩ ↦ ?_⟩
    have hFS : F ⊆ powersetIn V rndBinSeqs.{u} := fun t ht ↦
      (mem_powersetIn rndBinSeqs_mem).mpr ⟨trans hFV ht, (hFsp t ht).1⟩
    have hFH : F ∈ H := hsubH hFV hPSH hFS
    exact ⟨F, hFH, (hinj_iff hFH ha1H).mpr hFsz, hFsp, hFcov⟩
  have hbody_H : HorBody H ZFSet.omega (aleph1In V) (aleph2In V) (alephNatIn V 3)
      (powersetIn V ZFSet.omega) (powersetIn V (aleph1In V))
      (omegaFunsIn V) (cantorRealsIn V) rndBinSeqs.{u} ↔ HorProfile V := by
    rw [← horBody_iff]
    refine and_congr (not_congr ?_) (and_congr ?_ (and_congr (not_congr ?_)
      (and_congr (not_congr ?_)
      (and_congr (hinj_iff ha2H hP0H) (and_congr (hinj_iff hP0H ha2H) (hinj_iff ha3H hP1H))))))
    · refine ⟨fun h X hXV hXW hXsz hsm hnest hpred ↦ ?_,
        fun h X hXH hXW hXsz hsm hnest hpred ↦ ?_⟩
      · have hXH := hsubH hXV hWH hXW
        exact (hinj_sub_iff hWH hωH hXV hXW).mp
          (h X hXH hXW ((hinj_sub_iff hWH ha1H hXV hXW).mpr hXsz) hsm hnest hpred)
      · exact (hinj_sub_iff hWH hωH (htoV hXH) hXW).mpr
          (h X (htoV hXH) hXW ((hinj_sub_iff hWH ha1H (htoV hXH) hXW).mp hXsz) hsm hnest hpred)
    · exact hcov_iff.trans (horBody_iff (T := V) |> fun _ ↦ Iff.rfl)
    · exact ⟨fun ⟨F, hFH, hFsz, hFW, hu⟩ ↦
          ⟨F, htoV hFH, (hinj_sub_iff hWH ha1H (htoV hFH) hFW).mp hFsz, hFW, hu⟩,
        fun ⟨F, hFV, hFsz, hFW, hu⟩ ↦
          ⟨F, hsubH hFV hWH hFW, (hinj_sub_iff hWH ha1H hFV hFW).mpr hFsz, hFW, hu⟩⟩
    · refine ⟨fun ⟨F, hFH, hFi, hFsz, hsp⟩ ↦
          ⟨F, htoV hFH, hFi, (hinj_iff hFH ha1H).mp hFsz, hsp⟩,
        fun ⟨F, hFV, hFi, hFsz, hsp⟩ ↦ ?_⟩
      have hFP : F ⊆ powersetIn V ZFSet.omega := fun s hs ↦
        (mem_powersetIn omega_mem).mpr ⟨trans hFV hs, (hFi s hs).1⟩
      have hFH : F ∈ H := hsubH hFV hP0H hFP
      exact ⟨F, hFH, hFi, (hinj_iff hFH ha1H).mpr hFsz, hsp⟩
  constructor
  · rintro ⟨_, -, rfl, a₁, ha1H', hc1, a₂, ha2H', hc2, a₃, ha3H', hc3,
      _, -, rfl, P₀, hP0m, eP0, P₁, hP1m, eP1, W, hWm, eW, C, hCm, eC, S, hSm, eS, hbody⟩
    have ea1 : a₁ = aleph1In V := by
      have ⟨o₁, n₁, m₁⟩ := (hcard_iff hωH ha1H').mp hc1
      exact eq_cardSuccIn_of_char omega_mem o₁ n₁ m₁
    subst ea1
    have ea2 : a₂ = aleph2In V := by
      have ⟨o₂, n₂, m₂⟩ := (hcard_iff ha1H ha2H').mp hc2
      exact eq_cardSuccIn_of_char aleph1In_mem o₂ n₂ m₂
    subst ea2
    have ea3 : a₃ = alephNatIn V 3 := by
      have ⟨o₃, n₃, m₃⟩ := (hcard_iff ha2H ha3H').mp hc3
      exact eq_cardSuccIn_of_char aleph2In_mem o₃ n₃ m₃
    subst ea3
    have eqP0 : P₀ = powersetIn V ZFSet.omega := ZFSet.ext fun x ↦ by
      rw [mem_powersetIn omega_mem]
      exact ⟨fun hx ↦ ⟨htoV (hdown hP0m hx), (eP0 x (hdown hP0m hx)).mp hx⟩,
        fun ⟨hxv, hxs⟩ ↦ (eP0 x (hsubH hxv hωH hxs)).mpr hxs⟩
    have eqP1 : P₁ = powersetIn V (aleph1In V) := ZFSet.ext fun x ↦ by
      rw [mem_powersetIn aleph1In_mem]
      exact ⟨fun hx ↦ ⟨htoV (hdown hP1m hx), (eP1 x (hdown hP1m hx)).mp hx⟩,
        fun ⟨hxv, hxs⟩ ↦ (eP1 x (hsubH hxv ha1H hxs)).mpr hxs⟩
    have eqW : W = omegaFunsIn V := ZFSet.ext fun f ↦ by
      rw [mem_omegaFunsIn]
      exact ⟨fun hf ↦ ⟨htoV (hdown hWm hf), (eW f (hdown hWm hf)).mp hf⟩,
        fun ⟨hfv, hff⟩ ↦ (eW f (hsubH hfv (hprod hωH hωH) hff.1)).mpr hff⟩
    have eqC : C = cantorRealsIn V := ZFSet.ext fun f ↦ by
      rw [mem_cantorRealsIn]
      exact ⟨fun hf ↦ ⟨htoV (hdown hCm hf), (eC f (hdown hCm hf)).mp hf⟩,
        fun ⟨hfv, hff⟩ ↦ (eC f (hsubH hfv (hprod hωH hbH) hff.1)).mpr hff⟩
    have eqS : S = rndBinSeqs.{u} := ZFSet.ext fun s ↦
      ⟨fun hs ↦ mem_finSeqs.mpr ((eS s (hdown hSm hs)).mp hs),
       fun hs ↦ (eS s (hdown hSH hs)).mpr (mem_finSeqs.mp hs)⟩
    subst eqP0; subst eqP1; subst eqW; subst eqC; subst eqS
    exact hbody_H.mp hbody
  · intro h
    refine ⟨_, hωH, rfl,
      _, ha1H, (hcard_iff hωH ha1H).mpr ⟨isOrdinal_cardSuccIn omega_mem,
        not_hasInjectionIn_cardSuccIn omega_mem,
        fun _ hβ ↦ hasInjectionIn_of_mem_cardSuccIn omega_mem hβ⟩,
      _, ha2H, (hcard_iff ha1H ha2H).mpr ⟨isOrdinal_cardSuccIn aleph1In_mem,
        not_hasInjectionIn_cardSuccIn aleph1In_mem,
        fun _ hβ ↦ hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hβ⟩,
      _, ha3H, (hcard_iff ha2H ha3H).mpr ⟨isOrdinal_cardSuccIn aleph2In_mem,
        not_hasInjectionIn_cardSuccIn aleph2In_mem,
        fun _ hβ ↦ hasInjectionIn_of_mem_cardSuccIn aleph2In_mem hβ⟩,
      _, hbH, rfl,
      _, hP0H, fun x hx ↦ by rw [mem_powersetIn omega_mem, and_iff_right (htoV hx)],
      _, hP1H, fun x hx ↦ by rw [mem_powersetIn aleph1In_mem, and_iff_right (htoV hx)],
      _, hWH, fun f hf ↦ by rw [mem_omegaFunsIn, and_iff_right (htoV hf)],
      _, hCH, fun f hf ↦ by rw [mem_cantorRealsIn, and_iff_right (htoV hf)],
      _, hSH, fun _ _ ↦ mem_finSeqs,
      hbody_H.mpr h⟩

/-- A single closed `ZFFormula` expressing `HorProfile` in every transitive model,
and equivalently in `H(θ)^V` whenever `θ` is a regular cardinal containing `ω₃`
with `P(ω₁) ∈ H(θ)^V`. -/
theorem exists_horProfile_sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      (∀ (V : Set ZFSet.{u}) [TransitiveModel V],
        Realize V φ (fun _ ↦ ∅) ↔ HorProfile V) ∧
      (∀ (V : Set ZFSet.{u}) [TransitiveModel V] {θ : ZFSet.{u}},
        θ ∈ V → IsRegularCardinalIn V θ → alephNatIn V 3 ∈ θ →
        powersetIn V (aleph1In V) ∈ heredCardLtIn V θ →
        powersetIn V ZFSet.omega ∈ heredCardLtIn V θ →
        powersetIn V rndBinSeqs.{u} ∈ heredCardLtIn V θ →
        omegaFunsIn V ∈ heredCardLtIn V θ →
        cantorRealsIn V ∈ heredCardLtIn V θ →
        rndBinSeqs.{u} ∈ heredCardLtIn V θ →
        (Realize { z | z ∈ heredCardLtIn V θ } φ (fun _ ↦ ∅) ↔ HorProfile V)) := by
  obtain ⟨φ, hφ⟩ := horExpandedF.{u}.exists_formula
  refine ⟨closeAll φ.freeBound φ, isSentence_closeAll φ, fun V _ ↦ ?_,
    fun V _ θ hθ hreg h3θ hP1H hP0H hPSH hWH hCH hSH ↦ ?_⟩
  · exact (realize_closeAll (nonempty (M := V)) φ.freeBound φ (HorExpanded V)
      (hφ V trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem V)).trans horExpanded_iff
  · have htr : IsTransitiveClass { z | z ∈ heredCardLtIn V θ } :=
      fun _ _ hy hx ↦ heredCardLtIn_isTransitive hθ hreg.1 _ hy hx
    have hem : (∅ : ZFSet.{u}) ∈ heredCardLtIn V θ :=
      subset_mem_heredCardLtIn_of_mem hθ hreg.1 (empty_mem V) hP0H (ZFSet.empty_subset _)
    exact (realize_closeAll ⟨∅, hem⟩ φ.freeBound φ (HorExpanded { z | z ∈ heredCardLtIn V θ })
      (hφ _ htr) (fun _ ↦ ∅) (fun _ ↦ hem)).trans
      (horExpanded_space_iff hθ hreg h3θ hP1H hP0H hPSH hWH hCH hSH)

/-! ### Transferring `HorProfile` across `reals_eq_of_nice_name` -/

/-- Under `reals_eq_of_nice_name`, `HorProfile` transfers from `M[H]` to `N[H]`
for the remaining properties (`not_borel`, `covering`, `continuum`, `aleph3_inj`). -/
theorem horProfile_transfer_of_nice_name {M N : CTM.{u}}
    (hMN : FixedCounts M.carrier N.carrier) (P : ForcingPoset M.carrier)
    (hcc : HasCCC N.carrier (P.lift hMN.sub)) {H : Set ZFSet.{u}}
    (hH : IsGeneric (P.lift hMN.sub) H)
    (hnb : ¬ BorelIn (M.extend P (CaptureMixed.generic_down hMN.sub hH)).carrier)
    (hcov : MeagreCoveringEqAleph1In (M.extend P (CaptureMixed.generic_down hMN.sub hH)).carrier)
    (hcont : ContinuumEqAleph2In (M.extend P (CaptureMixed.generic_down hMN.sub hH)).carrier)
    (h3 : HasInjectionIn (M.extend P (CaptureMixed.generic_down hMN.sub hH)).carrier
      (alephNatIn (M.extend P (CaptureMixed.generic_down hMN.sub hH)).carrier 3)
      (powersetIn (M.extend P (CaptureMixed.generic_down hMN.sub hH)).carrier
        (aleph1In (M.extend P (CaptureMixed.generic_down hMN.sub hH)).carrier)))
    (h1 : aleph1In (N.extend (P.lift hMN.sub) hH).carrier =
      aleph1In (M.extend P (CaptureMixed.generic_down hMN.sub hH)).carrier)
    (h2 : aleph2In (N.extend (P.lift hMN.sub) hH).carrier =
      aleph2In (M.extend P (CaptureMixed.generic_down hMN.sub hH)).carrier)
    (h3eq : alephNatIn (N.extend (P.lift hMN.sub) hH).carrier 3 =
      alephNatIn (M.extend P (CaptureMixed.generic_down hMN.sub hH)).carrier 3) :
    let NE := (N.extend (P.lift hMN.sub) hH).carrier
    ¬ BorelIn NE ∧ MeagreCoveringEqAleph1In NE ∧ ContinuumEqAleph2In NE ∧
      HasInjectionIn NE (alephNatIn NE 3) (powersetIn NE (aleph1In NE)) := by
  have hHM := CaptureMixed.generic_down hMN.sub hH
  let ME := (M.extend P hHM).carrier
  let : TransitiveModel ME := (M.extend P hHM).model
  let NE := (N.extend (P.lift hMN.sub) hH).carrier
  let : TransitiveModel NE := (N.extend (P.lift hMN.sub) hH).model
  have hsub : ME ⊆ NE := fun x hx ↦ let ⟨τ, hτM, hτN, he⟩ := hx; ⟨τ, hMN.sub hτM, hτN, he⟩
  obtain ⟨hpow, hfuns, hcant, hcnt⟩ := reals_eq_of_nice_name hMN P hcc hH
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro hB
    apply hnb
    intro X hXM hXsub hXsz hsm hnest hpred
    rw [← hfuns] at hXsub hpred
    rw [← h1] at hXsz
    exact hcnt X hXM (hfuns ▸ hXsub) (hB X (hsub hXM) hXsub
      ⟨hXsz.choose, hsub hXsz.choose_spec.1, hXsz.choose_spec.2⟩ hsm hnest hpred)
  · obtain ⟨F, hFM, hFsz, hFsp, hFcov⟩ := hcov
    refine ⟨F, hsub hFM, h1.symm ▸ ⟨hFsz.choose, hsub hFsz.choose_spec.1, hFsz.choose_spec.2⟩,
      hFsp, fun x hx ↦ hFcov x (hcant ▸ hx)⟩
  · obtain ⟨hlo, hhi⟩ := hcont
    change HasInjectionIn NE (aleph2In NE) (powersetIn NE ZFSet.omega) ∧
      HasInjectionIn NE (powersetIn NE ZFSet.omega) (aleph2In NE)
    rw [hpow, h2]
    exact ⟨⟨hlo.choose, hsub hlo.choose_spec.1, hlo.choose_spec.2⟩,
      ⟨hhi.choose, hsub hhi.choose_spec.1, hhi.choose_spec.2⟩⟩
  · rw [h3eq, h1]
    have hP1 : powersetIn ME (aleph1In ME) ⊆ powersetIn NE (aleph1In ME) := fun x hx ↦ by
      obtain ⟨hxm, hxs⟩ := (mem_powersetIn aleph1In_mem).mp hx
      exact (mem_powersetIn (hsub aleph1In_mem)).mpr ⟨hsub hxm, hxs⟩
    exact hasInjectionIn_trans (hsub (alephNatIn_mem 3)) (hsub (powersetIn_mem aleph1In_mem))
      (powersetIn_mem (hsub aleph1In_mem))
      ⟨h3.choose, hsub h3.choose_spec.1, h3.choose_spec.2⟩
      (hasInjectionIn_of_subset (hsub (powersetIn_mem aleph1In_mem)) hP1)

end TopologyByExample.Forcing.CaptureSymmetry
