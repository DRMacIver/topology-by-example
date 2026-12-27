/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.RandomSouslin.Unbounded
public import TopologyByExample.Forcing.RandomTrees.IdealCode
public import TopologyByExample.Forcing.RandomTrees.Ideals
import TopologyByExample.Forcing.Model.Naturals
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The part of a directed ideal in a smaller model

Let `K ⊆ N` be transitive models with the same `ω₁`, and let `I` be a directed ideal on `ω₁` in `N`
with an infinite member inside each uncountable set. Suppose that the codes of the members of `I`
which belong to `K` form a set in `K`, and that `K` is closed under two relations: for a sequence of
members of `I` in `K` which are subsets of one countable ordinal, there is a bound modulo finite
sets in `K`, and a bounded set in `K` with an infinite subset in `I` has such a subset in `K`. Then
the members of `I` in `K` form a directed ideal in `K` with an infinite member inside each
uncountable set of `K`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel

/-- The ideal has an infinite member inside each uncountable set. -/
@[expose] def HasInfiniteMembers (V : Set ZFSet.{u}) [TransitiveModel V] (I : ZFSet.{u}) : Prop :=
  ∀ S ∈ V, S ⊆ aleph1In V → IsCofinalAleph1In V S → ∃ x ∈ I, x ⊆ S ∧ {a | a ∈ x}.Infinite

/-- The set `t` has the first row of the sets listed by `c`. -/
@[expose] def SameRow (c t : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ZFSet.pair ∅ n ∈ t ↔ ZFSet.pair ∅ (ZFSet.pair ∅ n) ∈ c

/-- The second row of `t` contains the second rows of all sets listed by `c` modulo finite sets. -/
@[expose] def BoundsRows (c t : ZFSet.{u}) : Prop :=
  SameRow c t ∧ ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
    ZFSet.pair k (ZFSet.pair {∅} n) ∈ c → ZFSet.pair {∅} n ∈ t

/-- The second row of `t` is an infinite subset of the one of the first set listed by `c`. -/
@[expose] def InfiniteInside (c t : ZFSet.{u}) : Prop :=
  SameRow c t ∧ (∀ n ∈ ZFSet.omega, ZFSet.pair {∅} n ∈ t → ZFSet.pair ∅ (ZFSet.pair {∅} n) ∈ c) ∧
    ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ ZFSet.pair {∅} n ∈ t

section Definability

variable {V : Set ZFSet.{u}} [TransitiveModel V]

theorem definable_boundsRows : Definable2 V BoundsRows := by
  have h0 := empty_mem V
  have h1 := singleton_mem h0
  unfold BoundsRows SameRow
  zfdef

theorem definable_infiniteInside : Definable2 V InfiniteInside := by
  have h0 := empty_mem V
  have h1 := singleton_mem h0
  unfold InfiniteInside SameRow
  zfdef

end Definability

/-- The codes of the members of the ideal. -/
noncomputable def codeFamily (N : Set ZFSet.{u}) [TransitiveModel N] (w D E I : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ δ ∈ w, ∃ x ∈ I, x ⊆ δ ∧ ∀ p ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
    p ∈ t ↔ InCode D E δ x p) (powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega))

section Family

variable {N : Set ZFSet.{u}} [TransitiveModel N] {w D E I t δ x : ZFSet.{u}}

theorem codeFamily_mem (hw : w ∈ N) (hD : D ∈ N) (hE : E ∈ N) (hI : I ∈ N) :
    codeFamily N w D E I ∈ N := by
  have hZ : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ N := prod_mem omega_mem omega_mem
  have hd := definable_inCode hD hE
  refine sep_mem_of_definable ?_ (powersetIn_mem hZ)
  generalize ZFSet.prod ZFSet.omega.{u} ZFSet.omega = Z at hZ
  zfdef [hd]

theorem codeFamily_subset (ht : t ∈ codeFamily N w D E I) :
    t ⊆ ZFSet.prod ZFSet.omega ZFSet.omega :=
  ((mem_powersetIn (prod_mem omega_mem omega_mem)).mp (ZFSet.mem_sep.mp ht).1).2

theorem mem_codeFamily (hw : w ∈ N) (hD : D ∈ N) (hE : E ∈ N) (hI : I ∈ N) :
    t ∈ codeFamily N w D E I ↔ ∃ δ ∈ w, ∃ x ∈ I, x ⊆ δ ∧ t = code D E δ x := by
  have hZ : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ N := prod_mem omega_mem omega_mem
  constructor
  · intro ht
    obtain ⟨-, δ, hδ, x, hx, hxδ, h⟩ := ZFSet.mem_sep.mp ht
    refine ⟨δ, hδ, x, hx, hxδ, ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩⟩
    · have hp' := codeFamily_subset ht hp
      exact (mem_code hp').mpr ((h p hp').mp hp)
    · have hp' := code_subset hp
      exact (h p hp').mpr ((mem_code hp').mp hp)
  · rintro ⟨δ, hδ, x, hx, hxδ, rfl⟩
    exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn hZ).mpr
      ⟨code_mem hD hE (trans hw hδ) (trans hI hx), code_subset⟩, δ, hδ, x, hx, hxδ,
        fun p hp ↦ mem_code hp⟩

end Family

/-- **The part of the ideal in a smaller model.** -/
theorem IsDirectedIdeal.exists_trace {K N : Set ZFSet.{u}} [TransitiveModel K] [TransitiveModel N]
    (hKN : K ⊆ N) (h1 : aleph1In N = aleph1In K) {D E I T : ZFSet.{u}} (hDK : D ∈ K) (hEK : E ∈ K)
    (hc : IsCoding (aleph1In K) D E) (h : IsDirectedIdeal N (aleph1In N) I)
    (hinf : HasInfiniteMembers N I) (hT : T ∈ K)
    (hTm : ∀ t, t ∈ T ↔ t ∈ codeFamily N (aleph1In K) D E I ∧ t ∈ K)
    (hcl : ∀ c ∈ K, c ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega) →
      ((∃ t ∈ codeFamily N (aleph1In K) D E I, BoundsRows c t) → ∃ t ∈ T, BoundsRows c t) ∧
      ((∃ t ∈ codeFamily N (aleph1In K) D E I, InfiniteInside c t) →
        ∃ t ∈ T, InfiniteInside c t)) :
    ∃ J ∈ K, J ⊆ I ∧ IsDirectedIdeal K (aleph1In K) J ∧ HasInfiniteMembers K J := by
  set w := aleph1In K with hwdef
  rw [h1] at h
  have hw : w ∈ K := aleph1In_mem
  have hωK : ZFSet.omega.{u} ∈ K := omega_mem
  have hZ : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ K := prod_mem hωK hωK
  have hwN := hKN hw
  have hwo : ZFSet.IsOrdinal w := isOrdinal_aleph1In
  have hmT {t : ZFSet.{u}} : t ∈ codeFamily N w D E I ↔ ∃ δ ∈ w, ∃ x ∈ I, x ⊆ δ ∧
      t = code D E δ x := mem_codeFamily hwN (hKN hDK) (hKN hEK) h.mem
  have hbd {x : ZFSet.{u}} (hx : x ∈ N) (hxw : x ⊆ w) (hxc : IsCountableIn N x) :
      ∃ δ ∈ w, x ⊆ δ := by
    obtain ⟨δ, hδ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hx (h1.symm ▸ hxw) hxc
    exact ⟨δ, h1 ▸ hδ, hb⟩
  -- The members of the ideal in the smaller model.
  let J := ZFSet.sep (fun x ↦ ∃ δ ∈ w, x ⊆ δ ∧ ∃ t ∈ T,
    ∀ p ∈ ZFSet.prod ZFSet.omega ZFSet.omega, p ∈ t ↔ InCode D E δ x p) (powersetIn K w)
  have hJ : J ∈ K := by
    have hd := definable_inCode hDK hEK
    refine sep_mem_of_definable ?_ (powersetIn_mem hw)
    generalize ZFSet.prod ZFSet.omega.{u} ZFSet.omega = Z at hZ
    clear hcl hmT hTm
    clear_value w
    zfdef [hd]
  have hJm {x : ZFSet.{u}} : x ∈ J ↔ x ∈ I ∧ x ∈ K := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hx, hxK⟩ ↦ ?_⟩
    · rintro ⟨hx, δ, hδ, hxδ, t, ht, htc⟩
      obtain ⟨hxK, -⟩ := (mem_powersetIn hw).mp hx
      have htT := ((hTm t).mp ht).1
      obtain ⟨δ', hδ', x', hx', hxδ', rfl⟩ := hmT.mp htT
      have he : code D E δ' x' = code D E δ x := ZFSet.ext fun p ↦
        ⟨fun hp ↦ (mem_code (code_subset hp)).mpr ((htc p (code_subset hp)).mp hp),
          fun hp ↦ (htc p (code_subset hp)).mpr ((mem_code (code_subset hp)).mp hp)⟩
      obtain rfl := hc.eq_of_row hδ' hδ fun n _ ↦ by rw [he]
      exact ⟨hc.eq_of_code hδ hxδ' hxδ he ▸ hx', hxK⟩
    · obtain ⟨δ, hδ, hxδ⟩ := hbd (hKN hxK) (h.subset x hx) (h.countable x hx)
      exact ⟨(mem_powersetIn hw).mpr ⟨hxK, h.subset x hx⟩, δ, hδ, hxδ, code D E δ x,
        (hTm _).mpr ⟨hmT.mpr ⟨δ, hδ, x, hx, hxδ, rfl⟩, code_mem hDK hEK (trans hw hδ) hxK⟩,
          fun p hp ↦ mem_code hp⟩
  -- The set with a given code in the smaller model.
  have hdec {c δ t : ZFSet.{u}} (hδ : δ ∈ w) (ht : t ∈ T) (hr : SameRow c t)
      (hcr : ∀ n ∈ ZFSet.omega, ZFSet.pair ∅ (ZFSet.pair ∅ n) ∈ c ↔ ZFSet.pair δ n ∈ D) :
      ∃ x ∈ J, x ⊆ δ ∧ t = code D E δ x := by
    obtain ⟨ht, htK⟩ := (hTm t).mp ht
    obtain ⟨δ', hδ', x, hx, hxδ, rfl⟩ := hmT.mp ht
    obtain rfl := hc.row_inj δ' hδ' δ hδ fun n hn ↦
      ((zero_mem_code hn).symm.trans (hr n hn)).trans (hcr n hn)
    exact ⟨x, hJm.mpr ⟨hx, hc.mem_of_code hEK hw hδ hxδ htK⟩, hxδ, rfl⟩
  refine ⟨J, hJ, fun x hx ↦ (hJm.mp hx).1, ⟨hw, hJ, fun x hx ↦ h.subset x (hJm.mp hx).1,
    fun x hx ↦ ?_, fun e he ↦ ?_,
    fun x hx y hy hyx ↦ hJm.mpr ⟨h.down x (hJm.mp hx).1 y (hKN hy) hyx, hy⟩,
    fun x hx y hy ↦ hJm.mpr ⟨h.union x (hJm.mp hx).1 y (hJm.mp hy).1,
      union_mem (hJm.mp hx).2 (hJm.mp hy).2⟩, fun C hC hCJ hCc ↦ ?_⟩, fun S hS hSw hSu ↦ ?_⟩
  · obtain ⟨hxI, hxK⟩ := hJm.mp hx
    obtain ⟨δ, hδ, hxδ⟩ := hbd (hKN hxK) (h.subset x hxI) (h.countable x hxI)
    exact isCountableIn_of_subset hxK (trans hw hδ) hxδ (isCountableIn_of_mem_aleph1In hδ)
  · obtain ⟨hew, hef⟩ := (mem_finSubsetsIn_iff hw).mp he
    exact hJm.mpr ⟨h.finite e ((mem_finSubsetsIn_iff hwN).mpr ⟨hew, hef⟩),
      trans (finSubsetsIn_mem hw) he⟩
  · -- a countable subfamily
    rcases (isCountableIn_iff_empty_or_surj hC).mp hCc with rfl | ⟨f, hf, hff, hfs⟩
    · exact ⟨∅, hJm.mpr ⟨h.finite ∅ ((mem_finSubsetsIn_iff hwN).mpr
        ⟨ZFSet.empty_subset _, by simp⟩), empty_mem K⟩, fun x hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
    have hCI (x : ZFSet.{u}) (hx : x ∈ C) : x ∈ I := (hJm.mp (hCJ hx)).1
    have hCcN : IsCountableIn N C := let ⟨e, he, h⟩ := hCc; ⟨e, hKN he, h⟩
    obtain ⟨δ, hδ, hb⟩ := hbd (sUnion_mem (hKN hC)) (fun a ha ↦ by
      obtain ⟨x, hx, ha⟩ := ZFSet.mem_sUnion.mp ha
      exact h.subset x (hCI x hx) ha) (isCountableIn_sUnion_of_isCountableIn (hKN hC) hCcN
        fun x hx ↦ h.countable x (hCI x hx))
    have hCδ {x : ZFSet.{u}} (hx : x ∈ C) : x ⊆ δ := fun a ha ↦
      hb (ZFSet.mem_sUnion.mpr ⟨x, hx, ha⟩)
    let c := ZFSet.pairSep (fun k p ↦ ∃ x ∈ C, ZFSet.pair k x ∈ f ∧ InCode D E δ x p) ZFSet.omega
      (ZFSet.prod ZFSet.omega ZFSet.omega)
    have hδK := trans hw hδ
    have hcK : c ∈ K := by
      have hd := definable_inCode hDK hEK
      refine pairSep_mem ?_ hωK hZ
      clear hcl hmT hTm
      zfdef [hd]
    have hcm {k p x : ZFSet.{u}} (hkx : ZFSet.pair k x ∈ f)
        (hp : p ∈ ZFSet.prod ZFSet.omega ZFSet.omega) :
        ZFSet.pair k p ∈ c ↔ InCode D E δ x p := by
      obtain ⟨hk, hx⟩ := ZFSet.pair_mem_prod.mp (hff.1 hkx)
      refine ZFSet.mem_pairSep.trans
        ⟨?_, fun h ↦ ⟨k, hk, p, hp, rfl, x, hx, hkx, h⟩⟩
      rintro ⟨k', -, p', -, he, x', -, hkx', h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (hff.2 k hk).unique hkx' hkx ▸ h
    have hrow (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) :
        ZFSet.pair ∅ (ZFSet.pair ∅ n) ∈ c ↔ ZFSet.pair δ n ∈ D := by
      obtain ⟨x, hx, -⟩ := hff.2 ∅ ZFSet.omega_zero
      exact (hcm hx (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hn⟩)).trans (inCode_zero hn)
    choose! g hgω hg using hc.total δ hδ
    obtain ⟨y, hy, hyb⟩ := h.directed C (hKN hC) hCI hCcN
    have hyδ : y ∩ δ ∈ I := h.down y hy _ (inter_mem (trans h.mem hy) (hKN hδK)) fun a ha ↦
      (ZFSet.mem_inter.mp ha).1
    have hyδ' : y ∩ δ ⊆ δ := fun a ha ↦ (ZFSet.mem_inter.mp ha).2
    obtain ⟨t, ht, htr, htb⟩ := (hcl c hcK fun z hz ↦ by
      obtain ⟨k, hk, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hk, hp⟩).1 ⟨_, hmT.mpr ⟨δ, hδ, _, hyδ, hyδ', rfl⟩,
        fun n hn ↦ (zero_mem_code hn).trans (hrow n hn).symm, fun k hk ↦ by
          obtain ⟨x, hx, -⟩ := hff.2 k hk
          have hxC := (ZFSet.pair_mem_prod.mp (hff.1 hx)).2
          obtain ⟨m, hm, hb⟩ := exists_omega_bound_finite ((hyb x hxC).image g) (by
            rintro _ ⟨a, ha, rfl⟩
            exact hgω a (hCδ hxC ha.1))
          refine ⟨m, hm, fun n hn hmn hnc ↦ ?_⟩
          obtain ⟨a, ha, han⟩ := (inCode_one hn).mp
            ((hcm hx (ZFSet.pair_mem_prod.mpr ⟨singleton_empty_mem_omega, hn⟩)).mp hnc)
          refine (hc.mem_code_iff han).mpr (ZFSet.mem_inter.mpr ⟨?_, hCδ hxC ha⟩)
          by_contra hay
          obtain rfl := hc.unique _ _ _ _ han (hg a (hCδ hxC ha))
          exact ZFSet.mem_irrefl _ (hmn (hb _ ⟨a, ⟨ha, hay⟩, rfl⟩))⟩
    obtain ⟨z, hz, hzδ, rfl⟩ := hdec hδ ht htr hrow
    refine ⟨z, hz, fun x hx ↦ ?_⟩
    obtain ⟨k, hk, hkx⟩ := hfs x hx
    obtain ⟨m, hm, hb⟩ := htb k hk
    have hfin := finite_of_bounded hm (P := fun n ↦ ∃ a ∈ x, a ∉ z ∧
      ZFSet.pair (ZFSet.pair δ a) n ∈ E) fun n hn hmn ⟨a, ha, haz, han⟩ ↦
        haz ((hc.mem_code_iff han).mp (hb n hn hmn
          ((hcm hkx (ZFSet.pair_mem_prod.mpr ⟨singleton_empty_mem_omega, hn⟩)).mpr
          ((hc.mem_iff han).mpr ha))))
    refine Set.Finite.of_finite_image (f := g) (hfin.subset ?_) fun a ha b hb he ↦
      hc.inj _ _ _ _ (hg a (hCδ hx ha.1)) (he ▸ hg b (hCδ hx hb.1))
    rintro _ ⟨a, ⟨ha, haz⟩, rfl⟩
    exact ⟨hgω a (hCδ hx ha), a, ha, haz, hg a (hCδ hx ha)⟩
  · -- an uncountable set
    obtain ⟨x, hx, hxS, hxi⟩ := hinf S (hKN hS) (h1.symm ▸ hSw) (by
      intro γ hγ
      exact hSu γ (h1.subset hγ))
    obtain ⟨δ, hδ, hxδ⟩ := hbd (trans h.mem hx) (h.subset x hx) (h.countable x hx)
    have hδK := trans hw hδ
    have hSδ := inter_mem hS hδK
    let c := ZFSet.prod {∅} (code D E δ (S ∩ δ))
    have hcm {p : ZFSet.{u}} : ZFSet.pair ∅ p ∈ c ↔ p ∈ code D E δ (S ∩ δ) := by
      rw [ZFSet.pair_mem_prod, ZFSet.mem_singleton]
      exact and_iff_right rfl
    have hrow (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) :
        ZFSet.pair ∅ (ZFSet.pair ∅ n) ∈ c ↔ ZFSet.pair δ n ∈ D := hcm.trans (zero_mem_code hn)
    choose! g hgω hg using hc.total δ hδ
    obtain ⟨t, ht, htr, hts, hti⟩ := (hcl c (prod_mem (singleton_mem (empty_mem K))
      (code_mem hDK hEK hδK hSδ)) fun z hz ↦ by
        obtain ⟨k, hk, p, hp, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mp hk ▸ ZFSet.omega_zero,
          code_subset hp⟩).2 ⟨_, hmT.mpr ⟨δ, hδ, x, hx, hxδ, rfl⟩,
            fun n hn ↦ (zero_mem_code hn).trans (hrow n hn).symm, fun n hn hnt ↦ by
              obtain ⟨a, ha, han⟩ := (one_mem_code hn).mp hnt
              exact hcm.mpr ((one_mem_code hn).mpr
                ⟨a, ZFSet.mem_inter.mpr ⟨hxS ha, hxδ ha⟩, han⟩), fun m hm ↦ by
              by_contra hno
              refine hxi (Set.Finite.of_finite_image (f := g) ((finite_of_bounded
                (ZFSet.omega_succ hm) (P := fun n ↦ ∃ a ∈ x, ZFSet.pair (ZFSet.pair δ a) n ∈ E)
                fun n hn hmn ⟨a, ha, han⟩ ↦ hno ⟨n, hn, hmn (ZFSet.mem_insert _ _),
                  (hc.mem_code_iff han).mpr ha⟩).subset ?_) fun a ha b hb he ↦
                    hc.inj _ _ _ _ (hg a (hxδ ha)) (he ▸ hg b (hxδ hb)))
              rintro _ ⟨a, ha, rfl⟩
              exact ⟨hgω a (hxδ ha), a, ha, hg a (hxδ ha)⟩⟩
    obtain ⟨z, hz, hzδ, rfl⟩ := hdec hδ ht htr hrow
    refine ⟨z, hz, fun a ha ↦ ?_, fun hf ↦ ?_⟩
    · have hn := hg a (hzδ ha)
      have h' := hts _ (hgω a (hzδ ha)) ((hc.mem_code_iff hn).mpr ha)
      exact (ZFSet.mem_inter.mp ((hc.mem_code_iff hn).mp (hcm.mp h'))).1
    · obtain ⟨m, hm, hb⟩ := exists_omega_bound_finite (hf.image g) (by
        rintro _ ⟨a, ha, rfl⟩
        exact hgω a (hzδ ha))
      obtain ⟨n, hn, hmn, hnt⟩ := hti m hm
      obtain ⟨a, ha, han⟩ := (one_mem_code hn).mp hnt
      obtain rfl := hc.unique _ _ _ _ han (hg a (hzδ ha))
      exact ZFSet.mem_asymm hmn (hb _ ⟨a, ha, rfl⟩)

end TopologyByExample.Forcing.RandomTrees
