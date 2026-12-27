/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Reflect
public import TopologyByExample.OpenProblems.Resolved.TightModel.OldClub
public import TopologyByExample.OpenProblems.Resolved.TightModel.Transfer

/-!
# A club in an ℵ₂-cc extension contains a ground club

For each lower bound select a maximal antichain among all
conditions below a successful witness. The ordinals needed to
cover the antichain are bounded below ω₂.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection HighDiamond

variable {α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]

namespace Guessing


/-- Regularity in the convention used for diamond. -/
theorem regular_two (V : Set ZFSet.{u}) [TransitiveModel V] :
    IsRegularUncountableIn V (aleph2In V) := by
  have hr := (isRegularCardinalIn_cardSuccIn (M := V) aleph1In_mem isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1)).1
  exact ⟨hr.1, isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In,
    hr.2.2⟩

variable (Q : ForcingPoset V)

/-- A successful refinement realising a hit above a. -/
def Hit (R a p y : ZFSet.{u}) := a ∈ y ∧ ∃ r ∈ Q.P, Q.Le p r ∧ ZFSet.pair r y ∈ R

/-- Definability of the hit test. -/
theorem hit_def (hr : R ∈ V) : Definable3 V (Hit Q R) := by
  have hp := Q.P_mem
  have hl := Q.le_mem
  unfold Hit ForcingPoset.Le
  zfdef

/-- The bounded hits are dense below successful conditions. -/
def DenseHits (R a b : ZFSet.{u}) := ∀ p ∈ Q.P,
  (∃ y ∈ aleph2In V, Hit Q R a p y) → ∃ q ∈ Q.P, Q.Le q p ∧ ∃ z ∈ b, Hit Q R a q z

/-- A uniform bound on the ordinals required below all successful conditions. -/
theorem bounded_hits (hc : HasAleph2CC V Q) (hr : R ∈ V) (ha : a ∈ aleph2In V) :
    ∃ b ∈ aleph2In V, DenseHits Q R a b := by
  let U := ZFSet.sep (fun p ↦ ∃ y ∈ aleph2In V, Hit Q R a p y) Q.P
  have ha' := trans aleph2In_mem ha
  have hk : aleph2In V ∈ V := aleph2In_mem
  have hu : U ∈ V := sep_mem_of_definable (by zfdef [hit_def Q hr]) Q.P_mem
  obtain ⟨E, he, heu, hem⟩ := exists_max_antichain_in_subset Q hu ZFSet.sep_subset
  obtain ⟨hm, hac⟩ := (mem_antichainsIn Q).mp he
  have hd : Definable2 V (Hit Q R a) := by zfdef [hit_def Q hr]
  obtain ⟨b, hb, hh⟩ := MillerReflect.regular_bound hk (regular (regular_two V))
    aleph1In_mem_aleph2In hm (hc _ hm hac) hd (fun _ h ↦ (ZFSet.mem_sep.mp (heu h)).2)
  refine ⟨b, hb, fun p hp h ↦ ?_⟩
  obtain ⟨d, hd, q, hq, hqp, hqd⟩ := hem _ (ZFSet.mem_sep.mpr ⟨hp, h⟩)
  obtain ⟨z, hz, haz, r, hr, hdr, hrz⟩ := hh d hd
  exact ⟨q, hq, hqp, z, hz, haz, r, hr, hqd.trans hdr, hrz⟩

/-- Pull a club back across any ℵ₂-cc forcing. -/
theorem pullback (hc : HasAleph2CC V Q) (hg : IsGeneric Q G)
    (hm : C ∈ genericExtension V Q.P G) (hcl : IsClubInAt (aleph2In V) C) :
    ∃ D ∈ V, IsClubInAt (aleph2In V) D ∧ D ⊆ C := by
  have hk : aleph2In V ∈ V := aleph2In_mem
  obtain ⟨R, hr, he⟩ := ground_relation hg hk hm hcl.1
  have hp := Q.P_mem
  have hl := Q.le_mem
  have hd : Definable3 V (fun a _ b ↦ DenseHits Q R a b) := by
    unfold DenseHits ForcingPoset.Le
    zfdef [hit_def Q hr]
  obtain ⟨D, hD, hd', h⟩ := club_witnesses hk (regular_two V) aleph1In_mem_aleph2In
    aleph1In_mem aleph1In_mem_aleph2In (hasInjectionIn_refl aleph1In_mem) hd
  refine ⟨D, hD, hd', fun δ hδ ↦ hcl.2.2 δ (hd'.1 hδ) (h δ hδ).1 fun a ha ↦ ?_⟩
  have ho := isOrdinal_aleph2In.mem (hd'.1 hδ)
  have hak := isOrdinal_aleph2In.isTransitive.mem_trans ha (hd'.1 hδ)
  obtain ⟨b, hb, hh⟩ := (h δ hδ).2 _ ha _ omega_mem_aleph1In (bounded_hits Q hc hr hak)
  obtain ⟨y, hy, hay⟩ := hcl.2.1 a hak
  obtain ⟨hyk, r, hrg, hry⟩ := (he y).mp hy
  have hb' := trans (trans hk (hd'.1 hδ)) hb
  have ha' := trans hk hak
  have htest : Definable1 V fun q ↦ ∃ z ∈ b, Hit Q R a q z := by zfdef [hit_def Q hr]
  obtain ⟨q, hq, ⟨z, hz, haz, s, hs, hqs, hsz⟩, _⟩ :=
    hg.meets_definable_denseBelow hrg htest fun p hp hpr ↦
      hh p hp ⟨y, hyk, hay, r, hg.subset hrg, hpr, hry⟩
  have hzd := ho.isTransitive.mem_trans hz hb
  exact ⟨z, (he z).mpr ⟨isOrdinal_aleph2In.isTransitive.mem_trans hzd (hd'.1 hδ),
    s, hg.upward hq hs hqs, hsz⟩, haz, hzd⟩

end Guessing

end TopologyByExample.Forcing.TightIteration
