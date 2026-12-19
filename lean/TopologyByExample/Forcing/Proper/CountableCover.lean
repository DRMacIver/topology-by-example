/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.CountableWitnesses
import all TopologyByExample.Forcing.Layer015

/-!
# The countable covering property of proper forcing

Represent a countable set by a sequence. Only countably many conditions
from the generic are needed to witness its values, in the strong sense
that these conditions lie in a ground-model countable set. Pick one
possible value per coordinate and condition. In the actual generic
extension the value of the sequence at each coordinate is unique.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Proper forcing covers each countable subset of a ground set in the
extension by a countable set in the ground model. -/
theorem proper_countable_cover (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hp : IsProperIn M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {A C : ZFSet.{u}} (hA : A ∈ M.carrier) (hC : C ∈ (M.extend P hG).carrier)
    (hCA : C ⊆ A) (hc : IsCountableIn (M.extend P hG).carrier C) :
    ∃ B ∈ M.carrier, IsCountableIn M.carrier B ∧ C ⊆ B := by
  have ht := TransitiveModel.trans (M := M.carrier)
  have hn := TransitiveModel.nonempty (M := M.carrier)
  have hw : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  rcases (isCountableIn_iff_empty_or_surj hC).mp hc with he | ⟨f, hf, hfn, hsurj⟩
  · subst C
    exact ⟨_, TransitiveModel.empty_mem M.carrier, isCountableIn_empty, ZFSet.empty_subset _⟩
  obtain ⟨τ, hτ, hname, rfl⟩ := hf
  let R (p n a : ZFSet.{u}) :=
    ForcesMem P p (opairName P.one (check P.one n) (check P.one a)) τ
  have hr : Definable3 M.carrier R := definable3_forcesPairMem P hτ
  have htruth (n) (nw : n ∈ ZFSet.omega) (a) (ha : a ∈ A) :
      ZFSet.pair n a ∈ val G τ ↔ ∃ p ∈ G, R p n a := by
    have h := truth_mem hG
      (opairName_mem P.one_mem (check_mem P.one_mem (ht hw nw)) (check_mem P.one_mem (ht hA ha)))
      hτ (isName_opairName P.one_mem_P (isName_check P.one_mem_P n)
        (isName_check P.one_mem_P a)) hname
    rwa [val_opairName hG.one_mem, val_check hG.one_mem, val_check hG.one_mem] at h
  let E (n p : ZFSet.{u}) := ∃ a ∈ A, R p n a
  have he : Definable2 M.carrier E := DefinablePred.bex_const ht hA
    (hr.reindex fun | 0 => 2 | 1 => 1 | _ => 0)
  have hm : ∀ n ∈ ZFSet.omega, ∀ p q, P.Le q p → E n p → E n q := by
    rintro n _ p q hqp ⟨a, ha, h⟩
    exact ⟨a, ha, ForcesMem.mono h hqp⟩
  have hex : ∀ n ∈ ZFSet.omega, ∃ p ∈ G, E n p := by
    intro n nw
    obtain ⟨a, hna, -⟩ := hfn.2 n nw
    have ha := hCA (ZFSet.pair_mem_prod.mp (hfn.1 hna)).2
    obtain ⟨p, hg, hp'⟩ := (htruth n nw a ha).mp hna
    exact ⟨p, hg, a, ha, hp'⟩
  obtain ⟨N, hN, hnc, hwit⟩ := proper_countable_witnesses P hp hG hw isCountableIn_omega he hm hex
  let I := ZFSet.pairSep E ZFSet.omega N
  have hi : I ∈ M.carrier := TransitiveModel.pairSep_mem he hw hN
  have hic : IsCountableIn M.carrier I := by
    refine isCountableIn_of_subset hi (TransitiveModel.prod_mem hw hN) ?_
      (isCountableIn_prod hw hN isCountableIn_omega hnc)
    intro i hii
    obtain ⟨n, nw, p, hpn, rfl, -⟩ := ZFSet.mem_pairSep.mp hii
    exact ZFSet.pair_mem_prod.mpr ⟨nw, hpn⟩
  let Q (i a : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ p ∈ N, i = ZFSet.pair n p ∧ R p n a
  have hq : Definable2 M.carrier Q := DefinablePred.bex_const ht hw
    (DefinablePred.bex_const ht hN ((Delta0Pred.isPair ht hn 1 0 2).toDefinable.and
      (hr.reindex fun | 0 => 0 | 1 => 1 | _ => 3)))
  have hs : ∀ i ∈ I, ∃ a ∈ A, Q i a := by
    intro i hii
    obtain ⟨n, nw, p, hpn, rfl, a, ha, h⟩ := ZFSet.mem_pairSep.mp hii
    exact ⟨a, ha, n, nw, p, hpn, rfl, h⟩
  obtain ⟨F, hF, hff, hsel⟩ := exists_selector_of_definable hi hA hq hs
  have hfun := isFunction_of_isFunc hff
  have hd := dom_eq_of_isFunc hff
  refine ⟨_, ran_mem hF, countable_ran_of_isFunction hF hfun (by rwa [hd]), fun y hy ↦ ?_⟩
  obtain ⟨n, nw, hny⟩ := hsurj y hy
  obtain ⟨p, hpn, hpg, hnp⟩ := hwit _ nw
  have hin : ZFSet.pair n p ∈ I := ZFSet.mem_pairSep.mpr ⟨n, nw, p, hpn, rfl, hnp⟩
  obtain ⟨n', -, p', -, heq, hval⟩ := hsel _ hin
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  have hpair := (htruth n nw _ (apply_mem_codomain hff hin)).mpr ⟨p, hpg, hval⟩
  have heq := (isFunction_of_isFunc hfn).2 _ _ _ hny hpair
  exact mem_ran.mpr ⟨_, heq.symm ▸ pair_apply_mem hfun (hd.symm ▸ hin)⟩

end TopologyByExample.Forcing
