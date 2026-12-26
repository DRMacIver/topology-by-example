/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.NSVGammaNModel
public import TopologyByExample.Forcing.UniformisingRows.ProductCopies
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Constructible.Condensation
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.InternalForms.Alephs
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Copies and parts of the product of the posets of a tower

Let `B` be an increasing `ω₁`-tower in `V₀` and let `c` be a set of numbers in `V`. The poset
`nsvProdPoset V₀ V` consists of finite partial functions on `𝒞 × ω`, where `𝒞` is the set of clubs
of `V₀`. An injection of `ω × ω` into `ω` gives infinitely many disjoint copies of the poset inside
itself. The conditions whose domains are contained in `J × ω`, where `J` is a set of clubs, are a
part of the poset.

* `exists_copies_isPart`: the copies and the parts.
* `hasInjectionIn_nsvPart`: the parts of `ℵ₁` clubs have size `ℵ₁`.
* `exists_nsvPart`: `ℵ₁` conditions belong to one of these parts.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V₀ V : Set ZFSet.{u}} [TransitiveModel V₀] [TransitiveModel V] {B c : ZFSet.{u}}

private theorem finite_of_rel {S R : Set ZFSet.{u}} (hS : S.Finite)
    (r : ZFSet.{u} → ZFSet.{u} → Prop) (h : ∀ b ∈ R, ∃ a ∈ S, r a b)
    (hr : ∀ a b b', r a b → r a b' → b = b') : R.Finite := by
  classical
  choose! g hg hgr using h
  exact Set.Finite.of_injOn (f := g) (fun b hb ↦ hg b hb)
    (fun b hb b' hb' he ↦ hr _ _ _ (hgr b hb) (he ▸ hgr b' hb')) hS

/-- The basic facts on conditions. -/
private theorem cond_facts {p : ZFSet.{u}} (hp : p ∈ nsvProdP V₀ B c) :
    p ⊆ ZFSet.prod (nsvProdIdx V₀) (nsvAllConds V₀) ∧ IsFunction p ∧ Set.Finite {z | z ∈ p} ∧
      ∀ C n F₀ F₁, ZFSet.pair (ZFSet.pair C n) (ZFSet.pair F₀ F₁) ∈ p →
        F₀ ⊆ nsvTriplesIn V₀ C ∧ F₁ ⊆ nsvTriplesIn V₀ C := by
  obtain ⟨h, h'⟩ := mem_nsvProdRaw.mp (mem_nsvProdP.mp hp).1
  obtain ⟨-, hs, hf, hd⟩ := (mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp h
  refine ⟨hs, hf, finite_of_rel (CohenSymmetry.finite_out hd)
    (fun i z ↦ z ∈ p ∧ ∃ v, z = ZFSet.pair i v) (fun z hz ↦ ?_) ?_, fun C n F₀ F₁ h ↦
      h' _ (mem_dom.mpr ⟨_, h⟩) C n rfl F₀ F₁ h⟩
  · obtain ⟨i, -, v, -, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
    exact ⟨i, mem_dom.mpr ⟨v, hz⟩, hz, v, rfl⟩
  · rintro i _ _ ⟨h, v, rfl⟩ ⟨h', v', rfl⟩
    rw [hf.2 _ _ _ h h']

/-- The members of a condition. -/
private theorem exists_of_mem_cond {p z : ZFSet.{u}} (hp : p ∈ nsvProdP V₀ B c) (hz : z ∈ p) :
    ∃ C ∈ clubsIn V₀, ∃ n ∈ ZFSet.omega, ∃ F₀ F₁,
      z = ZFSet.pair (ZFSet.pair C n) (ZFSet.pair F₀ F₁) := by
  obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp ((cond_facts hp).1 hz)
  obtain ⟨C, hC, n, hn, rfl⟩ := ZFSet.mem_prod.mp hi
  obtain ⟨F₀, -, F₁, -, rfl⟩ := ZFSet.mem_prod.mp hv
  exact ⟨C, hC, n, hn, F₀, F₁, rfl⟩

/-- A finite function whose values are values of a condition at the same clubs is a condition. -/
private theorem mem_of_shape {p q : ZFSet.{u}} (hp : p ∈ nsvProdP V₀ B c)
    (hqf : Set.Finite {z | z ∈ q})
    (hq : ∀ i v v', ZFSet.pair i v ∈ q → ZFSet.pair i v' ∈ q → v = v')
    (h : ∀ z ∈ q, ∃ C n k F₀ F₁, k ∈ ZFSet.omega ∧
      z = ZFSet.pair (ZFSet.pair C k) (ZFSet.pair F₀ F₁) ∧
        ZFSet.pair (ZFSet.pair C n) (ZFSet.pair F₀ F₁) ∈ p) : q ∈ nsvProdP V₀ B c := by
  obtain ⟨hps, hpf, -, hpt⟩ := cond_facts hp
  have hX := prod_mem (nsvProdIdx_mem (M := V₀)) (nsvAllConds_mem (M := V₀))
  have hsub : q ⊆ ZFSet.prod (nsvProdIdx V₀) (nsvAllConds V₀) := fun z hz ↦ by
    obtain ⟨C, n, k, F₀, F₁, hk, rfl, h⟩ := h z hz
    obtain ⟨hi, hv⟩ := ZFSet.pair_mem_prod.mp (hps h)
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp hi).1, hk⟩, hv⟩
  have hqV : q ∈ V₀ := trans (b3FinSubsetsIn_mem hX) ((mem_finSubsetsIn_iff hX).mpr ⟨hsub, hqf⟩)
  have hd : IsFiniteIn V₀ (dom q) := CohenSymmetry.finite_in (dom_mem hqV) <|
    finite_of_rel hqf (fun z i ↦ ∃ v, z = ZFSet.pair i v)
      (fun i hi ↦ by
        obtain ⟨v, hv⟩ := mem_dom.mp hi
        exact ⟨_, hv, v, rfl⟩) fun z i i' ⟨v, h⟩ ⟨v', h'⟩ ↦ (ZFSet.pair_inj.mp (h.symm.trans h')).1
  refine mem_nsvProdP.mpr ⟨mem_nsvProdRaw.mpr
    ⟨(mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mpr ⟨hqV, hsub, ⟨fun z hz ↦ ?_, hq⟩, hd⟩,
      ?_⟩, fun m hm ↦ ?_⟩
  · obtain ⟨C, n, k, F₀, F₁, -, rfl, -⟩ := h z hz
    exact ⟨_, _, rfl⟩
  · rintro _ - C k rfl F₀ F₁ hz
    obtain ⟨C', n, k', F₀', F₁', -, he, hz⟩ := h _ hz
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact hpt _ _ _ _ hz
  · obtain ⟨hmω, i, F₀, F₁, hz, hm⟩ := ZFSet.mem_sep.mp hm
    obtain ⟨C', n, k', F₀', F₁', -, he, hz⟩ := h _ hz
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact (mem_nsvProdP.mp hp).2 m (ZFSet.mem_sep.mpr ⟨hmω, _, _, _, hz, hm⟩)

/-- The condition `p` with its indices moved along the relation `σ`. -/
private noncomputable def moved (V₀ : Set ZFSet.{u}) [TransitiveModel V₀]
    (σ : ZFSet.{u} → ZFSet.{u} → Prop) (p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ C n k F₀ F₁, σ n k ∧ k ∈ ZFSet.omega ∧
    z = ZFSet.pair (ZFSet.pair C k) (ZFSet.pair F₀ F₁) ∧
      ZFSet.pair (ZFSet.pair C n) (ZFSet.pair F₀ F₁) ∈ p)
        (ZFSet.prod (nsvProdIdx V₀) (nsvAllConds V₀))

private theorem mem_moved {σ : ZFSet.{u} → ZFSet.{u} → Prop} {p C k F₀ F₁ : ZFSet.{u}}
    (hp : p ∈ nsvProdP V₀ B c) :
    ZFSet.pair (ZFSet.pair C k) (ZFSet.pair F₀ F₁) ∈ moved V₀ σ p ↔
      k ∈ ZFSet.omega ∧ ∃ n, σ n k ∧ ZFSet.pair (ZFSet.pair C n) (ZFSet.pair F₀ F₁) ∈ p := by
  rw [moved, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, C', n, k', F₀', F₁', hσ, hk, he, hz⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hk, n, hσ, hz⟩
  · rintro ⟨hk, n, hσ, hz⟩
    obtain ⟨hi, hv⟩ := ZFSet.pair_mem_prod.mp ((cond_facts hp).1 hz)
    have hi := (ZFSet.pair_mem_prod.mp hi).1
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩, hv⟩,
      C, n, k, F₀, F₁, hσ, hk, rfl, hz⟩

private theorem moved_mem {σ : ZFSet.{u} → ZFSet.{u} → Prop} {p : ZFSet.{u}}
    (hp : p ∈ nsvProdP V₀ B c) (h1 : ∀ n k k', σ n k → σ n k' → k = k')
    (h2 : ∀ n n' k, σ n k → σ n' k → n = n') : moved V₀ σ p ∈ nsvProdP V₀ B c := by
  have hsh : ∀ z ∈ moved V₀ σ p, ∃ C n k F₀ F₁, σ n k ∧ k ∈ ZFSet.omega ∧
      z = ZFSet.pair (ZFSet.pair C k) (ZFSet.pair F₀ F₁) ∧
        ZFSet.pair (ZFSet.pair C n) (ZFSet.pair F₀ F₁) ∈ p := fun z hz ↦ (ZFSet.mem_sep.mp hz).2
  refine mem_of_shape hp (finite_of_rel (cond_facts hp).2.2.1
    (fun a b ↦ ∃ C n k v, σ n k ∧ a = ZFSet.pair (ZFSet.pair C n) v ∧
      b = ZFSet.pair (ZFSet.pair C k) v) (fun z hz ↦ ?_) ?_) (fun i v v' hz hz' ↦ ?_)
        fun z hz ↦ ?_
  · obtain ⟨C, n, k, F₀, F₁, hσ, -, rfl, h⟩ := hsh z hz
    exact ⟨_, h, C, n, k, _, hσ, rfl, rfl⟩
  · rintro _ _ _ ⟨C, n, k, v, hσ, rfl, rfl⟩ ⟨C', n', k', v', hσ', he, rfl⟩
    obtain ⟨hi, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi
    rw [h1 _ _ _ hσ hσ']
  · obtain ⟨C, n, k, F₀, F₁, hσ, -, he, h⟩ := hsh _ hz
    obtain ⟨C', n', k', F₀', F₁', hσ', -, he', h'⟩ := hsh _ hz'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨he, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain rfl := h2 _ _ _ hσ hσ'
    exact (cond_facts hp).2.1.2 _ _ _ h h'
  · obtain ⟨C, n, k, F₀, F₁, -, hk, rfl, h⟩ := hsh z hz
    exact ⟨C, n, k, F₀, F₁, hk, rfl, h⟩

/-- The condition `r` is stronger than the copy of `p` with number `m`. The copies are given by the
function `j` on `ω × ω`. -/
private def Above (j m p r : ZFSet.{u}) : Prop :=
  ∀ i v, ZFSet.pair i v ∈ p → ∀ C n, i = ZFSet.pair C n → ∀ F₀ F₁, v = ZFSet.pair F₀ F₁ →
    ∃ i' v', ZFSet.pair i' v' ∈ r ∧ ∃ k ∈ ZFSet.omega, i' = ZFSet.pair C k ∧
      ZFSet.pair (ZFSet.pair m n) k ∈ j ∧ ∃ G₀ G₁, v' = ZFSet.pair G₀ G₁ ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁

private theorem above_iff {j m p r : ZFSet.{u}} :
    Above j m p r ↔ ∀ C n F₀ F₁, ZFSet.pair (ZFSet.pair C n) (ZFSet.pair F₀ F₁) ∈ p →
      ∃ k ∈ ZFSet.omega, ∃ G₀ G₁, ZFSet.pair (ZFSet.pair m n) k ∈ j ∧
        ZFSet.pair (ZFSet.pair C k) (ZFSet.pair G₀ G₁) ∈ r ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁ := by
  constructor
  · intro h C n F₀ F₁ hz
    obtain ⟨_, _, hr, k, hk, rfl, hj, G₀, G₁, rfl, h⟩ := h _ _ hz C n rfl F₀ F₁ rfl
    exact ⟨k, hk, G₀, G₁, hj, hr, h⟩
  · rintro h i v hz C n rfl F₀ F₁ rfl
    obtain ⟨k, hk, G₀, G₁, hj, hr, h⟩ := h C n F₀ F₁ hz
    exact ⟨_, _, hr, k, hk, rfl, hj, G₀, G₁, rfl, h⟩

private theorem pureDelta0_above (j m p r w : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ i v, ZFSet.pair i v ∈ ρ p → ∀ C n, i = ZFSet.pair C n → ∀ F₀ F₁, v = ZFSet.pair F₀ F₁ →
      ∃ i' v', ZFSet.pair i' v' ∈ ρ r ∧ ∃ k ∈ ρ w, i' = ZFSet.pair C k ∧
        ZFSet.pair (ZFSet.pair (ρ m) n) k ∈ ρ j ∧
          ∃ G₀ G₁, v' = ZFSet.pair G₀ G₁ ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁) :=
  PureDelta0.ball_pair_mem p (PureDelta0.ball_pair 1 (PureDelta0.ball_pair 2
    (PureDelta0.bex_pair_mem (r + 6) (PureDelta0.bex (w + 8) ((PureDelta0.isPair 6 0 2).and
      ((PureDelta0.tripleMem (m + 9) 5 0 (j + 9)).and (PureDelta0.bex_pair 1
        ((PureDelta0.subset 6 1).and (PureDelta0.subset 5 0)))))))))

/-- If `r` is stronger than the moved condition, then it is above the copy. -/
private theorem above_of_le {j m p r : ZFSet.{u}} (hj : IsInjection (ZFSet.prod ZFSet.omega
      ZFSet.omega) ZFSet.omega j) (hm : m ∈ ZFSet.omega) (hp : p ∈ nsvProdP V₀ B c)
    (h : ZFSet.pair r (moved V₀ (fun n k ↦ ZFSet.pair (ZFSet.pair m n) k ∈ j) p) ∈
      nsvProdLe V₀ B c) : Above j m p r := above_iff.mpr fun C n F₀ F₁ hz ↦ by
  obtain ⟨_, _, n', hn', _, _, he⟩ := exists_of_mem_cond hp hz
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).1
  obtain ⟨k, hk, -⟩ := hj.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hm, hn'⟩)
  have hkω := (ZFSet.pair_mem_prod.mp (hj.1.1 hk)).2
  obtain ⟨G₀, G₁, hr, h⟩ := (mem_nsvProdLe.mp h).2.2 _ _ _ ((mem_moved hp).mpr ⟨hkω, _, hk, hz⟩)
  exact ⟨k, hkω, G₀, G₁, hk, hr, h⟩

/-- The copies, and their behaviour under restrictions of conditions. -/
private theorem exists_copies (hV : V₀ ⊆ V) (hB : B ∈ V₀) (hc : c ∈ V) :
    ∃ e ∈ V, Copies (nsvProdPoset V₀ V hV hB hc) e ∧ ∀ (J r : ZFSet.{u}), r ∈ nsvProdP V₀ B c →
      ∀ r' ⊆ r, (∀ C ∈ J, ∀ n v, ZFSet.pair (ZFSet.pair C n) v ∈ r →
        ZFSet.pair (ZFSet.pair C n) v ∈ r') → r' ∈ nsvProdP V₀ B c → ∀ m, ∀ p ∈ nsvProdP V₀ B c,
          (∀ i v, ZFSet.pair i v ∈ p → ∀ C n, i = ZFSet.pair C n → C ∈ J) →
            ZFSet.pair (ZFSet.pair m p) r ∈ e → ZFSet.pair (ZFSet.pair m p) r' ∈ e := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨j, hj₀, hj⟩ := hasInjectionIn_card_prod_self (M := V₀) omega_mem
    (isCardinalIn_alephNatIn 0) fun _ h ↦ h
  have hj : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega j := hj
  have hjf := isFunction_of_isFunc hj.1
  have hjω {m n k : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair m n) k ∈ j) :
      (m ∈ ZFSet.omega ∧ n ∈ ZFSet.omega) ∧ k ∈ ZFSet.omega := by
    have h := ZFSet.pair_mem_prod.mp (hj.1.1 h)
    exact ⟨ZFSet.pair_mem_prod.mp h.1, h.2⟩
  have hji {m n m' n' k : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair m n) k ∈ j)
      (h' : ZFSet.pair (ZFSet.pair m' n') k ∈ j) : m = m' ∧ n = n' :=
    ZFSet.pair_inj.mp (hj.2 _ (ZFSet.pair_mem_prod.mpr (hjω h).1) _
      (ZFSet.pair_mem_prod.mpr (hjω h').1) _ (hjω h).2 h h')
  set P := nsvProdP V₀ B c with hPdef
  have hP : P ∈ V := nsvProdP_mem hV hB hc
  let e := ZFSet.sep (fun z ↦ ∃ t r, z = ZFSet.pair t r ∧ ∃ m p, t = ZFSet.pair m p ∧ Above j m p r)
    (ZFSet.prod (ZFSet.prod ZFSet.omega P) P)
  have he : e ∈ V := sep_mem_of_definable (((PureDelta0.bex_pair 0 (PureDelta0.bex_pair 1
    (pureDelta0_above 5 1 0 2 6))).toDefinable1 (M := V) [j, ZFSet.omega]
      (by simp [hV hj₀, hω])).of_iff fun _ _ ↦ Iff.rfl) (prod_mem (prod_mem hω hP) hP)
  have hm {m p r : ZFSet.{u}} : ZFSet.pair (ZFSet.pair m p) r ∈ e ↔
      (m ∈ ZFSet.omega ∧ p ∈ P) ∧ r ∈ P ∧ Above j m p r := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, and_assoc]
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨_, _, rfl, _, _, rfl, h⟩⟩
    rintro ⟨_, _, h, _, _, rfl, h'⟩
    obtain ⟨hi, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi
    exact h'
  let σ (m n k : ZFSet.{u}) := ZFSet.pair (ZFSet.pair m n) k ∈ j
  have hpush {m p : ZFSet.{u}} (hp : p ∈ P) : moved V₀ (σ m) p ∈ P :=
    moved_mem hp (fun _ _ _ ↦ hjf.2 _ _ _) fun _ _ _ h h' ↦ (hji h h').2
  -- conditions without common indices are compatible
  have hcomp {p q : ZFSet.{u}} (hp : p ∈ P) (hq : q ∈ P)
      (h : ∀ i v w, ZFSet.pair i v ∈ p → ZFSet.pair i w ∉ q) :
      (nsvProdPoset V₀ V hV hB hc).Compat p q :=
    (nsvProdPoset_compat_iff hV hB hc hp hq).mpr fun n hn ↦ by
      obtain ⟨-, i, F₀, F₁, G₀, G₁, h1, h2, -⟩ := ZFSet.mem_sep.mp hn
      exact (h _ _ _ h1 h2).elim
  refine ⟨e, he, ⟨fun m p r r' h hr ↦ ?_, fun p hp q hq ↦ ?_, fun p hp q hq ↦ ?_,
    fun m hmω r hr ↦ ?_⟩, fun J r hr r' hrr hJ hr' m p hp hpJ h ↦ ?_⟩
  · obtain ⟨h1, -, h⟩ := hm.mp h
    obtain ⟨hr', -, hle⟩ := mem_nsvProdLe.mp hr
    refine hm.mpr ⟨h1, hr', above_iff.mpr fun C n F₀ F₁ hz ↦ ?_⟩
    obtain ⟨k, hk, G₀, G₁, hj, hz, h2, h3⟩ := above_iff.mp h C n F₀ F₁ hz
    obtain ⟨H₀, H₁, hz, h4, h5⟩ := hle _ _ _ hz
    exact ⟨k, hk, H₀, H₁, hj, hz, fun _ h ↦ h4 (h2 h), fun _ h ↦ h5 (h3 h)⟩
  · obtain ⟨r, hr, h1, h2⟩ := hcomp (hpush (m := zfNat 0) hp) (hpush (m := zfNat 1) hq)
      fun i v w h h' ↦ by
        obtain ⟨C, -, k, -, F₀, F₁, he⟩ := exists_of_mem_cond (hpush hp) h
        obtain ⟨C', -, k', -, F₀', F₁', he'⟩ := exists_of_mem_cond (hpush hq) h'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨hi, rfl⟩ := ZFSet.pair_inj.mp he'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi
        obtain ⟨-, n, h, -⟩ := (mem_moved hp).mp h
        obtain ⟨-, n', h', -⟩ := (mem_moved hq).mp h'
        exact absurd (zfNat_injective (hji h h').1) zero_ne_one
    exact ⟨r, hr, hm.mpr ⟨⟨zfNat_mem_omega 0, hp⟩, hr, above_of_le hj (zfNat_mem_omega 0) hp h1⟩,
      hm.mpr ⟨⟨zfNat_mem_omega 1, hq⟩, hr, above_of_le hj (zfNat_mem_omega 1) hq h2⟩⟩
  · -- almost all copies of `p` have no index in common with `q`
    have hfin : Set.Finite {m | ∃ C n k v, ZFSet.pair (ZFSet.pair C k) v ∈ q ∧
        ZFSet.pair (ZFSet.pair m n) k ∈ j} :=
      finite_of_rel (cond_facts hq).2.2.1 (fun z m ↦ ∃ C n k v, z = ZFSet.pair (ZFSet.pair C k) v ∧
        ZFSet.pair (ZFSet.pair m n) k ∈ j) (fun m ⟨C, n, k, v, h, h'⟩ ↦
          ⟨_, h, C, n, k, v, rfl, h'⟩) fun z m m' ⟨C, n, k, v, h, h'⟩ ⟨C', n', k', v', h2, h2'⟩ ↦ by
            obtain ⟨h, -⟩ := ZFSet.pair_inj.mp (h.symm.trans h2)
            obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h
            exact (hji h' h2').1
    obtain ⟨m, hmr, hmq⟩ :=
      (Set.infinite_range_of_injective zfNat_injective.{u}).exists_notMem_finite hfin
    obtain ⟨m, rfl⟩ := hmr
    obtain ⟨r, hr, h1, h2⟩ := hcomp (hpush (m := zfNat m) hp) hq fun i v w h h' ↦ by
      obtain ⟨C, -, k, -, F₀, F₁, he⟩ := exists_of_mem_cond (hpush hp) h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨-, n, h, -⟩ := (mem_moved hp).mp h
      exact hmq ⟨C, n, k, w, h', h⟩
    exact ⟨_, zfNat_mem_omega m, r, h2,
      hm.mpr ⟨⟨zfNat_mem_omega m, hp⟩, hr, above_of_le hj (zfNat_mem_omega m) hp h1⟩⟩
  · have hr : r ∈ P := hr
    have h := moved_mem (σ := fun k n ↦ σ m n k) hr (fun _ _ _ h h' ↦ (hji h h').2)
      fun _ _ _ ↦ hjf.2 _ _ _
    refine ⟨_, h, fun p hp hpr ↦ mem_nsvProdLe.mpr ⟨h, hp, fun i F₀ F₁ hz ↦ ?_⟩⟩
    obtain ⟨C, -, n, hn, F₀', F₁', he⟩ := exists_of_mem_cond hp hz
    obtain ⟨rfl, he⟩ := ZFSet.pair_inj.mp he
    obtain ⟨k, hk, G₀, G₁, hj, hz, h2⟩ := above_iff.mp (hm.mp hpr).2.2 C n F₀ F₁ hz
    exact ⟨G₀, G₁, (mem_moved hr).mpr ⟨hn, k, hj, hz⟩, h2⟩
  · obtain ⟨h1, -, h⟩ := hm.mp h
    refine hm.mpr ⟨h1, hr', above_iff.mpr fun C n F₀ F₁ hz ↦ ?_⟩
    obtain ⟨k, hk, G₀, G₁, hj, hz', h⟩ := above_iff.mp h C n F₀ F₁ hz
    exact ⟨k, hk, G₀, G₁, hj, hJ C (hpJ _ _ hz C n rfl) _ _ hz', h⟩

/-- The conditions with domain contained in `J × ω`. -/
@[expose] noncomputable def nsvPart (V₀ : Set ZFSet.{u}) [TransitiveModel V₀] (B c J : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∀ i v, ZFSet.pair i v ∈ p → ∀ C n, i = ZFSet.pair C n → C ∈ J)
    (nsvProdP V₀ B c)

/-- The part belongs to `V`. -/
theorem nsvPart_mem (hV : V₀ ⊆ V) (hB : B ∈ V₀) (hc : c ∈ V) {J : ZFSet.{u}} (hJ : J ∈ V) :
    nsvPart V₀ B c J ∈ V :=
  sep_mem_of_definable (((PureDelta0.ball_pair_mem 0 (PureDelta0.ball_pair 1
    (PureDelta0.mem 1 5))).toDefinable1 (M := V) [J] (by simp [hJ])).of_iff fun _ _ ↦ Iff.rfl)
      (nsvProdP_mem hV hB hc)

/-- **The parts.** The poset has a system of copies, and all sets `nsvPart V₀ B c J` are parts. The
restriction of a condition keeps its values at the clubs in `J`. -/
theorem exists_copies_isPart (hV : V₀ ⊆ V) (hB : B ∈ V₀) (hc : c ∈ V) :
    ∃ e ∈ V, Copies (nsvProdPoset V₀ V hV hB hc) e ∧
      ∀ J ∈ V, IsPart (nsvProdPoset V₀ V hV hB hc) e (nsvPart V₀ B c J) ∧
        ∀ r ∈ nsvProdP V₀ B c, ∃ r' ∈ nsvPart V₀ B c J,
          (∀ p ∈ nsvPart V₀ B c J, ZFSet.pair r p ∈ nsvProdLe V₀ B c →
            ZFSet.pair r' p ∈ nsvProdLe V₀ B c) ∧
          ∀ C ∈ J, ∀ n v, ZFSet.pair (ZFSet.pair C n) v ∈ r →
            ZFSet.pair (ZFSet.pair C n) v ∈ r' := by
  obtain ⟨e, he, hcop, h⟩ := exists_copies hV hB hc
  refine ⟨e, he, hcop, fun J hJ ↦ ?_⟩
  have key : ∀ r ∈ nsvProdP V₀ B c, ∃ r' ∈ nsvPart V₀ B c J, r' ⊆ r ∧
      ∀ C ∈ J, ∀ n v, ZFSet.pair (ZFSet.pair C n) v ∈ r → ZFSet.pair (ZFSet.pair C n) v ∈ r' := by
    intro r hr
    let r' := ZFSet.sep (fun z ↦ ∃ C ∈ J, ∃ n v, z = ZFSet.pair (ZFSet.pair C n) v) r
    have hrr : r' ⊆ r := ZFSet.sep_subset
    have hr' : r' ∈ nsvProdP V₀ B c := mem_of_shape hr ((cond_facts hr).2.2.1.subset
      fun z hz ↦ hrr hz) (fun i v v' h h' ↦ (cond_facts hr).2.1.2 _ _ _ (hrr h) (hrr h'))
        fun z hz ↦ by
          obtain ⟨C, -, n, hn, F₀, F₁, rfl⟩ := exists_of_mem_cond hr (hrr hz)
          exact ⟨C, n, n, F₀, F₁, hn, rfl, hrr hz⟩
    refine ⟨r', ZFSet.mem_sep.mpr ⟨hr', ?_⟩, hrr, fun C hC n v hz ↦
      ZFSet.mem_sep.mpr ⟨hz, C, hC, n, v, rfl⟩⟩
    rintro _ v hz C n rfl
    obtain ⟨-, C', hC', n', v', he⟩ := ZFSet.mem_sep.mp hz
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).1).1 ▸ hC'
  have hle {r r' : ZFSet.{u}} (hr' : r' ∈ nsvPart V₀ B c J)
      (hJr : ∀ C ∈ J, ∀ n v, ZFSet.pair (ZFSet.pair C n) v ∈ r →
        ZFSet.pair (ZFSet.pair C n) v ∈ r') (p : ZFSet.{u}) (hp : p ∈ nsvPart V₀ B c J)
      (hrp : ZFSet.pair r p ∈ nsvProdLe V₀ B c) : ZFSet.pair r' p ∈ nsvProdLe V₀ B c := by
    obtain ⟨hp, hpJ⟩ := ZFSet.mem_sep.mp hp
    refine mem_nsvProdLe.mpr ⟨(ZFSet.mem_sep.mp hr').1, hp, fun i F₀ F₁ hz ↦ ?_⟩
    obtain ⟨C, -, n, -, _, _, he⟩ := exists_of_mem_cond hp hz
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
    obtain ⟨G₀, G₁, hr, h⟩ := (mem_nsvProdLe.mp hrp).2.2 _ _ _ hz
    exact ⟨G₀, G₁, hJr C (hpJ _ _ hz C n rfl) _ _ hr, h⟩
  refine ⟨⟨nsvPart_mem hV hB hc hJ, ZFSet.sep_subset, ZFSet.mem_sep.mpr
    ⟨(nsvProdPoset V₀ V hV hB hc).one_mem_P, fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
      fun r hr ↦ ?_⟩, fun r hr ↦ ?_⟩
  · obtain ⟨r', hr', hrr, hJr⟩ := key r hr
    exact ⟨r', hr', hle hr' hJr, fun m p hp ↦ h J r hr r' hrr hJr (ZFSet.mem_sep.mp hr').1 m p
      (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
  · obtain ⟨r', hr', -, hJr⟩ := key r hr
    exact ⟨r', hr', hle hr' hJr, hJr⟩

/-- The parts of `ℵ₁` clubs have size at most `ℵ₁`. -/
theorem hasInjectionIn_nsvPart (hV : V₀ ⊆ V) (h1 : aleph1In V = aleph1In V₀) (hB : B ∈ V₀)
    (hc : c ∈ V) {J : ZFSet.{u}} (hJ : J ∈ V) (hJi : HasInjectionIn V J (aleph1In V)) :
    HasInjectionIn V (nsvPart V₀ B c J) (aleph1In V) := by
  have h1V := aleph1In_mem (M := V)
  have h1c := isCardinalIn_aleph1In (M := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hω1 : ZFSet.omega ⊆ aleph1In V := omega_subset_aleph1In
  have hCi : HasInjectionIn V (nsvAllConds V₀) (aleph1In V) := by
    have h1V := aleph1In_mem (M := V₀)
    have h1c := isCardinalIn_aleph1In (M := V₀)
    have hω : ZFSet.omega.{u} ∈ V₀ := omega_mem
    have hω1 : ZFSet.omega ⊆ aleph1In V₀ := omega_subset_aleph1In
    have hi := hasInjectionIn_of_subset h1V fun _ h ↦ h
    have hT : HasInjectionIn V₀ (nsvAllTriples V₀) (aleph1In V₀) :=
      hasInjectionIn_prod_of_bounds h1V h1c hω1 (prod_mem h1V h1V) hω
        (hasInjectionIn_prod_of_bounds h1V h1c hω1 h1V h1V hi hi) (hasInjectionIn_of_subset hω hω1)
    have hFi : HasInjectionIn V₀ (nsvFinSubsetsIn V₀ (nsvAllTriples V₀)) (aleph1In V₀) := by
      rw [nsvFinSubsetsIn_eq nsvAllTriples_mem]
      exact b3_hasInjectionIn_finSubsetsIn nsvAllTriples_mem h1V h1c hω1 hT
    have hF := nsvFinSubsetsIn_mem (nsvAllTriples_mem (M := V₀))
    exact h1 ▸ (hasInjectionIn_prod_of_bounds h1V h1c hω1 hF hF hFi hFi).in_larger_model hV
  have hJω := prod_mem hJ hω
  have hX := prod_mem hJω (hV (nsvAllConds_mem (M := V₀)))
  have hXi := hasInjectionIn_prod_of_bounds h1V h1c hω1 hJω (hV nsvAllConds_mem)
    (hasInjectionIn_prod_of_bounds h1V h1c hω1 hJ hω hJi (hasInjectionIn_of_subset hω hω1)) hCi
  refine hasInjectionIn_trans (nsvPart_mem hV hB hc hJ) (b3FinSubsetsIn_mem hX) h1V
    (hasInjectionIn_of_subset (nsvPart_mem hV hB hc hJ) fun p hp ↦ ?_)
      (b3_hasInjectionIn_finSubsetsIn hX h1V h1c hω1 hXi)
  obtain ⟨hp, hpJ⟩ := ZFSet.mem_sep.mp hp
  refine (mem_finSubsetsIn_iff hX).mpr ⟨fun z hz ↦ ?_, (cond_facts hp).2.2.1⟩
  obtain ⟨C, -, n, hn, F₀, F₁, rfl⟩ := exists_of_mem_cond hp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpJ _ _ hz C n rfl, hn⟩,
    (ZFSet.pair_mem_prod.mp ((cond_facts hp).1 hz)).2⟩

/-- A set of `ℵ₁` conditions is contained in a part of `ℵ₁` clubs. -/
theorem exists_nsvPart {X : ZFSet.{u}} (hX : X ∈ V) (hXi : HasInjectionIn V X (aleph1In V))
    (hXP : X ⊆ nsvProdP V₀ B c) :
    ∃ J ∈ V, HasInjectionIn V J (aleph1In V) ∧ X ⊆ nsvPart V₀ B c J := by
  have h1 := aleph1In_mem (M := V)
  have h1c := isCardinalIn_aleph1In (M := V)
  have hω1 : ZFSet.omega ⊆ aleph1In V := omega_subset_aleph1In
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hU : ZFSet.sUnion X ∈ V := sUnion_mem hX
  refine ⟨dom (dom (ZFSet.sUnion X)), dom_mem (dom_mem hU), ?_, fun p hp ↦
    ZFSet.mem_sep.mpr ⟨hXP hp, fun i v hz C n hi ↦ ?_⟩⟩
  · have hUi : HasInjectionIn V (ZFSet.sUnion X) (aleph1In V) :=
      hasInjectionIn_sUnion_of_aleph1 hX hXi fun p hp ↦ by
        have hpV := trans hX hp
        obtain ⟨n, hn, h⟩ := (isFiniteIn_iff_exists_hasInjectionIn_omega hpV).mp
          (CohenSymmetry.finite_in hpV (cond_facts (hXP hp)).2.2.1)
        exact hasInjectionIn_trans hpV (trans hω hn) h1 h (hasInjectionIn_of_subset (trans hω hn)
          fun _ h ↦ hω1 (isOrdinal_omega.isTransitive _ hn h))
    have hJ := dom_mem (dom_mem hU)
    obtain ⟨f, hf, hff, hfe⟩ := exists_selector_of_definable (M := V) hJ hU
      (P := fun C z ↦ ∃ i v, z = ZFSet.pair i v ∧ ∃ C' n, i = ZFSet.pair C' n ∧ C' = C)
      (((PureDelta0.bex_pair 1 (PureDelta0.bex_pair 1 (PureDelta0.eq 1 4))).toDefinable2 (M := V) []
        (by simp)).of_iff fun _ _ ↦ Iff.rfl) fun C hC ↦ by
          obtain ⟨n, hn⟩ := mem_dom.mp hC
          obtain ⟨v, hv⟩ := mem_dom.mp hn
          exact ⟨_, hv, _, v, rfl, C, n, rfl, rfl⟩
    refine hasInjectionIn_trans hJ hU h1 ⟨f, hf, hff, fun C hC C' hC' z _ h h' ↦ ?_⟩ hUi
    obtain ⟨i, v, hz, D, n, hi, rfl⟩ := hfe C hC
    obtain ⟨i', v', hz', D', n', hi', rfl⟩ := hfe C' hC'
    rw [apply_eq_of_mem (isFunction_of_isFunc hff) h] at hz
    rw [apply_eq_of_mem (isFunction_of_isFunc hff) h'] at hz'
    have he := (ZFSet.pair_inj.mp (hz.symm.trans hz')).1
    exact (ZFSet.pair_inj.mp (hi.symm.trans (he.trans hi'))).1
  · subst hi
    exact mem_dom.mpr ⟨n, mem_dom.mpr ⟨v, ZFSet.mem_sUnion.mpr ⟨p, hp, hz⟩⟩⟩

end TopologyByExample.Forcing
