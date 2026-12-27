/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.RestrictedLabels

/-!
# The intermediate reading and its branch traces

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

namespace Restriction

variable {E : Data W} {n : Numbers W} (d : Restriction V E n δ x)

/-- Restrict the ideal labels to the countable sets present at the stage. -/
def earlier : Data V where
  T := E.T
  X := E.X
  Y := E.Y ∩ ZFSet.prod E.T (pool V)
  tree := d.tree
  points := d.domain_mem
  sets := d.sets_mem
  souslin := d.souslin
  merging := E.merging
  sub := by rw [← d.lift.one]; exact E.sub
  mono := E.mono

/-- The argument at the cut is precisely a reading of this restricted name. -/
theorem guess : IdealGuess d.earlier x := by
  refine ⟨d.mem, d.tag, d.reads.mode_eq.mpr trivial, ?_, ?_, ?_⟩
  · rw [← d.lift.one]
    exact fun _ hi _ ht ↦ Numbers.domain (E := E) d.reads hi ht
  · rw [← d.lift.one]
    intro a t ht h
    obtain ⟨hd, A, ha, rfl, hty⟩ := (Numbers.assignment d.reads ht).mp h
    have ha' := d.retained ha hd
    exact ⟨_, ha', ZFSet.mem_inter.mpr ⟨hty, ZFSet.pair_mem_prod.mpr ⟨ht, ha'⟩⟩,
      Numbers.column d.reads ha hd⟩
  intro A ha t ht h
  exact ⟨_, trans d.cut (d.before _ ha), (d.identifies ha ht).mpr
    ⟨rfl, (ZFSet.mem_inter.mp h).1⟩⟩

/-- The domain is unchanged. -/
theorem same_domain : d.earlier.domain H = E.domain H := by
  unfold Data.domain
  rw [d.lift.one]
  rfl

/-- Membership of the restricted ideal is membership of the final
ideal together with membership of the earlier pool. -/
theorem mem_ideal (hh : ∀ t ∈ H, t ∈ E.T) :
    A ∈ d.earlier.ideal H ↔ A ∈ pool V ∧ A ∈ E.ideal H := by
  unfold Data.ideal
  rw [mem_trace, mem_trace]
  constructor
  · rintro ⟨ha, t, ht, hp⟩
    exact ⟨ha, Numbers.incl d.lift ha, t, ht, (ZFSet.mem_inter.mp hp).1⟩
  rintro ⟨ha, _, t, ht, hp⟩
  exact ⟨ha, t, ht, ZFSet.mem_inter.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hh t ht, ha⟩⟩⟩

/-- A sequence of members of the restricted ideal can be recoded by
their column numbers in the smaller model, even though the full
numbering belongs only to the larger model. -/
theorem recode (hh : ∀ t ∈ H, t ∈ E.T) (hm : f ∈ V)
    (hf : ZFSet.IsFunc ZFSet.omega (d.earlier.ideal H) f) :
    ∃ g ∈ V, ZFSet.IsFunc ZFSet.omega δ g ∧
      ∀ A ∈ pool W, n.num A ∈ ran g ↔ A ∈ ran f := by
  have hx := d.mem
  have ht := d.tree
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hp : pool V ∈ V := pool_mem
  let Q (i a : ZFSet.{u}) := ∃ A ∈ pool V, ZFSet.pair i A ∈ f ∧
    ∃ t ∈ E.T, bit x a (aleph1In V) t ∧ Column x E.T (aleph1In V) a A
  have hq : Definable2 V Q := by unfold Q Column bit letter; zfdef
  obtain ⟨g, hg, hgf, hr⟩ := exists_selector_of_definable omega_mem d.cut hq (by
    intro i hi
    obtain ⟨ha, t, hth, h⟩ := mem_trace.mp (apply_mem_codomain hf hi)
    exact ⟨_, d.before _ ha, _, ha, edge hf hi, t, hh t hth,
      (d.identifies ha (hh t hth)).mpr ⟨rfl, (ZFSet.mem_inter.mp h).1⟩⟩)
  have he (i) (hi : i ∈ ZFSet.omega) : n.num (apply f i) = apply g i := by
    obtain ⟨A, ha, hia, t, ht, h⟩ := hr _ hi
    rw [apply_eq_of_mem (isFunction_of_isFunc hf) hia]
    exact ((d.identifies ha ht).mp h).1
  refine ⟨_, hg, hgf, fun A ha ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · obtain ⟨i, hi, heq⟩ := value hgf h
    have hp := Numbers.incl d.lift ((d.mem_ideal hh).mp (apply_mem_codomain hf hi)).1
    rw [n.unique ha hp (heq.trans (he i hi).symm)]
    exact mem_ran.mpr ⟨i, edge hf hi⟩
  obtain ⟨i, hi, rfl⟩ := value hf h
  rw [he i hi]
  exact mem_ran.mpr ⟨i, edge hgf hi⟩

end Restriction

end IdealCase

end TopologyByExample.Forcing.TightIteration
