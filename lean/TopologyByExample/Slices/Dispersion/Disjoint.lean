/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Mix
import all TopologyByExample.Slices.Dispersion.SumLaws
import TopologyByExample.Operators.AlphaTransfers
import TopologyByExample.Operators.SumExtendedTransfers
import TopologyByExample.Operators.SumRetractProperties
import TopologyByExample.Theorems.BinaryHomology
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.TinyBundle013
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Arc signs in disjoint sums and interval bridges

For nonempty disjoint summands thirteen signs combine by conjunction.
An interval bridge at closed points of connected spaces preserves local and
global arc connectedness and the fixed point property by conjunction.
Doubling the same space by either construction sets the cut point sign.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Pilot

open CWComplexes LocalHomotopy PolishSpaces SumExtendedTransfers PilotBridge

/-- The thirteen signs preserved by nonempty disjoint summands. -/
def SumPart (X : Type) [TopologicalSpace X] (a b z p g D l m s c t h w : Prop) : Prop :=
  Nonempty X ∧ (Alpha.Space .one X ↔ a) ∧ (BaireSpace X ↔ b) ∧
    (CountableDimensionalSpace X ↔ z) ∧ (CountablePiWeight X ↔ p) ∧
    (FinitelyGeneratedHomologySpace X ↔ g) ∧ (HasCountableDispersionSet X ↔ D) ∧
    (LocallyArcConnectedSpace X ↔ l) ∧ (SemiContractible X ↔ m) ∧
    (StronglyParacompactSpace X ↔ s) ∧ (SubparacompactSpace X ↔ c) ∧
    (TorsionFreeFundamentalGroupSpace X ↔ t) ∧ (TrivialFirstHomologySpace X ↔ h) ∧
    (WeightAtMostContinuum X ↔ w)

/-- A nonempty space with the requested summand signs. -/
def SumMix (a b z p g D l m s c t h w : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), SumPart X a b z p g D l m s c t h w

/-- A connected part recording both arc signs. -/
def ArcMix (a b z p g D l m s c t h w A F : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Part X a b z p g D m s c t h w F ∧
    (LocallyArcConnectedSpace X ↔ l) ∧ (ArcConnectedSpace X ↔ A)

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {a b z p g D l m s c t h w A F a' b' z' p' g' D' l' m' s' c' t' h' w' A' F' : Prop}

private theorem pi_sum_iff :
    CountablePiWeight (X ⊕ Y) ↔ CountablePiWeight X ∧ CountablePiWeight Y :=
  ⟨fun u ↦ ⟨PilotSum.pi_of_open IsOpenEmbedding.inl u, PilotSum.pi_of_open IsOpenEmbedding.inr u⟩,
    fun u ↦ (PilotSum.pi_add u.2).mpr u.1⟩

/-- Conjunction on the signs of nonempty summands. -/
theorem SumPart.add (u : SumPart X a b z p g D l m s c t h w)
    (v : SumPart Y a' b' z' p' g' D' l' m' s' c' t' h' w') :
    SumPart (X ⊕ Y) (a ∧ a') (b ∧ b') (z ∧ z') (p ∧ p') (g ∧ g') (D ∧ D') (l ∧ l')
      (m ∧ m') (s ∧ s') (c ∧ c') (t ∧ t') (h ∧ h') (w ∧ w') := by
  obtain ⟨⟨x⟩, ha, hb, hz, hp, hg, hd, hl, hm, hs, hc, ht, hh, hw⟩ := u
  obtain ⟨-, ka, kb, kz, kp, kg, kd, kl, km, ks, kc, kt, kh, kw⟩ := v
  exact ⟨⟨Sum.inl x⟩, Alpha.one_sum_iff.trans (and_congr ha ka),
    baireSpace_sum_iff.trans (and_congr hb kb),
    sum_countableDimensional_iff.trans (and_congr hz kz), pi_sum_iff.trans (and_congr hp kp),
    sum_finitelyGeneratedHomology_iff.trans (and_congr hg kg),
    sum_hasCountableDispersionSet_iff.trans (and_congr hd kd),
    locallyArcConnectedSpace_sum_iff.trans (and_congr hl kl),
    semiContractible_sum_iff.trans (and_congr hm km),
    stronglyParacompactSpace_sum_iff.trans (and_congr hs ks),
    subparacompactSpace_sum_iff.trans (and_congr hc kc),
    sum_torsionFreeFundamentalGroup_iff.trans (and_congr ht kt),
    sum_trivialFirstHomology_iff.trans (and_congr hh kh),
    CompactHausdorff.weightAtMostContinuum_sum_iff.trans (and_congr hw kw)⟩

/-- Availability of summands is closed under conjunction. -/
theorem SumMix.add (u : SumMix a b z p g D l m s c t h w)
    (v : SumMix a' b' z' p' g' D' l' m' s' c' t' h' w') :
    SumMix (a ∧ a') (b ∧ b') (z ∧ z') (p ∧ p') (g ∧ g') (D ∧ D') (l ∧ l')
      (m ∧ m') (s ∧ s') (c ∧ c') (t ∧ t') (h ∧ h') (w ∧ w') := by
  obtain ⟨X, top, hu⟩ := u
  obtain ⟨Y, top', hv⟩ := v
  exact ⟨X ⊕ Y, inferInstance, hu.add hv⟩

/-- A disconnected space fails the three global controls. -/
theorem SumPart.matches {r : Signs} (u : SumPart X r.a r.b r.z r.p r.g r.D r.l r.m r.s r.c
    r.t r.h r.w) (hdis : ¬PreconnectedSpace X)
    (hA : r.A = false) (hF : r.F = false) (hC : r.C = false) : r.Matches X := by
  obtain ⟨-, ha, hb, hz, hp, hg, hd, hl, hm, hs, hc, ht, hh, hw⟩ := u
  simp only [Signs.Matches, hA, hF, hC, Bool.false_eq_true, iff_false]
  exact ⟨ha, hb, hz, hp, hg, hd, hl, hm, hs, hc, ht, hh, hw, fun _ ↦ hdis inferInstance,
    fun _ ↦ hdis fixedPointProperty_preconnected, fun h ↦ hdis h.toPreconnectedSpace⟩

/-- Forget the three global signs of a nonempty space. -/
theorem Signs.Matches.sumPart {r : Signs} [Nonempty X] (u : r.Matches X) :
    SumPart X r.a r.b r.z r.p r.g r.D r.l r.m r.s r.c r.t r.h r.w := by
  obtain ⟨ha, hb, hz, hp, hg, hd, hl, hm, hs, hc, ht, hh, hw, -⟩ := u
  exact ⟨inferInstance, ha, hb, hz, hp, hg, hd, hl, hm, hs, hc, ht, hh, hw⟩

/-- The signs of a disjoint sum of two nonempty spaces. -/
def Signs.sum (u v : Signs) : Signs :=
  ⟨u.a && v.a, u.b && v.b, u.z && v.z, u.p && v.p, u.g && v.g, u.D && v.D, u.l && v.l,
    u.m && v.m, u.s && v.s, u.c && v.c, u.t && v.t, u.h && v.h, u.w && v.w, false, false, false⟩

/-- The disjoint sum operation on complete assignments preserves realization. -/
theorem Signs.Matches.sum [Nonempty X] [Nonempty Y] {r r' : Signs}
    (u : r.Matches X) (v : r'.Matches Y) : (r.sum r').Matches (X ⊕ Y) := by
  apply SumPart.matches _ not_preconnectedSpace_sum rfl rfl rfl
  simpa only [Signs.sum, Bool.and_eq_true] using u.sumPart.add v.sumPart

/-- Duplicating a summand kills all three global controls. -/
theorem SumMix.realize {r : Signs} (u : SumMix r.a r.b r.z r.p r.g r.D r.l r.m r.s r.c r.t r.h r.w)
    (hA : r.A = false) (hF : r.F = false) (hC : r.C = false) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  obtain ⟨X, top, hu⟩ := u
  have := hu.1
  refine ⟨X ⊕ X, inferInstance, SumPart.matches ?_ not_preconnectedSpace_sum hA hF hC⟩
  simpa only [and_self] using hu.add hu

/-- A bridge part is also available as a disjoint summand. -/
theorem ArcMix.sumMix (u : ArcMix a b z p g D l m s c t h w A F) :
    SumMix a b z p g D l m s c t h w := by
  obtain ⟨X, top, ⟨-, ⟨x, -⟩, ha, hb, hz, hp, hg, hd, hm, hs, hc, ht, hh, hw, -⟩, hl, -⟩ := u
  exact ⟨X, top, ⟨x⟩, alphaOne_iff.symm.trans ha, hb, hz, hp, hg, hd, hl, hm, hs, hc, ht, hh, hw⟩

/-- Interval bridges combine all fifteen signs by conjunction. -/
theorem ArcMix.join (u : ArcMix a b z p g D l m s c t h w A F)
    (v : ArcMix a' b' z' p' g' D' l' m' s' c' t' h' w' A' F') :
    ArcMix (a ∧ a') (b ∧ b') (z ∧ z') (p ∧ p') (g ∧ g') (D ∧ D') (l ∧ l')
      (m ∧ m') (s ∧ s') (c ∧ c') (t ∧ t') (h ∧ h') (w ∧ w') (A ∧ A') (F ∧ F') := by
  obtain ⟨X, top, hu, hl, hA⟩ := u
  obtain ⟨Y, top', hv, kl, kA⟩ := v
  obtain ⟨x, hx⟩ := hu.2.1
  obtain ⟨y, hy⟩ := hv.2.1
  exact ⟨Space x y, inferInstance, hu.join hv hx hy, (local_iff hx hy).trans (and_congr hl kl),
    (arc_iff hx hy).trans (and_congr hA kA)⟩

/-- Doubling along a bridge introduces a cut point without losing either arc sign. -/
theorem ArcMix.cut {r : Signs}
    (u : ArcMix r.a r.b r.z r.p r.g r.D r.l r.m r.s r.c r.t r.h r.w r.A r.F)
    (hC : r.C = true) : ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  obtain ⟨X, top, hu, hl, hA⟩ := u
  obtain ⟨x, hx⟩ := hu.2.1
  have v : Part (Space x x) r.a r.b r.z r.p r.g r.D r.m r.s r.c r.t r.h r.w r.F := by
    simpa only [and_self] using hu.join hu hx hx
  obtain ⟨-, -, ha, hb, hz, hp, hg, hd, hm, hs, hc, ht, hh, hw, hf⟩ := v
  refine ⟨Space x x, inferInstance, ?_⟩
  simp only [Signs.Matches, hC, iff_true]
  exact ⟨alphaOne_iff.symm.trans ha, hb, hz, hp, hg, hd,
    by simpa only [and_self] using (local_iff hx hx).trans (and_congr hl hl),
    hm, hs, hc, ht, hh, hw,
    by simpa only [and_self] using (arc_iff hx hx).trans (and_congr hA hA), hf,
    (hasCutPoint_iff hx hx).mpr ⟨hu.1, hu.1⟩⟩

assert_standard_axioms Signs.Matches.sum
assert_standard_axioms SumMix.realize
assert_standard_axioms ArcMix.cut

end TopologyByExample.Pilot
