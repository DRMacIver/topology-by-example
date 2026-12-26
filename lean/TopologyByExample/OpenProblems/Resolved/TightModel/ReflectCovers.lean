/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.FiniteCovers

/-!
# Reflecting the failure of finite coverage

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open SmallCompact CohenSymmetry

namespace SpaceCase

variable {U U' D' F Z m n w k s v : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- At the indicated condition there is an escaping point for the list. -/
def skips (D : Reading V) (_f z a : ZFSet.{u}) :=
  ∃ t ∈ D.T, ∃ F ∈ b3FinSubsetsIn V D.I, z = ZFSet.pair t F ∧ Avoid D t F a

/-- The test is first order with parameters in the last iteration model. -/
theorem skips_def (D : Reading V) : Definable3 V (skips D) := by
  have ht := D.tree
  have hr := D.table
  have hf := b3FinSubsetsIn_mem D.opens
  unfold skips Avoid
  zfdef

/-- Require points missing every finite list, simultaneously on all branches
over the last iteration model. -/
theorem misses (c : Campaign hg T) (E : Reading (M.extend _ hg).carrier)
    (hT : E.T = T) (hx : E.X = aleph2In M.carrier)
    (hi : E.I = aleph1In (M.extend _ hg).carrier) (hall : OnAll E) :
    Reflectable hg (fun δ ↦ ∀ K, IsGeneric E.poset K → Misses E K δ) := by
  have ht : Sized (M.extend _ hg).carrier 1 E.T := hT.symm ▸ c.small
  have hI : Sized (M.extend _ hg).carrier 1 E.I := hi.symm ▸ Sized.initial _ 1
  have h0 : ∅ ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 ZFSet.omega_zero
  obtain ⟨_, hr, hu⟩ := (c.ord_answers (ht.prod hI.fin) (skips_def E)).and (reflect_above hg h0)
  refine ⟨_, hr, fun δ hcl K hk F hf ↦ ?_⟩
  obtain ⟨hd, hδ⟩ := hu δ hcl
  have hdκ := hcl.index
  have hm := (mem_b3FinSubsetsIn E.opens).mp hf
  obtain ⟨a, ha, h⟩ := (uncovered_iff E hk).mp (hall K hk).2.2 F hf
  obtain ⟨t, ht, h⟩ := (avoid_iff E hk hm.1 ha).mp h
  obtain ⟨f, hm', hfn, _⟩ := constant (trans aleph2In_mem hdκ) hδ
  have ht' : t ∈ E.T := hk.subset ht
  have hsub := isOrdinal_aleph2In.isTransitive _ hdκ
  rw [hx] at ha
  obtain ⟨b, hb, s, _, D, _, he, hb'⟩ := hd f ⟨hdκ, ground_subset hg hdκ hm', hfn⟩
    _ (ZFSet.pair_mem_prod.mpr ⟨ht', hf⟩) ⟨a, ha, t, ht', F, hf, rfl, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨_, hb, (avoid_iff E hk hm.1 (hx.symm ▸ hsub hb)).mpr ⟨t, ht, hb'⟩⟩

end SpaceCase

end TopologyByExample.Forcing.TightIteration
