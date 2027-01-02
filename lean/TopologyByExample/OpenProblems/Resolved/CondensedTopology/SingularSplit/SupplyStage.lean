/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LocalSystem
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SupplyColumn
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SupplyFlips
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ZeroPreserves
import TopologyByExample.Forcing.FormulaMeta.Forcing
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Enough reals of the colour of an index

Consider a later stage of the iteration, and the extension by the conditions at an index `k`. Let
`z` be a set of tuples of natural numbers in this extension. A column at `k` whose digits do not
occur in a table for `z` gives a real `x`. Flipping the digits of this column at an arbitrary
ground model set does not change `z` or any real read in the memory of `k`. Hence `x` is not
computed from `z` and such a real. So each real of the extension from which `x` is computed
together with `z` has the colour `k`, and its colour contains all the labels of `k`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy.System

open Forcing Forcing.TransitiveModel Forcing.FilterMiller SplitModel SplitModel.Atoms Supported
open SplitOrder.Embed SplitOrder.Project

variable {M : CTM.{u}} {D : Memory M.carrier} (J : MainSystem D) {k β ν : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The table for a column, which lists the conditions deciding that a digit is one. -/
def column (hβ : β ∈ aleph1In M.carrier) (k ν : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p n ↦ p = Flip.single (aleph1In M.carrier) k ν n (zfNat 1))
    (J.cut hβ).P ZFSet.omega

theorem column_mem (hβ : β ∈ aleph1In M.carrier) (hk : k ∈ M.carrier) (hv : ν ∈ M.carrier) :
    column J hβ k ν ∈ M.carrier := by
  have h1 : zfNat.{u} 1 ∈ M.carrier := zfNat_mem 1
  have hl := Zero.Start.def_lift (M := M)
  refine pairSep_mem ?_ (J.cut hβ).P_mem omega_mem
  have h : Definable2 M.carrier fun p n ↦ ∃ q ∈ M.carrier,
      q = {ZFSet.pair (ZFSet.pair (ZFSet.pair k ν) n) (zfNat 1)} ∧
        Zero.lift (aleph1In M.carrier) q = p := by zfdef [hl]
  refine h.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ⟨_, singleton_mem (pair_mem (pair_mem (pair_mem hk hv)
    (hρ 1)) h1), rfl, h.symm⟩⟩
  rintro ⟨_, _, rfl, h⟩
  exact h.symm

/-- The table for a column is countable. -/
theorem isTable_column (hβ : β ∈ aleph1In M.carrier) (hk : k ∈ M.carrier) (hv : ν ∈ M.carrier) :
    IsTable (J.cut hβ) ZFSet.omega (column J hβ k ν) := by
  have hm := column_mem J hβ hk hv
  refine ⟨hm, fun t ht ↦ ?_, isCountableIn_of_injective hm omega_mem isCountableIn_omega
    (R := fun n t ↦ ∃ p ∈ (J.cut hβ).P, t = ZFSet.pair p n) ?_ (fun t ht ↦ ?_) ?_⟩
  · obtain ⟨p, hp, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.1 ht
    exact ZFSet.pair_mem_prod.2 ⟨hp, hn⟩
  · have := (J.cut hβ).P_mem
    zfdef
  · obtain ⟨p, hp, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.1 ht
    exact ⟨n, hn, p, hp, rfl⟩
  · rintro n - t ht t' ht' ⟨p, -, rfl⟩ ⟨p', -, rfl⟩
    rw [(pair_mem_pairSep.1 ht).2.2, (pair_mem_pairSep.1 ht').2.2]

theorem single_mem (hβ : β ∈ aleph1In M.carrier) (h0 : ∅ ∈ β) (hk : k ∈ D.I)
    (hv : ν ∈ aleph1In M.carrier) {n b : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hb : b ∈ zfNat 2) :
    Flip.single (aleph1In M.carrier) k ν n b ∈ (J.cut hβ).P :=
  J.start.lift_mem (ZFSet.mem_insert_of_mem _ hβ) h0 (Flip.single_poset D.memI hk hv hn hb)

theorem mem_read_column (hβ : β ∈ aleph1In M.carrier) (hG : G ⊆ (J.cut hβ).P) {n : ZFSet.{u}}
    (hn : n ∈ ZFSet.omega) : n ∈ (J.cut hβ).readRelation G ZFSet.omega (column J hβ k ν) ↔
      Flip.single (aleph1In M.carrier) k ν n (zfNat 1) ∈ G := by
  rw [(J.cut hβ).mem_readRelation hG, and_iff_right hn]
  constructor
  · rintro ⟨p, hp, h⟩
    rwa [← (pair_mem_pairSep.1 h).2.2]
  exact fun h ↦ ⟨_, h, pair_mem_pairSep.2 ⟨hG h, hn, rfl⟩⟩

/-- **Flipping a column changes the real of the column as prescribed.** -/
theorem read_flip (hβ : β ∈ aleph1In M.carrier) (h0 : ∅ ∈ β) (hG : IsGeneric (J.cut hβ) G)
    (hk : k ∈ D.I) (hv : ν ∈ aleph1In M.carrier) {a w n : ZFSet.{u}} (ha : a ∈ M.carrier)
    (haw : ∀ n, ZFSet.pair (ZFSet.pair k ν) n ∈ a ↔ n ∈ w)
    (hG' : (Flip.motion D.memI D.memL ha).fn '' G ⊆ (J.cut hβ).P) (hn : n ∈ ZFSet.omega) :
    n ∈ (J.cut hβ).readRelation ((Flip.motion D.memI D.memL ha).fn '' G) ZFSet.omega
        (column J hβ k ν) ↔
      (n ∈ (J.cut hβ).readRelation G ZFSet.omega (column J hβ k ν) ↔ n ∉ w) := by
  have h1 : zfNat.{u} 1 ∈ zfNat 2 := by simp [zfNat]
  have h0' : (∅ : ZFSet.{u}) ∈ zfNat 2 := by simp [zfNat]
  obtain ⟨r, hr, hrG⟩ := Flip.exists_digits J hβ h0 hG hk hv
  have him (p : ZFSet.{u}) : p ∈ (Flip.motion D.memI D.memL ha).fn '' G ↔
      (Flip.motion D.memI D.memL ha).fn p ∈ G := by
    refine ⟨?_, fun h ↦ ⟨_, h, Flip.motion_twice _ _ _ _⟩⟩
    rintro ⟨q, hq, rfl⟩
    rwa [Flip.motion_twice]
  rw [mem_read_column J hβ hG' hn, mem_read_column J hβ hG.subset hn, him,
    Flip.move_digit D.memI D.memL ha hk hv hn h1, ← hrG n hn _ (Flip.bit_mem _ _ h1),
    ← hrG n hn _ h1]
  by_cases hw : n ∈ w
  · rw [Flip.bit, ite_eq_left ((haw n).2 hw), ite_eq_right zfNat_one_ne_empty]
    obtain ⟨c, ⟨hc2, hc⟩, hu⟩ : ∃ c, (c ∈ zfNat 2 ∧ ZFSet.pair n c ∈ r) ∧
        ∀ d, ZFSet.pair n d ∈ r → d = c := by
      obtain ⟨c, hc, hu⟩ := hr.2 n hn
      exact ⟨c, ⟨(ZFSet.pair_mem_prod.1 (hr.1 hc)).2, hc⟩, hu⟩
    constructor
    · exact fun h ↦ ⟨fun h' ↦ (zfNat_one_ne_empty ((hu _ h').trans (hu _ h).symm)).elim,
      fun h' ↦ (h' hw).elim⟩
    intro h
    have hn1 : ZFSet.pair n (zfNat 1) ∉ r := fun h' ↦ h.1 h' hw
    have hc' : c = ∅ ∨ c = zfNat 1 := by simpa [zfNat, or_comm] using hc2
    rcases hc' with rfl | rfl
    · exact hc
    · exact (hn1 hc).elim
  · rw [Flip.bit, ite_eq_right (mt (haw n).1 hw)]
    exact ⟨fun h ↦ ⟨fun _ ↦ hw, fun _ ↦ h⟩, fun h ↦ h.2 hw⟩

/-- **The real of a column is not computed from sets whose tables do not use the column.** -/
theorem not_recovers_column (hβ : β ∈ aleph1In M.carrier) (h0 : ∅ ∈ β)
    (hG : IsGeneric (J.cut hβ) G) (hk : k ∈ D.I) (hv : ν ∈ aleph1In M.carrier)
    {X Y R S : ZFSet.{u}} (hX : X ∈ M.carrier) (hY : Y ∈ M.carrier)
    (hR : IsTable (J.cut hβ) X R) (hS : IsTable (J.cut hβ) Y S)
    (hRv : ∀ p ∈ dom R, ∀ n b, digitAt (aleph1In M.carrier) k ν n b ∉
      Syntax.support (atoms D) p)
    (hSv : ∀ p ∈ dom S, ∀ n b, digitAt (aleph1In M.carrier) k ν n b ∉
      Syntax.support (atoms D) p) :
    ¬ Recovers ((J.cut hβ).readRelation G X R) ((J.cut hβ).readRelation G Y S)
      (rd ℕ ((J.cut hβ).readRelation G ZFSet.omega (column J hβ k ν))) := by
  have hkV := trans D.memI hk
  have hvV := trans (aleph1In_mem (M := M.carrier)) hv
  have hα : β ∈ insert (fullFrame D).L (fullFrame D).L := ZFSet.mem_insert_of_mem _ hβ
  have hsub : (J.cut hβ).P ⊆ (fullFrame D).W := stage_sub_codes J hα
  refine not_recovers_read (J.ccc β hβ) hG hX hY hR.mem hS.mem (column_mem J hβ hkV hvV)
    fun w hw _ ↦ ?_
  have ha : ZFSet.prod {ZFSet.pair k ν} w ∈ M.carrier :=
    prod_mem (singleton_mem (pair_mem hkV hvV)) hw
  have haw (n : ZFSet.{u}) :
      ZFSet.pair (ZFSet.pair k ν) n ∈ ZFSet.prod {ZFSet.pair k ν} w ↔ n ∈ w := by
    rw [ZFSet.pair_mem_prod, ZFSet.mem_singleton, and_iff_right rfl]
  have hp := Flip.preserves J subset_rfl subset_rfl ha hα
  have hK : IsGeneric (J.cut hβ) ((Flip.motion D.memI D.memL ha).fn '' G) :=
    (hp.outer hsub).isGeneric (J.ccc β hβ) hG
  have hfix {p : ZFSet.{u}} (hpP : p ∈ (J.cut hβ).P) (h : ∀ n b,
      digitAt (aleph1In M.carrier) k ν n b ∉ Syntax.support (atoms D) p) :
      (Flip.motion D.memI D.memL ha).fn p = p := by
    refine Flip.fixed_support _ _ _ (hsub hpP) fun i μ n b hm hin ↦ ?_
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 (ZFSet.mem_singleton.1 (ZFSet.pair_mem_prod.1 hin).1)
    exact h n b hm
  have hread {Z T : ZFSet.{u}} (hT : IsTable (J.cut hβ) Z T) (h : ∀ p ∈ dom T, ∀ n b,
      digitAt (aleph1In M.carrier) k ν n b ∉ Syntax.support (atoms D) p) :
      (J.cut hβ).readRelation ((Flip.motion D.memI D.memL ha).fn '' G) Z T =
        (J.cut hβ).readRelation G Z T := by
    ext z
    rw [(J.cut hβ).mem_readRelation hK.subset, (J.cut hβ).mem_readRelation hG.subset]
    refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
    · rintro ⟨_, ⟨p, hpG, rfl⟩, hz⟩
      have hd := mem_dom.2 ⟨_, hz⟩
      have h' := hfix (hT.dom_sub hd) (h _ hd)
      rw [Flip.motion_twice] at h'
      exact ⟨_, h' ▸ hpG, hz⟩
    · rintro ⟨p, hpG, hz⟩
      have hd := mem_dom.2 ⟨_, hz⟩
      exact ⟨p, ⟨p, hpG, hfix (hT.dom_sub hd) (h _ hd)⟩, hz⟩
  exact ⟨_, hK, hread hR hRv, hread hS hSv, fun n hn ↦
    read_flip J hβ h0 hG hk hv ha haw hK.subset hn⟩

/-- The real of a column at an index belongs to the extension by the conditions there. -/
theorem single_mem_on (hβ : β ∈ aleph1In M.carrier) (h0 : ∅ ∈ β) (hk : k ∈ D.I)
    (K₀ : SmallSystem hk) (hv : ν ∈ aleph1In M.carrier) {n b : ZFSet.{u}}
    (hn : n ∈ ZFSet.omega) (hb : b ∈ zfNat 2) :
    Flip.single (aleph1In M.carrier) k ν n b ∈ (K₀.cut hβ).P :=
  K₀.start.lift_mem (ZFSet.mem_insert_of_mem _ hβ) h0
    (Flip.single_poset (own_mem hk) (ZFSet.mem_insert _ _) hv hn hb)

/-- **Enough reals have the colour of an index.** In the extension by the conditions at an index,
at any later stage, there are enough reals whose colour contains all the labels of the index. -/
theorem supply (hk : k ∈ D.I) (K₀ : SmallSystem hk) (hβ : β ∈ aleph1In M.carrier) (h0 : β ≠ ∅)
    (hF : Full (K₀.cut hβ) (J.cut hβ)) (hG : IsGeneric (J.cut hβ) G)
    (hG₀ : IsGeneric (K₀.cut hβ) ((cutFrame hk).res G β)) :
    ∀ C₀ ∈ (M.extend _ hG₀).carrier, Formula.θ (M.extend _ hG₀).carrier (envCons C₀
      (envCons (genericSet (K₀.cut hβ) ((cutFrame hk).res G β))
        (envCons β (Formula.ξ D (master D))))) →
      Supply (M.extend _ hG₀).carrier (cantorRealsIn (M.extend _ hG₀).carrier) C₀
        (D.active k) := by
  intro C₀ _ hθ s _ _ hs z hz hzt
  have he : ∅ ∈ β := empty_mem_of_isOrdinal (isOrdinal_aleph1In.mem hβ) h0
  have hα : β ∈ insert (fullFrame D).L (fullFrame D).L := ZFSet.mem_insert_of_mem _ hβ
  have hc : HasCCC M.carrier (J.cut hβ) := J.ccc β hβ
  have hsub : (J.cut hβ).P ⊆ (fullFrame D).W := stage_sub_codes J hα
  have hQ := small_eq_on J hk K₀ hα
  have htm : tuples.{u} ∈ M.carrier := by
    unfold tuples
    have := omega_mem (M := M.carrier)
    exact prod_mem this (prod_mem this (prod_mem this (prod_mem this this)))
  have htc : IsCountableIn M.carrier tuples.{u} := by
    have h := omega_mem (M := M.carrier)
    have hc := isCountableIn_omega (M := M.carrier)
    have h2 := isCountableIn_prod h h hc hc
    have h3 := isCountableIn_prod h (prod_mem h h) hc h2
    have h4 := isCountableIn_prod h (prod_mem h (prod_mem h h)) hc h3
    exact isCountableIn_prod h (prod_mem h (prod_mem h (prod_mem h h))) hc h4
  have hX : Formula.X.{u} ∈ M.carrier := Formula.X_mem
  have hXc : IsCountableIn M.carrier Formula.X.{u} := isCountableIn_prod omega_mem (zfNat_mem 2)
    isCountableIn_omega (isCountableIn_zfNat 2)
  obtain ⟨R, hR, -, rfl⟩ := mem_rd_of_full hF hc htm htc hG hz hzt
  obtain ⟨ν, hv, hRv⟩ := Flip.exists_column D.memI D.memL (dom_mem hR.mem) hR.dom_count
    (hR.dom_sub.trans hsub) hk
  have hkV := trans D.memI hk
  have hvV := trans (aleph1In_mem (M := M.carrier)) hv
  let c := (J.cut hβ).readRelation G ZFSet.omega (column J hβ k ν)
  have hcV : c ∈ (M.extend _ hG₀).carrier := by
    refine mem_extension_of_full hF omega_mem hG
      ⟨_, isTable_column J hβ hkV hvV, fun t ht ↦ ?_, rfl⟩
    obtain ⟨p, -, n, hn, rfl, rfl⟩ := ZFSet.mem_pairSep.1 ht
    exact ZFSet.pair_mem_prod.2 ⟨single_mem_on hβ he hk K₀ hv hn (by simp [zfNat]), hn⟩
  refine ⟨rd ℕ c, real_rd hcV, D.active k, hs, fun y hy hnew _ ↦ ?_⟩
  have hS := canonical J hα
  have hy2 := (mem_cantorRealsIn.1 hy).2.1
  refine (hS.isColoring_cut (N₀ := (M.extend _ hG₀).carrier) M.countable hc hG hk hF hQ rfl
    (master_mem D) (main_sub J hβ) hθ).apply_cut M.countable hc hX hXc hG hk hF hQ hy hy2
      (mem_cantorRealsIn.1 hy).1 ?_
  rintro ⟨T, hT, hTs, rfl⟩
  refine not_recovers_column J hβ he hG hk hv htm hX hR hT hRv (fun p hp n b hm ↦ ?_)
    hnew.recovers
  obtain ⟨m, hm'⟩ := mem_dom.1 hp
  have hon := (ZFSet.pair_mem_prod.1 (hTs hm')).1
  have hsup := ((mem_supported_on J hα).1 hon).2 hm
  have hi := ((digitAt_mem isOrdinal_aleph1In).1 hsup).1
  exact D.irrefl k (D.mem_memIndices.1 hi).2

assert_standard_axioms read_flip
assert_standard_axioms not_recovers_column
assert_standard_axioms supply

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy.System
