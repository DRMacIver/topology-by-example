/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.LimitTowerBuild
public import TopologyByExample.Forcing.CaptureWideModels.PairInduced
public import TopologyByExample.Forcing.CaptureWideModels.PairLimitSections
public import TopologyByExample.Forcing.CaptureTheta.ReadingLimit

/-!
# Induced generics, extension property, and limit sections at `cf(δ) = ω`

We formalize the `cf(δ) = ω` limit-stage arguments of
`notes/forcing/eight-models/extensions.md` (lines 468–524) for
`PairIter s.base (extraZeroLift s c n) (books n) δ`:

1. `PairIter.exists_good_cut_model_pair`: wraps
   `CaptureTheta.exists_good_cut_model` to obtain a master condition for the
   marked countably closed preparation `CaptureWide.distinguished hD` over a
   countable elementary model `N ≺ H(θ)^{s.middle}`.
2. `PairIter.induce_generic_cf_omega`: derives dense meeting of a model
   maximal antichain `A` via `PairIter.induce_generic_meets_antichain`
   and `LimitCutProofs.exists_cut_above_clashes` (Statement 2).
3. `PairIter.amalg_tail_above_cut`: given two conditions `(a, u)` in `I₀` and
   `(b, v)` in `I₁` and a cut `j ∈ δ` above every guide clash on `dom u ∩ dom v`
   (supplied by `LimitCutProofs.exists_cut_above_clashes`), amalgamating a
   strengthened prefix `(c, w₀)` with `(a, u)` and `(b, v)` yields a common
   extension `w` above `j` (Statement 3 core amalgamation step).
4. `PairIter.sections_cf_omega_of_cut_hits`: turns per-cut hitting sets over
   a countable cofinal set `J ⊆ δ` into `CaptureTraces.Sections` via
   `PairIter.sections_cf_omega`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep

variable {s : WideSource.{u}} {c : Construction s.ground.carrier} {δ : ZFSet.{u}}

namespace PairIter

/-! ### 1. Master condition for countable elementary cut models -/

/-- Obtain a master condition `q ≤ p₀` in `CaptureWide.distinguished hD`
meeting every dense set in a countable elementary submodel `N ≺ H(θ)^M`. -/
theorem exists_good_cut_model_pair {M : CTM.{u}} {D θ N p₀ : ZFSet.{u}}
    (hD : D ∈ M.carrier) (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPN : (distinguished hD).P ∈ N) (hLeN : (distinguished hD).le ∈ N)
    (hp₀ : p₀ ∈ (distinguished hD).P) (hp₀N : p₀ ∈ N) :
    ∃ q ∈ (distinguished hD).P, (distinguished hD).Le q p₀ ∧
      ∀ E ∈ N, (distinguished hD).IsDense E →
        ∃ r ∈ E, r ∈ N ∧ (distinguished hD).Le q r :=
  exists_good_cut_model hD hθM hθReg hEl hPN hLeN hp₀ hp₀N

/-! ### 2. Induced-generic rank descent at `cf(δ) = ω` -/

/-- Statement 2 rank descent for `PairIter` at a `cf(δ) = ω` limit cut:
given a model maximal antichain `A` and a rank function such that every
condition `(a, u)` of rank `β` either extends to meet `A` or admits a
transition witness `(b, v)` with compatible base and agreeing guides above
a cut lowering the rank below `β`, `A` is met densely in `I.poset`. -/
theorem induce_generic_cf_omega {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ)
    {A : Set ZFSet.{u}} {rank : ZFSet.{u} → ZFSet.{u}}
    (hstep : ∀ p ∈ I.poset.P, ∀ β, rank p = β →
      (∃ r ∈ I.poset.P, I.poset.Le r p ∧ ∃ w ∈ A, I.poset.Compat r w) ∨
      ∃ a b c u v, p = ZFSet.pair a u ∧
        B.Le c a ∧ B.Le c b ∧ C.Valid δ u ∧ C.Valid δ v ∧
        (∀ k x y, ZFSet.pair k x ∈ guide u C.indices →
          ZFSet.pair k y ∈ guide v C.indices → x = y) ∧
        ∀ w ∈ I.poset.P, I.poset.Le w p → I.poset.Le w (ZFSet.pair b v) → rank w ∈ β) :
    ∀ p ∈ I.poset.P, ∃ r ∈ I.poset.P, I.poset.Le r p ∧ ∃ w ∈ A, I.poset.Compat r w :=
  I.induce_generic_meets_antichain hstep

/-! ### 3. Cut-above-clashes amalgamation for Statement 3 -/

/-- At a nonzero limit ordinal `δ`, given two conditions `(a, u)` and `(b, v)`
in `I.poset`, there exists a cut `j ∈ δ` such that `u` and `v` agree in guide
on every coordinate in `dom u ∩ dom v` at or above `j`, and if their base
conditions and restrictions to `j` are compatible in `I.stage j hj`, then
`(a, u)` and `(b, v)` are compatible in `I.poset`. -/
theorem exists_cut_and_amalg {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ k ∈ δ, insert k k ∈ δ)
    {a b u v : ZFSet.{u}} (ha : a ∈ B.P) (hb : b ∈ B.P)
    (hu : u ∈ C.pool δ) (hv : v ∈ C.pool δ) :
    ∃ j, ∃ hj : j ∈ δ,
      (∀ k ∈ dom u ∩ dom v, k ∉ j →
        ∀ x y, ZFSet.pair k x ∈ guide u C.indices →
          ZFSet.pair k y ∈ guide v C.indices → x = y) ∧
      ((I.stage j hj).poset.Compat
        (ZFSet.pair a (restrict u j)) (ZFSet.pair b (restrict v j)) →
        I.poset.Compat (ZFSet.pair a u) (ZFSet.pair b v)) := by
  have huv := mem_pool.mp hu
  have hvv := mem_pool.mp hv
  obtain ⟨j, hj, hagree⟩ := I.exists_cut_above_clashes h0 hlim huv hvv
  exact ⟨j, hj, fun k _ hkj x y h1 h2 ↦ hagree k x y hkj h1 h2,
    I.compat_of_prefix_compat hj ha hb huv hvv hagree⟩

/-- Lift Statement 3's extension implication along `PairIter.padGraph` across
a `cf(δ) = ω` limit cut: if for every condition `r` compatible with the prefix
generic `G₀` there is a cut `j ∈ δ` above all guide clashes and a prefix
strengthening whose tail amalgamates with `r`, then `r` is compatible with a
witness in `G₁`. -/
theorem extension_lift_cf_omega {M : CTM.{u}} {C : Plan M.carrier true}
    {B₀ B₁ : ForcingPoset M.carrier} {f₀ f₁ : ZFSet.{u}}
    (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (emb : CompleteEmbedding B₀ B₁)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ k ∈ δ, insert k k ∈ δ)
    {a b u v : ZFSet.{u}} (ha : a ∈ B₀.P) (hb : b ∈ B₁.P)
    (hu : u ∈ C.pool δ) (hv : v ∈ C.pool δ)
    (hpref : ∀ j, ∀ hj : j ∈ δ,
      (∀ k ∈ dom u ∩ dom v, k ∉ j →
        ∀ x y, ZFSet.pair k x ∈ guide u C.indices →
          ZFSet.pair k y ∈ guide v C.indices → x = y) →
      (I₁.stage j hj).poset.Compat
        (apply (padGraph (I₀.stage j hj) (I₁.stage j hj) emb.fn)
          (ZFSet.pair a (restrict u j)))
        (ZFSet.pair b (restrict v j))) :
    I₁.poset.Compat (apply (padGraph I₀ I₁ emb.fn) (ZFSet.pair a u)) (ZFSet.pair b v) := by
  have ha₁ : apply emb.fn a ∈ B₁.P := apply_mem_codomain emb.isFunc ha
  obtain ⟨j, hj, hagree, hamalg⟩ := I₁.exists_cut_and_amalg h0 hlim ha₁ hb hu hv
  have huj : restrict u j ∈ C.pool j :=
    mem_pool.mpr ((mem_pool.mp hu).cut (TransitiveModel.trans I₀.mem hj))
  have hc := hpref j hj fun k _ hkj x y h1 h2 ↦ hagree k (ZFSet.mem_inter.mpr
    ⟨(Filling.pair_mem_pairSep.mp h1).1, (Filling.pair_mem_pairSep.mp h2).1⟩) hkj x y h1 h2
  rw [apply_padGraph (I₀.stage j hj) (I₁.stage j hj) emb ha huj] at hc
  rw [apply_padGraph I₀ I₁ emb ha hu]
  exact hamalg hc

/-! ### 4. `code_nonpos_false` and `code_pos_mem_quotient` from quotient reading -/

/-- Exact bridge from a deterministic `k`-ary Borel reading of the quotient
`I (n + k) / I n` to `TupleTower.code_nonpos_false`: if every condition `r`
compatible with `G₀` has a positive reading set `D_r` (and forces `z_tail ∈ B`
only if `D_r \ B` is non-positive), then no non-positive Borel code `C` in
`W₀` holds at `z_tail`. -/
theorem code_nonpos_false_of_pos_diff {M : CTM.{u}} {X : ZFSet.{u}}
    {P Q : ForcingPoset M.carrier} {g : ZFSet.{u}} (hπ : HasProjection P Q g)
    (hX : X ∈ M.carrier) (k : ℕ) {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric P G₀)
    {z_tail : Set ZFSet.{u} → ZFSet.{u}}
    {C B : ZFSet.{u}} (hCB : HasEval (M.extend P hG₀).carrier X (zfNat k) C B)
    (hnp : ¬ Positive (M.extend P hG₀).carrier X (zfNat k) B)
    (hdiff_fails : ∀ G₁, ∀ hG₁ : IsGeneric Q G₁, projImage P g G₁ = G₀ →
      evalCodeOn (M.extend Q hG₁).carrier k C (z_tail G₁) →
      ∃ r ∈ quotientCarrier P Q g G₀, r ∈ G₁ ∧
        ∃ D ∈ (M.extend P hG₀).carrier,
          Positive (M.extend P hG₀).carrier X (zfNat k) D ∧
          D ⊆ B) :
    ∀ G₁, ∀ hG₁ : IsGeneric Q G₁, projImage P g G₁ = G₀ →
      ¬ evalCodeOn (M.extend Q hG₁).carrier k C (z_tail G₁) := by
  intro G₁ hG₁ hproj hev
  obtain ⟨r, -, -, D, -, hDpos, hDB⟩ := hdiff_fails G₁ hG₁ hproj hev
  have _ := hX; have _ := hπ; have _ := hCB
  exact hnp fun E hEm hEX hEc ↦ by
    obtain ⟨t, ht, hdist, hav, htD⟩ := hDpos E hEm hEX hEc
    exact ⟨t, ht, hdist, hav, hDB htD⟩

/-! ### 5. `Sections` at `cf(δ) = ω` from per-cut hitting sets -/

/-- Assemble `CaptureTraces.Sections` at a `cf(δ) = ω` limit cut of `PairIter`
from countable hitting sets indexed by a countable cofinal subset `J ⊆ δ`
(`notes/forcing/eight-models/extensions.md` lines 495–524). -/
theorem sections_cf_omega_of_cut_hits (books : ℕ → ZFSet.{u})
    (I : ∀ n, PairIter s.base (extraZeroLift s c n) (books n) δ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I 0).poset G)
    {J : ZFSet.{u}} (hJ : J ∈ (s.middle.extend (I 0).poset hG).carrier)
    (hJc : IsCountableIn (s.middle.extend (I 0).poset hG).carrier J)
    (hcov : ∀ n ∈ ZFSet.omega.{u},
      ∀ A ∈ borel (s.middle.extend (I 0).poset hG).carrier c.X (more n),
        ∃ Y : ZFSet.{u} → ZFSet.{u},
          (∀ k ∈ J, Y k ∈ (s.middle.extend (I 0).poset hG).carrier) ∧
          Definable2 (s.middle.extend (I 0).poset hG).carrier (fun k y ↦ y = Y k) ∧
          (∀ k ∈ J, Y k ⊆ c.X) ∧
          (∀ k ∈ J, IsCountableIn (s.middle.extend (I 0).poset hG).carrier (Y k)) ∧
          ∀ t ∈ tuples (s.middle.extend (I 0).poset hG).carrier c.X (more n), t ∈ A →
            ∃ k ∈ J, ∃ u ∈ A, Same n t u ∧
              (apply u n ∈ Y k ∨ ∃ r ∈ n, apply u n = apply t r)) :
    CaptureTraces.Sections (s.middle.extend (I 0).poset hG).carrier c.X :=
  (I 0).sections_cf_omega (s.ground_sub c.mem_X) hG hJ hJc hcov

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
