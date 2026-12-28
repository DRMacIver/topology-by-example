/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Alephs.Comparison
public import TopologyByExample.Forcing.Cichon.Alephs.Targets
public import TopologyByExample.Forcing.Cichon.Easton.Sequences
public import TopologyByExample.Forcing.Cichon.Maximum.Transfer
public import TopologyByExample.Forcing.Cichon.Shift.Together
public import TopologyByExample.Forcing.Cichon.SmallChange.Aleph

/-!
# Transferring all ten values through the commuting square

When the final index exceeds 1, each old value is either the
first uncountable cardinal or exceeds the size of the collapse.
When the last index is 1, the collapse makes CH true at that
vertex. In both cases each requested level becomes its prescribed
finite aleph.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Cardinal Reflection

namespace Indices.Comparison

variable {s : Hull.{u}} (h : Comparison s)
    {P : ForcingPoset s.model.carrier} {G H : Set ZFSet.{u}}
    (hp : HasCCC s.model.carrier P) (hg : IsGeneric P G)
    (hh : IsGeneric (collapsePoset s.model.carrier) H)
    (hk : IsGeneric ((collapsePoset s.model.carrier).over hg.base_subset) H)
    {r : Indices} (hv : ExactIn (s.model.extend P hg).carrier (entries s r.target))

include h hp hv in
private theorem unchanged (hr : r.last ≠ 1) :
    ExactIn ((s.model.extend P hg).extend _ hk).carrier
      (values (s.model.extend _ hh).carrier r) := by
  have he : entries s r.target = values (s.model.extend _ hh).carrier r := by
    funext i
    rw [entries, r.entry hr i]
    exact h.after H hh _ (r.positive i)
  rw [← he]
  have ht := h.continuum
  have hq := ht.collapse_bound (ht.2.1.1.isTransitive _ h.uncountable)
  refine hv.of_small ?_ (hg.base_subset ht.1)
    (ccc_preserves_cardinals s.model P hp hg ht.1 ht.2.1) h.uncountable
    (hq.in_larger_model hg.base_subset) hk (hg.easton hk hp collapsePoset_isSigmaClosed)
  intro i
  rw [entries, r.entry hr i, ← alephNatIn_one, ccc_alephNatIn_eq s.model P hp hg]
  exact h.away _ (r.positive i)

include h hp hv in
private theorem collapsed (hr : r.last = 1) :
    ExactIn ((s.model.extend P hg).extend _ hk).carrier
      (values (s.model.extend _ hh).carrier r) := by
  have hs := hg.easton hk hp collapsePoset_isSigmaClosed
  have ha : aleph1In ((s.model.extend P hg).extend _ hk).carrier =
      aleph1In (s.model.extend _ hh).carrier := by
    rw [hs.aleph1, sigmaClosed_aleph1In_eq s.model _ collapsePoset_isSigmaClosed hh]
    exact ccc_alephNatIn_eq s.model P hp hg 1
  have hc : ContinuumIn (s.model.extend P hg).carrier (s.size 𝔠) := by
    have he : entries s r.target 9 = s.size 𝔠 := congrArg s.size (r.entry_last hr)
    exact he ▸ hv.continuum
  have hch := hs.ch_of_injection hc (h.continuum.collapse_over hg hh hk ha)
  have he (i : Fin 10) : values (s.model.extend _ hh).carrier r i =
      aleph1In ((s.model.extend P hg).extend _ hk).carrier := by
    rw [ha, values, r.all_one hr, alephNatIn_one]
  have hw (i : Fin 10) : ZFSet.omega ∈ entries s r.target i := by
    by_cases hi : i = 9
    · subst i
      change ZFSet.omega ∈ s.size (r.target.entry 9)
      rw [r.entry_last hr]
      exact h.uncountable
    rw [entries, r.entry_one hr i hi, h.one]
    exact omega_mem_aleph1In
  refine hs.map_values hv (he _) (fun i => by rw [he i]; exact omega_mem_aleph1In) ?_
  intro i a b hab hm
  rw [he i]
  exact hs.minimum hch hab (hw i) hm

include h hp hv in
theorem transfer :
    ExactIn ((s.model.extend P hg).extend _ hk).carrier
      (values (s.model.extend _ hh).carrier r) := by
  by_cases hr : r.last = 1
  · exact h.collapsed hp hg hh hk hv hr
  exact h.unchanged hp hg hh hk hv hr

end Indices.Comparison

end TopologyByExample.Forcing.Cichon
