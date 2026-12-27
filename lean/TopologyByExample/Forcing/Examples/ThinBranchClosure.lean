/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.ThinBranchFrame
public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Preservation.Closed

/-!
# Countable closure and countable alphabets in the extension

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.ThinBranch

variable {M : CTM.{0}}

theorem poset_of_ordered {P L t : ZFSet.{0}}
    (hp : P ∈ M.carrier) (hl : L ∈ M.carrier) (ht : t ∈ M.carrier)
    (h : Ordered P L t) :
    ∃ p : ForcingPoset M.carrier, p.P = P ∧ p.le = L := by
  obtain ⟨h1, hsub, hr, htr, htop⟩ := h
  have ls : L ⊆ ZFSet.prod P P := by
    intro z hz
    obtain ⟨x, hx, y, hy, rfl⟩ := hsub z hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  refine ⟨⟨P, L, t, hp, hl, ht, h1, ls, hr, ?_, htop⟩, rfl, rfl⟩
  intro x y z hxy hyz
  obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp (ls hxy)
  exact htr _ hx _ hy _ (ZFSet.pair_mem_prod.mp (ls hyz)).2 hxy hyz

variable {p : ForcingPoset M.carrier} {G : Set ZFSet.{0}}

theorem sigma_closed (h : Closed p.P p.le M.carrier ZFSet.omega) :
    IsSigmaClosed M.carrier p := by
  intro f hf hfunc hd
  have hdesc : Descends p.P p.le ZFSet.omega f := by
    intro m hm n hn he x _ y _ hx hy
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    subst n
    rw [← apply_eq_of_mem (isFunction_of_isFunc hfunc) hx,
      ← apply_eq_of_mem (isFunction_of_isFunc hfunc) hy]
    exact hd k
  obtain ⟨q, hq, hb⟩ := h _ hf hfunc hdesc
  exact ⟨q, hq, fun n ↦ hb _ (zfNat_mem_omega n) _
    (apply_mem_codomain hfunc (zfNat_mem_omega n)) (pair_apply_mem (isFunction_of_isFunc hfunc)
      ((dom_eq_of_isFunc hfunc).symm ▸ zfNat_mem_omega n))⟩

/-- A countable subset of an old alphabet was already countable in the
ground model. -/
theorem old (h : IsSigmaClosed M.carrier p) (hG : IsGeneric p G)
    {I S : ZFSet.{0}} (hi : I ∈ M.carrier) (hs : S ∈ (M.extend p hG).carrier)
    (hsi : S ⊆ I) (hc : IsCountableIn (M.extend p hG).carrier S) :
    S ∈ M.carrier ∧ IsCountableIn M.carrier S := by
  rcases (isCountableIn_iff_empty_or_surj hs).mp hc with rfl | ⟨f, hf, hfunc, hsur⟩
  · exact ⟨empty_mem _, (isCountableIn_iff_empty_or_surj (empty_mem _)).mpr (Or.inl rfl)⟩
  have hfi : ZFSet.IsFunc ZFSet.omega I f := by
    refine ⟨fun z hz ↦ ?_, hfunc.2⟩
    obtain ⟨m, hm, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hfunc.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hm, hsi hx⟩
  have hf' := sigmaClosed_no_new_omega_seq M p h hG hi hf hfi
  have hr : ran f = S := by
    apply ZFSet.ext
    intro x
    constructor
    · intro hx
      obtain ⟨m, hm⟩ := mem_ran.mp hx
      exact (ZFSet.pair_mem_prod.mp (hfunc.1 hm)).2
    intro hx
    obtain ⟨m, -, hm⟩ := hsur _ hx
    exact mem_ran.mpr ⟨m, hm⟩
  have hs' : S ∈ M.carrier := hr ▸ ran_mem hf'
  exact ⟨hs', (isCountableIn_iff_empty_or_surj hs').mpr (Or.inr ⟨f, hf', hfunc, hsur⟩)⟩

end TopologyByExample.Forcing.ThinBranch
