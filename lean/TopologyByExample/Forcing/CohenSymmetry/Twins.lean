/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Matrix
public import TopologyByExample.Forcing.CohenSymmetry.Patterns
public import TopologyByExample.Forcing.CohenSymmetry.Delta
public import TopologyByExample.Forcing.CohenSymmetry.Copy

/-!
# A large family of twin Cohen names

In a ground model satisfying CH, thin the row supports to a Δ-system.
Number the witnesses and coordinates in each row and thin by the numbering
on the root, the incidence table and the table of bit assignments. The
resulting matches transport witnesses and fix the common coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ P D F S W : ZFSet.{u}}

/-- A large family of rows whose witnesses match over the common root. -/
structure Twins (M : Set ZFSet.{u}) [TransitiveModel M] (D F J R S : ZFSet.{u}) : Prop where
  /-- Countable set indexing each row. -/
  columns : D ∈ M
  /-- Ground name. -/
  ground : F ∈ M
  /-- Set of row indices. -/
  large : Large M J
  /-- Ground root. -/
  root : R ∈ M
  /-- Ground numbering of supports. -/
  numbers : S ∈ M
  /-- Witnesses are valid conditions. -/
  condition : ∀ i ∈ J, ∀ d ∈ D, ∀ p, Hit F i d p →
    p ∈ (cohenPoset M (aleph2In M) aleph2In_mem).P
  /-- Each coordinate belongs to at most one petal. -/
  delta : ∀ i ∈ J, ∀ j ∈ J, i ≠ j → support (row F D i) ∩ support (row F D j) = R
  /-- Matching numbers give partial bijections. -/
  transport : ∀ i ∈ J, ∀ j ∈ J, Renaming (aleph2In M) (Link S i j)
  /-- Matched coordinates belong to the corresponding supports. -/
  supported : ∀ i ∈ J, ∀ j ∈ J, ∀ x y, Link S i j x y →
    x ∈ support (row F D i) ∧ y ∈ support (row F D j)
  /-- Root coordinates match themselves. -/
  fixed : ∀ i ∈ J, ∀ j ∈ J, ∀ x ∈ R, Link S i j x x
  /-- Every witness in one row yields a witness in the other row whose
  assignments all come from the first. -/
  transfer : ∀ i ∈ J, ∀ j ∈ J, ∀ d ∈ D, ∀ p, Hit F i d p →
    ∃ q, Hit F j d q ∧ Traced (Link S i j) p q

private theorem transfer_of_tables (hk : κ ∈ M)
    (hw : Numbering κ (fun i ↦ witnesses (row F D i)) W)
    (hs : Numbering κ (fun i ↦ support (row F D i)) S)
    {i j d p : ZFSet.{u}} (hi : i ∈ κ) (hj : j ∈ κ) (hd : d ∈ D)
    (hp : Hit F i d p) (hpp : p ∈ (cohenPoset M κ hk).P)
    (hinc : ∀ n ∈ ZFSet.omega, Incidence (cohenPoset M κ hk).P F W i d n ↔
      Incidence (cohenPoset M κ hk).P F W j d n)
    (hassign : ∀ a ∈ ZFSet.omega, ∀ b ∈ ZFSet.omega, ∀ c ∈ ZFSet.omega, ∀ d ∈ ZFSet.omega,
      Assignment κ (cohenPoset M κ hk).P W S i a b c d ↔
      Assignment κ (cohenPoset M κ hk).P W S j a b c d) :
    ∃ q, Hit F j d q ∧ Traced (Link S i j) p q := by
  obtain ⟨n, hn, hpn⟩ := hw.read hi (hp.row_mem hd)
  obtain ⟨q, hq, hqn, hhq⟩ := (hinc _ hn).mp ⟨p, hpp, hpn, hp⟩
  refine ⟨q, hhq, fun y m b hb ↦ ?_⟩
  obtain ⟨k, hk', hyk⟩ := hs.read hj (hhq.on_support hd hb)
  obtain ⟨⟨hy, hm⟩, hb'⟩ := bit_bounds hk hq hb
  obtain ⟨p', _, x, _, hp'n, hxk, hbit⟩ :=
    (hassign n hn k hk' m hm b (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb')).mpr
      ⟨q, hq, y, hy, hqn, hyk, hb⟩
  have he := hw.unique hi hp'n hpn
  subst p'
  exact ⟨x, ⟨k, hk', hxk, hyk⟩, hbit⟩

/-- Thin a ground matrix name to ω₂ many rows with pairwise matching names
on a Δ-system of supports. There can be any countable set of columns. -/
theorem large_twins (hCH : CHIn M) (hd : D ∈ M) (hc : IsCountableIn M D)
    (hf : F ∈ funsIn M (ZFSet.prod (aleph2In M) D)
      (antichainsIn M (cohenPoset M (aleph2In M) aleph2In_mem))) :
    ∃ J R S, Twins M D F J R S := by
  let κ := aleph2In M
  have hk : κ ∈ M := aleph2In_mem
  let P := cohenPoset M κ hk
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨hfm, hff⟩ := (mem_funsIn (prod_mem hk hd) (antichainsIn_mem P)).mp hf
  have hrow := fun i hi ↦ row_countable hk hd hc hf (i := i) hi
  have supdef := internal_support hfm hd
  have sub (i : ZFSet.{u}) (hi : i ∈ κ) : support (row F D i) ⊆ κ :=
    ((mem_cntSubsetsIn hk).mp (hrow i hi).2).2.1
  have cond (i : ZFSet.{u}) (hi : i ∈ κ) (d : ZFSet.{u}) (hd' : d ∈ D)
      (p : ZFSet.{u}) (hp : Hit F i d p) : p ∈ P.P :=
    ((mem_cntSubsetsIn P.P_mem).mp (hrow i hi).1).2.1 (hp.row_mem hd')
  obtain ⟨g, hg, hgf, hgs⟩ := supdef.graph_on hk (cntSubsetsIn_mem hk)
    (fun i hi ↦ (hrow i hi).2)
  obtain ⟨R, hr, J, hjm, hjs, hjb, hroot, hdelta⟩ := countable_delta_system hCH hg hgf
  obtain ⟨hrm, _, hrc⟩ := (mem_cntSubsetsIn hk).mp hr
  obtain ⟨S, hsm, hs⟩ := numbering hk hk supdef (fun i hi ↦ (hrow i hi).2)
  obtain ⟨W, hwm, hw⟩ := numbering hk P.P_mem (internal_witnesses hfm hd)
    (fun i hi ↦ (hrow i hi).1)
  have hj : Large M J := ⟨hjm, hjs, hjb⟩
  obtain ⟨K, hkj, hlk, hrt⟩ := hj.same_two hCH hrm hrc hω isCountableIn_omega (tag_def hsm)
  obtain ⟨L, hlk', hll, hinc⟩ := hlk.same_two hCH hd hc hω isCountableIn_omega
    (incidence_def P.P_mem hfm hwm)
  obtain ⟨T, htl, hlt, hbits⟩ := hll.same_four hCH (R := Assignment κ P.P W S)
    (assignment_def hk P.P_mem hwm hsm)
  have htk : T ⊆ K := fun _ h ↦ hlk' (htl h)
  have htj : T ⊆ J := fun _ h ↦ hkj (htk h)
  refine ⟨T, R, S, hd, hfm, hlt, hrm, hsm, fun i hi ↦ cond i (hlt.sub hi), ?_,
    fun i hi j hj ↦ hs.renaming (hlt.sub hi) (hlt.sub hj) sub,
    ?_, ?_, ?_⟩
  · intro i hi j hj hne
    rw [← hgs i (hlt.sub hi), ← hgs j (hlt.sub hj)]
    exact hdelta _ (htj hi) _ (htj hj) hne
  · rintro i hi j hj x y ⟨n, _, hx, hy⟩
    exact ⟨(hs.bounds (hlt.sub hi) hx).1, (hs.bounds (hlt.sub hj) hy).1⟩
  · intro i hi j hj x hx
    have hxs := hroot i (htj hi) hx
    rw [hgs i (hlt.sub hi)] at hxs
    obtain ⟨n, hn, hx'⟩ := hs.read (hlt.sub hi) hxs
    exact ⟨n, hn, hx', (hrt _ (htk hi) _ (htk hj) _ hx _ hn).mp hx'⟩
  intro i hi j hj d hd' p hp
  exact transfer_of_tables hk hw hs (hlt.sub hi) (hlt.sub hj) hd' hp
    (cond _ (hlt.sub hi) _ hd' _ hp) (hinc _ (htl hi) _ (htl hj) d hd') (hbits _ hi _ hj)

end TopologyByExample.Forcing.CohenSymmetry
