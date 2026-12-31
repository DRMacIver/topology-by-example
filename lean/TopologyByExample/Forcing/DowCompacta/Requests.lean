/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Acceptance
public import TopologyByExample.Forcing.Iteration.FiniteSupport.FinalModel
import TopologyByExample.Forcing.Cardinals.Regular

/-!
# Every nonempty countable set occurs as a request

Bound the set by a nonzero ordinal and code it by a sequence of
labels from the corresponding enumeration. A nice name for this
sequence has bounded support. Later block stages with this tag and
name recover the original set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel FSFrame

variable {M : CTM.{u}} {b : Book M} {G : Set ZFSet.{u}}
  {N : ZFSet.{u} → CTM.{u}} {Z D : ZFSet.{u}}

namespace Along

section

variable {p : Layout M.carrier} (s : Along p b G N (aleph2In M.carrier))

include s

theorem length : aleph2In (N (aleph2In M.carrier)).carrier = aleph2In M.carrier := by
  have h := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  rw [s.levels.ext _ h]
  exact ccc_aleph2In_eq M _ (b.hasCCC h) (s.levels.gen _ h)

theorem late (hz : Z ∈ (N (aleph2In M.carrier)).carrier)
    (hs : Z ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ∃ F ∈ fsNicePreorders M.carrier, ∃ a ∈ aleph2In M.carrier, ∀ d ∈ aleph2In M.carrier,
      a ⊆ d → (fsFrame M.carrier).eval F (cut (fsFrame M.carrier) G d) = Z := by
  let I := fsFrame M.carrier
  have h := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  rw [s.levels.ext _ h] at hz
  obtain ⟨F, hF, -, he⟩ := I.exists_name_of_subset b.mem b.func h (b.hasCCC h)
    (s.levels.gen _ h) hz hs
  rw [← s.levels.filter_eq h] at he
  obtain ⟨a, ha, hf⟩ := fsNicePreorder_support_bound (M := M.carrier) hF
  refine ⟨F, hF, a, ha, fun d hd had ↦ ?_⟩
  rw [← he]
  ext z
  rw [FSFrame.eval, FSFrame.eval, mem_nameValue, mem_nameValue]
  refine and_congr_right fun hz ↦ exists_congr fun q ↦ and_congr_right fun hq ↦ ?_
  have hqd := I.conds_mono (trans aleph2In_mem ha) (trans aleph2In_mem hd) had (hf z hz q hq)
  have hqL := I.conds_mono (trans aleph2In_mem hd) aleph2In_mem
    (isOrdinal_aleph2In.isTransitive _ hd) hqd
  exact ZFSet.mem_sep.trans ((and_iff_right hqd).trans
    ((and_iff_right hqL).symm.trans ZFSet.mem_sep.symm))

end

variable {p : Plan M.carrier} (s : Along p.toLayout b G N (aleph2In M.carrier))

include s

theorem requested (hD : D ∈ (N (aleph2In M.carrier)).carrier) (hs : D ⊆ aleph2In M.carrier)
    (hc : IsCountableIn (N (aleph2In M.carrier)).carrier D) (hne : ∃ x, x ∈ D) :
    ∃ d ∈ aleph2In M.carrier, d ∈ p.block ∧ request M p.toLayout G d = D := by
  have hw := hasInjectionIn_trans hD omega_mem aleph1In_mem hc
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  obtain ⟨δ, hδ, hsδ⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hD
    (by rw [s.length]; exact hs) hw
  rw [s.length] at hδ
  have hn : δ ≠ ∅ := by
    obtain ⟨x, hx⟩ := hne
    exact fun he ↦ ZFSet.notMem_empty _ (he ▸ hsδ hx)
  have hu := s.levels.ground (ZFSet.mem_insert _ _)
  have hm := trans aleph2In_mem hδ
  obtain ⟨Z, hZ, hz, hcode⟩ := ((p.labels δ hδ).mono hu hm).code (hu hm)
    omega_subset_aleph1In hD hsδ hne hc
  obtain ⟨F, hF, a, ha, hf⟩ := s.late hZ hz
  obtain ⟨r, hr, har, hδr⟩ := (fsFrame M.carrier).exists_max ha hδ
  obtain ⟨d, hd, hrd, hb, hraw, htag⟩ := p.requests F hF δ hδ hn _ hr
  have hrd' := (isOrdinal_aleph2In.mem hd).isTransitive _ hrd
  refine ⟨d, hd, hb, ?_⟩
  rw [request, htag, hraw, hf _ hd (har.trans hrd')]
  exact hcode d (hsδ.trans (hδr.trans hrd'))

end Along

end TopologyByExample.Forcing.DowCompacta
