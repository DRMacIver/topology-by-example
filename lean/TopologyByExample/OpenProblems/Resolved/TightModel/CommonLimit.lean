/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Bounds
public import TopologyByExample.OpenProblems.Resolved.TightModel.ChartBranch
public import TopologyByExample.OpenProblems.Resolved.TightModel.IndexUniform

/-!
# A ground subsequence converging on every branch

This is the point-name version of the simultaneous subsequence
argument of Dow and Tall, Lemma 3.6. A countable model and
diagonal thinning at its height give one set of indices. Paste
the local witnesses on that level.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- Every branch admits a convergent subsequence of each old sequence
of names on an infinite ground set of indices. -/
def BranchCompact : Prop :=
  ∀ G, IsGeneric E.poset G → ∀ f ∈ M.carrier, ZFSet.IsFunc ZFSet.omega E.Y f →
    ∀ A ∈ Indices.pool M.carrier,
      ∃ B ∈ Indices.pool M.carrier, B ⊆ A ∧ ∃ x ∈ E.Y, E.Along G f B x

/-- Names can be combined on the nodes of a single level. -/
def Paste : Prop :=
  ∀ δ ∈ aleph1In M.carrier, ∀ g ∈ M.carrier,
    ZFSet.IsFunc (level E.T δ) E.Y g → ∃ x ∈ E.Y, ∀ G, IsGeneric E.poset G →
      ∃ t ∈ level E.T δ, t ∈ G ∧ ∀ i ∈ E.I, E.Member G x i ↔ E.Member G (apply g t) i

/-- A sequence converges along B simultaneously on the tree. -/
def Limit (f B x : ZFSet.{u}) := ∀ t ∈ D.T, D.Tends f B x t

/-- Universal convergence is definable for a fixed sequence. -/
theorem limit_formula (hf : f ∈ V) : Definable2 V (D.Limit f) := by
  have ht := D.tree
  unfold Limit
  zfdef [D.tends_def hf]

/-- Universal convergence is equivalent to convergence after each evaluation. -/
theorem limit_iff (hf : f ∈ M.carrier) (hb : B ∈ M.carrier) (hx : x ∈ E.Y) :
    E.Limit f B x ↔ ∀ G, IsGeneric E.poset G → E.Along G f B x := by
  constructor
  · exact fun h G hg ↦ (E.along_iff hg hf hb hx).mpr
      ⟨_, hg.one_mem, h _ (hg.subset hg.one_mem)⟩
  intro h s _ t ht _ i hi hit
  obtain ⟨G, hg, htg⟩ := exists_generic M E.poset ht
  obtain ⟨r, hr, hh⟩ := (E.tail_iff hg hf hb hi).mp (h G hg i hi ⟨t, htg, hit⟩)
  obtain ⟨q, hq, hqt, hqr⟩ := hg.directed htg hr
  have le := @souslinTreePoset_le_iff _ _ E.T E.tree E.souslin
  exact ⟨_, hg.subset hq, (le.mp hqt).2.2, E.inside_up (le.mp hqr).2.2 hh⟩

/-- Existence of a local limit is a thinning test. -/
theorem thinning (hc : E.BranchCompact) (hf : f ∈ M.carrier)
    (hF : ZFSet.IsFunc ZFSet.omega E.Y f) :
    Indices.Thinning (V := M.carrier) E.T (E.HasLimit f) := by
  refine ⟨E.limit_def hf, ?_, ?_, ?_⟩
  · rintro t _ s _ hts B _ ⟨x, hx, h⟩
    exact ⟨x, hx, fun r hr hsr ↦ h r hr fun _ h ↦ hsr (hts h)⟩
  · rintro t _ B _ ⟨x, hx, h⟩ A ha hsub
    exact ⟨x, hx, E.tends_thin (Indices.mem_pool.mp ha).2 hsub h⟩
  intro A ha t ht
  obtain ⟨G, hg, htg⟩ := exists_generic M E.poset ht
  obtain ⟨B, hb, hba, x, hx, h⟩ := hc G hg f hf hF A ha
  obtain ⟨s, hs, h⟩ := (E.along_iff hg hf (Indices.mem_pool.mp hb).1 hx).mp h
  obtain ⟨r, hr, hrt, hrs⟩ := hg.directed htg hs
  have le := @souslinTreePoset_le_iff _ _ E.T E.tree E.souslin
  exact ⟨_, hg.subset hr, (le.mp hrt).2.2, B, hb, hba, x, hx,
    fun q hq hrq ↦ h q hq fun _ hy ↦ hrq ((le.mp hrs).2.2 hy)⟩

/-- One ground set of indices and one name work for every branch. -/
theorem common (hc : E.BranchCompact) (hp : E.Paste) (hf : f ∈ M.carrier)
    (hF : ZFSet.IsFunc ZFSet.omega E.Y f) (ha : A ∈ Indices.pool M.carrier) :
    ∃ B ∈ Indices.pool M.carrier, B ⊆ A ∧ ∃ x ∈ E.Y, E.Limit f B x := by
  obtain ⟨B, hb, hba, δ, hδ, hh⟩ := (E.thinning hc hf hF).uniform E.tree E.souslin ha
  have hv := (Indices.mem_pool.mp hb).1
  have hd : Definable2 M.carrier (fun s x ↦ E.Tends f B x s) := by zfdef [E.tends_def hf]
  obtain ⟨g, hg, hgf, ht⟩ := Singular.select_rel (level_mem E.tree hδ) E.names hd (by
    intro s hs
    obtain ⟨hs, he⟩ := ZFSet.mem_sep.mp hs
    exact hh s hs (by rw [he]))
  obtain ⟨x, hx, hy⟩ := hp _ hδ g hg hgf
  refine ⟨B, hb, hba, x, hx, (E.limit_iff hf hv hx).mpr ?_⟩
  intro G hG i hi hm
  obtain ⟨t, ht', htg, he⟩ := hy G hG
  have hL : E.Along G f B (apply g t) := (E.along_iff hG hf hv (apply_mem_codomain hgf ht')).mpr
    ⟨t, htg, ht t _ (CohenSymmetry.graph hgf ht')⟩
  exact hL i hi ((he i hi).mp hm)

end Chart

end TopologyByExample.Forcing.LevelSelection
