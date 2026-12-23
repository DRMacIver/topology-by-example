/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.ReadingFan
public import TopologyByExample.Forcing.CaptureTheta.QuotientFromTuple

/-!
# Forced-set algebra and `hquot` reduction for Laver-fan (`L`) steps

We formalize the monotonicity, intersection, and non-positivity lemmas for
forced sets `forcedSet P E p := { y ∈ tuples M X m | Forces P E p y }`,
and reduce `roFanTower`'s `hquot` hypothesis directly to `T.quotient`:

1. `forcedSet`, `mem_forcedSet`, `forcedSet_mono`, `forcedSet_inter`:
   monotonicity in the condition `p` and exact commutation with binary
   intersection of event codes (`E₁ ∩ E₂`).
2. `happens_of_mem_forcedSet`: every tuple in `forcedSet P X m E p`
   happens in every generic filter `H` containing `p`.
3. `fan_disjoint_of_nonpos`: if `p₀ ∈ H` forces that no distinct `m`-tuple
   avoiding a ground countable set `E₀ ∈ M.carrier` satisfies both `E₁` and
   `E₂` (obtained via `fan_nonpos_covered_ground` + forcing truth), then
   for EVERY `q ∈ F.poset.P` with `F.poset.Le q p₀`,
   `forcedSet F.poset X m E₁ q ∩ forcedSet F.poset X m E₂ q` is NOT
   positive in `M.carrier`.
4. `fan_hquot_of_forced_map`: packages the incompatibility reflection into
   the exact `hquot` hypothesis of `roFanTower` via
   `QuotientFromTuple.quotient_of_ro_map`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureFan
open CaptureEvents CaptureIteration

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {X m p q p₀ E E₁ E₂ E₀ A B : ZFSet.{u}}

/-- The ground set of `m`-tuples forced into the event `E` by condition `p ∈ P.P`. -/
def forcedSet (P : ForcingPoset M.carrier) (X m E p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ CaptureEvents.Forces P E p t) (tuples M.carrier X m)

/-- Membership in `forcedSet`. -/
theorem mem_forcedSet {t : ZFSet.{u}} :
    t ∈ forcedSet P X m E p ↔
      t ∈ tuples M.carrier X m ∧ CaptureEvents.Forces P E p t :=
  ZFSet.mem_sep

/-- `forcedSet` is monotone under condition refinement. -/
theorem forcedSet_mono (hle : P.Le q p) :
    forcedSet P X m E p ⊆ forcedSet P X m E q := fun _ ht ↦
  let ⟨htT, hf⟩ := mem_forcedSet.mp ht
  mem_forcedSet.mpr ⟨htT, hf.mono hle⟩

/-- `forcedSet` commutes with binary intersection of event codes. -/
theorem forcedSet_inter {T : ZFSet.{u}} (h₁ : Code P T E₁) (_h₂ : Code P T E₂) :
    forcedSet P X m E₁ p ∩ forcedSet P X m E₂ p = forcedSet P X m (E₁ ∩ E₂) p := by
  ext t
  simp only [ZFSet.mem_inter, mem_forcedSet]
  constructor
  · rintro ⟨⟨ht, hf₁⟩, ⟨-, hf₂⟩⟩
    refine ⟨ht, fun r hr hrp ↦ ?_⟩
    obtain ⟨u, hu, hur, hu₁⟩ := hf₁ r hr hrp
    obtain ⟨v, hv, hvu, hv₂⟩ := hf₂ u hu (hur.trans hrp)
    exact ⟨v, hv, hvu.trans hur, ZFSet.mem_inter.mpr ⟨h₁.down hvu hu₁, hv₂⟩⟩
  · rintro ⟨ht, hf⟩
    exact ⟨⟨ht, fun r hr hrp ↦ let ⟨u, hu, hur, hm⟩ := hf r hr hrp
        ⟨u, hu, hur, (ZFSet.mem_inter.mp hm).1⟩⟩,
      ⟨ht, fun r hr hrp ↦ let ⟨u, hu, hur, hm⟩ := hf r hr hrp
        ⟨u, hu, hur, (ZFSet.mem_inter.mp hm).2⟩⟩⟩

/-- Every tuple in `forcedSet P X m E p` lies in the generic evaluation of `E`
for every generic filter `H` containing `p`. -/
theorem happens_of_mem_forcedSet (hX : X ∈ M.carrier) (hm : m ∈ ZFSet.omega.{u})
    (hE : Code P (tuples M.carrier X m) E) (hH : IsGeneric P H) (hpH : p ∈ H)
    {t : ZFSet.{u}} (ht : t ∈ forcedSet P X m E p) :
    Happens E H t :=
  (mem_forcedSet.mp ht).2.truth hE.mem
    (TransitiveModel.trans (tuples_mem _ hX _ (TransitiveModel.trans omega_mem hm))
      (mem_forcedSet.mp ht).1) hH hpH

/-- If a condition `p₀ ∈ P.P` forces (in every `P`-generic `H'` containing `p₀`)
that no distinct `m`-tuple avoiding a ground countable set `E₀ ∈ M.carrier`
(`E₀ ⊆ X`) satisfies both `E₁` and `E₂`, then for every `q ≤ p₀`,
`forcedSet P X m E₁ q ∩ forcedSet P X m E₂ q` is NOT positive in `M.carrier`. -/
theorem not_positive_inter_forcedSet_of_forced_avoid
    (hX : X ∈ M.carrier) (hm : m ∈ ZFSet.omega.{u})
    (hEA : Code P (tuples M.carrier X m) E₁)
    (hEB : Code P (tuples M.carrier X m) E₂)
    (hE₀m : E₀ ∈ M.carrier) (hE₀X : E₀ ⊆ X) (hE₀c : IsCountableIn M.carrier E₀)
    (hforce : ∀ H', ∀ hH' : IsGeneric P H', p₀ ∈ H' →
      ∀ t ∈ tuples (M.extend P hH').carrier X m,
        Distinct m t → CaptureVertices.Avoids m t E₀ →
        ¬ (Happens E₁ H' t ∧ Happens E₂ H' t))
    (hq : q ∈ P.P) (hqp : P.Le q p₀) :
    ¬ Positive M.carrier X m (forcedSet P X m E₁ q ∩ forcedSet P X m E₂ q) := by
  intro hpos
  obtain ⟨t, ht, hd, ha, hmem⟩ := hpos E₀ hE₀m hE₀X hE₀c
  obtain ⟨ht₁, ht₂⟩ := ZFSet.mem_inter.mp hmem
  obtain ⟨H', hH', hqH'⟩ := exists_generic M P hq
  have hsub : M.carrier ⊆ (M.extend P hH').carrier := subset_genericExtension P hH'.one_mem
  have htW : t ∈ tuples (M.extend P hH').carrier X m := by rwa [tuples_ext hsub hX hm]
  exact hforce H' hH' (hH'.upward hqH' hqp.mem_right hqp) t htW hd ha
    ⟨happens_of_mem_forcedSet hX hm hEA hH' hqH' ht₁,
     happens_of_mem_forcedSet hX hm hEB hH' hqH' ht₂⟩

/-- Existential forcing consequence of `fan_nonpos_covered_ground`: when `A ∩ B`
is non-positive in a `CaptureFan.System M.carrier` extension `M[H]`, there exists
a ground countable set `E₀ ∈ M.carrier` (`E₀ ⊆ X`) such that every distinct
`m`-tuple in `M[H]` avoiding `E₀` fails `Happens E₁ H t ∧ Happens E₂ H t`. -/
theorem fan_nonpos_inter_covered_ground (F : CaptureFan.System M.carrier)
    (hH : IsGeneric F.poset H) (hX : X ∈ M.carrier) (hm : m ∈ ZFSet.omega.{u})
    (hA_eq : A = ZFSet.sep (fun t ↦ Happens E₁ H t)
      (tuples (M.extend F.poset hH).carrier X m))
    (hB_eq : B = ZFSet.sep (fun t ↦ Happens E₂ H t)
      (tuples (M.extend F.poset hH).carrier X m))
    (hAB_borel : A ∩ B ∈ borel (M.extend F.poset hH).carrier X m)
    (hnot : ¬ Positive (M.extend F.poset hH).carrier X m (A ∩ B)) :
    ∃ E₀ ∈ M.carrier, E₀ ⊆ X ∧ IsCountableIn M.carrier E₀ ∧
      ∀ t ∈ tuples (M.extend F.poset hH).carrier X m,
        Distinct m t → CaptureVertices.Avoids m t E₀ →
        ¬ (Happens E₁ H t ∧ Happens E₂ H t) := by
  obtain ⟨E₀, hE₀m, hE₀X, hE₀c, hno⟩ :=
    fan_nonpos_covered_ground F hH hX hm hAB_borel hnot
  refine ⟨E₀, hE₀m, hE₀X, hE₀c, fun t ht hd ha ⟨h1, h2⟩ ↦ ?_⟩
  exact hno t ht hd ha (ZFSet.mem_inter.mpr
    ⟨hA_eq.symm ▸ ZFSet.mem_sep.mpr ⟨ht, h1⟩,
     hB_eq.symm ▸ ZFSet.mem_sep.mpr ⟨ht, h2⟩⟩)

/-- Master `roFanTower` `hquot` reduction via `QuotientFromTuple.quotient_of_ro_map`:
if `e : positives M[H] X k → quotientCarrier (roPoset P₁) (roPoset P₂)
(roProjGraph i) H` is internal in `M[H]` and non-positivity of `A ∩ B` implies
`apply e A ∩ apply e B ∉ quotientCarrier`, then `hquot` holds. -/
theorem fan_hquot_of_forced_map
    {P₁ P₂ : ForcingPoset M.carrier} (i : CompleteEmbedding P₁ P₂)
    (hH : IsGeneric (roPoset P₁) H) {k : ℕ}
    (e : ZFSet.{u}) (hem : e ∈ (M.extend (roPoset P₁) hH).carrier)
    (hef : ZFSet.IsFunc (positives (M.extend (roPoset P₁) hH).carrier X (zfNat k))
      (quotientCarrier (roPoset P₁) (roPoset P₂) (roProjGraph i) H) e)
    (hrefl : ∀ A ∈ positives (M.extend (roPoset P₁) hH).carrier X (zfNat k),
      ∀ B ∈ positives (M.extend (roPoset P₁) hH).carrier X (zfNat k),
        ¬ Positive (M.extend (roPoset P₁) hH).carrier X (zfNat k) (A ∩ B) →
        apply e A ∩ apply e B ∉ quotientCarrier (roPoset P₁) (roPoset P₂) (roProjGraph i) H) :
    ∃ e' ∈ (M.extend (roPoset P₁) hH).carrier,
      ZFSet.IsFunc (positives (M.extend (roPoset P₁) hH).carrier X (zfNat k))
        (quotientCarrier (roPoset P₁) (roPoset P₂) (roProjGraph i) H) e' ∧
      ∀ A ∈ positives (M.extend (roPoset P₁) hH).carrier X (zfNat k),
        ∀ B ∈ positives (M.extend (roPoset P₁) hH).carrier X (zfNat k),
          (quotientPoset (roPoset P₁) (roPoset P₂) (roProjGraph i)
            (hasProjection_roProj i) hH).Compat (apply e' A) (apply e' B) →
          Positive (M.extend (roPoset P₁) hH).carrier X (zfNat k) (A ∩ B) :=
  quotient_of_ro_map i hH e hem hef fun A hA B hB hAB ↦ by
    by_contra hnot
    exact hrefl A hA B hB hnot hAB

end TopologyByExample.Forcing.CaptureTheta
