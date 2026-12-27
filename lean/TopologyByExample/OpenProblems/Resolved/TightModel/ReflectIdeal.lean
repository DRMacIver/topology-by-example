/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.IdealLaws

/-!
# Reflecting directedness and the witness to nonorthogonality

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

open TreeTrace IdealRead StationaryIdeal
namespace IdealCase
variable {J v s F Z : ZFSet.{u}} {K : Set ZFSet.{u}}

namespace Ready

variable {hd : δ ∈ aleph2In M.carrier} {E : Data (M.extend _ hg).carrier}
  {n : Numbers (M.extend _ hg).carrier} (d : Ready hg δ hd E n x)
  (hk : IsGeneric d.earlier.treePoset K) (hh : IsGeneric E.treePoset K)

include hh hk

/-- The earlier ideal is the exact trace in the earlier branch extension. -/
theorem membership (hv : E.Valid) (A : ZFSet.{u}) :
    A ∈ d.earlier.ideal K ↔ A ∈ ((stage hg hd).extend _ hk).carrier ∧ A ∈ E.ideal K := by
  rw [d.toRestriction.mem_ideal (fun _ h ↦ hh.subset h)]
  refine ⟨fun h ↦ ⟨subset_genericExtension _ hk.one_mem (trans pool_mem h.1), h.2⟩, ?_⟩
  rintro ⟨hm, ha⟩
  have hl := d.lift.branch hk hh
  have hu := hv K hh
  obtain ⟨hs, hc⟩ := hu.2.1.1 _ ha
  have hs' : A ⊆ aleph1In ((stage hg hd).extend _ hk).carrier := by
    rw [← hl.one]
    exact fun _ hi ↦ hu.1.1 (hs hi)
  rw [souslinTree_aleph1In_eq _ _ _ hk] at hs'
  exact ⟨old hk hm (hl.countable hm hc) hs', ha⟩

/-- A directed upper bound for every earlier countable family. -/
theorem directed (hv : E.Valid) :
    Directed ((stage hg hd).extend _ hk).carrier ZFSet.omega (d.earlier.ideal K) := by
  intro f hf hfun
  have hl := d.lift.branch hk hh
  have hpool : d.earlier.ideal K ⊆ pool (stage hg hd).carrier :=
    fun _ h ↦ (mem_trace.mp h).1
  have hmem := souslinTree_sequence_mem _ _ _ hk pool_mem hf (widen hfun hpool)
  obtain ⟨g, hgm, hgf, hgr⟩ := d.toRestriction.recode (fun _ h ↦ hh.subset h) hmem hfun
  have hsub : ran f ⊆ E.ideal K := by
    intro A ha
    obtain ⟨i, hi, rfl⟩ := value hfun ha
    exact ((d.membership hk hh hv _).mp (apply_mem_codomain hfun hi)).2
  obtain ⟨A, ha, hu⟩ := Data.directed_family (hv K hh).2.1 (E.ideal_mem hh)
    (ran_mem (hl.sub hf)) (hasInjectionIn_ran_of_func omega_mem (hl.sub hf) hfun) hsub
  obtain ⟨hp, t, ht, hta⟩ := mem_trace.mp ha
  have hn := n.lt hp
  rw [d.two] at hn
  obtain ⟨a, had, B, hb, he, htb, hu'⟩ := d.closed.2.1 g ⟨hd, hgm, hgf⟩ t (hh.subset ht)
    ⟨_, hn, _, hp, rfl, hta, fun C hc h ↦ hu C ((hgr C hc).mp h)⟩
  have hb' := d.toRestriction.retained hb (he.symm ▸ had)
  have hbj := (d.toRestriction.mem_ideal (fun _ h ↦ hh.subset h)).mpr
    ⟨hb', mem_trace.mpr ⟨hb, t, ht, htb⟩⟩
  refine ⟨_, hbj, fun i _ C hc hi ↦ ?_⟩
  have hj := d.earlier.ideal_mem hk
  have hcp := Numbers.incl d.lift (hpool hc)
  exact (almost_iff (trans hj hc) (trans hj hbj)).mpr
    (hu' C hcp ((hgr C hcp).mpr (mem_ran.mpr ⟨_, hi⟩)))

/-- Reflect an infinite ideal member inside a countable set of ordinals. -/
theorem infinite (hb : B ∈ ((stage hg hd).extend _ hk).carrier)
    (hc : IsCountableIn ((stage hg hd).extend _ hk).carrier B)
    (hs : B ⊆ aleph1In (stage hg hd).carrier)
    (ha : A ∈ E.ideal K) (hab : A ⊆ B) (hi : Set.Infinite {i | i ∈ A}) :
    ∃ C ∈ d.earlier.ideal K, C ⊆ B ∧ Set.Infinite {i | i ∈ C} := by
  obtain ⟨b, hb'⟩ := hi.nonempty
  obtain ⟨hm, hc'⟩ := souslinTree_countable_mem _ _ _ hk aleph1In_mem hb hc hs
  obtain ⟨f, hf, hf'⟩ := Columns.lists_of_countable hm hc' (hab hb')
  have hat : AtStage hg δ f := ⟨hd, hf, widen hf'.1 (fun _ h ↦ d.above (hs h))⟩
  obtain ⟨hp, t, ht, hta⟩ := mem_trace.mp ha
  have hn := n.lt hp
  rw [d.two] at hn
  obtain ⟨a, had, C, hc, he, htc, hs', hi'⟩ := d.closed.2.2 f hat t (hh.subset ht)
    ⟨_, hn, _, hp, rfl, hta, hf'.range_eq.symm ▸ hab, fun h ↦ hi (CohenSymmetry.finite_out h)⟩
  have hc' := d.toRestriction.retained hc (he.symm ▸ had)
  refine ⟨C, (d.toRestriction.mem_ideal (fun _ h ↦ hh.subset h)).mpr
    ⟨hc', mem_trace.mpr ⟨hc, t, ht, htc⟩⟩, hf'.range_eq ▸ hs', ?_⟩
  exact fun h ↦ hi' (CohenSymmetry.finite_in (trans pool_mem hc) h)

end Ready

end IdealCase

end TopologyByExample.Forcing.TightIteration
