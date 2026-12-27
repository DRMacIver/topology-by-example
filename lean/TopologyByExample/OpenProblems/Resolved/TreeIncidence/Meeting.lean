/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Finite
public import TopologyByExample.Forcing.HighSplitting.Select
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Homogeneity
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Poset
import Mathlib.Data.Fintype.Order

/-!
# Meeting all the finite-colouring requirements

The proof adapts the finite-set poset construction in CoherentTree.Poset written by Claude
(Anthropic's AI model) under the direction of David R. MacIver.
This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0


open CoherentTree

variable {K : Set Z} [TransitiveModel K] {X R : Z} {hx : X ∈ K} {hr : R ∈ K}

private theorem dense_family {Y : Z} (hy : Y ∈ K) (P : ForcingPoset K)
    (E : Z → Z → Prop) (he : ∀ i j, DefinablePred K (fun ρ ↦ E (ρ i) (ρ j)))
    (hd : ∀ y ∈ Y, ∀ p ∈ P.P, ∃ q ∈ P.P, E y q ∧ P.Le q p) :
    ∃ F ∈ K, HasInjectionIn K F Y ∧ (∀ d ∈ F, P.IsDense d) ∧
      ∀ y ∈ Y, ∃ d ∈ F, ∀ p ∈ d, E y p := by
  let L (y A : Z) := (∀ p ∈ A, p ∈ P.P ∧ E y p) ∧ ∀ p ∈ P.P, E y p → p ∈ A
  let F := ZFSet.sep (fun A ↦ ∃ y ∈ Y, L y A) (powersetIn K P.P)
  have hl (i j : ℕ) : DefinablePred K (fun ρ ↦ L (ρ i) (ρ j)) :=
    (DefinablePred.ball trans j ((DefinablePred.mem_const P.P_mem 0).and (he (i+1) 0))).and
      (DefinablePred.ball_const trans P.P_mem 
        ((he (i+1) 0).imp (DefinablePred.mem nonempty 0 (j+1))))
  have hf : F ∈ K := sep_mem_of_definable ((DefinablePred.bex_const trans hy
    (hl 0 1)).of_iff fun _ _ ↦ Iff.rfl) (powersetIn_mem P.P_mem)
  have hl' (y) (h : y ∈ Y) : ∃ A ∈ F, L y A := by
    have hm : ZFSet.sep (E y) P.P ∈ K := sep_mem_of_definable
      (((he 0 1).spec (trans hy h)).of_iff fun _ _ ↦ Iff.rfl) P.P_mem
    have hL : L y (ZFSet.sep (E y) P.P) :=
      ⟨fun p hp ↦ ZFSet.mem_sep.mp hp, fun p hp he ↦ ZFSet.mem_sep.mpr ⟨hp, he⟩⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨(mem_powersetIn P.P_mem).mpr ⟨hm, ZFSet.sep_subset⟩,
      y, h, hL⟩, hL⟩
  obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hy hf
    (R := L) ((hl 0 1).of_iff fun _ _ ↦ Iff.rfl) hl'
  refine ⟨F, hf, hasInjectionIn_of_hasSurjectionIn hf hy ⟨g, hg, hgf, ?_⟩, ?_, ?_⟩
  · intro A hA
    obtain ⟨-, y, hy, h⟩ := ZFSet.mem_sep.mp hA
    obtain ⟨B, hb, -⟩ := hgf.2 y hy
    have h' := hgs y B hb
    have eq : B = A := ZFSet.ext fun p ↦
      ⟨fun hp ↦ (h'.1 p hp).elim (h.2 p), fun hp ↦ (h.1 p hp).elim (h'.2 p)⟩
    exact ⟨y, hy, eq ▸ hb⟩
  · intro A hA p hp
    obtain ⟨-, y, hy, h⟩ := ZFSet.mem_sep.mp hA
    obtain ⟨q, hq, he, hle⟩ := hd y hy p hp
    exact ⟨q, h.2 _ hq he, hle⟩
  intro y hy
  obtain ⟨A, ha, h⟩ := hl' y hy
  exact ⟨A, ha, fun p hp ↦ (h.1 p hp).2⟩

private def High (X z p : Z) : Prop :=
  ∃ x ∈ X, ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
    z = ZFSet.pair x n ∧ n ∈ m ∧ ZFSet.pair x m ∈ p

private theorem high_def (hx : X ∈ K) (i j : ℕ) :
    DefinablePred K (fun ρ ↦ High X (ρ i) (ρ j)) :=
  Delta0Pred.toDefinable (Delta0Pred.bex_const trans hx (Delta0Pred.bex_const trans omega_mem
    (Delta0Pred.bex_const trans omega_mem ((Delta0Pred.isPair trans nonempty 2 1 (i+3)).and
      ((Delta0Pred.mem nonempty 1 0).and (Delta0Pred.pair_mem trans nonempty 2 0 (j+3)))))))

private theorem high_dense (z) (hz : z ∈ Tokens X) (p) (hp : p ∈ (poset hx hr).P) :
    ∃ q ∈ (poset hx hr).P, High X z q ∧ (poset hx hr).Le q p := by
  classical
  obtain ⟨x, hxx, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨hpK, hpY, hpf⟩ := mem_poset.mp hp
  have hex (a) (ha : a ∈ p) : ∃ i : ℕ, ∀ y m, a = ZFSet.pair y m → m = zfNat i := by
    obtain ⟨x, -, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hpY ha)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨i, fun _ _ h ↦ (ZFSet.pair_inj.mp h).2.symm⟩
  choose! f hf using hex
  obtain ⟨l, hl⟩ := ((CohenSymmetry.finite_out hpf).image f).exists_le
  let k := max j l + 1
  let a := ZFSet.pair x (zfNat k)
  have ha : a ∈ K := TransitiveModel.pair_mem (trans hx hxx) (trans omega_mem (zfNat_mem_omega _))
  have hq : insert a p ∈ (poset hx hr).P := by
    refine mem_poset.mpr ⟨insert_mem ha hpK, fun t ht ↦ ?_, isFiniteIn_insert ha hpK hpf⟩
    rcases ZFSet.mem_insert_iff.mp ht with rfl | ht
    · exact ZFSet.pair_mem_prod.mpr ⟨hxx, zfNat_mem_omega _⟩
    exact hpY ht
  refine ⟨_, hq, ⟨x, hxx, _, hn, _, zfNat_mem_omega k, rfl, zfNat_mem_iff.mpr
    (Nat.lt_succ_of_le (le_max_left ..)), ZFSet.mem_insert _ _⟩, le_poset.mpr
      ⟨hq, hp, fun _ h ↦ ZFSet.mem_insert_of_mem _ h, ?_⟩⟩
  rintro b hb hn c hc ⟨u, -, v, -, m, -, n, -, h₁, h₂, hmn, -⟩
  have eq : a = ZFSet.pair u m := ((ZFSet.mem_insert_iff.mp hb).resolve_right hn).symm.trans h₁
  rw [← (ZFSet.pair_inj.mp eq).2, hf _ hc _ _ h₂] at hmn
  exact (not_lt_of_ge ((hl _ ⟨c, hc, rfl⟩).trans
    ((le_max_right j l).trans (Nat.le_succ _)))) (zfNat_mem_iff.mp hmn)

/-- The restricted axiom supplies a set of labels with finite incidence in
each column at every label. The set of labels need not be single-valued. -/
theorem labels (N : CTM.{0}) {S : Z} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) (hm : Merging S) {G : Set Z}
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)
    (hMA : MartinAxiomFor N.carrier (b3SouslinTreePoset S hS hT))
    (hX : X ∈ N.carrier) (hR : R ∈ N.carrier)
    (hsize : HasInjectionIn N.carrier X (aleph1In N.carrier))
    (hc : ThinIn (N.extend _ hG).carrier (poset hX hR)) :
    ∃ L ∈ N.carrier, (∀ x ∈ X, ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ L) ∧
      ∀ y ∈ X, ∀ n ∈ ZFSet.omega,
        {x | x ∈ X ∧ ZFSet.pair x n ∈ L ∧ ZFSet.pair x y ∈ R}.Finite := by
  let Q := poset hX hR
  have ht : Tokens X ∈ N.carrier := prod_mem hX omega_mem
  have hi : HasInjectionIn N.carrier (Tokens X) (aleph1In N.carrier) :=
    small_prod hX omega_mem hsize (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have hq : HasInjectionIn N.carrier Q.P (aleph1In N.carrier) := by
    rw [show Q.P = _ from poset_carrier]
    exact b3_hasInjectionIn_finSubsetsIn ht aleph1In_mem isCardinalIn_aleph1In
      omega_subset_aleph1In hi
  obtain ⟨F, hf, hfi, hd, he⟩ := dense_family ht Q _ (high_def hX) high_dense
  obtain ⟨H, hH, hHP, -, -, hdir, hmeet⟩ := ground_filter_of_thinIn N hS hT hm hG hMA Q hc hq hf
    (hasInjectionIn_trans hf ht aleph1In_mem hfi hi) hd
  have hh (x) (hx : x ∈ X) (n) (hn : n ∈ ZFSet.omega) :
      ∃ p ∈ H, ∃ m ∈ ZFSet.omega, n ∈ m ∧ ZFSet.pair x m ∈ p := by
    obtain ⟨d, hd, hd'⟩ := he _ (ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩)
    obtain ⟨p, hp, hpd⟩ := hmeet d hd
    obtain ⟨y, -, j, -, m, hm, h, hj, hy⟩ := hd' p hpd
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨_, hp, _, hm, hj, hy⟩
  refine ⟨_, sUnion_mem hH, fun x hx ↦ ?_, fun y hy n hn ↦ ?_⟩
  · obtain ⟨p, hp, m, hm, -, h⟩ := hh x hx _ ZFSet.omega_zero
    exact ⟨m, hm, ZFSet.mem_sUnion.mpr ⟨p, hp, h⟩⟩
  obtain ⟨p, hp, m, hm, hnm, hym⟩ := hh y hy n hn
  apply ((CohenSymmetry.finite_out (mem_poset.mp (hHP hp)).2.2).preimage
    (f := fun x ↦ ZFSet.pair x n) (fun _ _ _ _ h ↦ (ZFSet.pair_inj.mp h).1)).subset
  rintro x ⟨hx, hxn, hxy⟩
  obtain ⟨q, hq, hq'⟩ := ZFSet.mem_sUnion.mp hxn
  obtain ⟨r, -, hrp, hrq⟩ := hdir _ hp _ hq
  by_contra h
  exact (le_poset.mp hrp).2.2.2 _ ((le_poset.mp hrq).2.2.1 hq') h _ hym
    ⟨x, hx, y, hy, n, hn, m, hm, rfl, rfl, hnm, hxy⟩

end TopologyByExample.Forcing.Incidence
