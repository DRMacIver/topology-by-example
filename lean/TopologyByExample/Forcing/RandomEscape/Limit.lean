/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomEscape.Tail
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Projection at a limit of the iteration

Choose a stage already containing the initial condition. The projected
answer gives a condition at that stage below the restriction of a witness.
Append the tail of the witness and then arrange the remaining bits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

variable {M : CTM.{u}} {b : Book M} {d : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
  {α γ I U V : ZFSet.{u}}

/-- The induction statement for one initial segment. -/
def EscapeAt (b : Book M) (I : ZFSet.{u}) (d : ZFSet.{u} → ZFSet.{u} → ZFSet.{u})
    (α : ZFSet.{u}) : Prop :=
  ∀ V ∈ M.carrier, Predense M.carrier b.order α V → Invariant b d α V →
    Hits M.carrier b.order α V (Zeros b I d α)

private theorem invariant_proj (ha : Stage M α) (hg : γ ∈ α) (h : Invariant b d α U)
    (he : ∀ m ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ v ∈ fsDomain M.carrier γ,
      ZFSet.pair (ZFSet.pair m k) v ∈ V ↔
        ∃ r ∈ fsDomain M.carrier α, ZFSet.pair (ZFSet.pair m k) r ∈ U ∧
          ZFSet.pair v (restrict r γ) ∈ b.order) : Invariant b d γ V := by
  intro n hn i hi hd c hb hc m hm k hk p hp q hl hpV
  subst b
  have hg' := ha.earlier hg
  obtain ⟨r, hr, hrU, hpr⟩ := (he m hm k hk p hp).mp hpV
  obtain ⟨r', hr', hl'⟩ := c.total ha r hr
  exact (he m hm k hk q (hl.stage hg' hp)).mpr ⟨r', hr',
    h n hn i hi (ha.ord.isTransitive _ hg hd) c rfl hc m hm k hk r hr r' hl' hrU,
    c.le hl (hl'.restrict_to hg') hpr⟩

theorem hits_limit (h : Bits b I) (ha : Stage M α) (hne : α ≠ ∅)
    (hlim : ∀ γ ∈ α, insert γ γ ∈ α) (ih : ∀ γ ∈ α, EscapeAt b I d γ) : EscapeAt b I d α := by
  intro U hu hp hinv p hpα N hN
  have hp' := (mem_fsDomain_iff_dom_subset ha.mem aleph2In_mem ha.sub).mp hpα
  obtain ⟨γ, hg, hs⟩ := exists_bound_finite_subset_limit ha.ord hne hlim hp'.2
    ((mem_fsDomain ha.mem).mp hpα).2.2.2
  have hg' := ha.earlier hg
  have hsub := ha.ord.isTransitive _ hg
  have hpg := (mem_fsDomain_iff_dom_subset hg'.mem aleph2In_mem hg'.sub).mpr ⟨hp'.1, hs⟩
  obtain ⟨V, hv, hpred, he⟩ := exists_projection b ha hg hu hp
  obtain ⟨m, hm, hnm, k, hk, v, hvg, hvV, w, hw, hwp, hwv, hz⟩ :=
    ih γ hg V hv hpred (invariant_proj ha hg hinv he) p hpg N hN
  obtain ⟨r, hr, hrU, hvr⟩ := (he m hm k hk v hvg).mp hvV
  have hwr := (mem_fsIterLe_iff_aleph2 hg'.sub hg'.mem hw
    (restrict_mem_fsDomain ha.mem hg'.mem hsub hr)).mpr (b.transitive hwv hvr)
  obtain ⟨hq, _, hqw, hqr⟩ := fsIter_compat_of_le_restrict ha hg' hsub hr hw hwr
  have hwα := fsDomain_mono hg'.mem ha.mem hsub hw
  have hl := (mem_fsIterLe_iff_aleph2 ha.sub ha.mem hq hwα).mp hqw
  have hl' := (mem_fsIterLe_iff_aleph2 ha.sub ha.mem hq hr).mp hqr
  obtain ⟨t, ht, htU, u, hu, huw, hut, hz'⟩ :=
    fill_tail h ha hg' hw hinv hm hk hz hr hrU hq hl hl'
  exact ⟨m, hm, hnm, k, hk, t, ht, htU, u, hu, b.transitive huw hwp, hut, hz'⟩

end TopologyByExample.Forcing.RandomEscape
