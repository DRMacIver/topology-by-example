/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Correspondence
public import TopologyByExample.Forcing.PointChains.Ground

/-!
# An avoiding sequence shared by all the extensions

Enumerate the tests of the countable model and choose points missing
successively longer initial segments. This can be done in an auxiliary
model, and the resulting sequence of old points is itself in the ground
model. The same sequence works for any generic with the given trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {θ K N T J σ n t O : ZFSet.{u}}

/-- Each test in the submodel is missed by all sufficiently late points. -/
@[expose] def SampleAt (T J K σ R w z : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc w T σ ∧
    (∀ n ∈ w, ∀ t ∈ T, ZFSet.pair n t ∈ σ → t ∈ K) ∧
    ∀ O ∈ J, O ∈ K → ∃ m ∈ w, ∀ n ∈ w, m ∈ n → ∀ t ∈ T, ZFSet.pair n t ∈ σ → MissAt t O R w z

/-- The sequence of points to use in all extensions. -/
abbrev Sample (V : Set ZFSet.{u}) [TransitiveModel V] (T J K σ : ZFSet.{u}) :=
  SampleAt T J K σ (realsIn V) ZFSet.omega ∅

theorem pure_sampleAt :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ SampleAt (ρ 1) (ρ 2) (ρ 3) (ρ 0) (ρ 4) (ρ 5) (ρ 6) :=
  (PureDelta0.isFunc 5 1 0).and ((PureDelta0.ball 5 (.ball 2
    ((PureDelta0.pair_mem 1 0 2).imp (.mem 0 5)))).and
    (.ball 2 ((PureDelta0.mem 0 4).imp (.bex 6 (.ball 7 ((PureDelta0.mem 1 0).imp
      (.ball 4 ((PureDelta0.pair_mem 1 0 4).imp (pure_missAt 0 3 8 9 10)))))))))

theorem SampleAt.pair {R w z : ZFSet.{u}} (h : SampleAt T J K σ R w z) (hn : n ∈ w) :
    ZFSet.pair n (apply σ n) ∈ σ :=
  pair_apply_mem (isFunction_of_isFunc h.1) ((dom_eq_of_isFunc h.1).symm ▸ hn)

theorem SampleAt.mem {R w z : ZFSet.{u}} (h : SampleAt T J K σ R w z) (hn : n ∈ w) :
    apply σ n ∈ T ∧ apply σ n ∈ K :=
  ⟨apply_mem_codomain h.1 hn, h.2.1 n hn _ (apply_mem_codomain h.1 hn) (h.pair hn)⟩

theorem Sample.tail (h : Sample V T J K σ) (hO : O ∈ J) (hOK : O ∈ K) :
    ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n → Miss V (apply σ n) O := by
  obtain ⟨m, hm, hmO⟩ := h.2.2 _ hO hOK
  exact ⟨m, hm, fun n hn hmn ↦ hmO n hn hmn _ (h.mem hn).1 (h.pair hn)⟩

theorem Diagram.exists_sample (A : Diagram Q) (hK : Model V θ K) (hP : Q.P ∈ K) :
    ∃ σ ∈ V, Sample V A.points A.J K σ := by
  have hT := A.single.points_mem
  have hJ := A.single.ideal.mem
  have hKV := hK.elem.1
  have hJK := inter_mem hJ hKV
  have h := (A.data hK hP).pars
  have hω := hK.omega_mem hP
  have hz := A.single.index_mem hK h
  have h0 : ∅ ∈ A.J ∩ K :=
    ZFSet.mem_inter.mpr ⟨A.single.ideal.empty_mem' A.single.fams, hz⟩
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hJK omega_mem h0
    (isCountableIn_of_subset hJK hKV (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hK.elem.2.1)
  have heF := isFunction_of_isFunc hef
  have hi := definable_inside (empty_mem (M := V))
  obtain ⟨σ, hσ, hσf, hσv⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := A.points)
    (P := fun n t ↦ t ∈ K ∧ ∀ k ∈ n, ∀ O ∈ A.J, ZFSet.pair k O ∈ e → Miss V t O)
    omega_mem hT (by unfold Miss; zfdef [hi]) fun n hn ↦ by
      let w := ZFSet.sep (fun O ↦ O ∈ apply e '' {k | k ∈ n}) (A.J ∩ K)
      have hwf : {O | O ∈ w}.Finite := ((finite_of_mem_omega hn).image (apply e)).subset
        fun O hO ↦ (ZFSet.mem_sep.mp hO).2
      have hwK := hK.finite_mem hP hwf fun O hO ↦
        (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hO).1).2
      have hwV := hK.trans hwK
      have hU := A.single.ideal.sUnion A.single.fams hwV (isCountableIn_of_finite hwV hwf)
        fun O hO ↦ (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hO).1).1
      have hUK := hK.sUnion_mem hwK
      obtain ⟨x, hx, hxU⟩ := A.single.ideal.exists_avoid hU
      obtain ⟨s, hs, hxs⟩ := A.single.fams.exists_pick hx A.single.mem
      obtain ⟨t, htK, ht, htU⟩ := hK.witness (P := fun t ↦ Miss V t (ZFSet.sUnion w))
        (A.single.section_mem hK h) (pure_missAt 0 1 2 3 4)
        [ZFSet.sUnion w, realsIn V, ZFSet.omega, ∅] (by simp [hUK, h.reals, hω, hz])
        (fun _ _ ↦ Iff.rfl) ⟨s, hs, fun ⟨b, hb, h⟩ ↦ hxU ⟨b, hb, (A.single.boxes_iff hxs).mpr h⟩⟩
      refine ⟨t, ht, htK, fun k hk O _ hkO ⟨b, hb, h⟩ ↦ htU ⟨b, ZFSet.mem_sUnion.mpr
        ⟨O, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hef.1 hkO)).2, k, hk,
          apply_eq_of_mem heF hkO⟩, hb⟩, h⟩⟩
  have hf := isFunction_of_isFunc hσf
  refine ⟨σ, hσ, hσf, fun n hn t _ ht ↦ apply_eq_of_mem hf ht ▸ (hσv n hn).1, ?_⟩
  intro O hO hOK
  obtain ⟨k, hk, hkO⟩ := hes O (ZFSet.mem_inter.mpr ⟨hO, hOK⟩)
  refine ⟨k, hk, fun n hn hkn t _ ht ↦ ?_⟩
  rw [← apply_eq_of_mem hf ht]
  exact (hσv n hn).2 k hkn O hO hkO

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
variable {C β : ZFSet.{u}}

/-- The same sequence avoids all the tests in the other submodel. -/
theorem Bridge.sample (B : Bridge P C θ K G H)
    {Q : ForcingPoset (M.extend P B.source).carrier}
    {R : ForcingPoset (M.extend P B.target).carrier} (A : Diagram Q) (D : Diagram R)
    (hP : Link P K G H Q.P R.P)
    (h : Sample (M.extend P B.source).carrier A.points A.J (genericSubmodel P K G) σ) :
    Sample (M.extend P B.target).carrier D.points D.J (genericSubmodel P K H) σ := by
  have hs := fun n hn ↦ B.point A D hP (h.mem (n := n) hn).1 (h.mem hn).2
  have hf := isFunction_of_isFunc h.1
  refine ⟨⟨?_, h.1.2⟩, fun n hn t _ ht ↦ apply_eq_of_mem hf ht ▸ (hs n hn).2, ?_⟩
  · intro x hx
    obtain ⟨n, hn, t, -, rfl⟩ := ZFSet.mem_prod.mp (h.1.1 hx)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, apply_eq_of_mem hf hx ▸ (hs n hn).1⟩
  · intro O' hO' hO'K
    obtain ⟨O, hl⟩ := B.preimage hO'K
    have hO := (B.mem_iff hl (B.parameters A D hP).2.2.1).mpr hO'
    obtain ⟨m, hm, hmO⟩ := Sample.tail h hO (B.mem_left hl)
    refine ⟨m, hm, fun n hn hmn t _ ht ↦ ?_⟩
    rw [← apply_eq_of_mem hf ht]
    exact (B.miss A D hP (h.mem hn).1 (h.mem hn).2 hl).mp (hmO n hn hmn)

/-- The sequence can be taken in any suitable auxiliary model above the base. -/
theorem sample_ground (hn : NoNew P) (hK : Base P C θ K) (hN : Base P C β N)
    (hKN : K ∈ N) (hG : IsGeneric P G) (hk : GenFor P K G) (hn' : GenFor P N G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    {Q : ForcingPoset (M.extend P hG).carrier} (A : Diagram Q)
    (hP : Q.P ∈ genericSubmodel P K G) :
    ∃ σ ∈ N, Sample (M.extend P hG).carrier A.points A.J (genericSubmodel P K G) σ := by
  have hK' := lift_model hK hG hk h1
  have hN' := lift_model hN hG hn' h1
  have hKN' := lifted_mem hN hG hKN
  have hsub := hN'.countable_subset hKN' hK'.elem.2.1
  have hw := hN.model.omega_mem hKN
  have hd := hN.model.prod_mem hw hKN
  have hc := isCountableIn_prod omega_mem hK.model.elem.1 isCountableIn_omega hK.model.elem.2.1
  have hpow := countable_power hN hd hc
  have hpow' := hN.sub hG hpow
  obtain ⟨σ, hσ, hs⟩ := A.exists_sample hK' hP
  have hi : σ ⊆ ZFSet.prod ZFSet.omega K := by
    intro x hx
    obtain ⟨n, hn', t, ht, rfl⟩ := ZFSet.mem_prod.mp (hs.1.1 hx)
    exact ZFSet.pair_mem_prod.mpr ⟨hn', pull_back_square hn hK hG hk
      (hs.2.1 n hn' t ht hx) ((mem_powersetIn natPairs_mem).mp (ZFSet.mem_sep.mp ht).1).2⟩
  have hdV := hN.model.trans hd
  have hσA := (mem_powersetIn hdV).mpr ⟨old_subset hn hG hdV hc hσ hi, hi⟩
  have hp := (A.data hK' hP).pars
  obtain ⟨s, hsN, hsA, h⟩ := hN'.witness
    (P := fun s ↦ Sample (M.extend P hG).carrier A.points A.J (genericSubmodel P K G) s)
    hpow' pure_sampleAt [A.points, A.J, genericSubmodel P K G, realsIn (M.extend P hG).carrier,
      ZFSet.omega, ∅] (by
        have ht : A.points ∈ genericSubmodel P N G := hsub (A.single.section_mem hK' hp)
        simp [ht, hsub hp.ideal, hKN', hsub hp.reals, hN.sub hG hw,
          hsub (A.single.index_mem hK' hp)])
      (fun _ _ ↦ Iff.rfl) ⟨σ, hσA, hs⟩
  exact ⟨s, hN.ground hG hn' hsN hpow hsA, h⟩

end TopologyByExample.Forcing.PointProduct.Single
