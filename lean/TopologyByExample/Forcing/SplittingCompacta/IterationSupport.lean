/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomEscape.Induction
public import TopologyByExample.Forcing.RandomEscape.Order
import TopologyByExample.Forcing.Cichon.FourModels
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Random.AvoidanceDense
import TopologyByExample.Forcing.Random.AvoidanceMeasure
import TopologyByExample.Forcing.Random.Complement
import TopologyByExample.Forcing.Random.ExhaustionSequence
import TopologyByExample.Forcing.Random.NullAvoidance
import TopologyByExample.Forcing.Random.Predense
import TopologyByExample.Forcing.Random.Sierpinski
import TopologyByExample.Forcing.Random.Uniformity

/-!
# Random reals of a finite-support iteration meet decided sets

Consider the finite-support iteration of random forcing of length `ω₂` and an injection
`π : ω₂ × ω → ω₂` of the ground model. The real with index `a` has as its digits the first bits of
the random reals added at the stages `π (a, n)`. If a relation between conditions and integers
does not change when the first bits at the stages `π (a, n)` are complemented, and the generic
filter puts infinitely many integers in the set given by the relation, then the real with index
`a` takes both values infinitely often on this set.

Each condition has a countable support, such that a condition is fixed when a bit used by a real
outside its support is complemented.

This file was written by Claude (Anthropic's AI model), with proofs adapted from files written by
Codex (OpenAI's AI model), working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

variable {M : CTM.{u}} {b : Book M} {I π a E o : ZFSet.{u}}

/-- The set of pairs `(n, p)` is not changed when a bit used by the real `a` is complemented. -/
@[expose] def FixedBy (b : Book M) (π a E : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, ∀ c : Change M, c.toBook = b → c.atStage = apply π (ZFSet.pair a i) →
    ∀ n ∈ ZFSet.omega, ∀ p q, c.Links p q → ZFSet.pair p n ∈ E → ZFSet.pair q n ∈ E

private theorem union_right {m n : ZFSet.{u}} (h : m ⊆ n) : m ∪ n = n :=
  ZFSet.ext fun _ ↦ ⟨fun hx ↦ (ZFSet.mem_union.mp hx).elim (h ·) id,
    fun hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩

private theorem union_left {m n : ZFSet.{u}} (h : n ⊆ m) : m ∪ n = m :=
  ZFSet.ext fun _ ↦ ⟨fun hx ↦ (ZFSet.mem_union.mp hx).elim id (h ·),
    fun hx ↦ ZFSet.mem_union.mpr (.inl hx)⟩

private theorem union_mem_omega {m i : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hi : i ∈ ZFSet.omega) :
    m ∪ i ∈ ZFSet.omega := by
  rcases (isOrdinal_omega.mem hm).mem_trichotomous (isOrdinal_omega.mem hi) with h | rfl | h
  · rwa [union_right ((isOrdinal_omega.mem hi).isTransitive _ h)]
  · rwa [union_right fun _ h ↦ h]
  · rwa [union_left ((isOrdinal_omega.mem hm).isTransitive _ h)]

private theorem sparse (hi : IsInjection (ZFSet.prod (aleph2In M.carrier) ZFSet.omega)
    (aleph2In M.carrier) π) (ha : a ∈ aleph2In M.carrier) :
    Sparse (fun m i ↦ apply π (ZFSet.pair a (m ∪ i))) := by
  intro β N hN
  by_cases h : ∃ n ∈ ZFSet.omega, apply π (ZFSet.pair a n) = β
  · obtain ⟨n, hn, rfl⟩ := h
    refine ⟨N ∪ insert n n, union_mem_omega hN (ZFSet.omega_succ hn),
      fun x hx ↦ ZFSet.mem_union.mpr (.inl hx), fun m hm hLm i hi' he ↦ ?_⟩
    have he' := (ZFSet.pair_inj.mp (hi.apply_inj (ZFSet.pair_mem_prod.mpr
      ⟨ha, union_mem_omega hm hi'⟩) (ZFSet.pair_mem_prod.mpr ⟨ha, hn⟩) he)).2
    have hnm : n ∈ m := hLm (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)))
    exact ZFSet.mem_irrefl n (he'.subset (ZFSet.mem_union.mpr (.inl hnm)))
  · push Not at h
    exact ⟨N, hN, fun _ h ↦ h, fun m hm _ i hi' ↦ h _ (union_mem_omega hm hi')⟩

/-- If the generic filter puts infinitely many integers in the set given by a relation fixed by
the changes at the stages of the real `a`, then the real `a` takes each value at arbitrarily large
members of the set. -/
theorem exists_mark (h : Bits b I) (hπ : π ∈ M.carrier)
    (hi : IsInjection (ZFSet.prod (aleph2In M.carrier) ZFSet.omega) (aleph2In M.carrier) π)
    (ha : a ∈ aleph2In M.carrier) (ho : o ∈ zfNat 2) (hE : E ∈ M.carrier)
    (hmono : ∀ n p q, ZFSet.pair p n ∈ E → ZFSet.pair q p ∈ b.order → ZFSet.pair q n ∈ E)
    (hfix : FixedBy b π a E) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b.poset (ZFSet.mem_insert _ _)) G)
    (hinf : ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ ∃ p ∈ G, ZFSet.pair p n ∈ E)
    {N : ZFSet.{u}} (hN : N ∈ ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, N ∈ n ∧ (∃ p ∈ G, ZFSet.pair p n ∈ E) ∧
      tag I (apply π (ZFSet.pair a n)) o ∈ G := by
  let P := b.poset (ZFSet.mem_insert _ _)
  have hfull : Stage M (aleph2In M.carrier) := ZFSet.mem_insert _ _
  have hP : P.P ∈ M.carrier := P.P_mem
  have hle : b.order ∈ M.carrier := P.le_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hωω := prod_mem hω hω
  have hD := prod_mem hωω hP
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have haM := trans h2 ha
  have hIM := h.mem
  have h0 := zfNat_mem_omega.{u} 0
  have hoM : o ∈ M.carrier := trans (trans hω (zfNat_mem_omega 2)) ho
  have hcM : ZFSet.pair (zfNat 0) o ∈ M.carrier := pair_mem (trans hω h0) hoM
  let R (m k p : ZFSet.{u}) := (∃ n ∈ ZFSet.omega, m ⊆ n ∧ (n ∈ k ∨ n = k ∨ n = m) ∧
      ZFSet.pair p n ∈ E) ∨
    ∀ n ∈ ZFSet.omega, m ⊆ n → ∀ r ∈ P.P, ZFSet.pair r p ∈ b.order → ZFSet.pair r n ∉ E
  let U := ZFSet.sep (fun z ↦ ∃ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ∃ p ∈ P.P,
    z = ZFSet.pair (ZFSet.pair m k) p ∧ R m k p)
    (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) P.P)
  have hU : U ∈ M.carrier := sep_mem_of_definable (by zfdef) hD
  have hUm {m k p : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega) (hp : p ∈ P.P) :
      ZFSet.pair (ZFSet.pair m k) p ∈ U ↔ R m k p := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, m', -, k', -, p', -, he, hr⟩
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact hr
    · exact fun hr ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hk⟩, hp⟩,
        m, hm, k, hk, p, hp, rfl, hr⟩
  have hpred : Predense M.carrier b.order (aleph2In M.carrier) U := by
    intro m hm p hp
    by_cases hex : ∃ n ∈ ZFSet.omega, m ⊆ n ∧ ∃ r ∈ P.P, ZFSet.pair r p ∈ b.order ∧
        ZFSet.pair r n ∈ E
    · obtain ⟨n, hn, hmn, r, hr, hrp, hrE⟩ := hex
      exact ⟨n, hn, r, hr, (hUm hm hn hr).mpr (.inl ⟨n, hn, hmn, .inr (.inl rfl), hrE⟩),
        r, hr, hrp, P.le_refl r hr⟩
    · push Not at hex
      exact ⟨zfNat 0, h0, p, hp, (hUm hm h0 hp).mpr (.inr hex), p, hp, P.le_refl p hp,
        P.le_refl p hp⟩
  have hinv : Invariant b (fun m i ↦ apply π (ZFSet.pair a (m ∪ i))) (aleph2In M.carrier) U := by
    intro n hn i hi' _ c hcb hcs m hm k hk p hp q hl hpU
    have hq := hl.stage hfull hp
    have hcs' := hfix _ (union_mem_omega hn hi') c hcb hcs
    refine (hUm hm hk hq).mpr (((hUm hm hk hp).mp hpU).imp ?_ ?_)
    · rintro ⟨l, hl', hml, hlk, hpE⟩
      exact ⟨l, hl', hml, hlk, hcs' l hl' p q hl hpE⟩
    · intro hno l hl' hml r hr hrq hrE
      subst b
      obtain ⟨r', hr', hrr⟩ := c.total hfull r hr
      exact hno l hl' hml r' hr' (c.le hrr hl.symm hrq) (hcs' l hl' r r' hrr hrE)
  have hhit := marks ho h (sparse hi ha) hfull U hU hpred hinv
  let Q (q : ZFSet.{u}) := ∃ m ∈ ZFSet.omega, N ∈ m ∧
    ((∃ n ∈ ZFSet.omega, m ⊆ n ∧ ZFSet.pair q n ∈ E ∧ ∃ β ∈ aleph2In M.carrier,
        ZFSet.pair (ZFSet.pair a n) β ∈ π ∧ ∃ ξ ∈ aleph1In M.carrier,
          ZFSet.pair (ZFSet.pair β (ZFSet.pair (zfNat 0) o)) ξ ∈ I ∧
          ∃ t ∈ P.P, ZFSet.pair β ξ ∈ t ∧ ZFSet.pair q t ∈ b.order) ∨
      ∀ n ∈ ZFSet.omega, m ⊆ n → ∀ r ∈ P.P, ZFSet.pair r q ∈ b.order → ZFSet.pair r n ∉ E)
  have hNM := trans hω hN
  have hQ : Definable1 M.carrier Q := by
    have h3 := trans hω h0
    zfdef
  obtain ⟨q, hq, ⟨m, hm, hNm, hs⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem hQ (by
    intro p hp _
    obtain ⟨m, hm, hNm, k, hk, r, hr, hrU, q, hq, hqp, hqr, hz⟩ :=
      hhit p hp (insert N N) (ZFSet.omega_succ hN)
    refine ⟨q, hq, hqp, m, hm, hNm (ZFSet.mem_insert _ _), ?_⟩
    rcases (hUm hm hk hr).mp hrU with ⟨n, hn, hmn, hnk, hrE⟩ | hno
    · refine .inl ⟨n, hn, hmn, hmono n r q hrE hqr, ?_⟩
      have hx := ZFSet.pair_mem_prod.mpr ⟨ha, hn⟩
      have hβ := apply_mem_codomain hi.1 hx
      have hξ := ZFSet.pair_mem_prod.mpr ⟨hβ, ZFSet.pair_mem_prod.mpr ⟨h0, ho⟩⟩
      have hq' : ZFSet.pair q (tag I (apply π (ZFSet.pair a n)) o) ∈ b.order := by
        obtain ⟨i, hik, hin⟩ : ∃ i ∈ insert k k, m ∪ i = n := by
          rcases hnk with hnk | rfl | rfl
          · exact ⟨n, ZFSet.mem_insert_of_mem _ hnk, union_right hmn⟩
          · exact ⟨n, ZFSet.mem_insert _ _, union_right hmn⟩
          · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hk
            refine ⟨zfNat 0, zfNat_mem_iff (n := j + 1).mpr (by omega), ?_⟩
            exact union_left fun x hx ↦ (ZFSet.notMem_empty x hx).elim
        have hz' : apply π (ZFSet.pair a (m ∪ i)) ∈ aleph2In M.carrier →
          ZFSet.pair q (tag I (apply π (ZFSet.pair a (m ∪ i))) o) ∈ b.order := hz i hik
        rw [hin] at hz'
        exact hz' hβ
      exact ⟨_, hβ, pair_apply_mem (isFunction_of_isFunc hi.1)
          ((dom_eq_of_isFunc hi.1).symm ▸ hx), _, apply_mem_codomain h.func hξ,
        pair_apply_mem (isFunction_of_isFunc h.func) ((dom_eq_of_isFunc h.func).symm ▸ hξ),
        _, tag_mem h.spec hfull hβ ho, ZFSet.mem_singleton.mpr rfl, hq'⟩
    · exact .inr fun n hn hmn s hs hsq ↦ hno n hn hmn s hs (P.le_trans hsq hqr))
  rcases hs with ⟨n, hn, hmn, hqE, β, hβ, hβπ, ξ, hξ, hξI, t, ht, hβt, hqt⟩ | hno
  · refine ⟨n, hn, hmn hNm, ⟨q, hq, hqE⟩, ?_⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc hi.1) hβπ]
    have ht' := tag_mem h.spec hfull hβ ho
    refine hG.upward (hG.upward hq ht hqt) ht' (le_of_subset b hfull ht ht' fun z hz ↦ ?_)
    rw [tag, apply_eq_of_mem (isFunction_of_isFunc h.func) hξI] at hz
    exact ZFSet.mem_singleton.mp hz ▸ hβt
  · obtain ⟨n, hn, hmn, p, hp, hpE⟩ := hinf m hm
    obtain ⟨r, hr, hrq, hrp⟩ := hG.directed hq hp
    exact (hno n hn ((isOrdinal_omega.mem hn).isTransitive _ hmn) r (hG.subset hr) hrq
      (hmono n p r hpE hrp)).elim

/-- The two tags for the first bit at one stage are not both in the generic filter. -/
theorem Bits.tag_unique (h : Bits b I) {i v w : ZFSet.{u}} (hi : i ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (b.poset (ZFSet.mem_insert _ _)) G)
    (hv : v ∈ zfNat 2) (hw : w ∈ zfNat 2) (hvG : tag I i v ∈ G) (hwG : tag I i w ∈ G) : v = w := by
  have hr := (fsRndReal_mem_cantorRealsIn M b.book_mem b.func b.enum b.stage b.good
    h.mem h.func h.spec hi hG).1
  have hf := isFunction_of_isFunc (mem_cantorRealsIn.mp hr).2
  have hm {v : ZFSet.{u}} (hv : v ∈ zfNat 2) (hvG : tag I i v ∈ G) :
      ZFSet.pair (zfNat 0) v ∈ fsRndReal I (genericSet (b.poset (ZFSet.mem_insert _ _)) G) i :=
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, hv⟩, _, zfNat_mem_omega 0,
      _, hv, rfl, _, (mem_genericSet hG.subset).mpr hvG, ZFSet.mem_singleton.mpr rfl⟩
  exact hf.2 _ _ _ (hm hv hvG) (hm hw hwG)

/-- **Countable supports.** The support of a condition is a countable set of indices, and the
condition is fixed by the changes of bits used by the other reals. -/
theorem exists_support (b : Book M) (hπ : π ∈ M.carrier)
    (hi : IsInjection (ZFSet.prod (aleph2In M.carrier) ZFSet.omega) (aleph2In M.carrier) π) :
    ∃ s ∈ M.carrier, ZFSet.IsFunc (fsDomain M.carrier (aleph2In M.carrier))
        (cntSubsetsIn M.carrier (aleph2In M.carrier)) s ∧
      ∀ p ∈ fsDomain M.carrier (aleph2In M.carrier), ∀ i ∈ aleph2In M.carrier, i ∉ apply s p →
        ∀ n ∈ ZFSet.omega, ∀ c : Change M, c.toBook = b →
          c.atStage = apply π (ZFSet.pair i n) → c.Links p p := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hP : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2
  have hC := cntSubsetsIn_mem (M := M.carrier) hP
  have hH := definable_hereditary b.e_mem
  let Her (Y : ZFSet.{u}) := Hereditary b.e Y Y
  have hHer : Definable1 M.carrier Her := hH.reindex fun _ ↦ 0
  obtain ⟨s, hs, hsf, h⟩ := exists_selector_of_definable
    (P := fun p S ↦ ∃ Y ∈ cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)),
      p ∈ Y ∧ Her Y ∧ ∀ i ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega, ∀ β ∈ aleph2In M.carrier,
        ZFSet.pair (ZFSet.pair i n) β ∈ π →
          (∃ q ∈ Y, ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair β ξ ∈ q) → i ∈ S) hP
    (cntSubsetsIn_mem h2) (by
      have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
      zfdef [hHer]) (by
      intro p hp
      obtain ⟨Y, hY, hpY, hYc⟩ := exists_hereditary (A := {p}) b.e_mem b.enum
        ((mem_cntSubsetsIn hP).mpr ⟨singleton_mem (trans hP hp),
          fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hp, isCountableIn_singleton (trans hP hp)⟩)
      obtain ⟨hJ, hJs, hJc⟩ := (mem_cntSubsetsIn h2).mp (stages_countable hY)
      obtain ⟨hBM, hBc⟩ := rnd_bad_coords_inj h2 hπ hi h2 hJ hω hJc
      refine ⟨_, (mem_cntSubsetsIn h2).mpr ⟨hBM, ZFSet.sep_subset, hBc⟩, Y, hY,
        hpY (ZFSet.mem_singleton.mpr rfl), ⟨fun _ h ↦ h, hYc⟩, ?_⟩
      rintro i hi' n hn β hβ hπβ ⟨q, hq, ξ, -, hξ⟩
      exact ZFSet.mem_sep.mpr ⟨hi', n, hn, _, ZFSet.pair_mem_prod.mpr ⟨hi', hn⟩, rfl, β,
        mem_dom.mpr ⟨ξ, ZFSet.mem_sUnion.mpr ⟨q, hq, hξ⟩⟩, hπβ⟩)
  refine ⟨s, hs, hsf, fun p hp i hi' his n hn c hcb hcs ↦ ?_⟩
  obtain ⟨Y, hY, hpY, hYc, hS⟩ := h p hp
  subst b
  refine c.fixes_support hY hYc (fun hd ↦ his ?_) hpY
  obtain ⟨ξ, hξ⟩ := mem_dom.mp hd
  obtain ⟨q, hq, hξ⟩ := ZFSet.mem_sUnion.mp hξ
  have hq' := ((mem_fsDomain h2).mp (((mem_cntSubsetsIn hP).mp hY).2.1 hq)).2.1 hξ
  have hx := ZFSet.pair_mem_prod.mpr ⟨hi', hn⟩
  exact hS i hi' n hn _ c.index (hcs ▸ pair_apply_mem (isFunction_of_isFunc hi.1)
    ((dom_eq_of_isFunc hi.1).symm ▸ hx)) ⟨q, hq, ξ, (ZFSet.pair_mem_prod.mp hq').2, hξ⟩

end TopologyByExample.Forcing.RandomEscape
