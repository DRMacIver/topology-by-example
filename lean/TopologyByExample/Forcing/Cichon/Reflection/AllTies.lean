/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Ordered
public import TopologyByExample.Forcing.Cichon.Reflection.SectionTransfer

/-!
# Making every position equal to the first uncountable cardinal

The hypothesis on the old model is a pattern of exact values. The new
model may contain additional sets of reals. For both ideals, inclusion
between two coded sections is unchanged, as this is tested on individual
reals. The exact minima transfer via the presentations. This also recovers
the σ-ideal laws for the new model, including any new internal families.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet Cichon Thinning

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
variable {e : Pattern 4} {v : Fin 10 → ZFSet.{u}}

/-- A uniform transfer of relational minima gives the full diagram, including
the two ideal statements about arbitrary internal families. -/
theorem SameReals.map_values (h : SameReals M N) {w : Fin 10 → ZFSet.{u}} (ho : ExactIn M v)
    (h₀ : w 0 = aleph1In N) (hw : ∀ i, omega ∈ w i)
    (hf : ∀ i, ∀ {r s : (ℕ → ℕ) → (ℕ → ℕ) → Prop}, (∀ x y, r x y ↔ s x y) →
      MinimumIn M r (v i) → MinimumIn N s (w i)) : ExactIn N w := by
  have fixed (i) {r : (ℕ → ℕ) → (ℕ → ℕ) → Prop} (hm : MinimumIn M r (v i)) :
      MinimumIn N r (w i) := hf i (fun _ _ => Iff.rfl) hm
  have hi := h.internal ho.nullTest
  have hj := h.internal ho.meagreTest
  obtain ⟨_, hπ⟩ := exists_cantorMap (N := M)
  obtain ⟨_, hρ⟩ := exists_cantorMap (N := N)
  have hm := hπ.presentation ho.nullTest
  have hn := hρ.presentation hi
  have ht := ho.meagreTest
  have hna := hn.add_iff.mp (hf 1
    (fun a b => not_congr (h.inclusion NullTest b a)) (hm.add_iff.mpr ho.addNull))
  have hnu := hn.non_iff.mp (fixed 7 (hm.non_iff.mpr ho.nonNull))
  have hma := hj.add_iff.mp (hf 3
    (fun a b => not_congr (h.inclusion MeagreRegion b a)) (ht.add_iff.mpr ho.addMeagre))
  have hmu := hj.non_iff.mp (fixed 4 (ht.non_iff.mpr ho.nonMeagre))
  exact ⟨h₀, hi, hj, hn.sigmaIdeal hna hnu (hw 1) (hw 7),
    hj.baire.sigmaIdeal hma hmu (hw 3) (hw 4), hna,
    hn.cov_iff.mp (fixed 2 (hm.cov_iff.mpr ho.covNull)),
    minimum_unbounded_iff.mp (fixed 3 (minimum_unbounded_iff.mpr ho.bounding)),
    hma, hmu, hj.cov_iff.mp (fixed 5 (ht.cov_iff.mpr ho.covMeagre)),
    minimum_dominating_iff.mp (fixed 6 (minimum_dominating_iff.mpr ho.dominating)),
    hj.cof_iff.mp (hf 6 (h.inclusion MeagreRegion) (ht.cof_iff.mpr ho.cofMeagre)),
    hnu, hn.cof_iff.mp (hf 8 (h.inclusion NullTest) (hm.cof_iff.mpr ho.cofNull)),
    minimum_continuum_iff.mp (fixed 9 (minimum_continuum_iff.mpr ho.continuum))⟩

/-- The all-equal pattern in any CH extension adding no reals. Only the
old model needs to realise an ordered diagram, with arbitrary ties. -/
theorem SameReals.all_equal (h : SameReals M N) (hc : CHIn N) (hp : PatternIn M e) :
    ExactIn N (fun _ => aleph1In N) := by
  obtain ⟨v, ho, hg⟩ := hp
  exact h.map_values ho rfl (fun _ => omega_mem_aleph1In)
    fun i {_ _} he => h.minimum hc he (entry_uncountable ho hg i)

theorem SameReals.all_ties (h : SameReals M N) (hc : CHIn N) (hp : PatternIn M e) :
    PatternIn N ⊥ :=
  ⟨_, h.all_equal hc hp, fun _ => rfl⟩

end TopologyByExample.Forcing.Reflection
