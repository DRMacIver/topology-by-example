/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Knight.Part06
public import VaughtConjecture.Knight.Part07
public import VaughtConjecture.Knight.Part10
public import VaughtConjecture.Knight.Part15
public import VaughtConjecture.Knight.Part16
public import VaughtConjecture.Knight.Part17
public import VaughtConjecture.Knight.Part18
public import VaughtConjecture.Knight.Part19

/-!
# `VaughtConjecture.Knight.Part20`

Consolidated from 26 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.CappedDonorLowHighBelowN
section _Consolidated_001

/-! # The two-threshold fibres below the high grade (audit16 §§3, 5; note §§4, 6)

Both same-grade fibres of the two-threshold family at cutoffs `j < N`, with **every future field
retained literally at a positive cap** and the stored cutoff repaired by the policy.

* **Below `K`** neither numerical condition is present: the receiving fibres with the stored
  cutoff unchanged (`exists_private_lift_lt_K`, `exists_request_lift_lt_K`).
* **At bottom cap** the gate is switched off and the stored cutoff set to bottom
  (`exists_private_lift_bot`, `exists_request_lift_bot`).
* **Between `K` and `N`** (`exists_private_lift_belowN`, `exists_request_lift_belowN`): the
  receiving fibre installs the face by old bountifulness; the cap field `H` and every other future
  field are kept literally, and the stored cutoff becomes `policy b H γ`.  If the new LOW
  condition activates, the **activation barrier** (`policy_barrier`, `barrier`) shows that it is
  the clipped branch below the cap, every new donor non-top value is pinned below the cap, so the
  old LOW condition was active as well.  Then, with the new floor `max b' (e v₁)`:
  - private context prescribed: if the floor is at most the cap, the **floor cap** (`floor_min`)
    shows the lifted request section already satisfies LOW; otherwise every request top reaches the
    cap and the exact old-face restoration (`exists_retarget_restore`) raises the tops to the floor
    with every non-top value literal;
  - request prescribed: if the frontier is at most the cap, the floor cap suffices; otherwise
    every prescribed top reaches the cap, SHIELD holds because every protected non-top value is
    strictly below the clipped cutoff, and the exact frontier release (`exists_release`) makes
    the frontier exactly the cap.

The negative control of audit16 §6 (unconditional clipping can activate a condition disabled by
`H ≤ b`) is exactly why the policy keeps `b` when `H ≤ b`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

namespace CappedDonor

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

/-! ## Helpers on the non-top maximum -/

theorem State.u_le_nonTopMax {j : ℕ} (st : R.State j) (d : P.scheme.below (effP nP j))
    (hd : R.p d.1 ≠ ⊤) : st.u d ≤ st.nonTopMax := by
  have h := st.le_nonTopMax hd
  rwa [st.sourceProfile_req_of_present d.1 ((present_req_iff j d.1).mp d.2)] at h

/-- Two states with the same request shadows and the same non-top request values have the same
non-top maximum. -/
theorem State.nonTopMax_eq_of_pinned {j : ℕ} {st st₁ : R.State j} (hP : st₁.shadowP = st.shadowP)
    (hu : ∀ d, R.p d.1 ≠ ⊤ → st₁.u d = st.u d) : st₁.nonTopMax = st.nonTopMax := by
  apply State.nonTopMax_congr
  intro d hd
  by_cases h : P.scheme.grade d ≤ j
  · rw [st₁.sourceProfile_req_of_present d h, st.sourceProfile_req_of_present d h]
    exact hu (reqCell d h) hd
  · rw [st₁.sourceProfile_req_of_future d h, st.sourceProfile_req_of_future d h, hP]

/-- A non-top maximum strictly below a value at most the cap pins every non-top request value
of a cap-equivalent state. -/
theorem State.pin_of_nonTopMax_lt {j : ℕ} {st st₁ : R.State j} {γ b' : ExtOrd}
    (hagree : ∀ d, min (st₁.u d) γ = min (st.u d) γ) (hm : st₁.nonTopMax < b') (hb' : b' ≤ γ) :
    ∀ d, R.p d.1 ≠ ⊤ → st₁.u d = st.u d := fun d hd =>
  (eq_of_capAgree_of_lt (hagree d) (((st₁.u_le_nonTopMax d hd).trans_lt hm).trans_le hb')).symm

variable {K : ℕ} (L : R.LowRef K)

/-! ## Admissibility in the vacuous cases -/

/-- Below `K` neither condition is present. -/
theorem LowRef.tadmissible_of_lt_K {j : ℕ} (hj : j < K) {st : R.State j} (hst : R.Admissible st)
    {b : ExtOrd} (hb : SelfVis 1 b) : L.TAdmissible ⟨st, b⟩ where
  adm := hst
  b_vis := hb
  b_visK hK := absurd hK (not_le.mpr hj)
  low hK := absurd hK (not_le.mpr hj)
  high hN := absurd hN (not_le.mpr (hj.trans L.K_lt_N))

/-- With the gate off neither condition is imposed. -/
theorem LowRef.tadmissible_of_gate_bot {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    (hg : st.gate = ⊥) {b : ExtOrd} (hb : SelfVis 1 b) (hbK : K ≤ j → SelfVis K b) :
    L.TAdmissible ⟨st, b⟩ where
  adm := hst
  b_vis := hb
  b_visK := hbK
  low _ hne := absurd hg hne
  high _ hne := absurd hg hne

/-! ## Below `K` and at bottom cap -/

theorem LowRef.exists_private_lift_lt_K {j : ℕ} (hj : j < K) {S : R.TState j}
    (hS : L.TAdmissible S) {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    (hagree : ∀ d, min (v₁ d) γ = min (S.st.v d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.v = v₁ ∧
      (∀ d, min (S₁.st.u d) γ = min (S.st.u d) γ) ∧ R.CapReceipts γ S.st S₁.st ∧
      min S₁.b γ = min S.b γ ∧
      (γ ≠ ⊥ → S₁.st.gate = S.st.gate ∧ S₁.st.shadowP = S.st.shadowP ∧
        S₁.st.shadowC = S.st.shadowC) := by
  obtain ⟨st₁, hst₁, hv, hu, hrec, hlit⟩ := R.exists_private_lift hS.adm hv₁ hγ hagree
  exact ⟨⟨st₁, S.b⟩, L.tadmissible_of_lt_K hj hst₁ hS.b_vis, hv, hu, hrec, rfl, hlit⟩

theorem LowRef.exists_request_lift_lt_K {j : ℕ} (hj : j < K) {S : R.TState j}
    (hS : L.TAdmissible S) {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    (hagree : ∀ d, min (u₁ d) γ = min (S.st.u d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.u = u₁ ∧
      (∀ d, min (S₁.st.v d) γ = min (S.st.v d) γ) ∧ R.CapReceipts γ S.st S₁.st ∧
      min S₁.b γ = min S.b γ ∧
      (γ ≠ ⊥ → S₁.st.gate = S.st.gate ∧ S₁.st.shadowP = S.st.shadowP ∧
        S₁.st.shadowC = S.st.shadowC) := by
  obtain ⟨st₁, hst₁, hu, hv, hrec, hlit⟩ := R.exists_request_lift hS.adm hu₁ hγ hagree
  exact ⟨⟨st₁, S.b⟩, L.tadmissible_of_lt_K hj hst₁ hS.b_vis, hu, hv, hrec, rfl, hlit⟩

/-- At bottom cap: the gate off, the stored cutoff bottom. -/
theorem LowRef.exists_private_lift_bot {j : ℕ} {S : R.TState j} (hS : L.TAdmissible S)
    {v₁ : C.scheme.below (effC J j) → ExtOrd} (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.v = v₁ ∧ S₁.b = ⊥ := by
  obtain ⟨u₁, hu₁, -, hface⟩ := R.exists_installP hS.adm.u_respects hv₁ (selfVis_bot _)
    (fun _ _ => by rw [min_bot_right, min_bot_right])
  exact ⟨⟨R.offState S.st u₁ v₁, ⊥⟩, L.tadmissible_of_gate_bot (R.admissible_off hS.adm hu₁ hv₁
    hface) rfl (selfVis_bot 1) (fun _ => selfVis_bot K), rfl, rfl⟩

theorem LowRef.exists_request_lift_bot {j : ℕ} {S : R.TState j} (hS : L.TAdmissible S)
    {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.u = u₁ ∧ S₁.b = ⊥ := by
  obtain ⟨v₀, hv₀, -, hface⟩ := R.exists_installC hS.adm.v_respects hu₁ (selfVis_bot _)
    (fun _ _ => by rw [min_bot_right, min_bot_right])
  exact ⟨⟨R.offState S.st u₁ v₀, ⊥⟩, L.tadmissible_of_gate_bot (R.admissible_off hS.adm hu₁ hv₀
    hface) rfl (selfVis_bot 1) (fun _ => selfVis_bot K), rfl, rfl⟩

/-! ## The activation barrier between `K` and `N` -/

/-- **The activation barrier** (audit16 (3)): if the policy cutoff activates LOW in a state whose
request section agrees with the old one below the cap and whose shadows are the old ones, then it
is the clipped cutoff, at most the cap, the non-top maxima coincide, and the old LOW antecedent
held. -/
theorem barrier {j : ℕ} (hjN : j < N) {S : R.TState j} {st₁ : R.State j}
    (hP : st₁.shadowP = S.st.shadowP) (hC : st₁.shadowC = S.st.shadowC) {γ : ExtOrd}
    (hagree : ∀ d, min (st₁.u d) γ = min (S.st.u d) γ)
    (hm : st₁.nonTopMax < policy S.b S.st.capField γ)
    (hH : policy S.b S.st.capField γ < st₁.capField) :
    st₁.nonTopMax = S.st.nonTopMax ∧ S.st.nonTopMax < S.b ∧ S.b < S.st.capField ∧
      policy S.b S.st.capField γ ≤ γ := by
  have hcapF : st₁.capField = S.st.capField := by
    rw [st₁.capField_of_future (not_le.mpr hjN), S.st.capField_of_future (not_le.mpr hjN), hC]
  rw [hcapF] at hH
  obtain ⟨-, hb'γ, hbH⟩ := policy_barrier hH
  have hmeq : st₁.nonTopMax = S.st.nonTopMax :=
    State.nonTopMax_eq_of_pinned hP (State.pin_of_nonTopMax_lt hagree hm hb'γ)
  exact ⟨hmeq, hmeq ▸ hm.trans_le (policy_le _ _ _), hbH, hb'γ⟩

/-! ## The private fibre between `K` and `N` -/

/-- **The private fibre between `K` and `N`** (audit16 §3, note §4.1): every future field, the
gate and the shadows retained literally; the stored cutoff repaired by the policy; the request
tops raised to the new floor by exact old-face restoration when the floor exceeds the cap. -/
theorem LowRef.exists_private_lift_belowN {j : ℕ} (hj : K ≤ j) (hjN : j < N) {S : R.TState j}
    (hS : L.TAdmissible S) {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    (hbot : γ ≠ ⊥) (hagree : ∀ d, min (v₁ d) γ = min (S.st.v d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.v = v₁ ∧
      (∀ d, min (S₁.st.u d) γ = min (S.st.u d) γ) ∧ min S₁.b γ = min S.b γ ∧
      S₁.st.gate = S.st.gate ∧ S₁.st.shadowP = S.st.shadowP ∧ S₁.st.shadowC = S.st.shadowC := by
  obtain ⟨st₁, hst₁, hv, hu, -, hlit⟩ := R.exists_private_lift hS.adm hv₁ hγ hagree
  obtain ⟨hg, hP, hC⟩ := hlit hbot
  have hnotN : ¬ N ≤ j := not_le.mpr hjN
  have hγK : SelfVis K γ := L.selfVis_K_of_effC hj hγ
  have hb'vis : SelfVis K (policy S.b S.st.capField γ) := policy_selfVis (hS.b_visK hj) hγK
  have hb'min : min (policy S.b S.st.capField γ) γ = min S.b γ := policy_min _ _ _
  have hfloor : min (max (policy S.b S.st.capField γ) (L.eC hj v₁)) γ =
      min (max S.b (L.eC hj S.st.v)) γ :=
    floor_min hb'min (L.eC_agree hj hγK hagree)
  by_cases hact : st₁.gate ≠ ⊥ ∧ st₁.nonTopMax < policy S.b S.st.capField γ ∧
      policy S.b S.st.capField γ < st₁.capField ∧ γ < max (policy S.b S.st.capField γ) (L.eC hj v₁)
  · -- the floor exceeds the cap: retarget the request tops
    obtain ⟨hg₁, hm, hH, hη⟩ := hact
    obtain ⟨-, hm₀, hbH₀, hb'γ⟩ := barrier hjN hP hC hu hm hH
    have hlow₀ := hS.low hj (by rw [← hg]; exact hg₁) hm₀ hbH₀
    have hγfloor : γ ≤ max S.b (L.eC hj S.st.v) := by
      rw [min_eq_right hη.le] at hfloor
      exact min_eq_right_iff.mp hfloor.symm
    have htopγ : ∀ d : P.scheme.below (effP nP j), R.p d.1 = ⊤ → γ ≤ st₁.u d := fun d hd =>
      le_of_capAgree_of_le (hu d).symm (hγfloor.trans (hlow₀ d.1 hd))
    have hRD : RetargetData (R := R) (K := K) st₁.u (policy S.b S.st.capField γ)
        (max (policy S.b S.st.capField γ) (L.eC hj v₁)) :=
      ⟨hst₁.u_respects, hb'vis, bot_lt_iff_ne_bot.mpr fun h => absurd (h ▸ hm) not_lt_bot,
        fun d hd => (st₁.u_le_nonTopMax d hd).trans_lt hm, fun d hd => hb'γ.trans (htopγ d hd),
        TopSupport.selfVis_max_of hb'vis (L.eC_selfVis hj hv₁), le_max_left _ _⟩
    obtain ⟨u', hu', hnon', htop', hface'⟩ := exists_retarget_restore L hj hRD hv₁
      (fun a h _ => by rw [hst₁.face a h, hv])
      (fun a h ha => by
        have h1 : γ ≤ st₁.u (R.reqFace a h) := htopγ _ ha
        rw [hst₁.face a h, hv] at h1
        exact max_le (hb'γ.trans h1) (L.eC_le_top hj hv₁ a ha))
    have hcap₂ : ∀ d, min (u' d) γ = min (S.st.u d) γ := by
      intro d
      by_cases hd : R.p d.1 = ⊤
      · rw [min_eq_right ((htop' d hd).trans' hη.le)]
        exact (min_eq_right (hγfloor.trans (hlow₀ d.1 hd))).symm
      · rw [hnon' d hd, hu d]
    have hadm₂ : R.Admissible ⟨u', v₁, S.st.gate, S.st.shadowP, S.st.shadowC⟩ :=
      R.admissible_persist hS.adm hbot hu' hv₁ hcap₂ hagree hface' (fun hN => absurd hN hnotN)
    refine ⟨⟨⟨u', v₁, S.st.gate, S.st.shadowP, S.st.shadowC⟩, policy S.b S.st.capField γ⟩,
      ⟨hadm₂, hb'vis.mono L.K_pos, fun _ => hb'vis, fun _ _ _ _ t ht => htop' _ ht,
        fun hN => absurd hN hnotN⟩, rfl, hcap₂,
      hb'min, rfl, rfl, rfl⟩
  · -- the floor is at most the cap, or LOW is inactive: the lifted state with the policy cutoff
    refine ⟨⟨st₁, policy S.b S.st.capField γ⟩,
      ⟨hst₁, hb'vis.mono L.K_pos, fun _ => hb'vis, ?_, fun hN => absurd hN hnotN⟩, hv, hu, hb'min,
      hg, hP, hC⟩
    intro hj₁ hg₁ hm hH t ht
    obtain ⟨-, hm₀, hbH₀, hb'γ⟩ := barrier hjN hP hC hu hm hH
    have hlow₀ := hS.low hj (by rw [← hg]; exact hg₁) hm₀ hbH₀ t ht
    have hη : ¬ γ < max (policy S.b S.st.capField γ) (L.eC hj v₁) := fun h =>
      hact ⟨hg₁, hm, hH, h⟩
    change max _ (L.eC hj₁ st₁.v) ≤ st₁.u (reqCell t _)
    rw [hv]
    calc max (policy S.b S.st.capField γ) (L.eC hj₁ v₁)
        = min (max (policy S.b S.st.capField γ) (L.eC hj v₁)) γ :=
          (min_eq_left (not_lt.mp hη)).symm
      _ = min (max S.b (L.eC hj S.st.v)) γ := hfloor
      _ ≤ min (S.st.u (reqCell t ((L.top_grade t ht).trans hj))) γ :=
          min_le_min_right _ hlow₀
      _ = min (st₁.u (reqCell t ((L.top_grade t ht).trans hj))) γ := (hu _).symm
      _ ≤ st₁.u (reqCell t _) := min_le_left _ _

/-! ## The request fibre between `K` and `N` -/

/-- **The request fibre between `K` and `N`** (audit16 §3, note §4.2): every future field, the
gate and the shadows retained literally; the stored cutoff repaired by the policy; the private
frontier released exactly to the cap when it exceeds the cap under an active LOW condition. -/
theorem LowRef.exists_request_lift_belowN {j : ℕ} (hj : K ≤ j) (hjN : j < N) {S : R.TState j}
    (hS : L.TAdmissible S) {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    (hbot : γ ≠ ⊥) (hagree : ∀ d, min (u₁ d) γ = min (S.st.u d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.u = u₁ ∧
      (∀ d, min (S₁.st.v d) γ = min (S.st.v d) γ) ∧ min S₁.b γ = min S.b γ ∧
      S₁.st.gate = S.st.gate ∧ S₁.st.shadowP = S.st.shadowP ∧ S₁.st.shadowC = S.st.shadowC := by
  obtain ⟨st₁, hst₁, hu, hv, -, hlit⟩ := R.exists_request_lift hS.adm hu₁ hγ hagree
  obtain ⟨hg, hP, hC⟩ := hlit hbot
  have hnotN : ¬ N ≤ j := not_le.mpr hjN
  have hγK : SelfVis K γ := L.selfVis_K_of_effC hj hγ
  have hagree₁ : ∀ d, min (st₁.u d) γ = min (S.st.u d) γ := by rw [hu]; exact hagree
  have hb'vis : SelfVis K (policy S.b S.st.capField γ) := policy_selfVis (hS.b_visK hj) hγK
  have hb'min : min (policy S.b S.st.capField γ) γ = min S.b γ := policy_min _ _ _
  have hfloor : min (max (policy S.b S.st.capField γ) (L.eC hj st₁.v)) γ =
      min (max S.b (L.eC hj S.st.v)) γ :=
    floor_min hb'min (L.eC_agree hj hγK hv)
  by_cases hact : st₁.gate ≠ ⊥ ∧ st₁.nonTopMax < policy S.b S.st.capField γ ∧
      policy S.b S.st.capField γ < st₁.capField ∧ γ < L.eC hj st₁.v
  · -- the frontier exceeds the cap under an active condition: release it exactly to the cap
    obtain ⟨hg₁, hm, hH, he⟩ := hact
    obtain ⟨-, hm₀, hbH₀, hb'γ⟩ := barrier hjN hP hC hagree₁ hm hH
    have hlow₀ := hS.low hj (by rw [← hg]; exact hg₁) hm₀ hbH₀
    have hγfloor : γ ≤ max S.b (L.eC hj S.st.v) := by
      rw [min_eq_right (he.le.trans (le_max_right _ _))] at hfloor
      exact min_eq_right_iff.mp hfloor.symm
    have hshield : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
        R.p a.1 ≠ ⊤ → st₁.v (R.privFace a h) < γ := by
      intro a h ha
      rw [← hst₁.face a h]
      exact ((st₁.u_le_nonTopMax _ ha).trans_lt hm).trans_le hb'γ
    obtain ⟨v', hv', hface', hcap', -, -, he'⟩ :=
      L.exists_release hj hst₁.v_respects hγ hbot he hshield
    have hcap₂ : ∀ d, min (v' d) γ = min (S.st.v d) γ := fun d => (hcap' d).trans (hv d)
    have hadm₂ : R.Admissible ⟨st₁.u, v', S.st.gate, S.st.shadowP, S.st.shadowC⟩ :=
      R.admissible_persist hS.adm hbot hst₁.u_respects hv' hagree₁ hcap₂
        (fun a h => (hst₁.face a h).trans (hface' a h).symm) (fun hN => absurd hN hnotN)
    refine ⟨⟨⟨st₁.u, v', S.st.gate, S.st.shadowP, S.st.shadowC⟩, policy S.b S.st.capField γ⟩,
      ⟨hadm₂, hb'vis.mono L.K_pos, fun _ => hb'vis, ?_, fun hN => absurd hN hnotN⟩, hu, hcap₂,
      hb'min, rfl, rfl, rfl⟩
    intro hj₁ _ _ _ t ht
    change max _ (L.eC hj₁ v') ≤ st₁.u (reqCell t _)
    rw [he', max_eq_right hb'γ]
    exact le_of_capAgree_of_le (hagree₁ _).symm (hγfloor.trans (hlow₀ t ht))
  · -- the frontier is at most the cap, or LOW is inactive
    refine ⟨⟨st₁, policy S.b S.st.capField γ⟩,
      ⟨hst₁, hb'vis.mono L.K_pos, fun _ => hb'vis, ?_, fun hN => absurd hN hnotN⟩, hu, hv, hb'min,
      hg, hP, hC⟩
    intro hj₁ hg₁ hm hH t ht
    obtain ⟨-, hm₀, hbH₀, hb'γ⟩ := barrier hjN hP hC hagree₁ hm hH
    have hlow₀ := hS.low hj (by rw [← hg]; exact hg₁) hm₀ hbH₀ t ht
    have he : ¬ γ < L.eC hj st₁.v := fun h => hact ⟨hg₁, hm, hH, h⟩
    change max _ (L.eC hj₁ st₁.v) ≤ st₁.u (reqCell t _)
    calc max (policy S.b S.st.capField γ) (L.eC hj₁ st₁.v)
        = min (max (policy S.b S.st.capField γ) (L.eC hj st₁.v)) γ :=
          (min_eq_left (max_le hb'γ (not_lt.mp he))).symm
      _ = min (max S.b (L.eC hj S.st.v)) γ := hfloor
      _ ≤ min (S.st.u (reqCell t ((L.top_grade t ht).trans hj))) γ :=
          min_le_min_right _ hlow₀
      _ = min (st₁.u (reqCell t ((L.top_grade t ht).trans hj))) γ := (hagree₁ _).symm
      _ ≤ st₁.u (reqCell t _) := min_le_left _ _

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CappedDonorLowHighAboveN
section _Consolidated_002

/-! # The two-threshold fibres at and above the high grade (audit16 §4, note §5)

Both same-grade fibres of the two-threshold family at cutoffs `j ≥ N`, where every request field,
the references, the cap `H` and the stored cutoff are current and HIGH dictates the allowable
repair of the stored cutoff.  Still-future private fields enter only the support clauses and are
retained literally.

* **Gate off, or cap bottom**: the receiving fibre with the stored cutoff unchanged; with `H = ⊥`
  positive-cap agreement keeps it bottom, `B = ⊥`, HIGH is automatic and LOW cannot activate
  (`tadmissible_of_cap_bot`).
* **Private context prescribed** (`exists_private_lift_aboveN`): with `B₁ = cut v₁`, `H₁ = v₁ H`,
  the repaired cutoff is `highCutoff b B₁ H₁ γ` — `B₁` when `B₁ < H₁`, `max H₁ (b ∧ γ)` when
  `B₁ = H₁` — so that `b₁ ∧ H₁ = B₁` (`highCutoff_min_H`) and `b₁ ∧ γ = b ∧ γ`
  (`highCutoff_min_cap`, from the old HIGH equation and cap agreement).  **Separation**
  (`Sep`: `B₁ < H₁` and the empty-max-safe `selMax v₁ < B₁`) is, under HIGH, LOW's antecedent
  (`sep_of_low`).  If it fails, the receiving fibre suffices and LOW cannot activate.  If it
  holds, the **high barrier** (`old_active_of_sep`, audit16 (7)): `B₁ < γ` forces the old LOW
  antecedent — the caps pin the old cutoff to `B₁`, every old non-top request value to the
  selector value below `B₁`, and the old cap above `B₁`.  With `η₁ = max B₁ (e v₁)`: if
  `η₁ ≤ γ` the receiving fibre's request section already satisfies LOW (floor cap, or, when the
  old condition was inactive, `B₁ = η₁ = γ` and HIGH supplies the floor); if `γ < η₁` the tops
  of the lawful selector section `sel v₁` are retargeted to `η₁` with the exact old face restored
  through `min K (arity P)` and the higher selector values attached unchanged — old top caps
  survive because either the old floor reaches `γ` or `γ ≤ B₁` and old HIGH puts every old top
  above `γ`.
* **Request prescribed** (`exists_request_lift_aboveN`): install the face in old `C` at `γ`, clip
  every current private grade at least `N` at `γ`, and put `b₁ = b ∧ γ`; HIGH holds by selector
  naturality (`high_clip`).  If LOW activates then `b₁ < γ`, the old cutoff is `b₁`, every non-top
  request value is pinned below it and the old condition was active; if the frontier exceeds `γ`,
  SHIELD holds and the exact frontier release, followed by reclipping (which changes neither the
  owner nor the low source, `eC_clip`), makes the frontier exactly `γ`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd SharpWitnessComposition AmalgamationPlan

namespace CappedDonor

/-! ## The high cutoff repair -/

/-- The repaired cutoff at and above `N` (audit16 (5)). -/
noncomputable def highCutoff (b B₁ H₁ γ : ExtOrd) : ExtOrd :=
  if B₁ < H₁ then B₁ else max H₁ (min b γ)

theorem highCutoff_of_lt {b B₁ H₁ γ : ExtOrd} (h : B₁ < H₁) : highCutoff b B₁ H₁ γ = B₁ := by
  unfold highCutoff; rw [ite_eq_left h]

theorem highCutoff_of_not_lt {b B₁ H₁ γ : ExtOrd} (h : ¬ B₁ < H₁) :
    highCutoff b B₁ H₁ γ = max H₁ (min b γ) := by
  unfold highCutoff; rw [ite_eq_right h]

/-- `b₁ ∧ H₁ = B₁`. -/
theorem highCutoff_min_H {b B₁ H₁ γ : ExtOrd} (hle : B₁ ≤ H₁) :
    min (highCutoff b B₁ H₁ γ) H₁ = B₁ := by
  by_cases h : B₁ < H₁
  · rw [highCutoff_of_lt h, min_eq_left hle]
  · rw [highCutoff_of_not_lt h, min_eq_right (le_max_left _ _), le_antisymm hle (not_lt.mp h)]

theorem highCutoff_selfVis {K : ℕ} {b B₁ H₁ γ : ExtOrd} (hb : SelfVis K b) (hB : SelfVis K B₁)
    (hH : SelfVis K H₁) (hγ : SelfVis K γ) : SelfVis K (highCutoff b B₁ H₁ γ) := by
  unfold highCutoff; split_ifs
  · exact hB
  · exact TopSupport.selfVis_max_of hH (selfVis_min hb hγ)

/-- The repaired cutoff is below `H₁` only in the separated branch, where it is `B₁`. -/
theorem highCutoff_lt {b B₁ H₁ γ : ExtOrd} (h : highCutoff b B₁ H₁ γ < H₁) :
    B₁ < H₁ ∧ highCutoff b B₁ H₁ γ = B₁ := by
  by_cases hlt : B₁ < H₁
  · exact ⟨hlt, highCutoff_of_lt hlt⟩
  · rw [highCutoff_of_not_lt hlt] at h
    exact absurd h (not_lt.mpr (le_max_left _ _))

/-- **The cap receipt of the repaired cutoff** (pure order form): from the old HIGH equation
`b ∧ H = B₀` and the cap agreements of `B₁` with `B₀` and of `H₁` with `H`. -/
theorem highCutoff_min_cap {b B₀ B₁ H H₁ γ : ExtOrd} (hhigh : min b H = B₀) (hle : B₁ ≤ H₁)
    (hB : min B₁ γ = min B₀ γ) (hH : min H₁ γ = min H γ) :
    min (highCutoff b B₁ H₁ γ) γ = min b γ := by
  have hBγ : min B₁ γ = min (min b γ) (min H₁ γ) := by
    rw [hB, ← hhigh, hH, min_min_min_comm, min_self]
  by_cases hlt : B₁ < H₁
  · rw [highCutoff_of_lt hlt, hBγ]
    apply min_eq_left
    refine le_min ?_ (min_le_right _ _)
    by_contra hgt
    have hgt' : H₁ < min b γ := not_le.mp hgt
    have hH₁γ : H₁ < γ := hgt'.trans_le (min_le_right _ _)
    have hHeq : H = H₁ := eq_of_capAgree_of_lt hH hH₁γ
    have hB₀ : B₀ = H₁ := by
      rw [← hhigh, hHeq, min_eq_right (hgt'.trans_le (min_le_left _ _)).le]
    have hB₁ : B₁ = H₁ := by
      have h1 : min B₁ γ = min H₁ γ := by rw [hB, hB₀]
      exact (eq_of_capAgree_of_lt (x := H₁) (y := B₁) (γ := γ) h1.symm hH₁γ)
    exact absurd hlt (hB₁ ▸ lt_irrefl _)
  · rw [highCutoff_of_not_lt hlt, min_max_distrib_right, min_assoc, min_self]
    apply max_eq_right
    have hBH : B₁ = H₁ := le_antisymm hle (not_lt.mp hlt)
    rw [← hBH, hBγ]
    exact min_le_left _ _

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

/-! ## The selector maximum over the non-top donor cells -/

open Classical in
/-- The maximum of the selector over the donor cells with a non-top label (empty maximum
bottom). -/
noncomputable def selMax (v : R.Low → ExtOrd) : ExtOrd :=
  (Finset.univ.filter fun d : Cell P.scheme => R.p d ≠ ⊤).sup fun d => R.sel v d

theorem sel_le_selMax (v : R.Low → ExtOrd) {d : Cell P.scheme} (hd : R.p d ≠ ⊤) :
    R.sel v d ≤ selMax (R := R) v := by
  classical
  exact Finset.le_sup (f := fun d => R.sel v d) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩)

theorem selMax_lt_iff (v : R.Low → ExtOrd) {b : ExtOrd} (hb : ⊥ < b) :
    selMax (R := R) v < b ↔ ∀ d, R.p d ≠ ⊤ → R.sel v d < b := by
  classical
  unfold selMax
  rw [Finset.sup_lt_iff hb]
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]

variable {K : ℕ} (L : R.LowRef K)

/-! ## Vacuous cases at and above `N` -/

/-- With a bottom cap value neither condition is imposed beyond the receiving relation. -/
theorem LowRef.tadmissible_of_cap_bot {j : ℕ} (hj : N ≤ j) {st : R.State j} (hst : R.Admissible st)
    (hc : st.v (R.capC hj) = ⊥) {b : ExtOrd} (hb : SelfVis 1 b) (hbK : K ≤ j → SelfVis K b) :
    L.TAdmissible ⟨st, b⟩ where
  adm := hst
  b_vis := hb
  b_visK := hbK
  low _ _ _ hlt := by
    rw [st.capField_of_present hj, hc] at hlt
    exact absurd hlt not_lt_bot
  high _ _ := by
    have h1 : st.v (R.capC hj) = ⊥ := hc
    rw [h1, min_bot_right]
    symm
    apply le_bot_iff.mp
    exact (R.cut_le_cap _).trans (by rw [R.lowC_cap]; exact h1.le)

/-! ## The high barrier -/

/-- **Separation** (audit16 (6)): `B₁ < H₁` and the selector maximum over the non-top donor cells
is strictly below `B₁`. -/
def Sep {j : ℕ} (hj : N ≤ j) (v₁ : C.scheme.below (effC J j) → ExtOrd) : Prop :=
  R.cut (R.lowC hj v₁) < v₁ (R.capC hj) ∧ selMax (R := R) (R.lowC hj v₁) < R.cut (R.lowC hj v₁)

/-- Under HIGH, LOW's antecedent for a state with private section `v₁` gives separation. -/
theorem sep_of_low {j : ℕ} (hj : N ≤ j) {st : R.State j} {b₁ : ExtOrd}
    (hrel : ∀ d : P.scheme.below (effP nP j),
      min (st.u d) (R.cut (R.lowC hj st.v)) = R.sel (R.lowC hj st.v) d.1)
    (hm : st.nonTopMax < b₁) (hH : b₁ < st.capField)
    (hb₁ : b₁ < st.v (R.capC hj) → b₁ = R.cut (R.lowC hj st.v)) : Sep (R := R) hj st.v := by
  rw [st.capField_of_present hj] at hH
  have hb := hb₁ hH
  rw [hb] at hH hm
  refine ⟨hH, ?_⟩
  rw [selMax_lt_iff _ (bot_le.trans_lt hm)]
  intro d hd
  have h : min (st.u (reqCell d ((R.gradeP_lt_N d).le.trans hj))) (R.cut (R.lowC hj st.v)) =
      R.sel (R.lowC hj st.v) d := hrel (reqCell d ((R.gradeP_lt_N d).le.trans hj))
  rw [← h]
  exact (min_le_left _ _).trans_lt ((st.u_le_nonTopMax _ hd).trans_lt hm)

/-- **The high barrier** (audit16 (7)): with a positive gate and cap, separation of a cap-equivalent
private section and `B₁ < γ` force the old LOW antecedent, with the old cutoff `B₁`. -/
theorem LowRef.old_active_of_sep {j : ℕ} (hj : N ≤ j) {S : R.TState j} (hS : L.TAdmissible S)
    (hg : S.st.gate ≠ ⊥) (hc : S.st.v (R.capC hj) ≠ ⊥) {γ : ExtOrd} (hγN : SelfVis N γ)
    {v₁ : C.scheme.below (effC J j) → ExtOrd} (hagree : ∀ d, min (v₁ d) γ = min (S.st.v d) γ)
    (hsep : Sep (R := R) hj v₁) (hBγ : R.cut (R.lowC hj v₁) < γ) :
    S.b = R.cut (R.lowC hj v₁) ∧ S.st.nonTopMax < S.b ∧ S.b < S.st.capField := by
  have hVγ : (fun d => min (R.lowC hj v₁ d) γ) = fun d => min (R.lowC hj S.st.v d) γ :=
    funext fun d => hagree _
  have hcutγ : min (R.cut (R.lowC hj v₁)) γ = min (R.cut (R.lowC hj S.st.v)) γ := by
    rw [← R.cut_min hγN, ← R.cut_min hγN, hVγ]
  have hselγ : ∀ e, min (R.sel (R.lowC hj v₁) e) γ = min (R.sel (R.lowC hj S.st.v) e) γ := by
    intro e
    rw [← R.sel_min hγN, ← R.sel_min hγN, hVγ]
  have hHγ : min (v₁ (R.capC hj)) γ = min (S.st.v (R.capC hj)) γ := hagree _
  have hhigh := hS.high hj hg
  have hrel := hS.adm.relation hj hg hc
  -- the old cut is `B₁`
  have hB₀ : R.cut (R.lowC hj S.st.v) = R.cut (R.lowC hj v₁) := eq_of_capAgree_of_lt hcutγ hBγ
  -- the old cap is above `B₁`
  have hHB : R.cut (R.lowC hj v₁) < S.st.v (R.capC hj) := by
    by_contra hle
    have hHγ' : S.st.v (R.capC hj) < γ := (not_lt.mp hle).trans_lt hBγ
    have hHeq : v₁ (R.capC hj) = S.st.v (R.capC hj) := eq_of_capAgree_of_lt hHγ.symm hHγ'
    exact absurd (hsep.1.trans_le (hHeq ▸ not_lt.mp hle)) (lt_irrefl _)
  -- the old cutoff is `B₁`
  have hb : S.b = R.cut (R.lowC hj v₁) := by
    have h1 : min (R.cut (R.lowC hj v₁)) (S.st.v (R.capC hj)) = min S.b (S.st.v (R.capC hj)) := by
      rw [min_eq_left hHB.le, hhigh, hB₀]
    exact eq_of_capAgree_of_lt h1 hHB
  refine ⟨hb, ?_, by rw [S.st.capField_of_present hj, hb]; exact hHB⟩
  rw [hb, S.st.nonTopMax_lt_iff (bot_le.trans_lt hsep.2)]
  intro d hd
  rw [S.st.sourceProfile_req_of_present d ((R.gradeP_lt_N d).le.trans hj)]
  have hF₁ : R.sel (R.lowC hj v₁) d < R.cut (R.lowC hj v₁) :=
    (sel_le_selMax _ hd).trans_lt hsep.2
  have hF₀ : R.sel (R.lowC hj S.st.v) d = R.sel (R.lowC hj v₁) d :=
    eq_of_capAgree_of_lt (hselγ d) (hF₁.trans hBγ)
  have h : min (S.st.u (reqCell d ((R.gradeP_lt_N d).le.trans hj))) (R.cut (R.lowC hj S.st.v)) =
      R.sel (R.lowC hj S.st.v) d := hrel (reqCell d ((R.gradeP_lt_N d).le.trans hj))
  rw [hB₀, hF₀] at h
  have hu : S.st.u (reqCell d ((R.gradeP_lt_N d).le.trans hj)) = R.sel (R.lowC hj v₁) d :=
    eq_of_capAgree_of_lt (x := R.sel (R.lowC hj v₁) d) (by rw [min_eq_left hF₁.le]; exact h.symm)
      hF₁
  rw [hu]; exact hF₁

/-! ## HIGH after clipping -/

/-- **HIGH after clipping** (audit16 §4, request prescribed): with the stored cutoff `b ∧ γ` and a
private section agreeing with the old one below `γ`, clipping the coordinates of grade at least
`N` at `γ` satisfies HIGH. -/
theorem LowRef.high_clip {j : ℕ} (hj : N ≤ j) {S : R.TState j} (hS : L.TAdmissible S)
    (hg : S.st.gate ≠ ⊥) {γ : ExtOrd} (hγN : SelfVis N γ)
    {v₀ : C.scheme.below (effC J j) → ExtOrd} (hcap₀ : ∀ d, min (v₀ d) γ = min (S.st.v d) γ) :
    min (min S.b γ) (clip (N := N) γ v₀ (R.capC hj)) = R.cut (R.lowC hj (clip (N := N) γ v₀)) := by
  have hcap' : R.lowC hj (clip (N := N) γ v₀) R.capL = min (R.lowC hj v₀ R.capL) γ :=
    R.clip_cap hj γ v₀
  have href' := R.clip_ref hj γ v₀
  rw [R.cut_clip hcap' href']
  have hV₀γ : (fun e => min (R.lowC hj v₀ e) γ) = fun e => min (R.lowC hj S.st.v e) γ :=
    funext fun e => hcap₀ _
  have hcutγ : min (R.cut (R.lowC hj v₀)) γ = min (R.cut (R.lowC hj S.st.v)) γ := by
    rw [← R.cut_min hγN, ← R.cut_min hγN, hV₀γ]
  have hc : clip (N := N) γ v₀ (R.capC hj) = min (v₀ (R.capC hj)) γ := hcap'
  rw [hcutγ, ← hS.high hj hg, hc, hcap₀ (R.capC hj), min_min_min_comm, min_self]

/-- Clipping at `γ` leaves the frontier unchanged (the owner and the low source have grade below
`N`). -/
theorem LowRef.eC_clip {j : ℕ} (hjK : K ≤ j) (γ : ExtOrd) (v : C.scheme.below (effC J j) → ExtOrd) :
    L.eC hjK (clip (N := N) γ v) = L.eC hjK v :=
  L.e_congr (clip_of_lt γ v (d := L.cC hjK) (by
      change C.scheme.grade L.c < N; rw [L.c_grade]; exact L.K_lt_N))
    (clip_of_lt γ v (d := L.rC hjK) ((L.grade_dom L.r).trans_lt L.K_lt_N))

/-! ## The private fibre at and above `N` -/

/-- **The private fibre at and above `N`** (audit16 §4, note §5.1): every still-future field, the
gate and every shadow retained literally; the stored cutoff repaired to `highCutoff`; the request
tops raised by exact old-face restoration from the lawful selector section when the new floor
exceeds the cap. -/
theorem LowRef.exists_private_lift_aboveN {j : ℕ} (hj : N ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    (hbot : γ ≠ ⊥) (hagree : ∀ d, min (v₁ d) γ = min (S.st.v d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.v = v₁ ∧
      (∀ d, min (S₁.st.u d) γ = min (S.st.u d) γ) ∧ min S₁.b γ = min S.b γ ∧
      S₁.st.gate = S.st.gate ∧ S₁.st.shadowP = S.st.shadowP ∧ S₁.st.shadowC = S.st.shadowC := by
  have hjK : K ≤ j := L.K_lt_N.le.trans hj
  have hγN : SelfVis N γ := R.selfVis_N_of_effC hj hγ
  have hγK : SelfVis K γ := hγN.mono L.K_lt_N.le
  have hpat := bottom_pattern_of_cap_agreement hbot hagree
  obtain ⟨st₁, hst₁, hv, hu, -, hlit⟩ := R.exists_private_lift hS.adm hv₁ hγ hagree
  obtain ⟨hg₁, hP, hC⟩ := hlit hbot
  by_cases hg : S.st.gate = ⊥
  · exact ⟨⟨st₁, S.b⟩, L.tadmissible_of_gate_bot hst₁ (hg₁.trans hg) hS.b_vis hS.b_visK, hv, hu,
      rfl, hg₁, hP, hC⟩
  by_cases hc : S.st.v (R.capC hj) = ⊥
  · have hc₁ : st₁.v (R.capC hj) = ⊥ := by rw [hv]; exact (hpat _).mpr hc
    exact ⟨⟨st₁, S.b⟩, L.tadmissible_of_cap_bot hj hst₁ hc₁ hS.b_vis hS.b_visK, hv, hu, rfl, hg₁,
      hP, hC⟩
  -- the active case
  have hhigh := hS.high hj hg
  have hrel₀ := hS.adm.relation hj hg hc
  have hA₀ := Admissible.active R hS.adm hj hg hc
  have hA₁ : R.Active (R.lowC hj v₁) :=
    ⟨R.lowC_respects hj hv₁, fun h => hc ((hpat _).mp h),
      fun i h => hA₀.ref_pos i ((hpat _).mp h), fun a ha => (hpat _).mpr (hA₀.face_bot a ha)⟩
  have hVγ : (fun d => min (R.lowC hj v₁ d) γ) = fun d => min (R.lowC hj S.st.v d) γ :=
    funext fun d => hagree _
  have hcutγ : min (R.cut (R.lowC hj v₁)) γ = min (R.cut (R.lowC hj S.st.v)) γ := by
    rw [← R.cut_min hγN, ← R.cut_min hγN, hVγ]
  have hselγ : ∀ e, min (R.sel (R.lowC hj v₁) e) γ = min (R.sel (R.lowC hj S.st.v) e) γ := by
    intro e
    rw [← R.sel_min hγN, ← R.sel_min hγN, hVγ]
  have hHγ : min (v₁ (R.capC hj)) γ = min (S.st.v (R.capC hj)) γ := hagree _
  have hB₁H₁ : R.cut (R.lowC hj v₁) ≤ v₁ (R.capC hj) := R.cut_le_cap _
  have hB₁vis : SelfVis K (R.cut (R.lowC hj v₁)) :=
    (R.selfVis_cut (Active.selfVis_cap R hA₁)).mono L.K_lt_N.le
  have hH₁vis : SelfVis K (v₁ (R.capC hj)) := (Active.selfVis_cap R hA₁).mono L.K_lt_N.le
  set b₁ := highCutoff S.b (R.cut (R.lowC hj v₁)) (v₁ (R.capC hj)) γ with hb₁def
  have hb₁vis : SelfVis K b₁ := highCutoff_selfVis (hS.b_visK hjK) hB₁vis hH₁vis hγK
  have hb₁min : min b₁ γ = min S.b γ := highCutoff_min_cap hhigh hB₁H₁ hcutγ hHγ
  have hb₁H : min b₁ (v₁ (R.capC hj)) = R.cut (R.lowC hj v₁) := highCutoff_min_H hB₁H₁
  have hhigh₁ : ∀ (st : R.State j), st.v = v₁ → ∀ (hj₀ : N ≤ j), st.gate ≠ ⊥ →
      min b₁ (st.v (R.capC hj₀)) = R.cut (R.lowC hj₀ st.v) := by
    intro st hst _ _
    rw [hst]; exact hb₁H
  have hcap₁ : st₁.v (R.capC hj) ≠ ⊥ := by rw [hv]; exact hA₁.cap_pos
  by_cases hsep : Sep (R := R) hj v₁
  · obtain ⟨hlt, hsmax⟩ := hsep
    have hb₁B : b₁ = R.cut (R.lowC hj v₁) := highCutoff_of_lt hlt
    have hfloor : min (max (R.cut (R.lowC hj v₁)) (L.eC hjK v₁)) γ =
        min (max S.b (L.eC hjK S.st.v)) γ :=
      floor_min (by rw [← hb₁min, hb₁B]) (L.eC_agree hjK hγK hagree)
    have hB₁pos : ⊥ < R.cut (R.lowC hj v₁) := bot_le.trans_lt hsmax
    have hold : R.cut (R.lowC hj v₁) < γ → S.st.nonTopMax < S.b ∧ S.b < S.st.capField :=
      fun h => (L.old_active_of_sep hj hS hg hc hγN hagree ⟨hlt, hsmax⟩ h).2
    -- when the floor exceeds the cap, every old top reaches the cap
    have htopγ : γ < max (R.cut (R.lowC hj v₁)) (L.eC hjK v₁) →
        ∀ d : P.scheme.below (effP nP j), R.p d.1 = ⊤ → γ ≤ S.st.u d := by
      intro hη d hd
      by_cases hBγ : R.cut (R.lowC hj v₁) < γ
      · obtain ⟨hm₀, hbH₀⟩ := hold hBγ
        have hlow₀ := hS.low hjK hg hm₀ hbH₀ d.1 hd
        have hγfloor : γ ≤ max S.b (L.eC hjK S.st.v) := by
          rw [min_eq_right hη.le] at hfloor
          exact min_eq_right_iff.mp hfloor.symm
        exact hγfloor.trans hlow₀
      · have h := hrel₀ d
        rw [R.sel_of_top hd] at h
        have hB₀ : R.cut (R.lowC hj S.st.v) ≤ S.st.u d := min_eq_right_iff.mp h
        have hγB₀ : γ ≤ R.cut (R.lowC hj S.st.v) := by
          have h2 : min (R.cut (R.lowC hj S.st.v)) γ = γ := by
            rw [← hcutγ, min_eq_right (not_lt.mp hBγ)]
          exact min_eq_right_iff.mp h2
        exact hγB₀.trans hB₀
    by_cases hη : γ < max (R.cut (R.lowC hj v₁)) (L.eC hjK v₁)
    · -- the floor exceeds the cap: retarget the tops of the selector section
      have hF₁ : RespectsSemanticsBelow P.rows (effP nP j)
          (fun d : P.scheme.below (effP nP j) => R.sel (R.lowC hj v₁) d.1) :=
        (Active.sel_respects R hA₁).toBelow _
      have hRD : RetargetData (R := R) (K := K)
          (fun d : P.scheme.below (effP nP j) => R.sel (R.lowC hj v₁) d.1)
          (R.cut (R.lowC hj v₁)) (max (R.cut (R.lowC hj v₁)) (L.eC hjK v₁)) :=
        ⟨hF₁, hB₁vis, hB₁pos, fun d hd => (sel_le_selMax _ hd).trans_lt hsmax,
          fun d hd => (R.sel_of_top hd).symm.le,
          TopSupport.selfVis_max_of hB₁vis (L.eC_selfVis hjK hv₁), le_max_left _ _⟩
      have hface₁ : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
          R.sel (R.lowC hj v₁) a.1 = min (v₁ (R.privFace a h)) (R.cut (R.lowC hj v₁)) :=
        fun a _ => Active.sel_face R hA₁ a
      obtain ⟨u', hu', hnon', htop', hface'⟩ := exists_retarget_restore L hjK hRD hv₁
        (fun a h ha => by
          have hlt' : R.sel (R.lowC hj v₁) a.1 < R.cut (R.lowC hj v₁) :=
            (sel_le_selMax _ ha).trans_lt hsmax
          have h1 : min (R.sel (R.lowC hj v₁) a.1) (R.cut (R.lowC hj v₁)) =
              min (v₁ (R.privFace a h)) (R.cut (R.lowC hj v₁)) := by
            rw [min_eq_left (R.sel_le_cut _ _), hface₁ a h]
          exact eq_of_capAgree_of_lt h1 hlt')
        (fun a h ha => by
          have h1 := hface₁ a h
          rw [R.sel_of_top ha] at h1
          exact max_le (min_eq_right_iff.mp h1.symm) (L.eC_le_top hjK hv₁ a ha))
      have hcap₂ : ∀ d, min (u' d) γ = min (S.st.u d) γ := by
        intro d
        by_cases hd : R.p d.1 = ⊤
        · rw [min_eq_right ((htop' d hd).trans' hη.le), min_eq_right (htopγ hη d hd)]
        · rw [hnon' d hd]
          by_cases hF : R.sel (R.lowC hj v₁) d.1 < γ
          · have hF₀ : R.sel (R.lowC hj S.st.v) d.1 = R.sel (R.lowC hj v₁) d.1 :=
              eq_of_capAgree_of_lt (hselγ d.1) hF
            have h := hrel₀ d
            rw [hF₀] at h
            by_cases hB₀γ : γ ≤ R.cut (R.lowC hj S.st.v)
            · rw [← h, min_assoc, min_eq_right hB₀γ]
            · have hB₀γ' : R.cut (R.lowC hj S.st.v) < γ := not_le.mp hB₀γ
              have hB₁B₀ : R.cut (R.lowC hj v₁) = R.cut (R.lowC hj S.st.v) :=
                eq_of_capAgree_of_lt hcutγ.symm hB₀γ'
              have hlt' : R.sel (R.lowC hj v₁) d.1 < R.cut (R.lowC hj S.st.v) :=
                hB₁B₀ ▸ ((sel_le_selMax _ hd).trans_lt hsmax)
              have hu : S.st.u d = R.sel (R.lowC hj v₁) d.1 :=
                eq_of_capAgree_of_lt (x := R.sel (R.lowC hj v₁) d.1)
                  (by rw [min_eq_left hlt'.le]; exact h.symm) hlt'
              rw [hu]
          · have hγF : γ ≤ R.sel (R.lowC hj v₁) d.1 := not_lt.mp hF
            have h2 : min (R.sel (R.lowC hj S.st.v) d.1) γ = γ := by
              rw [← hselγ d.1, min_eq_right hγF]
            have hγF₀ : γ ≤ R.sel (R.lowC hj S.st.v) d.1 := min_eq_right_iff.mp h2
            have h := hrel₀ d
            have hγu : γ ≤ S.st.u d := hγF₀.trans (h ▸ min_le_left _ _)
            rw [min_eq_right hγF, min_eq_right hγu]
      have hrel₂ : ∀ (hj₀ : N ≤ j), S.st.gate ≠ ⊥ → v₁ (R.capC hj₀) ≠ ⊥ →
          ∀ d : P.scheme.below (effP nP j),
            min (u' d) (R.cut (R.lowC hj₀ v₁)) = R.sel (R.lowC hj₀ v₁) d.1 := by
        intro _ _ _ d
        by_cases hd : R.p d.1 = ⊤
        · rw [R.sel_of_top hd]; exact min_eq_right ((le_max_left _ _).trans (htop' d hd))
        · rw [hnon' d hd]; exact min_eq_left (R.sel_le_cut _ _)
      have hadm₂ : R.Admissible ⟨u', v₁, S.st.gate, S.st.shadowP, S.st.shadowC⟩ :=
        R.admissible_persist hS.adm hbot hu' hv₁ hcap₂ hagree hface' hrel₂
      refine ⟨⟨⟨u', v₁, S.st.gate, S.st.shadowP, S.st.shadowC⟩, b₁⟩,
        ⟨hadm₂, hb₁vis.mono L.K_pos, fun _ => hb₁vis, ?_, hhigh₁ _ rfl⟩, rfl, hcap₂, hb₁min, rfl,
        rfl, rfl⟩
      intro _ _ _ _ t ht
      change max b₁ (L.eC _ v₁) ≤ u' (reqCell t _)
      rw [hb₁B]; exact htop' _ ht
    · -- the floor is at most the cap: the receiving lift with the repaired cutoff
      refine ⟨⟨st₁, b₁⟩, ⟨hst₁, hb₁vis.mono L.K_pos, fun _ => hb₁vis, ?_, hhigh₁ st₁ hv⟩, hv, hu,
        hb₁min, hg₁, hP, hC⟩
      intro hjK' hg₂ _ _ t ht
      have hrel₁ := hst₁.relation hj hg₂ hcap₁
      change max b₁ (L.eC hjK' st₁.v) ≤ st₁.u (reqCell t _)
      rw [hv, hb₁B]
      have hηγ : max (R.cut (R.lowC hj v₁)) (L.eC hjK v₁) ≤ γ := not_lt.mp hη
      by_cases hBγ : R.cut (R.lowC hj v₁) < γ
      · obtain ⟨hm₀, hbH₀⟩ := hold hBγ
        have hlow₀ := hS.low hjK hg hm₀ hbH₀ t ht
        calc max (R.cut (R.lowC hj v₁)) (L.eC hjK' v₁)
            = min (max (R.cut (R.lowC hj v₁)) (L.eC hjK v₁)) γ := (min_eq_left hηγ).symm
          _ = min (max S.b (L.eC hjK S.st.v)) γ := hfloor
          _ ≤ min (S.st.u (reqCell t ((L.top_grade t ht).trans hjK))) γ :=
              min_le_min_right _ hlow₀
          _ = min (st₁.u (reqCell t ((L.top_grade t ht).trans hjK))) γ := (hu _).symm
          _ ≤ st₁.u (reqCell t _) := min_le_left _ _
      · have hηB : max (R.cut (R.lowC hj v₁)) (L.eC hjK' v₁) = R.cut (R.lowC hj v₁) :=
          le_antisymm (hηγ.trans (not_lt.mp hBγ)) (le_max_left _ _)
        rw [hηB]
        have h : min (st₁.u (reqCell t ((L.top_grade t ht).trans hjK))) (R.cut (R.lowC hj st₁.v)) =
            R.sel (R.lowC hj st₁.v) t := hrel₁ (reqCell t ((L.top_grade t ht).trans hjK))
        rw [hv, R.sel_of_top ht] at h
        exact min_eq_right_iff.mp h
  · -- no separation: the receiving lift with the repaired cutoff; LOW cannot activate
    refine ⟨⟨st₁, b₁⟩, ⟨hst₁, hb₁vis.mono L.K_pos, fun _ => hb₁vis, ?_, hhigh₁ st₁ hv⟩, hv, hu,
      hb₁min, hg₁, hP, hC⟩
    intro _ hg₂ hm hH t ht
    exfalso
    have hrel₁ := hst₁.relation hj hg₂ hcap₁
    apply hsep
    have hsep' := sep_of_low (R := R) hj (st := st₁) (b₁ := b₁) hrel₁ hm hH (fun hlt => by
      rw [hv] at hlt ⊢; exact (highCutoff_lt hlt).2)
    rw [hv] at hsep'; exact hsep'

/-! ## The request fibre at and above `N` -/

/-- **The request fibre at and above `N`** (audit16 §4, note §5.2): the face installed in old `C`
at `γ`, every current private grade at least `N` clipped at `γ`, the stored cutoff `b ∧ γ`; HIGH
by selector naturality; the frontier released exactly to the cap, then reclipped, when it exceeds
the cap under an active LOW condition. -/
theorem LowRef.exists_request_lift_aboveN {j : ℕ} (hj : N ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    (hbot : γ ≠ ⊥) (hagree : ∀ d, min (u₁ d) γ = min (S.st.u d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.u = u₁ ∧
      (∀ d, min (S₁.st.v d) γ = min (S.st.v d) γ) ∧ min S₁.b γ = min S.b γ ∧
      S₁.st.gate = S.st.gate ∧ S₁.st.shadowP = S.st.shadowP ∧ S₁.st.shadowC = S.st.shadowC := by
  have hjK : K ≤ j := L.K_lt_N.le.trans hj
  have hγN : SelfVis N γ := R.selfVis_N_of_effC hj hγ
  have hγK : SelfVis K γ := hγN.mono L.K_lt_N.le
  have hcompat : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
      min (S.st.v (R.privFace a h)) γ = min (u₁ (R.reqFace a h)) γ := by
    intro a h
    rw [← hS.adm.face a h]
    exact (hagree _).symm
  obtain ⟨v₀, hv₀, hcap₀, hface₀⟩ := R.exists_installC hS.adm.v_respects hu₁ hγ hcompat
  obtain ⟨hadm₁, hclip⟩ := R.admissible_clip hS.adm hu₁ hγ hagree hbot hv₀ hcap₀ hface₀
  by_cases hg : S.st.gate = ⊥
  · exact ⟨⟨⟨u₁, clip (N := N) γ v₀, S.st.gate, S.st.shadowP, S.st.shadowC⟩, S.b⟩,
      L.tadmissible_of_gate_bot hadm₁ hg hS.b_vis hS.b_visK, rfl, hclip, rfl, rfl, rfl, rfl⟩
  by_cases hc : S.st.v (R.capC hj) = ⊥
  · have hc₁ : clip (N := N) γ v₀ (R.capC hj) = ⊥ := by
      have h := hclip (R.capC hj)
      rw [hc, min_bot_left] at h
      exact (min_eq_bot.mp h).resolve_right hbot
    exact ⟨⟨⟨u₁, clip (N := N) γ v₀, S.st.gate, S.st.shadowP, S.st.shadowC⟩, S.b⟩,
      L.tadmissible_of_cap_bot hj hadm₁ hc₁ hS.b_vis hS.b_visK, rfl, hclip, rfl, rfl, rfl, rfl⟩
  -- the active case
  have hb₁vis : SelfVis K (min S.b γ) := selfVis_min (hS.b_visK hjK) hγK
  have hb₁min : min (min S.b γ) γ = min S.b γ := by rw [min_assoc, min_self]
  -- the activation analysis for any clipped state
  have hlowcore : ∀ (v : C.scheme.below (effC J j) → ExtOrd),
      (∀ d, min (v d) γ = min (S.st.v d) γ) → ∀ st : R.State j, st.u = u₁ →
      st.v = clip (N := N) γ v → st.shadowP = S.st.shadowP →
      st.nonTopMax < min S.b γ → min S.b γ < st.capField →
      S.b < γ ∧ S.st.nonTopMax < S.b ∧ S.b < S.st.capField := by
    intro v hcapv st hstu hstv hstP hm hH
    rw [st.capField_of_present hj, hstv] at hH
    have h1 : clip (N := N) γ v (R.capC hj) = min (v (R.capC hj)) γ := R.clip_cap hj γ v
    rw [h1] at hH
    have hbγ : S.b < γ := by
      by_contra hle
      rw [min_eq_right (not_lt.mp hle)] at hH
      exact absurd (hH.trans_le (min_le_right _ _)) (lt_irrefl _)
    have hb₁ : min S.b γ = S.b := min_eq_left hbγ.le
    rw [hb₁] at hm hH
    refine ⟨hbγ, ?_, ?_⟩
    · have hpin : ∀ d, R.p d.1 ≠ ⊤ → st.u d = S.st.u d :=
        State.pin_of_nonTopMax_lt (st := S.st) (st₁ := st) (by rw [hstu]; exact hagree) hm hbγ.le
      rw [← State.nonTopMax_eq_of_pinned hstP hpin]; exact hm
    · rw [S.st.capField_of_present hj]
      rw [hcapv] at hH
      exact hH.trans_le (min_le_left _ _)
  set st₂ : R.State j := ⟨u₁, clip (N := N) γ v₀, S.st.gate, S.st.shadowP, S.st.shadowC⟩
    with hst₂
  by_cases hact : γ < L.eC hjK (clip (N := N) γ v₀) ∧ st₂.nonTopMax < min S.b γ ∧
      min S.b γ < st₂.capField
  · -- release the frontier exactly to the cap, then reclip
    obtain ⟨he, hm, hH⟩ := hact
    obtain ⟨hbγ, -, -⟩ := hlowcore v₀ hcap₀ st₂ rfl rfl rfl hm hH
    have hshield : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
        R.p a.1 ≠ ⊤ → clip (N := N) γ v₀ (R.privFace a h) < γ := by
      intro a h ha
      have h1 : u₁ (R.reqFace a h) = clip (N := N) γ v₀ (R.privFace a h) := hadm₁.face a h
      rw [← h1]
      exact ((st₂.u_le_nonTopMax _ ha).trans_lt hm).trans_le (min_le_right _ _)
    obtain ⟨v', hv', hface', hcap', -, -, he'⟩ :=
      L.exists_release hjK (clip_respects hγ hv₀) hγ hbot he hshield
    have hcap'' : ∀ d, min (v' d) γ = min (S.st.v d) γ := fun d => (hcap' d).trans (hclip d)
    have hface'' : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
        u₁ (R.reqFace a h) = v' (R.privFace a h) :=
      fun a h => (hadm₁.face a h).trans (hface' a h).symm
    obtain ⟨hadm₃, hclip₃⟩ := R.admissible_clip hS.adm hu₁ hγ hagree hbot hv' hcap'' hface''
    refine ⟨⟨⟨u₁, clip (N := N) γ v', S.st.gate, S.st.shadowP, S.st.shadowC⟩, min S.b γ⟩,
      ⟨hadm₃, hb₁vis.mono L.K_pos, fun _ => hb₁vis, ?_,
        fun _ _ => L.high_clip hj hS hg hγN hcap''⟩, rfl, hclip₃, hb₁min, rfl,
      rfl, rfl⟩
    intro hjK' _ hm₃ hH₃ t ht
    obtain ⟨hbγ', hm₀, hbH₀⟩ := hlowcore v' hcap''
      (⟨u₁, clip (N := N) γ v', S.st.gate, S.st.shadowP, S.st.shadowC⟩ : R.State j) rfl rfl rfl
      hm₃ hH₃
    have hlow₀ := hS.low hjK hg hm₀ hbH₀ t ht
    change max (min S.b γ) (L.eC hjK' (clip (N := N) γ v')) ≤ u₁ (reqCell t _)
    rw [L.eC_clip, he', min_eq_left hbγ'.le, max_eq_right hbγ'.le]
    have hfloor : min (max (min S.b γ) (L.eC hjK (clip (N := N) γ v₀))) γ =
        min (max S.b (L.eC hjK S.st.v)) γ :=
      floor_min hb₁min (L.eC_agree hjK hγK hclip)
    have hγfloor : γ ≤ max S.b (L.eC hjK S.st.v) := by
      rw [min_eq_right (he.le.trans (le_max_right _ _))] at hfloor
      exact min_eq_right_iff.mp hfloor.symm
    exact le_of_capAgree_of_le (hagree _).symm (hγfloor.trans hlow₀)
  · -- the clipped state with the cutoff `b ∧ γ`
    refine ⟨⟨st₂, min S.b γ⟩, ⟨hadm₁, hb₁vis.mono L.K_pos, fun _ => hb₁vis, ?_,
      fun _ _ => L.high_clip hj hS hg hγN hcap₀⟩, rfl,
      hclip, hb₁min, rfl, rfl, rfl⟩
    intro hjK' _ hm hH t ht
    obtain ⟨hbγ, hm₀, hbH₀⟩ := hlowcore v₀ hcap₀ st₂ rfl rfl rfl hm hH
    have hlow₀ := hS.low hjK hg hm₀ hbH₀ t ht
    have he : ¬ γ < L.eC hjK (clip (N := N) γ v₀) := fun h => hact ⟨h, hm, hH⟩
    have hfloor : min (max (min S.b γ) (L.eC hjK (clip (N := N) γ v₀))) γ =
        min (max S.b (L.eC hjK S.st.v)) γ :=
      floor_min hb₁min (L.eC_agree hjK hγK hclip)
    change max (min S.b γ) (L.eC hjK' (clip (N := N) γ v₀)) ≤ u₁ (reqCell t _)
    calc max (min S.b γ) (L.eC hjK' (clip (N := N) γ v₀))
        = min (max (min S.b γ) (L.eC hjK (clip (N := N) γ v₀))) γ :=
          (min_eq_left (max_le (min_le_right _ _) (not_lt.mp he))).symm
      _ = min (max S.b (L.eC hjK S.st.v)) γ := hfloor
      _ ≤ min (S.st.u (reqCell t ((L.top_grade t ht).trans hjK))) γ :=
          min_le_min_right _ hlow₀
      _ = min (u₁ (reqCell t ((L.top_grade t ht).trans hjK))) γ := (hagree _).symm
      _ ≤ u₁ (reqCell t _) := min_le_left _ _

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CappedDonorLowHighFibres
section _Consolidated_003

/-! # The two-threshold same-grade fibres at every cutoff (audit16 §1; note §11 (5))

The all-grade statements of both same-grade fibres of the two-threshold family
(`LowRef.exists_private_lift`, `LowRef.exists_request_lift`): for an admissible two-threshold
state and a lawful current prescription on one original face agreeing with the state below a
permissible cap `γ`, there is an admissible state with that prescription literally, every
coordinate of the other section retained below `γ`, the cap receipts of the gate and of every
persistent field, the cap receipt of the stored cutoff, and — at a positive cap — the gate and
every shadow (every still-future field) retained **literally**.  The cases: below `K`, at bottom
cap, between `K` and `N`, and at or above `N`.

On **source profiles** (`Synchronized`), resynchronization preserves two-threshold admissibility
(`TAdmissible.resync`: the source vector, hence the non-top maximum and the cap field, is
unchanged), and both fibres carry complete cap receipts for every persistent field
(`exists_private_lift_sync`, `exists_request_lift_sync`).

This is a theorem about complete source states with one prescribed original face, not about
simultaneous exact prescriptions on two original faces or arbitrary physical histories; the
conversion of the complete field receipts into controller/node/guard receipts of a constructed
physical scheme is the separate prefix/row obligation, not asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

namespace CappedDonor

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C} {K : ℕ} (L : R.LowRef K)

/-! ## Both fibres at every cutoff -/

/-- **The private fibre** (all cutoffs). -/
theorem LowRef.exists_private_lift {j : ℕ} {S : R.TState j} (hS : L.TAdmissible S)
    {v₁ : C.scheme.below (effC J j) → ExtOrd} (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁)
    {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (v₁ d) γ = min (S.st.v d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.v = v₁ ∧
      (∀ d, min (S₁.st.u d) γ = min (S.st.u d) γ) ∧ R.CapReceipts γ S.st S₁.st ∧
      min S₁.b γ = min S.b γ ∧
      (γ ≠ ⊥ → S₁.st.gate = S.st.gate ∧ S₁.st.shadowP = S.st.shadowP ∧
        S₁.st.shadowC = S.st.shadowC) := by
  by_cases hbot : γ = ⊥
  · subst hbot
    obtain ⟨S₁, hS₁, hv, -⟩ := L.exists_private_lift_bot hS hv₁
    exact ⟨S₁, hS₁, hv, fun _ => by rw [min_bot_right, min_bot_right], R.capReceipts_bot _ _,
      by rw [min_bot_right, min_bot_right], fun h => absurd rfl h⟩
  by_cases hjK : j < K
  · exact L.exists_private_lift_lt_K hjK hS hv₁ hγ hagree
  by_cases hjN : j < N
  · obtain ⟨S₁, hS₁, hv, hu, hb, hg, hP, hC⟩ :=
      L.exists_private_lift_belowN (not_lt.mp hjK) hjN hS hv₁ hγ hbot hagree
    exact ⟨S₁, hS₁, hv, hu, R.capReceipts_of_eq γ hg hP hC, hb, fun _ => ⟨hg, hP, hC⟩⟩
  · obtain ⟨S₁, hS₁, hv, hu, hb, hg, hP, hC⟩ :=
      L.exists_private_lift_aboveN (not_lt.mp hjN) hS hv₁ hγ hbot hagree
    exact ⟨S₁, hS₁, hv, hu, R.capReceipts_of_eq γ hg hP hC, hb, fun _ => ⟨hg, hP, hC⟩⟩

/-- **The request fibre** (all cutoffs). -/
theorem LowRef.exists_request_lift {j : ℕ} {S : R.TState j} (hS : L.TAdmissible S)
    {u₁ : P.scheme.below (effP nP j) → ExtOrd} (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁)
    {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (u₁ d) γ = min (S.st.u d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.u = u₁ ∧
      (∀ d, min (S₁.st.v d) γ = min (S.st.v d) γ) ∧ R.CapReceipts γ S.st S₁.st ∧
      min S₁.b γ = min S.b γ ∧
      (γ ≠ ⊥ → S₁.st.gate = S.st.gate ∧ S₁.st.shadowP = S.st.shadowP ∧
        S₁.st.shadowC = S.st.shadowC) := by
  by_cases hbot : γ = ⊥
  · subst hbot
    obtain ⟨S₁, hS₁, hu, -⟩ := L.exists_request_lift_bot hS hu₁
    exact ⟨S₁, hS₁, hu, fun _ => by rw [min_bot_right, min_bot_right], R.capReceipts_bot _ _,
      by rw [min_bot_right, min_bot_right], fun h => absurd rfl h⟩
  by_cases hjK : j < K
  · exact L.exists_request_lift_lt_K hjK hS hu₁ hγ hagree
  by_cases hjN : j < N
  · obtain ⟨S₁, hS₁, hu, hv, hb, hg, hP, hC⟩ :=
      L.exists_request_lift_belowN (not_lt.mp hjK) hjN hS hu₁ hγ hbot hagree
    exact ⟨S₁, hS₁, hu, hv, R.capReceipts_of_eq γ hg hP hC, hb, fun _ => ⟨hg, hP, hC⟩⟩
  · obtain ⟨S₁, hS₁, hu, hv, hb, hg, hP, hC⟩ :=
      L.exists_request_lift_aboveN (not_lt.mp hjN) hS hu₁ hγ hbot hagree
    exact ⟨S₁, hS₁, hu, hv, R.capReceipts_of_eq γ hg hP hC, hb, fun _ => ⟨hg, hP, hC⟩⟩

/-! ## Source profiles -/

/-- The source vector is unchanged by resynchronization. -/
theorem sourceProfile_resync {j : ℕ} (st : R.State j) :
    (resync st).sourceProfile = st.sourceProfile := by
  funext f
  by_cases h : f.grade ≤ j
  · rw [State.sourceProfile_of_present _ h, State.sourceProfile_of_present _ h]
    cases f <;> rfl
  · rw [State.sourceProfile_of_future _ h, State.sourceProfile_of_future _ h]
    cases f with
    | req d => exact resync_shadowP_of_future st h
    | priv d => exact resync_shadowC_of_future st h
    | gate => rfl

theorem nonTopMax_resync {j : ℕ} (st : R.State j) : (resync st).nonTopMax = st.nonTopMax := by
  unfold State.nonTopMax; rw [sourceProfile_resync]

theorem capField_resync {j : ℕ} (st : R.State j) : (resync st).capField = st.capField := by
  unfold State.capField; rw [sourceProfile_resync]

/-- Resynchronization preserves two-threshold admissibility. -/
theorem LowRef.TAdmissible.resync {j : ℕ} {S : R.TState j} (hS : L.TAdmissible S) :
    L.TAdmissible ⟨resync S.st, S.b⟩ where
  adm := hS.adm.resync
  b_vis := hS.b_vis
  b_visK := hS.b_visK
  low hj hg hm hH := by
    rw [nonTopMax_resync] at hm
    rw [capField_resync] at hH
    exact hS.low hj hg hm hH
  high := hS.high

/-- **The private fibre on source profiles**: admissible, synchronized, with complete cap
receipts for every persistent field and for the stored cutoff. -/
theorem LowRef.exists_private_lift_sync {j : ℕ} {S : R.TState j} (hS : L.TAdmissible S)
    (hs : Synchronized S.st) {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (v₁ d) γ = min (S.st.v d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ Synchronized S₁.st ∧ S₁.st.v = v₁ ∧
      (∀ d, min (S₁.st.u d) γ = min (S.st.u d) γ) ∧ R.CapReceipts γ S.st S₁.st ∧
      min S₁.b γ = min S.b γ := by
  obtain ⟨S₁, hS₁, hv, hu, hrec, hb, -⟩ := L.exists_private_lift hS hv₁ hγ hagree
  refine ⟨⟨resync S₁.st, S₁.b⟩, hS₁.resync, resync_synchronized hS₁.adm, hv, hu, ?_, hb⟩
  exact resync_capReceipts (R := R) hs hγ hu (fun d => by rw [hv]; exact hagree d) hrec

/-- **The request fibre on source profiles**. -/
theorem LowRef.exists_request_lift_sync {j : ℕ} {S : R.TState j} (hS : L.TAdmissible S)
    (hs : Synchronized S.st) {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (u₁ d) γ = min (S.st.u d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ Synchronized S₁.st ∧ S₁.st.u = u₁ ∧
      (∀ d, min (S₁.st.v d) γ = min (S.st.v d) γ) ∧ R.CapReceipts γ S.st S₁.st ∧
      min S₁.b γ = min S.b γ := by
  obtain ⟨S₁, hS₁, hu, hv, hrec, hb, -⟩ := L.exists_request_lift hS hu₁ hγ hagree
  refine ⟨⟨resync S₁.st, S₁.b⟩, hS₁.resync, resync_synchronized hS₁.adm, hu, hv, ?_, hb⟩
  exact resync_capReceipts (R := R) hs hγ (fun d => by rw [hu]; exact hagree d) hv hrec

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CappedDonorLowHighNormalization
section _Consolidated_004

/-! # Current-grade normalization and the terminal-block decoding of the two-threshold family
(audit16 §5; note §7, §11 (1), (6))

**Closure under current-grade maps** (`TAdmissible.map`): every bottom-reflecting normalized
witness through the grades currently present (and grade one) preserves two-threshold
admissibility.  LOW transports because a strict *output* antecedent reflects through a monotone
map to a strict source antecedent (`lt_of_map_lt`), the non-top maximum and the cap field commute
with the map (`nonTopMax_map`, `capField_map`), and the frontier commutes once the map commutes
with replacement through `K` (`eC_map`); HIGH transports through `cut_map`.  No commutation
through the private arity is needed.

**Canonical normalization on the complete inventory** (`TField`, `TState.profile`,
`normalizeT`): the paired point/orbit encoder built from the values of the **complete** source
vector — every receiving field *and the stored cutoff* — applied to every field.  It preserves
admissibility (`normalizeT_tadmissible`) and synchronization, yields coded (`normalizeT_coded`,
block bound `2·|TField|`) and `j`-short (`normalizeT_short`) values with literal top and bottom
preserved, and has relative prefix preservation (`normalizeT_prefix`).  Both same-grade fibres on
source profiles compose with it (`exists_private_lift_normalized`,
`exists_request_lift_normalized`).

**The supported decoding contract with terminal-block top** (`exists_terminal_decoding`): for
any admissible state, choose a fresh limit block floor `λ` above every proper value of the source
vector and above a prescribed prefix cut, and `β = λ + j`; capping at `β` (`capWitness`, a
bottom-reflecting witness through `j`) gives an admissible **proper** state with the same prefix
below the cut; the reviewer's right-filled decoder reads its normalization back exactly
(`decode_normalize`), and collapsing the **whole** terminal block and everything above to top
(`collapseBlock`, a bottom-reflecting witness through `j` because it acts on whole blocks:
`collapseBlock_witness`) recovers the original vector literally, tops included.  The composite
outgoing map is one normalized witness through `j` (`Witness.comp_of_bottom_reflecting`).  A
jump only at the endpoint `β` would not commute with replacement on the short strip below `β`;
whole-block collapse does.  Normalization itself does not retain a top-valued prescription
literally; the fibre retained it before coding and the decoder reads it back.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

/-! ## Order facts about limit block floors -/

/-- Below a limit block floor, replacement stays below it. -/
theorem evr_lt_of_lt_limit {l : Ordinal.{0}} (hl : limitPart l = l) {x : ExtOrd}
    (hx : x < ofOrd l) (k i : ℕ) : extVisibilityReplace x k i < ofOrd l := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [extVisibilityReplace_bot]; exact hx
  · exact absurd hx not_top_lt
  · rw [extVisibilityReplace_ofOrd]
    unfold visibilityReplace
    split_ifs with hf
    · unfold ordinalReplace
      rw [ofOrd_lt_ofOrd] at hx ⊢
      have h1 : limitPart α < limitPart l := by
        rw [hl]
        exact (limitPart_le α).trans_lt hx
      exact (((add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 i)).trans_le
        (limitPart_add_omega0_le h1)).trans_le hl.le
    · exact hx

/-- Above a limit block floor, replacement stays above it. -/
theorem le_evr_of_limit_le {l : Ordinal.{0}} (hl : limitPart l = l) {x : ExtOrd}
    (hx : ofOrd l ≤ x) (k i : ℕ) : ofOrd l ≤ extVisibilityReplace x k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · exact absurd hx (not_le.mpr (bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)))
  · rw [extVisibilityReplace_top]; exact le_top
  · rw [extVisibilityReplace_ofOrd]
    unfold visibilityReplace
    split_ifs with hf
    · unfold ordinalReplace
      rw [ofOrd_le_ofOrd] at hx ⊢
      have h1 : l ≤ limitPart α := by rw [← hl]; exact limitPart_mono hx
      exact h1.trans le_self_add
    · exact hx

/-! ## Two elementary witnesses -/

/-- Capping at a `j`-visible positive value is a bottom-reflecting witness through `j`. -/
theorem capWitness {j : ℕ} {β : ExtOrd} (hβ : SelfVis j β) (hβbot : β ≠ ⊥) :
    Witness (gTop j) (fun x => min x β) where
  anti := (witness_id j).anti
  vis := (witness_id j).vis
  bot := min_bot_left _
  mono := fun _ _ h => min_le_min_right _ h
  clause5 := by
    intro x kk hle i hi
    by_cases hkk : kk ≤ j
    · exact (evr_min_of_selfVis hβ hkk hi x).symm
    · rw [gTop_of_gt (not_le.mp hkk), le_bot_iff] at hle
      have hx : x = ⊥ := (min_eq_bot.mp hle).resolve_right hβbot
      rw [hx, extVisibilityReplace_bot, min_bot_left, extVisibilityReplace_bot]

theorem capWitness_reflects_bottom {β : ExtOrd} (hβbot : β ≠ ⊥) (x : ExtOrd)
    (h : min x β = ⊥) : x = ⊥ := (min_eq_bot.mp h).resolve_right hβbot

/-- Collapse a whole terminal block and everything above it to top. -/
noncomputable def collapseBlock (l : Ordinal.{0}) (x : ExtOrd) : ExtOrd :=
  if ofOrd l ≤ x then ⊤ else x

theorem collapseBlock_of_le {l : Ordinal.{0}} {x : ExtOrd} (h : ofOrd l ≤ x) :
    collapseBlock l x = ⊤ := by
  unfold collapseBlock; rw [ite_eq_left h]

theorem collapseBlock_of_lt {l : Ordinal.{0}} {x : ExtOrd} (h : x < ofOrd l) :
    collapseBlock l x = x := by
  unfold collapseBlock; rw [ite_eq_right (not_le.mpr h)]

theorem collapseBlock_reflects_bottom (l : Ordinal.{0}) (x : ExtOrd) (h : collapseBlock l x = ⊥) :
    x = ⊥ := by
  unfold collapseBlock at h
  split_ifs at h with hx
  · exact absurd h top_ne_bot
  · exact h

/-- Whole-block collapse at a limit floor is a witness through every grade. -/
theorem collapseBlock_witness (j : ℕ) {l : Ordinal.{0}} (hl : limitPart l = l) :
    Witness (gTop j) (collapseBlock l) where
  anti := (witness_id j).anti
  vis := (witness_id j).vis
  bot := collapseBlock_of_lt (bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _))
  mono := by
    intro x y hxy
    by_cases hx : ofOrd l ≤ x
    · rw [collapseBlock_of_le hx, collapseBlock_of_le (hx.trans hxy)]
    · rw [collapseBlock_of_lt (not_le.mp hx)]
      by_cases hy : ofOrd l ≤ y
      · rw [collapseBlock_of_le hy]; exact le_top
      · rw [collapseBlock_of_lt (not_le.mp hy)]; exact hxy
  clause5 := by
    intro x kk hle i hi
    by_cases hx : ofOrd l ≤ x
    · rw [collapseBlock_of_le hx, collapseBlock_of_le (le_evr_of_limit_le hl hx kk i),
        extVisibilityReplace_top]
    · rw [collapseBlock_of_lt (not_le.mp hx),
        collapseBlock_of_lt (evr_lt_of_lt_limit hl (not_le.mp hx) kk i)]

/-- Readback: collapsing the terminal block after capping at `β ≥ λ` recovers every value below
`λ` and literal top. -/
theorem collapseBlock_min {l : Ordinal.{0}} {β x : ExtOrd} (hβ : ofOrd l ≤ β)
    (hx : x < ofOrd l ∨ x = ⊤) : collapseBlock l (min x β) = x := by
  rcases hx with hx | rfl
  · rw [min_eq_left (hx.le.trans hβ), collapseBlock_of_lt hx]
  · rw [min_top_left, collapseBlock_of_le hβ]

namespace CappedDonor

variable {nP J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}

/-! ## The complete inventory: receiving fields and the stored cutoff -/

/-- The complete field inventory of the two-threshold family: the receiving fields and the stored
cutoff. -/
inductive TField {nP J : ℕ} (P : SemScheme (nP + 1)) (C : SemScheme J)
  | field (f : Field P C)
  | cutoff

/-- The complete inventory as a sum type. -/
def TField.equivSum : TField P C ≃ Field P C ⊕ Unit where
  toFun
    | .field f => Sum.inl f
    | .cutoff => Sum.inr ()
  invFun
    | Sum.inl f => .field f
    | Sum.inr _ => .cutoff
  left_inv f := by cases f <;> rfl
  right_inv s := by rcases s with f | ⟨⟩ <;> rfl

instance : Fintype (TField P C) := Fintype.ofEquiv _ TField.equivSum.symm

namespace Ref

variable {I : Type*} [Fintype I] {N : ℕ} {R : Ref I nP N J P C}

/-- The complete source vector of a two-threshold state. -/
noncomputable def TState.profile {j : ℕ} (S : R.TState j) : TField P C → ExtOrd
  | .field f => S.st.sourceProfile f
  | .cutoff => S.b

/-- Apply a scalar map to every field, including the stored cutoff. -/
def mapT {j : ℕ} (σ : ExtOrd → ExtOrd) (S : R.TState j) : R.TState j :=
  ⟨mapState σ S.st, σ S.b⟩

theorem profile_mapT (σ : ExtOrd → ExtOrd) {j : ℕ} (S : R.TState j) (f : TField P C) :
    (mapT σ S).profile f = σ (S.profile f) := by
  cases f with
  | field f => exact sourceProfile_map σ S.st f
  | cutoff => rfl

/-! ## Closure under current-grade maps -/

section Map

variable {Kσ : ℕ} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop Kσ) σ)

include hσ

theorem lt_of_map_lt {x y : ExtOrd} (h : σ x < σ y) : x < y :=
  lt_of_not_ge fun hle => not_le.mpr h (hσ.mono hle)

theorem nonTopMax_map {j : ℕ} (st : R.State j) : (mapState σ st).nonTopMax = σ st.nonTopMax := by
  classical
  unfold State.nonTopMax
  rw [Finset.apply_sup_eq_sup_comp σ (fun _ _ => hσ.mono.map_max) hσ.bot]
  congr 1
  funext d
  exact sourceProfile_map σ st _

omit hσ in
theorem capField_map (σ : ExtOrd → ExtOrd) {j : ℕ} (st : R.State j) :
    (mapState σ st).capField = σ st.capField :=
  sourceProfile_map σ st _

variable {K : ℕ} (L : R.LowRef K)

/-- The frontier commutes with a witness through `K`. -/
theorem LowRef.eC_map (hK : K ≤ Kσ) {j : ℕ} (hj : K ≤ j) (v : C.scheme.below (effC J j) → ExtOrd) :
    L.eC hj (fun d => σ (v d)) = σ (L.eC hj v) := by
  unfold LowRef.eC LowRef.lowD LowRef.e
  rw [hσ.mono.map_min, map_comm hσ hK _ le_rfl]

/-- **Closure under current-grade maps**: a bottom-reflecting normalized witness through the
present grades (and grade one) preserves two-threshold admissibility. -/
theorem LowRef.TAdmissible.map {j : ℕ} (hK : (effC J j).2 ≤ Kσ) (h1 : 1 ≤ Kσ)
    (hbot : ∀ x, σ x = ⊥ → x = ⊥) {S : R.TState j} (hS : L.TAdmissible S) :
    L.TAdmissible (mapT σ S) where
  adm := hS.adm.map hσ hK h1 hbot
  b_vis := selfVis_map hσ h1 hS.b_vis
  b_visK hjK :=
    selfVis_map hσ ((le_min hjK (L.K_lt_N.le.trans R.N_le)).trans hK) (hS.b_visK hjK)
  low hjK hg hm hH t ht := by
    have hKσ : K ≤ Kσ := (le_min hjK (L.K_lt_N.le.trans R.N_le)).trans hK
    change (mapState σ S.st).nonTopMax < σ S.b at hm
    change σ S.b < (mapState σ S.st).capField at hH
    rw [nonTopMax_map hσ] at hm
    rw [capField_map] at hH
    change max (σ S.b) (L.eC hjK (fun d => σ (S.st.v d))) ≤ σ (S.st.u _)
    rw [L.eC_map hσ hKσ, ← hσ.mono.map_max]
    exact hσ.mono (hS.low hjK ((map_ne_bot_iff hσ hbot _).mp hg) (lt_of_map_lt hσ hm)
      (lt_of_map_lt hσ hH) t ht)
  high hj hg := by
    have hN : N ≤ Kσ := (le_min hj R.N_le).trans hK
    change min (σ S.b) (σ (S.st.v (R.capC hj))) = R.cut (fun e => σ (R.lowC hj S.st.v e))
    rw [cut_map hσ hN, ← hσ.mono.map_min, hS.high hj ((map_ne_bot_iff hσ hbot _).mp hg)]

end Map

/-! ## Canonical normalization on the complete inventory -/

/-- The complete inventory of a two-threshold state: the ordinal values of its source vector,
the stored cutoff included. -/
noncomputable def TState.inventory {j : ℕ} (S : R.TState j) : Finset Ordinal.{0} :=
  PairedSlotEncoding.values S.profile

/-- The canonical incoming encoder of a two-threshold state at its cutoff. -/
noncomputable def TState.encoder {j : ℕ} (S : R.TState j) : ExtOrd → ExtOrd :=
  PairedSlotIncoming.encoder j S.inventory

theorem TState.encoder_witness {j : ℕ} (S : R.TState j) : Witness (gTop j) S.encoder :=
  PairedSlotIncoming.encoder_witness j S.inventory

theorem TState.encoder_reflects_bottom {j : ℕ} (S : R.TState j) (x : ExtOrd)
    (h : S.encoder x = ⊥) : x = ⊥ :=
  PairedSlotIncoming.encoder_reflects_bottom j S.inventory x h

/-- **Canonical normalization** of a two-threshold state on its complete inventory. -/
noncomputable def normalizeT {j : ℕ} (S : R.TState j) : R.TState j := mapT S.encoder S

/-- On the complete source vector, normalization is the paired-slot normalization. -/
theorem profile_normalizeT {j : ℕ} (S : R.TState j) (f : TField P C) :
    (normalizeT S).profile f = PairedSlotEncoding.normalize j S.profile f := by
  rw [normalizeT, profile_mapT]
  exact PairedSlotIncoming.encoder_profile j S.profile f

variable {K : ℕ} (L : R.LowRef K)

/-- Normalization preserves two-threshold admissibility, at the current grade. -/
theorem LowRef.normalizeT_tadmissible {j : ℕ} (hj : 1 ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) : L.TAdmissible (normalizeT S) :=
  hS.map S.encoder_witness L (min_le_left j J) hj S.encoder_reflects_bottom

/-- Normalization preserves synchronization of the receiving state. -/
theorem normalizeT_synchronized {j : ℕ} (hj : 1 ≤ j) {S : R.TState j}
    (hs : Synchronized S.st) : Synchronized (normalizeT S).st :=
  hs.map S.encoder_witness hj

/-- Every normalized value other than literal top lies in the coded alphabet with block bound
twice the size of the complete inventory. -/
theorem normalizeT_coded {j : ℕ} (S : R.TState j) (f : TField P C) (hf : S.profile f ≠ ⊤) :
    (normalizeT S).profile f ∈ ExtOrd.codedAlphabet (2 * Fintype.card (TField P C)) j := by
  rw [profile_normalizeT]
  exact PairedSlotEncoding.normalize_mem j S.profile f hf

/-- Every normalized value is `j`-short. -/
theorem normalizeT_short {j : ℕ} (S : R.TState j) (f : TField P C) :
    SharpWitnessComposition.Short j ((normalizeT S).profile f) := by
  rw [profile_normalizeT]
  rcases ExtOrd.cases (S.profile f) with hb | ht | ⟨a, ha⟩
  · exact Or.inl ((PairedSlotEncoding.normalize_bot_iff j _ f).mpr hb)
  · exact Or.inr (Or.inl (by simp only [PairedSlotEncoding.normalize, ht]))
  · refine Or.inr (Or.inr ⟨_, PairedSlotEncoding.normalize_ofOrd ha, ?_⟩)
    rw [finitePart_mul_add]
    exact PairedSlotEncoding.offset_le j _ a

theorem normalizeT_top {j : ℕ} (S : R.TState j) (f : TField P C) (hf : S.profile f = ⊤) :
    (normalizeT S).profile f = ⊤ := by
  rw [profile_normalizeT]
  simp only [PairedSlotEncoding.normalize, hf]

theorem normalizeT_bot_iff {j : ℕ} (S : R.TState j) (f : TField P C) :
    (normalizeT S).profile f = ⊥ ↔ S.profile f = ⊥ := by
  rw [profile_normalizeT]
  exact PairedSlotEncoding.normalize_bot_iff j _ f

/-- **Relative prefix preservation**: states agreeing on every field of the complete inventory
below a `j`-visible cut have the same normalized value at every field below the cut. -/
theorem normalizeT_prefix {j : ℕ} {S S' : R.TState j} {h : Ordinal.{0}} (hh : j ≤ finitePart h)
    (hpq : ∀ f, min (S.profile f) (ofOrd h) = min (S'.profile f) (ofOrd h)) (f : TField P C)
    (hf : S.profile f < ofOrd h) : (normalizeT S).profile f = (normalizeT S').profile f := by
  rw [profile_normalizeT, profile_normalizeT]
  exact PairedSlotEncoding.normalize_prefix hh hpq f hf

/-! ## Normalized repairs stay in the catalogue -/

/-- The private fibre on source profiles, followed by normalization. -/
theorem LowRef.exists_private_lift_normalized {j : ℕ} (hj : 1 ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) (hs : Synchronized S.st) {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (v₁ d) γ = min (S.st.v d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ Synchronized S₁.st ∧ S₁.st.v = v₁ ∧
      (∀ d, min (S₁.st.u d) γ = min (S.st.u d) γ) ∧ R.CapReceipts γ S.st S₁.st ∧
      min S₁.b γ = min S.b γ ∧ L.TAdmissible (normalizeT S₁) ∧
      Synchronized (normalizeT S₁).st ∧
      ∀ f, SharpWitnessComposition.Short j ((normalizeT S₁).profile f) := by
  obtain ⟨S₁, hS₁, hs₁, hv, hu, hrec, hb⟩ := L.exists_private_lift_sync hS hs hv₁ hγ hagree
  exact ⟨S₁, hS₁, hs₁, hv, hu, hrec, hb, L.normalizeT_tadmissible hj hS₁,
    normalizeT_synchronized hj hs₁, normalizeT_short S₁⟩

/-- The request fibre on source profiles, followed by normalization. -/
theorem LowRef.exists_request_lift_normalized {j : ℕ} (hj : 1 ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) (hs : Synchronized S.st) {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (u₁ d) γ = min (S.st.u d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ Synchronized S₁.st ∧ S₁.st.u = u₁ ∧
      (∀ d, min (S₁.st.v d) γ = min (S.st.v d) γ) ∧ R.CapReceipts γ S.st S₁.st ∧
      min S₁.b γ = min S.b γ ∧ L.TAdmissible (normalizeT S₁) ∧
      Synchronized (normalizeT S₁).st ∧
      ∀ f, SharpWitnessComposition.Short j ((normalizeT S₁).profile f) := by
  obtain ⟨S₁, hS₁, hs₁, hu, hv, hrec, hb⟩ := L.exists_request_lift_sync hS hs hu₁ hγ hagree
  exact ⟨S₁, hS₁, hs₁, hu, hv, hrec, hb, L.normalizeT_tadmissible hj hS₁,
    normalizeT_synchronized hj hs₁, normalizeT_short S₁⟩

/-! ## The supported decoding contract with terminal-block top -/

/-- A fresh limit block floor above every proper value of the source vector and above a given
ordinal. -/
noncomputable def TState.freshFloor {j : ℕ} (S : R.TState j) (h : Ordinal.{0}) : Ordinal.{0} :=
  Ordinal.omega0 * ((insert h (PairedSlotEncoding.values S.profile)).sup id + 1)

theorem TState.freshFloor_limit {j : ℕ} (S : R.TState j) (h : Ordinal.{0}) :
    limitPart (S.freshFloor h) = S.freshFloor h :=
  limitPart_omega0_mul _

theorem TState.lt_freshFloor {j : ℕ} (S : R.TState j) (h : Ordinal.{0}) {a : Ordinal.{0}}
    (ha : a ∈ insert h (PairedSlotEncoding.values S.profile)) : a < S.freshFloor h := by
  unfold TState.freshFloor
  set m : Ordinal.{0} := (insert h (PairedSlotEncoding.values S.profile)).sup id with hm
  have h1 : a ≤ m := Finset.le_sup (f := id) ha
  have h2 : m + 1 ≤ Ordinal.omega0 * (m + 1) := Ordinal.le_mul_right _ Ordinal.omega0_pos
  have h3 : a < m + 1 := Order.lt_add_one_iff.mpr h1
  exact h3.trans_le h2

theorem TState.profile_lt_freshFloor {j : ℕ} (S : R.TState j) (h : Ordinal.{0}) (f : TField P C) :
    S.profile f < ofOrd (S.freshFloor h) ∨ S.profile f = ⊤ := by
  rcases ExtOrd.cases (S.profile f) with hb | ht | ⟨a, ha⟩
  · exact Or.inl (hb ▸ bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _))
  · exact Or.inr ht
  · refine Or.inl ?_
    rw [ha, ofOrd_lt_ofOrd]
    exact S.lt_freshFloor h (Finset.mem_insert_of_mem
      (PairedSlotEncoding.mem_values.mpr ⟨f, ha⟩))

theorem TState.h_lt_freshFloor {j : ℕ} (S : R.TState j) (h : Ordinal.{0}) :
    h < S.freshFloor h :=
  S.lt_freshFloor h (Finset.mem_insert_self _ _)

/-- **The supported decoding contract with terminal-block top**: capping an admissible state at
`β = λ + j` for the fresh limit floor `λ` gives an admissible proper state with the same prefix
below any prescribed cut `h < λ`; the right-filled decoder of the capped inventory reads its
canonical normalization back exactly, and whole-block collapse recovers the original vector,
literal tops included; the composite is one normalized witness through `j`. -/
theorem LowRef.exists_terminal_decoding {j : ℕ} (hj : 1 ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) (h : Ordinal.{0}) :
    ∃ (l : Ordinal.{0}) (β : ExtOrd), limitPart l = l ∧ β = ofOrd (l + j) ∧ SelfVis j β ∧
      L.TAdmissible (mapT (fun x => min x β) S) ∧
      (∀ f, (mapT (fun x => min x β) S).profile f ≠ ⊤) ∧
      (∀ f, min ((mapT (fun x => min x β) S).profile f) (ofOrd h) = min (S.profile f) (ofOrd h)) ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧
        ∀ f, δ ((normalizeT (mapT (fun x => min x β) S)).profile f) = S.profile f := by
  set l := S.freshFloor h with hl
  have hlim : limitPart l = l := S.freshFloor_limit h
  set β : ExtOrd := ofOrd (l + j) with hβdef
  have hβvis : SelfVis j β := by
    rw [hβdef, selfVis_ofOrd_iff]
    have := finitePart_limitPart_add_nat l j
    rw [hlim] at this
    rw [this]
  have hβbot : β ≠ ⊥ := ofOrd_ne_bot _
  have hlβ : ofOrd l ≤ β := ofOrd_le_ofOrd.mpr le_self_add
  have hcap : L.TAdmissible (mapT (fun x => min x β) S) :=
    hS.map (capWitness hβvis hβbot) L (min_le_left j J) hj (capWitness_reflects_bottom hβbot)
  have hproper : ∀ f, (mapT (fun x => min x β) S).profile f ≠ ⊤ := by
    intro f
    rw [profile_mapT]
    exact fun ht => ofOrd_ne_top _ ((min_eq_top.mp ht).2)
  have hprefix : ∀ f, min ((mapT (fun x => min x β) S).profile f) (ofOrd h) =
      min (S.profile f) (ofOrd h) := by
    intro f
    rw [profile_mapT, min_assoc, min_eq_right
      ((ofOrd_le_ofOrd.mpr (S.h_lt_freshFloor h).le).trans hlβ)]
  refine ⟨l, β, hlim, rfl, hβvis, hcap, hproper, hprefix, ?_⟩
  -- the outgoing map: the right-filled decoder followed by whole-block collapse
  have hG : ∀ z ∈ (∅ : Finset ExtOrd), SelfVis j z := fun z hz => absurd hz (Finset.notMem_empty z)
  refine ⟨collapseBlock l ∘ PairedSlotDecoder.decode j
    (PairedSlotEncoding.values (mapT (fun x => min x β) S).profile) ∅ β,
    Witness.comp_of_bottom_reflecting (PairedSlotDecoder.decode_witness hG hβvis)
      (collapseBlock_witness j hlim) le_rfl (collapseBlock_reflects_bottom l), ?_⟩
  intro f
  rw [Function.comp_apply, profile_normalizeT,
    PairedSlotDecoder.decode_normalize hG hβvis hproper f, profile_mapT]
  exact collapseBlock_min hlβ (S.profile_lt_freshFloor h f)

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.CappedDonorAdmission
section _Consolidated_005

/-! # Concrete source admission: complete-vector restriction and downward admission

The recursive physical construction (newapproach8/9) consumes a *scalar source family*
`S_j ⊆ (TField P C → ExtOrd)` with six closure properties.  This file instantiates that family
by the repository's actual two-threshold predicate — not by an unspecified family whose closure is
postulated — and banks the closure results that follow from the existing normalization theorems
(new19 §§1.1–1.3):

* `SourceAdmitted j a`: some two-threshold state at cutoff `j` is `TAdmissible` for the low
  reference, synchronized, and has complete source vector `a`.
* `sourceProfile_eq_persistent`: in an admissible synchronized state every persistent value *is*
  the source value — present numerical values are already `1`-visible (positive grade), future
  values are persistent by definition.  No equality between distinct future root channels is
  imposed.
* **Complete-vector restriction** (`sourceProfile_restrict_of_sync`, `profile_restrictT`):
  restricting a synchronized admissible state to a lower cutoff keeps the *entire* source vector,
  including the fields that cross from numerical to future status.  Synchronization is what
  justifies this; restriction of an arbitrary state can change a crossing field's source read.
* **Downward admission** (`SourceAdmitted.restrict`): `Adm_j a → Adm_i a` for `i ≤ j`.  Any LOW or
  HIGH obligation active at `i` was active at `j` with the same readings (the low frontier, the
  cap and the request tops are present at both cutoffs).
* **Closure under bottom-reflecting normalized maps, permissible positive caps and canonical
  normalization** (`SourceAdmitted.map`, `.positive_cap`, `.normalize`), from
  `LowRef.TAdmissible.map`, `capWitness` and `normalizeT_*`; at cap `⊥` the zero state is used
  instead (`SourceAdmitted.zero`), never a false bottom-reflection hypothesis.
* `SourceAdmitted.restrict_normalize`: the predecessor call `Norm_i a ∈ Q_i` for `i ≤ j`.

**Upward admission is deliberately absent**: `Adm_{K-1} a` does not imply `Adm_K a`, nor
`Adm_{N-1} a` implies `Adm_N a` (new19 §1.5 retains explicit failures); activation adds new
admitted layers and never re-admits old profiles at a higher grade.  Nothing here asserts that an
arbitrary lawful physical output is admitted or synchronized.  Grade-one positive monotone
interpolation (new19 §1.4) is not banked here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.CappedDonor.Ref

open Transform Value ExtOrd AmalgamationPlan
noncomputable section

variable {I : Type*} [Fintype I] {nP N J K : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C} (L : R.LowRef K)

/-- **Concrete source admission** at cutoff `j`: the complete source vectors of the two-threshold
states that are admissible for the low reference and synchronized. -/
def LowRef.SourceAdmitted (j : ℕ) (a : TField P C → ExtOrd) : Prop :=
  ∃ S : R.TState j, L.TAdmissible S ∧ Synchronized S.st ∧ S.profile = a

omit [Fintype I] in
/-- Every field has positive grade. -/
theorem field_grade_pos (f : Field P C) : 1 ≤ f.grade := by
  cases f with
  | req d => exact P.scheme.grade_pos d
  | priv d => exact C.scheme.grade_pos d
  | gate => exact le_rfl

/-! ## Synchronization identifies the persistent and source vectors -/

/-- In an admissible synchronized state every persistent value is the source value: present
numerical values are `1`-visible, future values are persistent by definition. -/
theorem sourceProfile_eq_persistent {j : ℕ} {st : R.State j} (ha : R.Admissible st)
    (hs : Synchronized st) : st.sourceProfile = st.persistent := by
  funext f
  by_cases hf : f.grade ≤ j
  · have hv : SelfVis 1 (st.numeric f hf) :=
      selfVis_mono (ha.numeric_selfVis f hf) (field_grade_pos f)
    have hh := hs f
    rw [st.sourceProfile_of_present hf, hv] at hh
    exact (st.sourceProfile_of_present hf).trans hh.symm
  · exact st.sourceProfile_of_future hf

/-! ## Complete-vector restriction -/

/-- **Restriction keeps the complete source vector**, the fields crossing from numerical to
future status included; synchronization supplies the crossing case. -/
theorem sourceProfile_restrict_of_sync {i j : ℕ} (hij : i ≤ j) {st : R.State j}
    (ha : R.Admissible st) (hs : Synchronized st) :
    (restrict hij st).sourceProfile = st.sourceProfile := by
  funext f
  by_cases hf : f.grade ≤ i
  · rw [State.sourceProfile_of_present _ hf, restrict_numeric,
      State.sourceProfile_of_present _ (hf.trans hij)]
  · rw [State.sourceProfile_of_future _ hf]
    change st.persistent f = st.sourceProfile f
    exact (congrFun (sourceProfile_eq_persistent ha hs) f).symm

/-- Restriction preserves synchronization. -/
theorem synchronized_restrict {i j : ℕ} (hij : i ≤ j) {st : R.State j} (ha : R.Admissible st)
    (hs : Synchronized st) : Synchronized (restrict hij st) := by
  intro f
  rw [sourceProfile_restrict_of_sync hij ha hs]
  change st.persistent f = extVisibilityReplace (st.sourceProfile f) 1 1
  exact hs f

/-- Restrict a two-threshold state to a lower cutoff, keeping the stored cutoff. -/
def restrictT {i j : ℕ} (hij : i ≤ j) (S : R.TState j) : R.TState i :=
  ⟨restrict hij S.st, S.b⟩

theorem profile_restrictT {i j : ℕ} (hij : i ≤ j) {S : R.TState j} (ha : R.Admissible S.st)
    (hs : Synchronized S.st) : (restrictT hij S).profile = S.profile := by
  funext f
  cases f with
  | field f => exact congrFun (sourceProfile_restrict_of_sync hij ha hs) f
  | cutoff => rfl

/-- The low frontier of a restricted section is the frontier of the section: the owner's lower
domain is present at both cutoffs. -/
theorem eC_restrict {i j : ℕ} (hij : i ≤ j) (hKi : K ≤ i) (st : R.State j) :
    L.eC hKi (restrict hij st).v = L.eC (hKi.trans hij) st.v := rfl

/-- **Downward admission of the two-threshold state**: LOW and HIGH obligations active at the
lower cutoff were active at the higher one, with the same readings. -/
theorem tadmissible_restrictT {i j : ℕ} (hij : i ≤ j) {S : R.TState j} (hS : L.TAdmissible S)
    (hs : Synchronized S.st) : L.TAdmissible (restrictT hij S) := by
  have hM : (restrict hij S.st).nonTopMax = S.st.nonTopMax := by
    unfold State.nonTopMax
    rw [sourceProfile_restrict_of_sync hij hS.adm hs]
  have hH : (restrict hij S.st).capField = S.st.capField := by
    unfold State.capField
    rw [sourceProfile_restrict_of_sync hij hS.adm hs]
  refine ⟨hS.adm.restrict hij, hS.b_vis, fun hKi => hS.b_visK (hKi.trans hij), ?_, ?_⟩
  · intro hKi hg hm hHlt t ht
    have hm' : S.st.nonTopMax < S.b := by
      change (restrict hij S.st).nonTopMax < S.b at hm
      rwa [hM] at hm
    have hH' : S.b < S.st.capField := by
      change S.b < (restrict hij S.st).capField at hHlt
      rwa [hH] at hHlt
    exact hS.low (hKi.trans hij) hg hm' hH' t ht
  · intro hNi hg
    exact hS.high (hNi.trans hij) hg

/-- **Downward admission** (`Adm_j a → Adm_i a`, `i ≤ j`).  One-way: upward admission is not
asserted. -/
theorem LowRef.SourceAdmitted.restrict {i j : ℕ} (hij : i ≤ j) {a : TField P C → ExtOrd}
    (ha : L.SourceAdmitted j a) : L.SourceAdmitted i a := by
  obtain ⟨S, hS, hs, hprof⟩ := ha
  exact ⟨restrictT hij S, tadmissible_restrictT L hij hS hs,
    synchronized_restrict hij hS.adm hs, (profile_restrictT hij hS.adm hs).trans hprof⟩

/-! ## Closure under maps, permissible caps and normalization -/

/-- Closure under a bottom-reflecting normalized witness through the present grades and grade
one. -/
theorem LowRef.SourceAdmitted.map {j M : ℕ} {a : TField P C → ExtOrd} (ha : L.SourceAdmitted j a)
    {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop M) σ) (hgrades : (effC J j).2 ≤ M) (h1 : 1 ≤ M)
    (hbot : ∀ x, σ x = ⊥ → x = ⊥) : L.SourceAdmitted j (fun f => σ (a f)) := by
  obtain ⟨S, hS, hs, hprof⟩ := ha
  refine ⟨mapT σ S, hS.map hσ L hgrades h1 hbot, hs.map hσ h1, ?_⟩
  funext f
  rw [profile_mapT, hprof]

/-- **Permissible positive caps** preserve admission (`Adm_j a → Adm_j (a ∧ β)` for a positive
`j`-visible `β`); the cap `⊥` is the zero state (`SourceAdmitted.zero`). -/
theorem LowRef.SourceAdmitted.positive_cap {j : ℕ} (hj : 1 ≤ j) {a : TField P C → ExtOrd}
    (ha : L.SourceAdmitted j a) {β : ExtOrd} (hβ : SelfVis j β) (hβbot : β ≠ ⊥) :
    L.SourceAdmitted j (fun f => min (a f) β) :=
  ha.map L (capWitness hβ hβbot) (min_le_left _ _) hj (capWitness_reflects_bottom hβbot)

/-- **Canonical normalization** preserves admission (`Adm_j a → Adm_j (Norm_j a)`). -/
theorem LowRef.SourceAdmitted.normalize {j : ℕ} (hj : 1 ≤ j) {a : TField P C → ExtOrd}
    (ha : L.SourceAdmitted j a) : L.SourceAdmitted j (PairedSlotEncoding.normalize j a) := by
  obtain ⟨S, hS, hs, hprof⟩ := ha
  refine ⟨normalizeT S, L.normalizeT_tadmissible hj hS, normalizeT_synchronized hj hs, ?_⟩
  funext f
  rw [profile_normalizeT, hprof]

/-- **The predecessor call**: an admitted `j`-profile normalizes to an admitted `i`-profile at
every lower positive cutoff (`Norm_i a ∈ Q_i`, new19 §1.5) — by downward admission, not by any
re-admission of old profiles at higher grades. -/
theorem LowRef.SourceAdmitted.restrict_normalize {i j : ℕ} (hi : 1 ≤ i) (hij : i ≤ j)
    {a : TField P C → ExtOrd} (ha : L.SourceAdmitted j a) :
    L.SourceAdmitted i (PairedSlotEncoding.normalize i a) :=
  (ha.restrict L hij).normalize L hi

/-! ## The zero state is admitted at every cutoff -/

/-- The all-bottom section of any lower set is lawful: the zero witness at every owner and the
target cell itself for availability. -/
theorem respectsBelow_bot {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    (sem : Semantics D) (BJ : Finset ι × ℕ) :
    RespectsSemanticsBelow sem BJ (fun _ => (⊥ : ExtOrd)) :=
  RespectsSemanticsBelow.bot sem BJ

/-- The all-bottom receiving state. -/
def zeroState (R : Ref I nP N J P C) (j : ℕ) : R.State j where
  u _ := ⊥
  v _ := ⊥
  gate := ⊥
  shadowP _ := ⊥
  shadowC _ := ⊥

theorem zeroState_admissible (j : ℕ) : R.Admissible (zeroState R j) where
  u_respects := respectsBelow_bot _ _
  v_respects := respectsBelow_bot _ _
  face _ _ := rfl
  gate_vis := extVisibilityReplace_bot _ _
  shadowP_vis _ := extVisibilityReplace_bot _ _
  shadowC_vis _ := extVisibilityReplace_bot _ _
  shadowP_iff _ := Iff.rfl
  shadowC_iff _ := Iff.rfl
  support hg := absurd rfl hg
  relation _ hg := absurd rfl hg

theorem zeroState_sourceProfile (j : ℕ) (f : Field P C) :
    (zeroState R j).sourceProfile f = ⊥ := by
  by_cases hf : f.grade ≤ j
  · rw [State.sourceProfile_of_present _ hf]
    cases f <;> rfl
  · rw [State.sourceProfile_of_future _ hf]
    cases f <;> rfl

theorem zeroState_synchronized (j : ℕ) : Synchronized (zeroState R j) := by
  intro f
  rw [zeroState_sourceProfile, extVisibilityReplace_bot]
  cases f <;> rfl

/-- **Zero is admitted at every cutoff.**  (A scalar statement: the selected physical master of
the zero profile may still have positive spare rungs.) -/
theorem LowRef.SourceAdmitted.zero (j : ℕ) : L.SourceAdmitted j (fun _ => ⊥) := by
  refine ⟨⟨zeroState R j, ⊥⟩, ⟨zeroState_admissible j, extVisibilityReplace_bot _ _,
    fun _ => extVisibilityReplace_bot _ _, fun _ hg => absurd rfl hg, fun _ hg => absurd rfl hg⟩,
    zeroState_synchronized j, ?_⟩
  funext f
  cases f with
  | field f => exact zeroState_sourceProfile j f
  | cutoff => rfl

end
end VaughtConjecture.Knight.CappedDonor.Ref

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.CappedDonorCatalogue
section _Consolidated_006

/-! # The ordinary final catalogue at the threshold cutoff

The final weighted layer of the upper-only receiver (newapproach16 new31 §4) indexes its
controllers by **ordinary** admitted sources at cutoff `N`: complete `Field` vectors that are
source profiles of synchronized `R.Admissible` states with an `N`-visible gate.  This is not the
two-threshold (`LowRef`) catalogue: no stored cutoff and no LOW clause appear, and gate-off states
are included.  This file defines that family and banks its closure properties from the existing
normalization and fibre results, with complete-field receipts:

* `Admitted`: the predicate; `one_le_N`.
* `Admitted.normalize`, `Admitted.cap` (positive `N`-visible caps), `Admitted.zero`.
* `Admitted.private_repair`: the ordinary private fibre at a positive `N`-visible cap keeps the
  gate literally (hence `N`-visible), installs the prescription exactly, and retains every
  complete-field `γ`-cap — present fields numerically, future fields persistently.
* `Admitted.exists_terminal`: **terminal insertion** — cap the literal tops into a fresh proper
  terminal block above every proper value and above a prescribed cut, so the capped source is
  admitted, proper, prefix-preserving below the cut and literal on every proper field; its
  canonical normalization is an admitted
  member of the finite canonical inventory, and one witness through `N` (the right-filled decoder
  followed by whole-block collapse) reads every original field back exactly, literal tops
  included.
* `Catalogue`, `catalogue_finite`: the canonical admitted family is finite.

Nothing here asserts admission of an arbitrary physical section or any upward admission.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.CappedDonor.Ref

open Transform Value ExtOrd
noncomputable section

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

variable (R) in
/-- **Ordinary admission at the threshold cutoff**: the complete source vectors of synchronized
admissible states at cutoff `N` whose gate is `N`-visible. -/
def Admitted (a : Field P C → ExtOrd) : Prop :=
  ∃ st : R.State N, R.Admissible st ∧ Synchronized st ∧ SelfVis N st.gate ∧ st.sourceProfile = a

theorem one_le_N (R : Ref I nP N J P C) : 1 ≤ N := by
  have := R.arity_lt
  omega

/-! ## Closure -/

/-- Canonical normalization preserves admission. -/
theorem Admitted.normalize {a : Field P C → ExtOrd} (h : R.Admitted a) :
    R.Admitted (PairedSlotEncoding.normalize N a) := by
  obtain ⟨st, hst, hs, hg, rfl⟩ := h
  exact ⟨normalizeState st, normalizeState_admissible R.one_le_N hst,
    normalizeState_synchronized R.one_le_N hs, selfVis_map st.encoder_witness le_rfl hg,
    funext fun f => sourceProfile_normalizeState st f⟩

/-- Positive `N`-visible caps preserve admission. -/
theorem Admitted.cap {a : Field P C → ExtOrd} (h : R.Admitted a) {β : ExtOrd}
    (hβ : SelfVis N β) (hβbot : β ≠ ⊥) : R.Admitted (fun f => min (a f) β) := by
  obtain ⟨st, hst, hs, hg, rfl⟩ := h
  exact ⟨mapState (fun x => min x β) st,
    hst.map (capWitness hβ hβbot) (min_le_left _ _) R.one_le_N (capWitness_reflects_bottom hβbot),
    hs.map (capWitness hβ hβbot) R.one_le_N, selfVis_map (capWitness hβ hβbot) le_rfl hg,
    funext fun f => sourceProfile_map _ st f⟩

variable (R) in
/-- The zero vector is admitted (the all-bottom state, gate off). -/
theorem Admitted.zero : R.Admitted (fun _ => ⊥) :=
  ⟨zeroState R N, zeroState_admissible N, zeroState_synchronized N,
    extVisibilityReplace_bot _ _, funext (zeroState_sourceProfile N)⟩

/-- **Private-repair closure with complete-field receipts.**  A lawful private prescription
agreeing with an admitted source below a positive `N`-visible cap is installed exactly in an
admitted source that keeps every complete-field `γ`-cap: present fields numerically, future
fields persistently, the gate literally. -/
theorem Admitted.private_repair {a : Field P C → ExtOrd} (h : R.Admitted a)
    {v₁ : C.scheme.below (effC J N) → ExtOrd} (hv₁ : RespectsSemanticsBelow C.rows (effC J N) v₁)
    {γ : ExtOrd} (hγ : SelfVis N γ) (hγbot : γ ≠ ⊥)
    (hagree : ∀ d, min (v₁ d) γ = min (a (.priv d.1)) γ) :
    ∃ b : Field P C → ExtOrd, R.Admitted b ∧
      (∀ d : C.scheme.below (effC J N), b (.priv d.1) = v₁ d) ∧
      ∀ f, min (b f) γ = min (a f) γ := by
  obtain ⟨st, hst, hs, hg, rfl⟩ := h
  have hγ' : SelfVis (effC J N).2 γ := selfVis_mono hγ (min_le_left _ _)
  have hagree' : ∀ d, min (v₁ d) γ = min (st.v d) γ := fun d => by
    rw [hagree d, st.sourceProfile_of_present (f := .priv d.1) ((present_priv_iff N d.1).mp d.2)]
    rfl
  obtain ⟨st₁, hst₁, hv, hu, hrec, hlit⟩ := R.exists_private_lift hst hv₁ hγ' hagree'
  obtain ⟨hgate, -, -⟩ := hlit hγbot
  have hrec' := resync_capReceipts (R := R) hs hγ' hu (fun d => by rw [hv]; exact hagree' d) hrec
  refine ⟨(resync st₁).sourceProfile,
    ⟨resync st₁, hst₁.resync, resync_synchronized hst₁, ?_, rfl⟩, ?_, ?_⟩
  · change SelfVis N st₁.gate
    rw [hgate]
    exact hg
  · intro d
    rw [State.sourceProfile_of_present _ ((present_priv_iff N d.1).mp d.2)]
    change st₁.v ⟨d.1, _⟩ = v₁ d
    rw [hv]
    exact congrArg v₁ (Subtype.ext rfl)
  · intro f
    by_cases hf : f.grade ≤ N
    · rw [State.sourceProfile_of_present _ hf, State.sourceProfile_of_present _ hf]
      cases f with
      | req d => exact hu _
      | priv d =>
          change min (st₁.v _) γ = min (st.v _) γ
          rw [hv]
          exact hagree' _
      | gate =>
          change min st₁.gate γ = min st.gate γ
          rw [hgate]
    · rw [State.sourceProfile_of_future _ hf, State.sourceProfile_of_future _ hf]
      exact (capReceipts_iff γ st (resync st₁)).mp hrec' f

/-! ## Switching the gate off -/

/-- The state with its gate switched off. -/
def gateOff {j : ℕ} (st : R.State j) : R.State j := { st with gate := ⊥ }

/-- Switching the gate off preserves admissibility: the support guard and the relation have a
positive-gate antecedent, and nothing else reads the gate. -/
theorem Admissible.gateOff {j : ℕ} {st : R.State j} (hst : R.Admissible st) :
    R.Admissible (Ref.gateOff st) where
  u_respects := hst.u_respects
  v_respects := hst.v_respects
  face := hst.face
  gate_vis := extVisibilityReplace_bot _ _
  shadowP_vis := hst.shadowP_vis
  shadowC_vis := hst.shadowC_vis
  shadowP_iff := hst.shadowP_iff
  shadowC_iff := hst.shadowC_iff
  support hg := absurd rfl hg
  relation _ hg := absurd rfl hg

/-- Switching the gate off preserves synchronization. -/
theorem Synchronized.gateOff {j : ℕ} (hj : 1 ≤ j) {st : R.State j} (hs : Synchronized st) :
    Synchronized (Ref.gateOff st) := by
  intro f
  cases f with
  | gate =>
      change (⊥ : ExtOrd) = extVisibilityReplace ((Ref.gateOff st).sourceProfile .gate) 1 1
      rw [State.sourceProfile_of_present _ (by exact hj)]
      rfl
  | req d =>
      change st.shadowP d = _
      have h := hs (.req d)
      change st.shadowP d = _ at h
      rw [h]
      congr 1
  | priv d =>
      change st.shadowC d = _
      have h := hs (.priv d)
      change st.shadowC d = _ at h
      rw [h]
      congr 1

/-! ## Terminal insertion -/

/-- A fresh limit block floor above every proper value of the source vector and above a given
ordinal. -/
noncomputable def State.freshFloor {j : ℕ} (st : R.State j) (h : Ordinal.{0}) : Ordinal.{0} :=
  Ordinal.omega0 * ((insert h st.inventory).sup id + 1)

theorem State.freshFloor_limit {j : ℕ} (st : R.State j) (h : Ordinal.{0}) :
    limitPart (st.freshFloor h) = st.freshFloor h :=
  limitPart_omega0_mul _

theorem State.lt_freshFloor {j : ℕ} (st : R.State j) (h : Ordinal.{0}) {a : Ordinal.{0}}
    (ha : a ∈ insert h st.inventory) : a < st.freshFloor h := by
  unfold State.freshFloor
  set m : Ordinal.{0} := (insert h st.inventory).sup id with hm
  have h1 : a ≤ m := Finset.le_sup (f := id) ha
  have h2 : m + 1 ≤ Ordinal.omega0 * (m + 1) := Ordinal.le_mul_right _ Ordinal.omega0_pos
  have h3 : a < m + 1 := Order.lt_add_one_iff.mpr h1
  exact h3.trans_le h2

theorem State.profile_lt_freshFloor {j : ℕ} (st : R.State j) (h : Ordinal.{0}) (f : Field P C) :
    st.sourceProfile f < ofOrd (st.freshFloor h) ∨ st.sourceProfile f = ⊤ := by
  rcases ExtOrd.cases (st.sourceProfile f) with hb | ht | ⟨a, ha⟩
  · exact Or.inl (hb ▸ bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _))
  · exact Or.inr ht
  · refine Or.inl ?_
    rw [ha, ofOrd_lt_ofOrd]
    exact st.lt_freshFloor h (Finset.mem_insert_of_mem
      (PairedSlotEncoding.mem_values.mpr ⟨f, ha⟩))

theorem State.h_lt_freshFloor {j : ℕ} (st : R.State j) (h : Ordinal.{0}) :
    h < st.freshFloor h :=
  st.lt_freshFloor h (Finset.mem_insert_self _ _)

/-- **Terminal insertion, with a supported decoder.**  Capping an admitted source at `β = λ + N`
for the fresh limit floor `λ` above every proper value and above a prescribed cut `h` gives an
admitted **proper** source `b₀` with the same prefix below `h` and literal on every proper field;
its canonical normalization `b` is an admitted member of the finite canonical inventory, and one
normalized witness through `N` (the right-filled decoder over the grid `{β}`, then whole-block
collapse) reads every original field back exactly, literal tops included, and sends **every**
value — represented or not, unused grid points and the terminal region included — to a value
supported by the original field vector `a`, with bottom and top allowed. -/
theorem Admitted.exists_terminal' {a : Field P C → ExtOrd} (h : R.Admitted a)
    (hh : Ordinal.{0}) :
    ∃ b₀ : Field P C → ExtOrd, R.Admitted b₀ ∧ (∀ f, b₀ f ≠ ⊤) ∧
      (∀ f, min (b₀ f) (ofOrd hh) = min (a f) (ofOrd hh)) ∧ (∀ f, a f ≠ ⊤ → b₀ f = a f) ∧
      R.Admitted (PairedSlotEncoding.normalize N b₀) ∧
      PairedSlotEncoding.normalize N b₀ ∈ CanonicalPairedProfiles.inventory (Field P C) N ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop N) δ ∧
        (∀ f, δ (PairedSlotEncoding.normalize N b₀ f) = a f) ∧
        ∀ x, OrbitPrefixSupport.Supported N ({⊤} : Set ExtOrd) a (δ x) := by
  obtain ⟨st, hst, hs, hg, rfl⟩ := h
  set l := st.freshFloor hh with hl
  have hlim : limitPart l = l := st.freshFloor_limit hh
  set β : ExtOrd := ofOrd (l + N) with hβdef
  have hβfp : finitePart (l + N) = N := by
    have := finitePart_limitPart_add_nat l N
    rwa [hlim] at this
  have hβvis : SelfVis N β := by
    rw [hβdef, selfVis_ofOrd_iff, hβfp]
  have hβbot : β ≠ ⊥ := ofOrd_ne_bot _
  have hlβ : ofOrd l ≤ β := ofOrd_le_ofOrd.mpr le_self_add
  have hcap : R.Admitted (fun f => min (st.sourceProfile f) β) :=
    Admitted.cap ⟨st, hst, hs, hg, rfl⟩ hβvis hβbot
  have hproper : ∀ f, min (st.sourceProfile f) β ≠ ⊤ := fun f ht =>
    ofOrd_ne_top _ ((min_eq_top.mp ht).2)
  refine ⟨fun f => min (st.sourceProfile f) β, hcap, hproper, ?_, ?_, hcap.normalize,
    CanonicalPairedProfiles.normalize_mem_inventory _ _ hproper, ?_⟩
  · intro f
    rw [min_assoc, min_eq_right ((ofOrd_le_ofOrd.mpr (st.h_lt_freshFloor hh).le).trans hlβ)]
  · intro f hf
    rcases st.profile_lt_freshFloor hh f with hlt | ht
    · exact min_eq_left (hlt.le.trans hlβ)
    · exact absurd ht hf
  · have hG : ∀ z ∈ ({β} : Finset ExtOrd), SelfVis N z := fun z hz => by
      rw [Finset.mem_singleton.mp hz]; exact hβvis
    have hC : β ∈ ({β} : Finset ExtOrd) := Finset.mem_singleton_self β
    refine ⟨collapseBlock l ∘ PairedSlotDecoder.decode N
      (PairedSlotEncoding.values (fun f => min (st.sourceProfile f) β)) {β} β,
      Witness.comp_of_bottom_reflecting (PairedSlotDecoder.decode_witness hG hβvis)
        (collapseBlock_witness N hlim) le_rfl (collapseBlock_reflects_bottom l), ?_, ?_⟩
    · intro f
      rw [Function.comp_apply, PairedSlotDecoder.decode_normalize hG hβvis hproper f]
      exact collapseBlock_min hlβ (st.profile_lt_freshFloor hh f)
    · intro x
      rw [Function.comp_apply]
      rcases PairedSlotDecoder.decode_supported (j := N) (K := N)
        (p := fun f => min (st.sourceProfile f) β) le_rfl hC x with hz | hβ' | ⟨f, i, hi, he⟩
      · rw [hz]
        exact Or.inl (collapseBlock_witness N hlim).bot
      · rw [Finset.mem_singleton.mp (Finset.mem_coe.mp hβ'), collapseBlock_of_le hlβ]
        exact Or.inr (Or.inl (Set.mem_singleton _))
      · rw [he]
        change OrbitPrefixSupport.Supported N ({⊤} : Set ExtOrd) st.sourceProfile
          (collapseBlock l (extVisibilityReplace (min (st.sourceProfile f) β) N i))
        rcases st.profile_lt_freshFloor hh f with hlt | ht
        · rw [min_eq_left (hlt.le.trans hlβ),
            collapseBlock_of_lt (evr_lt_of_lt_limit hlim hlt N i)]
          exact Or.inr (Or.inr ⟨f, i, hi, rfl⟩)
        · rw [ht, min_top_left, evr_eq_self_of_selfVis hβvis i, collapseBlock_of_le hlβ]
          exact Or.inr (Or.inl (Set.mem_singleton _))

/-- **Terminal insertion** (the decoder's support conjunct dropped). -/
theorem Admitted.exists_terminal {a : Field P C → ExtOrd} (h : R.Admitted a) (hh : Ordinal.{0}) :
    ∃ b₀ : Field P C → ExtOrd, R.Admitted b₀ ∧ (∀ f, b₀ f ≠ ⊤) ∧
      (∀ f, min (b₀ f) (ofOrd hh) = min (a f) (ofOrd hh)) ∧ (∀ f, a f ≠ ⊤ → b₀ f = a f) ∧
      R.Admitted (PairedSlotEncoding.normalize N b₀) ∧
      PairedSlotEncoding.normalize N b₀ ∈ CanonicalPairedProfiles.inventory (Field P C) N ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop N) δ ∧
        ∀ f, δ (PairedSlotEncoding.normalize N b₀ f) = a f := by
  obtain ⟨b₀, h1, h2, h3, h4, h5, h6, δ, hδ, hread, -⟩ := h.exists_terminal' hh
  exact ⟨b₀, h1, h2, h3, h4, h5, h6, δ, hδ, hread⟩

/-! ## The finite canonical catalogue -/

variable (R) in
/-- The canonical admitted catalogue: proper canonical fixed points that are admitted. -/
def Catalogue : Set (Field P C → ExtOrd) :=
  {a | a ∈ CanonicalPairedProfiles.inventory (Field P C) N ∧ R.Admitted a}

variable (R) in
theorem catalogue_finite : (R.Catalogue).Finite :=
  (CanonicalPairedProfiles.inventory_finite (Field P C) N).subset fun _ h => h.1

/-- The normalization of a proper admitted source is in the catalogue. -/
theorem Admitted.normalize_mem_catalogue {a : Field P C → ExtOrd} (h : R.Admitted a)
    (hproper : ∀ f, a f ≠ ⊤) : PairedSlotEncoding.normalize N a ∈ R.Catalogue :=
  ⟨CanonicalPairedProfiles.normalize_mem_inventory _ _ hproper, h.normalize⟩

end
end VaughtConjecture.Knight.CappedDonor.Ref

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.CappedDonorReadback
section _Consolidated_007

/-! # The HIGH/LOW readback consumer from explicit chart receipts (newapproach2 §7 of new4)

The **semantic half** of the probe readback of the reviewer's new4 §7: what an admissible
two-threshold state reads back once the physical charts have supplied their receipts.  Nothing
here constructs a state or a physical probe; the receipts are explicit hypotheses.

* **The high chart** (`LowRef.high_readback`, new4 §7.1): at a cutoff where the cap is present,
  with a positive gate and the **actual cap and reference values** (the receipts of a bounded
  grade-`N` chart), HIGH pins the stored cutoff to the actual cut (`cut_actual_lt_cap`: the actual
  cut lies strictly below the actual cap by the endpoint margin, so `b ∧ H = B` cancels), the
  receiving relation reads every donor non-top request field back literally (`nonTop_readback`),
  hence the non-top maximum is strictly below the stored cutoff as soon as the actual cut is
  positive (the block-zero comparison reference of audit18 §5 supplies that), and the stored
  cutoff is strictly below the cap field.  That is exactly LOW's antecedent, obtained from
  numerical receipts — not from the donor's non-top tags.
* **The low chart makes LOW exact** (`LowRef.readback`, new4 §7.2): with, in addition, the low
  frontier **top** (`LowRef.eC_top`: the owner and the low source read top, the receipt of a
  grade-`K` controller with value top), LOW forces every donor-top request field to be top.
  Together, the current request section **is** the donor labelling (`readback_eq`).

**The probe contract** (`LowRef.readback_of_actualFace`): every receipt except the rendered
state's admissibility and the gate is the value of the **actual private labelling at an actual
occurrence**, so a probe section that retains the actual private face literally supplies them
all at once.  Receipt by receipt:

* `hcap` (the cap value): supplied by the full-scope grade-`N` controller `F.cell` of the
  reference context (`Ref.cap`, `cap_cell`); its chart is the cap's own row `E_cap` on `Low`
  through the exact bounded witness `Ref.exists_witness` — the grade-`N` chart, clipped at `H`.
* `href i` (the reference values): supplied by the block representatives `C.repBase i`
  (`Ref.ref`, `vact_ref`), block `0` included; read through the same grade-`N` chart
  (`read_ref_rep`).
* `hcut` (the positive actual cut): supplied by the block-zero comparison representative
  (audit18 §5, `exists_ref_zero`); no chart, an order fact (`cut_actual`).
* `hc`, `hr` (the owner and the low source top): supplied by the surviving full-scope grade-`K`
  owner `c` and the lost top `r` of the protected-flexibility alternative — both **actual tops**
  (`LowRef.exists_of_protectedFlex_top`); their chart is the owner's own row `E_c` through the
  exact bounded witness `LowRef.exists_witness` — the grade-`K` chart, uncapped since
  `vact c = ⊤`.
* `hg` (the positive gate): a grade-one node of the probe kept non-bottom by bottom-pattern
  realization (new4 §8); no chart.
* `hS` (`TAdmissible` at `j ≥ N`): the rendered two-threshold state of the probe section; built
  from the guarded source rows of the probe (new4 §§3–6), HIGH through the cap's row and LOW
  through `c`'s row.
The last two items are the physical obligations proper: rendering an arbitrary lawful probe
section as an admissible two-threshold state (with its charts the witnesses of the two installed
rows above), and bottom-pattern realization keeping the gate node positive.  Nothing here asserts
either; `readback_of_actualFace` states exactly what they must deliver.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

namespace CappedDonor

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

/-- The actual cut lies strictly below the actual cap (the endpoint margin). -/
theorem cut_actual_lt_cap : R.cut R.vactL < R.vact R.cap := by
  rw [R.cut_actual]
  exact (Finset.sup_lt_iff R.cap_pos).mpr fun i _ => R.margin i

variable {K : ℕ} (L : R.LowRef K)

/-- The low frontier is top when the owner and the low source read top. -/
theorem LowRef.eC_top {j : ℕ} (hj : K ≤ j) {v : C.scheme.below (effC J j) → ExtOrd}
    (hc : v (L.cC hj) = ⊤) (hr : v (L.rC hj) = ⊤) : L.eC hj v = ⊤ := by
  unfold LowRef.eC LowRef.e
  rw [L.lowD_cL, L.lowD_r, hc, hr, extVisibilityReplace_top, min_self]

/-- **The high chart** (new4 §7.1): with the cap present, a positive gate and the actual cap and
reference values, the stored cutoff is the actual cut, every donor non-top request field reads
the donor label literally, the non-top maximum lies strictly below the stored cutoff whenever the
actual cut is positive, and the stored cutoff lies strictly below the cap field. -/
theorem LowRef.high_readback {j : ℕ} (hj : N ≤ j) {S : R.TState j} (hS : L.TAdmissible S)
    (hg : S.st.gate ≠ ⊥) (hcap : S.st.v (R.capC hj) = R.vact R.cap)
    (href : ∀ i, S.st.v (CellScheme.below.mono (R.capLe hj) (R.lowRef i)) = R.vact (R.ref i)) :
    S.b = R.cut R.vactL ∧
      (∀ d : P.scheme.below (effP nP j), R.p d.1 ≠ ⊤ → S.st.u d = R.p d.1) ∧
      (⊥ < R.cut R.vactL → S.st.nonTopMax < S.b) ∧ S.b < S.st.capField := by
  have hcut : R.cut (R.lowC hj S.st.v) = R.cut R.vactL := cut_congr hcap href
  have hhigh := hS.high hj hg
  rw [hcut, hcap] at hhigh
  have hlt := cut_actual_lt_cap (R := R)
  have hb : S.b = R.cut R.vactL := by
    have h1 : min (R.cut R.vactL) (R.vact R.cap) = min S.b (R.vact R.cap) := by
      rw [min_eq_left hlt.le, hhigh]
    exact eq_of_capAgree_of_lt h1 hlt
  obtain ⟨hnon, -⟩ := R.nonTop_readback hj hS.adm hg hcap href
  refine ⟨hb, hnon, fun hpos => ?_, ?_⟩
  · rw [hb, S.st.nonTopMax_lt_iff hpos]
    intro d hd
    have h2 : S.st.u (reqCell d ((R.gradeP_lt_N d).le.trans hj)) = R.p d :=
      hnon (reqCell d ((R.gradeP_lt_N d).le.trans hj)) hd
    rw [S.st.sourceProfile_req_of_present d ((R.gradeP_lt_N d).le.trans hj), h2]
    by_cases hbot : R.p d = ⊥
    · rw [hbot]; exact hpos
    · exact R.p_lt_cut_actual ⟨hbot, hd⟩
  · rw [S.st.capField_of_present hj, hcap, hb]
    exact hlt

/-- **The low chart makes LOW exact** (new4 §7.2): with the receipts of the high chart, a
positive actual cut and the low frontier top, every request field reads the donor label
literally — the donor tops as top. -/
theorem LowRef.readback {j : ℕ} (hj : N ≤ j) (hcut : ⊥ < R.cut R.vactL) {S : R.TState j}
    (hS : L.TAdmissible S) (hg : S.st.gate ≠ ⊥) (hcap : S.st.v (R.capC hj) = R.vact R.cap)
    (href : ∀ i, S.st.v (CellScheme.below.mono (R.capLe hj) (R.lowRef i)) = R.vact (R.ref i))
    (he : L.eC (L.K_lt_N.le.trans hj) S.st.v = ⊤) :
    S.b = R.cut R.vactL ∧ ∀ d : P.scheme.below (effP nP j), S.st.u d = R.p d.1 := by
  obtain ⟨hb, hnon, hm, hH⟩ := L.high_readback hj hS hg hcap href
  refine ⟨hb, fun d => ?_⟩
  by_cases hd : R.p d.1 = ⊤
  · have hlow := hS.low (L.K_lt_N.le.trans hj) hg (hm hcut) hH d.1 hd
    rw [he, max_eq_right le_top] at hlow
    rw [hd]
    exact top_le_iff.mp hlow
  · exact hnon d hd

/-- The readback in section form, with the low receipt as the owner and the low source reading
top. -/
theorem LowRef.readback_eq {j : ℕ} (hj : N ≤ j) (hcut : ⊥ < R.cut R.vactL) {S : R.TState j}
    (hS : L.TAdmissible S) (hg : S.st.gate ≠ ⊥) (hcap : S.st.v (R.capC hj) = R.vact R.cap)
    (href : ∀ i, S.st.v (CellScheme.below.mono (R.capLe hj) (R.lowRef i)) = R.vact (R.ref i))
    (hc : S.st.v (L.cC (L.K_lt_N.le.trans hj)) = ⊤)
    (hr : S.st.v (L.rC (L.K_lt_N.le.trans hj)) = ⊤) :
    S.b = R.cut R.vactL ∧ S.st.u = fun d => R.p d.1 := by
  obtain ⟨hb, hu⟩ := L.readback hj hcut hS hg hcap href (L.eC_top _ hc hr)
  exact ⟨hb, funext hu⟩

/-- **The probe contract**: a rendered admissible two-threshold state at a cutoff with the cap
present, whose private section is the **actual private labelling** (the probe retains the actual
private face literally), with a positive gate, a positive actual cut, and a low reference whose
owner and low source are actual tops, reads the donor labelling back literally.  Every chart
receipt of `readback_eq` is discharged by the retained actual face. -/
theorem LowRef.readback_of_actualFace {j : ℕ} (hj : N ≤ j) (hcut : ⊥ < R.cut R.vactL)
    {S : R.TState j} (hS : L.TAdmissible S) (hg : S.st.gate ≠ ⊥)
    (hv : ∀ d, S.st.v d = R.vact d.1) (hc : R.vact L.c = ⊤) (hr : R.vact L.r.1 = ⊤) :
    S.b = R.cut R.vactL ∧ S.st.u = fun d => R.p d.1 :=
  L.readback_eq hj hcut hS hg (hv _) (fun _ => hv _) ((hv _).trans hc) ((hv _).trans hr)

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.CappedDonorCappedReadback
section _Consolidated_008

/-! # One-chart capped readback

The readback calculation of the upper-only route (newapproach16 new29 §3, new31 §5): from the
**ordinary** numerical relation of an admissible source at a cutoff `j ≥ N`, one normalized
witness `σ` through `N` that reads the source's donor section as a section `u` capped at a height
`m ≥ H`, the actual cap and reference labels literally, and a positive gate, conclude the
**capped** donor equality

  `u d ∧ β = p d ∧ β`,  `β = R.cut R.vactL`.

No LOW clause, no low reference, no extracted two-threshold state, no synchronization and no
bottom reflection of `σ` are used, and the source's anchor is arbitrary.  For a donor top this
gives `u d ≥ β`, not literal top — exactly the distinction that lets LOW be omitted; literal
donor tops remain `LowRef.readback_of_actualFace`'s business.

* `gate_of_trigger`: one actual row inequality `x ≤ st.gate` with `σ x ≠ ⊥` activates the source.
* `capC_ne_bot_of_read`: the source cap is positive because its image is the actual cap.
* `capped_readback`: the calculation, through `cut_map`/`sel_map`, `cut_congr`/`sel_congr` and
  `sel_actual`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.CappedDonor.Ref

open Transform Value ExtOrd
noncomputable section

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

/-- One positive trigger activates the source: a row entry below the source gate with nonbottom
image forces the source gate nonbottom (monotonicity and `σ ⊥ = ⊥`). -/
theorem gate_of_trigger {j : ℕ} {st : R.State j} {σ : ExtOrd → ExtOrd} (hmono : Monotone σ)
    (hbot : σ ⊥ = ⊥) {x : ExtOrd} (hle : x ≤ st.gate) (hx : σ x ≠ ⊥) : st.gate ≠ ⊥ := by
  intro hz
  apply hx
  rw [hz] at hle
  exact le_bot_iff.mp ((hmono hle).trans_eq hbot)

/-- The source cap is positive once its image is the actual cap. -/
theorem capC_ne_bot_of_read {j : ℕ} (hj : N ≤ j) {st : R.State j} {σ : ExtOrd → ExtOrd}
    (hbot : σ ⊥ = ⊥) (hcap : σ (st.v (R.capC hj)) = R.vact R.cap) : st.v (R.capC hj) ≠ ⊥ := by
  intro hz
  rw [hz, hbot] at hcap
  exact (ne_bot_of_gt R.cap_pos) hcap.symm

/-- **One-chart capped readback.**  For an admissible source `st` at cutoff `j ≥ N` with positive
gate, a witness `σ` through `N` reading its donor section as `u` capped at `m ≥ vact cap`, and
the actual cap and reference labels literally:
`min (u d) (cut vactL) = min (p d) (cut vactL)` at every present donor cell. -/
theorem capped_readback {j : ℕ} (hj : N ≤ j) {st : R.State j} (hst : R.Admissible st)
    {Kσ : ℕ} (hK : N ≤ Kσ) {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop Kσ) σ)
    {m : ExtOrd} (hm : R.vact R.cap ≤ m) {u : P.scheme.below (effP nP j) → ExtOrd}
    (hu : ∀ d, σ (st.u d) = min (u d) m)
    (hcap : σ (st.v (R.capC hj)) = R.vact R.cap)
    (href : ∀ i, σ (st.v (CellScheme.below.mono (R.capLe hj) (R.lowRef i))) = R.vact (R.ref i))
    (hg : st.gate ≠ ⊥) (d : P.scheme.below (effP nP j)) :
    min (u d) (R.cut R.vactL) = min (R.p d.1) (R.cut R.vactL) := by
  have hvcap : st.v (R.capC hj) ≠ ⊥ := capC_ne_bot_of_read hj hσ.bot hcap
  have hrel := hst.relation hj hg hvcap d
  -- the cut and the selector of the source's image are the actual ones: they depend only on the
  -- cap and the references, which are read literally
  have hcut : σ (R.cut (R.lowC hj st.v)) = R.cut R.vactL := by
    rw [← cut_map hσ hK]
    exact cut_congr hcap href
  have hsel : σ (R.sel (R.lowC hj st.v) d.1) = min (R.p d.1) (R.cut R.vactL) := by
    rw [← sel_map hσ hK,
      sel_congr (v₁ := fun e => σ (R.lowC hj st.v e)) (v₂ := R.vactL) hcap href, sel_actual]
  have h := congrArg σ hrel
  rw [hσ.mono.map_min, hu, hcut, hsel] at h
  have hβm : R.cut R.vactL ≤ m := (cut_actual_lt_cap (R := R)).le.trans hm
  rwa [min_assoc, min_eq_right hβm] at h

end
end VaughtConjecture.Knight.CappedDonor.Ref

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.CappedDonorComparisonRequest
section _Consolidated_009

/-! # Reference acquisition above a requested cutoff

The ordinary `Ref` side of the upper-only receiver (newapproach16 new29 §4): reference data
acquired in the model with the actual cut above a requested comparison cutoff `δ = ofOrd ν`, and
with the geometric receipts of the construction exported.  No characteristic-arity, anchor,
flexibility, low-reference or LOW hypothesis is used.

`exists_ref_above_cut_min`: add the comparison-only request `(limitPart ν, finitePart ν)` to the
donor's requests.  The reference context is acquired with the threshold above the observed and
requested offsets (`exists_referenceContext_margin'`), so `finitePart ν < N` and the comparison
block's endpoint `limitPart ν + N` exceeds `ν`; the actual cut is the maximum of the endpoints
(`cut_actual`) with the block map the block itself (`μ = Subtype.val`, retained by
`ref_of_referenceContext'`), hence `δ < β`; the endpoint margin gives `β < H`
(`cut_actual_lt_cap`).  The context arity equals the threshold (`J = N`: the construction pads
to arity `N - 1` and takes one coface step carrying the cap), and the literal root/face
identifications are exported (`A`, `A'`, `KA = n`, the common face).  The threshold is acquired
above a requested floor `Nmin` as well as above the donor arity (`exists_referenceContext_margin'`
at `max (n + 1) Nmin`), so a small-cutoff restriction of a consumer never limits receiving;
`exists_ref_above_cut'` and `exists_ref_above_cut` are the corollaries without the floor.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe w

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan

namespace CappedDonor

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}

/-- **Reference acquisition above a requested cutoff and a requested threshold floor**: the
threshold exceeds both `Nmin` and the donor arity, with `J = N`, the block map, the faces, the
representatives and offsets, the **literal common-face identification** (`HEq Rf.face
(commonFace …)`), and `δ < β < H`. -/
theorem exists_ref_above_cut_min (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (q : S α.1 (n + 1)) (hq : IsCoface p q) (ν : Ordinal.{0}) (hν : ν < α.1) (Nmin : ℕ) :
    ∃ (C : ReferenceContext R t (⟨limitPart ν, finitePart ν⟩ :: donorRequests q))
      (F : C.FullController)
      (Rf : Ref ↥(blocksOf (⟨limitPart ν, finitePart ν⟩ :: donorRequests q)) n C.N C.m
        q.scheme C.p₀.scheme),
      Rf.p = q.label ∧ Rf.vact = C.p₀.label ∧ Rf.cap = F.cell ∧ Rf.KA = n ∧
      Rf.A' = Finset.univ.image C.proj ∧ Rf.A = Finset.univ.image Fin.castSuccEmb ∧
      Rf.μ = Subtype.val ∧ Rf.C₀ = Finset.univ ∧ Rf.ref = (fun i => C.repBase i.1) ∧
      Rf.off = (fun i => C.repOff i.1) ∧
      (∃ (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
        (hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme)
        (hvC : Finset.univ.image C.proj ∈ C.p₀.scheme.scheme.plan)
        (hC : C.p₀.scheme.restrictFace C.proj hvC = p.scheme),
        HEq Rf.face (commonFace Fin.castSuccEmb hvP hP C.proj hvC hC n)) ∧
      C.m = C.N ∧ Nmin < C.N ∧ n + 1 < C.N ∧
      ofOrd ν < Rf.cut Rf.vactL ∧ Rf.cut Rf.vactL < Rf.vact Rf.cap := by
  set reqs : List BlockRequest := ⟨limitPart ν, finitePart ν⟩ :: donorRequests q with hreqs_def
  have hreqs : ∀ r ∈ reqs, Value.IsNonSuccessor r.block ∧ r.block < α.1 := by
    intro r hr
    rcases List.mem_cons.mp hr with rfl | hr
    · exact ⟨isNonSuccessor_limitPart ν, (limitPart_le ν).trans_lt hν⟩
    · exact donorRequests_ok q r hr
  obtain ⟨C, hmax, hcap_pos, hmargin, hm⟩ :=
    exists_referenceContext_margin' hM p hp reqs hreqs (max (n + 1) Nmin)
  have hNmin : n + 1 < C.N := (le_max_left _ _).trans_lt hmax
  obtain ⟨F, Rf, h1, h2, h3, h4, h5, h6, hμ, h7, h8, h9, hface⟩ :=
    ref_of_referenceContext' hM p hp q hq hreqs (fun r hr => List.mem_cons_of_mem _ hr) C hNmin
      hcap_pos hmargin
  refine ⟨C, F, Rf, h1, h2, h3, h4, h5, h6, hμ, h7, h8, h9, hface, hm,
    (le_max_right _ _).trans_lt hmax, hNmin, ?_, Ref.cut_actual_lt_cap (R := Rf)⟩
  have hmem : limitPart ν ∈ blocksOf reqs := mem_blocksOf.mpr ⟨_, List.mem_cons_self, rfl⟩
  have hoff : finitePart ν < C.N := C.offset_lt _ List.mem_cons_self
  rw [Rf.cut_actual]
  refine lt_of_lt_of_le ?_ (Finset.le_sup (f := fun i : ↥(blocksOf reqs) =>
    ofOrd (Rf.μ i + C.N)) (Finset.mem_univ ⟨limitPart ν, hmem⟩))
  rw [hμ]
  change ofOrd ν < ofOrd (limitPart ν + C.N)
  rw [ofOrd_lt_ofOrd]
  calc ν = limitPart ν + finitePart ν := (decomposition ν).symm
    _ < limitPart ν + C.N := (add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr hoff)

/-- **Reference acquisition above a requested cutoff**, with `J = N`, the block map, the faces,
the representatives and offsets, the **literal common-face identification** (`HEq Rf.face
(commonFace …)`), and `δ < β < H` (the threshold floor of `exists_ref_above_cut_min` dropped). -/
theorem exists_ref_above_cut' (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (q : S α.1 (n + 1)) (hq : IsCoface p q) (ν : Ordinal.{0}) (hν : ν < α.1) :
    ∃ (C : ReferenceContext R t (⟨limitPart ν, finitePart ν⟩ :: donorRequests q))
      (F : C.FullController)
      (Rf : Ref ↥(blocksOf (⟨limitPart ν, finitePart ν⟩ :: donorRequests q)) n C.N C.m
        q.scheme C.p₀.scheme),
      Rf.p = q.label ∧ Rf.vact = C.p₀.label ∧ Rf.cap = F.cell ∧ Rf.KA = n ∧
      Rf.A' = Finset.univ.image C.proj ∧ Rf.A = Finset.univ.image Fin.castSuccEmb ∧
      Rf.μ = Subtype.val ∧ Rf.C₀ = Finset.univ ∧ Rf.ref = (fun i => C.repBase i.1) ∧
      Rf.off = (fun i => C.repOff i.1) ∧
      (∃ (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
        (hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme)
        (hvC : Finset.univ.image C.proj ∈ C.p₀.scheme.scheme.plan)
        (hC : C.p₀.scheme.restrictFace C.proj hvC = p.scheme),
        HEq Rf.face (commonFace Fin.castSuccEmb hvP hP C.proj hvC hC n)) ∧
      C.m = C.N ∧ n + 1 < C.N ∧
      ofOrd ν < Rf.cut Rf.vactL ∧ Rf.cut Rf.vactL < Rf.vact Rf.cap := by
  obtain ⟨C, F, Rf, h1, h2, h3, h4, h5, h6, hμ, h7, h8, h9, hface, hm, -, hNmin, hlt, hH⟩ :=
    exists_ref_above_cut_min hM p hp q hq ν hν 0
  exact ⟨C, F, Rf, h1, h2, h3, h4, h5, h6, hμ, h7, h8, h9, hface, hm, hNmin, hlt, hH⟩

/-- **Reference acquisition above a requested cutoff** (the face receipts of
`exists_ref_above_cut'` dropped). -/
theorem exists_ref_above_cut (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (q : S α.1 (n + 1)) (hq : IsCoface p q) (ν : Ordinal.{0}) (hν : ν < α.1) :
    ∃ (C : ReferenceContext R t (⟨limitPart ν, finitePart ν⟩ :: donorRequests q))
      (F : C.FullController)
      (Rf : Ref ↥(blocksOf (⟨limitPart ν, finitePart ν⟩ :: donorRequests q)) n C.N C.m
        q.scheme C.p₀.scheme),
      Rf.p = q.label ∧ Rf.vact = C.p₀.label ∧ Rf.cap = F.cell ∧ Rf.KA = n ∧
      Rf.A' = Finset.univ.image C.proj ∧ Rf.A = Finset.univ.image Fin.castSuccEmb ∧
      Rf.μ = Subtype.val ∧ C.m = C.N ∧ n + 1 < C.N ∧
      ofOrd ν < Rf.cut Rf.vactL ∧ Rf.cut Rf.vactL < Rf.vact Rf.cap := by
  obtain ⟨C, F, Rf, h1, h2, h3, h4, h5, h6, hμ, -, -, -, -, hm, hNmin, hlt, hH⟩ :=
    exists_ref_above_cut' hM p hp q hq ν hν
  exact ⟨C, F, Rf, h1, h2, h3, h4, h5, h6, hμ, hm, hNmin, hlt, hH⟩

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.CappedDonorRepairPackage
section _Consolidated_010

/-! # The scalar repair package of the ordinary final catalogue

The two scalar producers consumed by the physical final-grade layer's decoding
(`FinalGateDecoding.decode_source_prefix` on the integration branch, and its selected-display
decoder), composed from the existing private fibre, normalization, terminal insertion and the
supported inverse — none of whose machinery is re-proved here.

* **`positive_cap_repair`**: from a canonical admitted source `a` (a member of the fixed
  `Catalogue`) and a lawful **proper** private prescription agreeing with `a`'s private part at a
  source-grid endpoint `grid N B`: an admitted proper complete vector `b₀` retaining the
  prescription literally, with complete-field prefix agreement at the endpoint; its canonical
  normalization, a member of the **same** catalogue, with the same capped prefix agreement; and
  the actual supported inverse `κ` — a witness through `N` decoding `b₀` exactly from its
  normalization, fixing every unused grid endpoint below the cut (`fix_sourceGrid` gives the
  `sourceGrid` form) and every supported orbit of `a` below the cut, and reaching the cut.
* **`bottom_supply`**: independent bottom-cap private supply — from the zero admitted state,
  install an arbitrary lawful private prescription, **literal top included**, with the gate off;
  terminal insertion then gives a member of the catalogue with an exact decoder reading the
  installed prescription back.

Nothing here asserts a physical section, a display, admission of an arbitrary section or any
upward admission.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.CappedDonor.Ref

open Transform Value ExtOrd
noncomputable section

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

/-- A witness fixing every grid endpoint below `B` fixes every source-grid value below the cut
`grid N B` (bottom included). -/
theorem fix_sourceGrid {κ : ExtOrd → ExtOrd} (hbot : κ ⊥ = ⊥) {B : ℕ}
    (hfix : ∀ b < B, κ (CanonicalPairedInverse.grid N b) = CanonicalPairedInverse.grid N b)
    (n : ℕ) : ∀ z ∈ PairedSlotComparison.sourceGrid N n, z < CanonicalPairedInverse.grid N B →
      κ z = z := by
  classical
  intro z hz hlt
  rcases Finset.mem_insert.mp hz with rfl | hz
  · exact hbot
  · obtain ⟨b, -, rfl⟩ := Finset.mem_image.mp hz
    refine hfix b ?_
    by_contra hle
    apply not_le.mpr hlt
    change ofOrd (Ordinal.omega0 * B + N) ≤ ofOrd (Ordinal.omega0 * b + N)
    exact ofOrd_le_ofOrd.mpr (add_le_add_left (omul_le_omul (not_lt.mp hle)) _)

/-- **Positive-cap repair through normalization and the supported inverse.** -/
theorem positive_cap_repair {a : Field P C → ExtOrd} (ha : a ∈ R.Catalogue)
    {v₁ : C.scheme.below (effC J N) → ExtOrd} (hv₁ : RespectsSemanticsBelow C.rows (effC J N) v₁)
    (hv₁p : ∀ d, v₁ d ≠ ⊤) {B : ℕ}
    (hagree : ∀ d, min (v₁ d) (CanonicalPairedInverse.grid N B) =
      min (a (.priv d.1)) (CanonicalPairedInverse.grid N B)) :
    ∃ b₀ : Field P C → ExtOrd, R.Admitted b₀ ∧ (∀ f, b₀ f ≠ ⊤) ∧
      (∀ d : C.scheme.below (effC J N), b₀ (.priv d.1) = v₁ d) ∧
      (∀ f, min (b₀ f) (CanonicalPairedInverse.grid N B) =
        min (a f) (CanonicalPairedInverse.grid N B)) ∧
      PairedSlotEncoding.normalize N b₀ ∈ R.Catalogue ∧
      (∀ f, min (PairedSlotEncoding.normalize N b₀ f) (CanonicalPairedInverse.grid N B) =
        min (a f) (CanonicalPairedInverse.grid N B)) ∧
      ∃ κ : ExtOrd → ExtOrd, Witness (gTop N) κ ∧
        (∀ f, κ (PairedSlotEncoding.normalize N b₀ f) = b₀ f) ∧
        (∀ b < B, κ (CanonicalPairedInverse.grid N b) = CanonicalPairedInverse.grid N b) ∧
        CanonicalPairedInverse.grid N B ≤ κ (CanonicalPairedInverse.grid N B) ∧
        ∀ f, a f < CanonicalPairedInverse.grid N B → ∀ k ≤ N, ∀ i ≤ k,
          κ (extVisibilityReplace (a f) k i) = extVisibilityReplace (a f) k i := by
  obtain ⟨hinv, hadm⟩ := ha
  have hgrid : SelfVis N (CanonicalPairedInverse.grid N B) :=
    CanonicalPairedInverse.grid_visible N B
  have hne : CanonicalPairedInverse.grid N B ≠ ⊥ := ofOrd_ne_bot _
  obtain ⟨b₁, hb₁, hpriv₁, hrec₁⟩ := hadm.private_repair hv₁ hgrid hne hagree
  obtain ⟨b₀, hb₀, hprop, hpre, hlit, -, -, -⟩ :=
    hb₁.exists_terminal (Ordinal.omega0 * B + N)
  have hpre' : ∀ f, min (b₀ f) (CanonicalPairedInverse.grid N B) =
      min (a f) (CanonicalPairedInverse.grid N B) := fun f => (hpre f).trans (hrec₁ f)
  have hag : ∀ f, min (a f) (CanonicalPairedInverse.grid N B) =
      min (b₀ f) (CanonicalPairedInverse.grid N B) := fun f => (hpre' f).symm
  refine ⟨b₀, hb₀, hprop, fun d => ?_, hpre', hb₀.normalize_mem_catalogue hprop, fun f => ?_, ?_⟩
  · rw [hlit _ (by rw [hpriv₁ d]; exact hv₁p d), hpriv₁ d]
  · exact CanonicalPairedProfiles.normalize_cap (Field P C) N hinv hag f
  · exact CanonicalPairedInverse.exists_supported_inverse hinv hprop hag

/-- **Independent bottom-cap private supply, with a supported decoder.**  From the zero
admitted state, an arbitrary lawful private prescription — literal top included — is installed
with the gate off; terminal insertion gives a member of the catalogue with an exact decoder
reading it back, every output of which is supported by the installed vector (bottom and top
allowed). -/
theorem bottom_supply' {v₁ : C.scheme.below (effC J N) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J N) v₁) :
    ∃ a : Field P C → ExtOrd, R.Admitted a ∧
      (∀ d : C.scheme.below (effC J N), a (.priv d.1) = v₁ d) ∧ a .gate = ⊥ ∧
      ∃ b₀ : Field P C → ExtOrd, R.Admitted b₀ ∧ (∀ f, b₀ f ≠ ⊤) ∧
        PairedSlotEncoding.normalize N b₀ ∈ R.Catalogue ∧
        ∃ δ : ExtOrd → ExtOrd, Witness (gTop N) δ ∧
          (∀ f, δ (PairedSlotEncoding.normalize N b₀ f) = a f) ∧
          ∀ x, OrbitPrefixSupport.Supported N ({⊤} : Set ExtOrd) a (δ x) := by
  obtain ⟨st₁, hst₁, hv, -, -, -⟩ := R.exists_private_lift (zeroState_admissible N) hv₁
    (selfVis_bot _) (fun d => by simp only [min_bot_right])
  let st₂ : R.State N := Ref.gateOff (resync st₁)
  have hadm : R.Admitted st₂.sourceProfile :=
    ⟨st₂, hst₁.resync.gateOff, (resync_synchronized hst₁).gateOff R.one_le_N,
      extVisibilityReplace_bot _ _, rfl⟩
  obtain ⟨b₀, hb₀, hprop, -, -, hnorm, hmem, δ, hδ, hread, hsupp⟩ := hadm.exists_terminal' 0
  refine ⟨st₂.sourceProfile, hadm, fun d => ?_, ?_, b₀, hb₀, hprop, ⟨hmem, hnorm⟩, δ, hδ, hread,
    hsupp⟩
  · rw [State.sourceProfile_of_present _ ((present_priv_iff N d.1).mp d.2)]
    change st₁.v ⟨d.1, _⟩ = v₁ d
    rw [hv]
    exact congrArg v₁ (Subtype.ext rfl)
  · rw [State.sourceProfile_of_present _ (show (Field.gate : Field P C).grade ≤ N from R.one_le_N)]
    rfl

/-- **Independent bottom-cap private supply** (the decoder's support conjunct dropped). -/
theorem bottom_supply {v₁ : C.scheme.below (effC J N) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J N) v₁) :
    ∃ a : Field P C → ExtOrd, R.Admitted a ∧
      (∀ d : C.scheme.below (effC J N), a (.priv d.1) = v₁ d) ∧ a .gate = ⊥ ∧
      ∃ b₀ : Field P C → ExtOrd, R.Admitted b₀ ∧ (∀ f, b₀ f ≠ ⊤) ∧
        PairedSlotEncoding.normalize N b₀ ∈ R.Catalogue ∧
        ∃ δ : ExtOrd → ExtOrd, Witness (gTop N) δ ∧
          ∀ f, δ (PairedSlotEncoding.normalize N b₀ f) = a f := by
  obtain ⟨a, h1, h2, h3, b₀, h4, h5, h6, δ, hδ, hread, -⟩ := bottom_supply' (R := R) hv₁
  exact ⟨a, h1, h2, h3, b₀, h4, h5, h6, δ, hδ, hread⟩

end
end VaughtConjecture.Knight.CappedDonor.Ref

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.CappedDonorDecoderStage
section _Consolidated_011

/-! # Selected-decoder support and the stage bound

Exact readback of the original fields does not bound the *auxiliary* labels of a selected
display: the decoder is also applied to unused grid points and to the terminal region.  The
strengthened terminal insertion (`Admitted.exists_terminal'`) sends **every** value to one
supported by the original field vector with bottom and top allowed
(`OrbitPrefixSupport.Supported N {⊤} a`).  This file derives the stage bound from that support:

* `supported_lt_limit`: at a limit `λ`, a value supported by a vector whose proper entries lie
  below `λ` and by a set whose non-top members lie below `λ` is itself below `λ` unless it is top
  (replacement never crosses a limit, `evr_lt_of_lt_limit`).
* `bottom_supply_lt_stage`: at a nonzero limit stage `α`, if every proper original field of the
  bottom-cap supply is below `α`, every proper decoded value is below `α` — unused grid points
  and the terminal region included, gate-off sources included.

No model-side receiving wrapper is introduced.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.CappedDonor.Ref

open Transform Value ExtOrd
noncomputable section

/-- A supported value below a limit: replacement never crosses the limit, and the supporting set
is below it apart from top. -/
theorem supported_lt_limit {X : Type*} {K : ℕ} {l : Ordinal.{0}} (hl : limitPart l = l)
    {S : Set ExtOrd} (hS : ∀ z ∈ S, z ≠ ⊤ → z < ofOrd l) {a : X → ExtOrd}
    (ha : ∀ f, a f ≠ ⊤ → a f < ofOrd l) {x : ExtOrd}
    (hx : OrbitPrefixSupport.Supported K S a x) (hne : x ≠ ⊤) : x < ofOrd l := by
  rcases hx with rfl | hS' | ⟨f, i, -, rfl⟩
  · exact bot_lt_ofOrd _
  · exact hS x hS' hne
  · by_cases hf : a f = ⊤
    · rw [hf, extVisibilityReplace_top] at hne
      exact absurd rfl hne
    · exact evr_lt_of_lt_limit hl (ha f hf) K i

/-- The bound for values supported by the original vector with only top added. -/
theorem supported_top_lt_limit {X : Type*} {K : ℕ} {l : Ordinal.{0}} (hl : limitPart l = l)
    {a : X → ExtOrd} (ha : ∀ f, a f ≠ ⊤ → a f < ofOrd l) {x : ExtOrd}
    (hx : OrbitPrefixSupport.Supported K ({⊤} : Set ExtOrd) a x) (hne : x ≠ ⊤) :
    x < ofOrd l :=
  supported_lt_limit hl (fun _ hz hz' => absurd (Set.mem_singleton_iff.mp hz) hz') ha hx hne

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

/-- **The stage bound of the bottom-cap selected display.**  At a nonzero limit stage `α`, the
bottom-cap private supply's decoder sends every value whose original fields are proper and below
`α` to a value below `α`, unless it is top: unused grid points and the terminal region included,
the gate off. -/
theorem bottom_supply_lt_stage (α : LimitStage) {v₁ : C.scheme.below (effC J N) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J N) v₁) :
    ∃ a : Field P C → ExtOrd, R.Admitted a ∧
      (∀ d : C.scheme.below (effC J N), a (.priv d.1) = v₁ d) ∧ a .gate = ⊥ ∧
      ∃ b₀ : Field P C → ExtOrd, R.Admitted b₀ ∧ (∀ f, b₀ f ≠ ⊤) ∧
        PairedSlotEncoding.normalize N b₀ ∈ R.Catalogue ∧
        ∃ δ : ExtOrd → ExtOrd, Witness (gTop N) δ ∧
          (∀ f, δ (PairedSlotEncoding.normalize N b₀ f) = a f) ∧
          ((∀ f, a f ≠ ⊤ → a f < ofOrd α.1) → ∀ x, δ x ≠ ⊤ → δ x < ofOrd α.1) := by
  obtain ⟨a, h1, h2, h3, b₀, h4, h5, h6, δ, hδ, hread, hsupp⟩ := bottom_supply' (R := R) hv₁
  refine ⟨a, h1, h2, h3, b₀, h4, h5, h6, δ, hδ, hread, fun ha x hne => ?_⟩
  exact supported_top_lt_limit (limitPart_eq_self_of_isNonSuccessor (Or.inr α.2)) ha (hsupp x) hne

end
end VaughtConjecture.Knight.CappedDonor.Ref

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.GrowthFilteredRoot
section _Consolidated_012

/-! # Filtered literal common roots for growth repairs

Restriction identities supply the actual cutoff bijections and lawfulness
transport. Compatibility with a supplied relative datum is an explicit literal
occurrence identity, not an assumption of filtered lawfulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd AmalgamationPlan CappedDonor
noncomputable section

section Nominal
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

def cutoffEquiv (B : Finset ι) (j : ℕ) :
    D.below (B, min j B.card) ≃ D.below (B, j) where
  toFun d := ⟨d.1, d.2.1, (le_min_iff.mp d.2.2).1⟩
  invFun d := ⟨d.1, d.2.1, le_min d.2.2
    ((D.grade_le_card_scope d.1).trans (Finset.card_le_card d.2.1))⟩
  left_inv _ := rfl
  right_inv _ := rfl

theorem cutoff_respects {sem : Semantics D} (B : Finset ι) (j : ℕ)
    (p : D.below (B, min j B.card) → ExtOrd) :
    RespectsSemanticsBelow sem (B, min j B.card) p ↔
      RespectsSemanticsBelow sem (B, j) (p ∘ (cutoffEquiv B j).symm) :=
  respects_iff_of_equiv (cutoffEquiv B j) (fun _ => rfl) (fun _ _ => Iff.rfl)
    (fun _ _ _ => rfl) p

/-- Original-scheme lifting at a nominal cutoff, including an empty filtered
root. The output remains on the actual full original lower domain. -/
theorem extend_cutoff {sem : Semantics D} (hb : sem.IsBountiful)
    {B : Finset ι} (hB : B ∈ D.plan) {j : ℕ}
    {p : D.below (B, j) → ExtOrd} {q : D.below (A, j) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (B, j) p)
    (hq : RespectsSemanticsBelow sem (A, j) q)
    {γ : ExtOrd} (hγ : SelfVis j γ)
    (hag : ∀ d, min (q (CellScheme.below.mono
      (show GradedLe (B, j) (A, j) from ⟨D.isPlan.subset_of_mem hB, le_rfl⟩) d)) γ =
        min (p d) γ) :
    ∃ q', RespectsSemanticsBelow sem (A, j) q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      ∀ d, q' (CellScheme.below.mono
        (show GradedLe (B, j) (A, j) from ⟨D.isPlan.subset_of_mem hB, le_rfl⟩) d) = p d := by
  by_cases hz : 0 < min j B.card
  · have hsub := D.isPlan.subset_of_mem hB
    have hp' : RespectsSemanticsBelow sem (B, min j B.card)
        (p ∘ cutoffEquiv B j) := (cutoff_respects B j _).mpr hp
    have hq' : RespectsSemanticsBelow sem (A, min j A.card)
        (q ∘ cutoffEquiv A j) := (cutoff_respects A j _).mpr hq
    obtain ⟨r, hr, hcap, hread⟩ := hb.extend
      (Plan.mem_gradedPlan.mpr ⟨hB, hz, min_le_right _ _⟩)
      (Plan.mem_gradedPlan.mpr ⟨D.isPlan.domain_mem,
        hz.trans_le (min_le_min_left j (Finset.card_le_card hsub)), min_le_right _ _⟩)
      ⟨hsub, min_le_min_left j (Finset.card_le_card hsub)⟩ hp' hq'
      (hγ.mono (min_le_left _ _)) (fun d => hag (cutoffEquiv B j d))
    exact ⟨r ∘ (cutoffEquiv A j).symm, (cutoff_respects A j r).mp hr,
      fun d => hcap ((cutoffEquiv A j).symm d),
      fun d => hread ((cutoffEquiv B j).symm d)⟩
  · refine ⟨q, hq, fun _ => rfl, fun d => ?_⟩
    exact (hz ((D.grade_pos d.1).trans_le ((cutoffEquiv B j).symm d).2.2)).elim
end Nominal

variable {n J r : ℕ} {P : SemScheme (n + 1)} {C : SemScheme J}
  (F : SemScheme r) (fP : Fin r ↪ Fin (n + 1))
  (hvP : Finset.univ.image fP ∈ P.scheme.plan) (hP : P.restrictFace fP hvP = F)
  (fC : Fin r ↪ Fin J) (hvC : Finset.univ.image fC ∈ C.scheme.plan)
  (hC : C.restrictFace fC hvC = F)

abbrev rootMap (j : ℕ) := commonFace fP hvP hP fC hvC hC j

theorem rootMap_grade (j : ℕ) (a : P.scheme.below (Finset.univ.image fP, j)) :
    C.scheme.grade (rootMap F fP hvP hP fC hvC hC j a).1 = P.scheme.grade a.1 :=
  commonFace_grade fP hvP hP fC hvC hC j a

theorem rootMap_lawful (j : ℕ) (p : C.scheme.below (Finset.univ.image fC, j) → ExtOrd) :
    RespectsSemanticsBelow C.rows (Finset.univ.image fC, j) p ↔
      RespectsSemanticsBelow P.rows (Finset.univ.image fP, j)
        (fun a => p (rootMap F fP hvP hP fC hvC hC j a)) :=
  commonFace_respects fP hvP hP fC hvC hC j p

/-- The actual relative-data occurrence map, constructed from literal face
restrictions and containment of the private root in the cap's lower domain. -/
def literalKappa (c : Cell C.scheme)
    (hc : GradedLe (Finset.univ.image fC, r) (C.scheme.cell c)) :
    P.scheme.below (Finset.univ.image fP, r) → C.scheme.below (C.scheme.cell c) :=
  fun a => CellScheme.below.mono hc (rootMap F fP hvP hP fC hvC hC r a)

theorem literalKappa_grade (c : Cell C.scheme)
    (hc : GradedLe (Finset.univ.image fC, r) (C.scheme.cell c))
    (a : P.scheme.below (Finset.univ.image fP, r)) :
    C.scheme.grade (literalKappa F fP hvP hP fC hvC hC c hc a).1 = P.scheme.grade a.1 :=
  rootMap_grade F fP hvP hP fC hvC hC r a

theorem literalKappa_lawful (c : Cell C.scheme)
    (hc : GradedLe (Finset.univ.image fC, r) (C.scheme.cell c))
    {s : C.scheme.below (C.scheme.cell c) → ExtOrd}
    (hs : RespectsSemanticsBelow C.rows (C.scheme.cell c) s) :
    RespectsSemanticsBelow P.rows (Finset.univ.image fP, r)
      (fun a => s (literalKappa F fP hvP hP fC hvC hC c hc a)) :=
  (rootMap_lawful F fP hvP hP fC hvC hC r _).mp (hs.mono hc)

/-- Only actual literal geometry is supplied. Grade preservation and all
filtered transports below are derived, not fields of this record. -/
structure RootAttachment (X : RelativeData C.scheme C.rows P.scheme P.rows) where
  root_eq : X.root = (Finset.univ.image fP, r)
  occurrence : ∀ a : P.scheme.below X.root,
    (X.κ a).1 = (rootMap F fP hvP hP fC hvC hC r
      ⟨a.1, root_eq ▸ a.2⟩).1

namespace RootAttachment
variable {F fP hvP hP fC hvC hC}
  {X : RelativeData C.scheme C.rows P.scheme P.rows}
  (R : RootAttachment F fP hvP hP fC hvC hC X)

include R in
theorem grade (a : P.scheme.below X.root) : C.scheme.grade (X.κ a).1 = P.scheme.grade a.1 := by
  rw [R.occurrence a]
  exact rootMap_grade _ _ _ _ _ _ _ _ _

def full {j : ℕ} (a : P.scheme.below (Finset.univ.image fP, j)) :
    P.scheme.below X.root :=
  ⟨a.1, R.root_eq.symm ▸ show GradedLe (P.scheme.cell a.1)
      (Finset.univ.image fP, r) from ⟨a.2.1, by
    change P.scheme.grade a.1 ≤ r
    have h := (P.scheme.grade_le_card_scope a.1).trans (Finset.card_le_card a.2.1)
    simpa only [Finset.card_image_of_injective _ fP.injective, Finset.card_univ,
      Fintype.card_fin] using h⟩⟩

theorem at_occurrence {j : ℕ} (a : P.scheme.below (Finset.univ.image fP, j)) :
    (rootMap F fP hvP hP fC hvC hC j a).1 = (X.κ (R.full a)).1 := by
  rw [R.occurrence]
  exact commonFace_val_congr _ _ _ _ _ _ _ _ _ rfl

def filtered {j : ℕ} (a : P.scheme.below X.root) (hj : P.scheme.grade a.1 ≤ j) :
    P.scheme.below (Finset.univ.image fP, j) :=
  ⟨a.1, (show GradedLe (P.scheme.cell a.1) (Finset.univ.image fP, r) from
    R.root_eq ▸ a.2).1, hj⟩

theorem at_full {j : ℕ} (a : P.scheme.below X.root) (hj : P.scheme.grade a.1 ≤ j) :
    R.full (R.filtered a hj) = a := rfl

end RootAttachment
end
end VaughtConjecture.Knight.Growth

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.GrowthNormalization
section _Consolidated_013

/-! # Current-grade normalization of complete growth fields

This uses the growth request relation, not LOW or its private surgery. Future
fields are normalized together with present fields. Admission goes downward;
there is no assertion that an earlier source survives later activation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd AmalgamationPlan CappedDonor.Ref SharpWitnessComposition
noncomputable section
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}

namespace State
def encoder (j : ℕ) (S : State DA DQ) : ExtOrd → ExtOrd :=
  PairedSlotIncoming.encoder j (PairedSlotEncoding.values S.profile)

def normalize (j : ℕ) (S : State DA DQ) : State DA DQ := S.map (S.encoder j)

theorem profile_normalize (j : ℕ) (S : State DA DQ) (f : Field DA DQ) :
    (S.normalize j).profile f = PairedSlotEncoding.normalize j S.profile f := by
  rw [normalize, profile_map]
  exact PairedSlotIncoming.encoder_profile j S.profile f
end State

variable (X : RelativeData DA semA DQ semQ)

theorem Admitted.map {j : ℕ} {S : State DA DQ} (hS : Admitted X j S)
    {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop j) σ) (hj : 1 ≤ j)
    (hbot : ∀ x, σ x = ⊥ → x = ⊥) : Admitted X j (S.map σ) where
  private_lawful := map_respects_of_bottom_reflecting hS.private_lawful
    (fun d => d.2.2) (boundedMap_of_witness hσ) hbot
  donor_lawful := map_respects_of_bottom_reflecting hS.donor_lawful
    (fun d => d.2.2) (boundedMap_of_witness hσ) hbot
  visible f := by
    rw [State.profile_map]
    exact selfVis_map hσ hj (hS.visible f)
  shared d := congrArg σ (hS.shared d)
  correct hN hc := by
    have hc' : InClass X.ZA S.privateValues := by
      intro d
      constructor
      · intro hd
        apply (hc d).mp
        change σ (S.privateValues d.1) = ⊥
        rw [hd, hσ.bot]
      · intro hd
        exact hbot _ ((hc d).mpr hd)
    obtain ⟨hz, hf, ht⟩ := hS.correct hN hc'
    refine ⟨?_, ?_, ?_⟩
    · intro z hZ
      change min (σ (S.donorValues z)) (σ (S.privateValues X.req.C)) = ⊥
      rw [← hσ.mono.map_min]
      exact (congrArg σ (hz z hZ)).trans hσ.bot
    · intro f hF
      change min (σ (S.donorValues f)) (σ (S.privateValues X.req.C)) =
        min (extVisibilityReplace (σ (S.privateValues (X.req.ρ f).1)) X.req.N
          (X.req.off f)) (σ (S.privateValues X.req.C))
      rw [← map_comm hσ hN _ (X.off_lt f hF), ← hσ.mono.map_min,
        ← hσ.mono.map_min]
      exact congrArg σ (hf f hF)
    · intro y hT
      change min (extVisibilityReplace (σ (S.privateValues X.req.a.1)) X.req.N X.req.R)
        (σ (S.privateValues X.req.C)) ≤
        min (σ (S.donorValues y)) (σ (S.privateValues X.req.C))
      rw [← map_comm hσ hN _ X.req.R_lt_N.le, ← hσ.mono.map_min,
        ← hσ.mono.map_min]
      exact hσ.mono (ht y hT)

theorem normalize_admitted {j : ℕ} (hj : 1 ≤ j) {S : State DA DQ}
    (hS : Admitted X j S) : Admitted X j (S.normalize j) :=
  hS.map X (PairedSlotIncoming.encoder_witness j _) hj
    (PairedSlotIncoming.encoder_reflects_bottom j _)

theorem normalize_inventory (j : ℕ) {S : State DA DQ} (hp : ∀ f, S.profile f ≠ ⊤) :
    (S.normalize j).profile ∈ CanonicalPairedProfiles.inventory (Field DA DQ) j := by
  rw [show (S.normalize j).profile = PairedSlotEncoding.normalize j S.profile from
    funext (State.profile_normalize j S)]
  exact CanonicalPairedProfiles.normalize_mem_inventory _ _ hp

theorem normalize_caps {j B : ℕ} {S T : State DA DQ}
    (hS : S.profile ∈ CanonicalPairedProfiles.inventory (Field DA DQ) j)
    (hcap : S.CapEq (ofOrd (Ordinal.omega0 * B + j)) T) :
    S.CapEq (ofOrd (Ordinal.omega0 * B + j)) (T.normalize j) := by
  intro f
  rw [State.profile_normalize]
  exact CanonicalPairedProfiles.normalize_cap _ _ hS (fun f => (hcap f).symm) f

/-- The fixed catalogue is the whole canonical admitted family, before any
lifting request. It does not depend on a proposed replacement. -/
def Catalogue (j : ℕ) :=
  {a : Field DA DQ → ExtOrd //
    a ∈ CanonicalPairedProfiles.inventory (Field DA DQ) j ∧
    ∃ S : State DA DQ, Admitted X j S ∧ S.profile = a}

instance catalogueFinite (j : ℕ) : Finite (Catalogue X j) := by
  classical
  let := (CanonicalPairedProfiles.inventory_finite (Field DA DQ) j).fintype
  apply Finite.of_injective (fun a : Catalogue X j => (⟨a.1, a.2.1⟩ :
    ↥(CanonicalPairedProfiles.inventory (Field DA DQ) j)))
  intro a b h
  apply Subtype.ext
  exact congrArg (fun z : ↥(CanonicalPairedProfiles.inventory (Field DA DQ) j) => z.1) h

def normalizedMember {j : ℕ} (hj : 1 ≤ j) {S : State DA DQ}
    (hS : Admitted X j S) (hp : ∀ f, S.profile f ≠ ⊤) : Catalogue X j :=
  ⟨(S.normalize j).profile, normalize_inventory j hp,
    S.normalize j, normalize_admitted X hj hS, rfl⟩

/-- A catalogue seed obtained directly from the admitted zero state. -/
def zeroMember (j : ℕ) (hj : 1 ≤ j) : Catalogue X j :=
  normalizedMember X hj (zero_admitted X j) (fun f => by cases f <;> exact bot_ne_top)

end
end VaughtConjecture.Knight.Growth

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.GrowthFiniteReflection
section _Consolidated_014

/-! # Growth admission under finite complete-profile reflection

Adapted from the oracle's growth2 candidate (gr2, section 3.3).
A local chart need only reflect bottom on the complete source vector.
No reflection outside its represented values is assumed. This supplies
admission transport once a physical chart has established those receipts;
it does not construct that chart or prove mixed-scope lawfulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd AmalgamationPlan CappedDonor.Ref SharpWitnessComposition
noncomputable section
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}
  (X : RelativeData DA semA DQ semQ)

/-- Finite reflection on the complete source vector suffices. No global
bottom-reflection property is asserted of the actual local chart. -/
theorem Admitted.map_on_profile {j : ℕ} {S : State DA DQ} (hS : Admitted X j S)
    {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop j) σ) (hj : 1 ≤ j)
    (hbot : ∀ f : Field DA DQ, σ (S.profile f) = ⊥ → S.profile f = ⊥) : Admitted X j (S.map σ) where
  private_lawful := map_respects_of_bottom_reflection hS.private_lawful
    (fun d => d.2.2) (boundedMap_of_witness hσ) (fun d => by
      constructor
      · exact hbot (.inl d.1)
      · intro hz; rw [hz, hσ.bot])
  donor_lawful := map_respects_of_bottom_reflection hS.donor_lawful
    (fun d => d.2.2) (boundedMap_of_witness hσ) (fun d => by
      constructor
      · exact hbot (.inr d.1)
      · intro hz; rw [hz, hσ.bot])
  visible f := by
    rw [State.profile_map]
    exact selfVis_map hσ hj (hS.visible f)
  shared d := congrArg σ (hS.shared d)
  correct hN hc := by
    have hc' : InClass X.ZA S.privateValues := by
      intro d
      constructor
      · intro hd
        apply (hc d).mp
        change σ (S.privateValues d.1) = ⊥
        rw [hd, hσ.bot]
      · intro hd
        exact hbot (.inl d.1) ((hc d).mpr hd)
    obtain ⟨hz, hf, ht⟩ := hS.correct hN hc'
    refine ⟨?_, ?_, ?_⟩
    · intro z hZ
      change min (σ (S.donorValues z)) (σ (S.privateValues X.req.C)) = ⊥
      rw [← hσ.mono.map_min]
      exact (congrArg σ (hz z hZ)).trans hσ.bot
    · intro f hF
      change min (σ (S.donorValues f)) (σ (S.privateValues X.req.C)) =
        min (extVisibilityReplace (σ (S.privateValues (X.req.ρ f).1)) X.req.N
          (X.req.off f)) (σ (S.privateValues X.req.C))
      rw [← map_comm hσ hN _ (X.off_lt f hF), ← hσ.mono.map_min,
        ← hσ.mono.map_min]
      exact congrArg σ (hf f hF)
    · intro y hT
      change min (extVisibilityReplace (σ (S.privateValues X.req.a.1)) X.req.N X.req.R)
        (σ (S.privateValues X.req.C)) ≤
        min (σ (S.donorValues y)) (σ (S.privateValues X.req.C))
      rw [← map_comm hσ hN _ X.req.R_lt_N.le, ← hσ.mono.map_min,
        ← hσ.mono.map_min]
      exact hσ.mono (ht y hT)

end
end VaughtConjecture.Knight.Growth

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.GrowthPreactivation
section _Consolidated_015

/-! # Both growth fibres before activation

Only the original schemes are lifted. Every future coordinate of both complete
vectors remains literal, since the literal common-root maps preserve grades.
Bottom caps, top caps and top prescriptions require no separate positivity
argument. The activation relation is not weakened; it is inactive at this cutoff.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd AmalgamationPlan
noncomputable section

section Complete
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {j : ℕ} (u : Cell D → ExtOrd)
  {p : D.below (A, j) → ExtOrd}

theorem complete_lawful (hp : RespectsSemanticsBelow sem (A, j) p) :
    RespectsSemanticsBelow sem (A, j) (fun d => complete u p d.1) := by
  simpa only [complete_present] using hp

theorem complete_visible (hu : ∀ d, SelfVis 1 (u d))
    (hp : RespectsSemanticsBelow sem (A, j) p) (d : Cell D) : SelfVis 1 (complete u p d) := by
  by_cases hd : D.grade d ≤ j
  · let e : D.below (A, j) := ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩
    rw [complete_present u p e]
    have h : SelfVis (D.grade d) (p e) := (hp.orderly e).symm
    exact h.mono (D.grade_pos d)
  · rw [complete_future u p d (not_le.mp hd)]
    exact hu d

theorem complete_caps {γ : ExtOrd} (h : ∀ d, min (p d) γ = min (u d.1) γ)
    (d : Cell D) : min (complete u p d) γ = min (u d) γ := by
  by_cases hd : D.grade d ≤ j
  · let e : D.below (A, j) := ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩
    rw [complete_present u p e]
    exact h e
  · rw [complete_future u p d (not_le.mp hd)]
end Complete

variable {n J r : ℕ} {P : SemScheme (n + 1)} {C : SemScheme J}
  {F : SemScheme r} {fP : Fin r ↪ Fin (n + 1)}
  {hvP : Finset.univ.image fP ∈ P.scheme.plan} {hP : P.restrictFace fP hvP = F}
  {fC : Fin r ↪ Fin J} {hvC : Finset.univ.image fC ∈ C.scheme.plan}
  {hC : C.restrictFace fC hvC = F}
  {X : RelativeData C.scheme C.rows P.scheme P.rows}
  (R : RootAttachment F fP hvP hP fC hvC hC X)

namespace RootAttachment

theorem privateIncl (j : ℕ) : GradedLe (Finset.univ.image fC, j) (Finset.univ, j) :=
  ⟨Finset.subset_univ _, le_rfl⟩
theorem donorIncl (j : ℕ) : GradedLe (Finset.univ.image fP, j) (Finset.univ, j) :=
  ⟨Finset.subset_univ _, le_rfl⟩

local notation "aP" => donorIncl (fP := fP)
local notation "aC" => privateIncl (fC := fC)
local notation "e" => rootMap F fP hvP hP fC hvC hC

include R in
theorem shared_at {S : State C.scheme P.scheme} {j : ℕ} (hS : Admitted X j S)
    (a : P.scheme.below (Finset.univ.image fP, j)) :
    S.donorValues a.1 = S.privateValues (e j a).1 := by
  rw [R.at_occurrence a]
  exact hS.shared (R.full a)

def replace {j : ℕ} (S : State C.scheme P.scheme)
    (u : C.scheme.below (Finset.univ, j) → ExtOrd)
    (v : P.scheme.below (Finset.univ, j) → ExtOrd) : State C.scheme P.scheme :=
  ⟨complete S.privateValues u, complete S.donorValues v⟩

include R

theorem replace_shared {j : ℕ} {S : State C.scheme P.scheme} (hS : Admitted X j S)
    (u : C.scheme.below (Finset.univ, j) → ExtOrd)
    (v : P.scheme.below (Finset.univ, j) → ExtOrd)
    (he : ∀ a : P.scheme.below (Finset.univ.image fP, j),
      v (CellScheme.below.mono (aP j) a) = u (CellScheme.below.mono (aC j) (e j a))) :
    ∀ d : P.scheme.below X.root,
      (replace S u v).donorValues d.1 = (replace S u v).privateValues (X.κ d).1 := by
  intro d
  by_cases hd : P.scheme.grade d.1 ≤ j
  · let a := R.filtered d hd
    have hc : (e j a).1 = (X.κ d).1 := R.at_occurrence a
    change complete S.donorValues v d.1 = complete S.privateValues u (X.κ d).1
    exact (complete_present S.donorValues v (CellScheme.below.mono (aP j) a)).trans
      ((he a).trans ((complete_present S.privateValues u
        (CellScheme.below.mono (aC j) (e j a))).symm.trans
        (congrArg (complete S.privateValues u) hc)))
  · change complete S.donorValues v d.1 = complete S.privateValues u (X.κ d).1
    rw [complete_future S.donorValues v d.1 (not_le.mp hd),
      complete_future S.privateValues u (X.κ d).1 (by rw [R.grade]; exact not_le.mp hd)]
    exact hS.shared d

theorem replace_admitted {j : ℕ} (hj : j < X.req.N) {S : State C.scheme P.scheme}
    (hS : Admitted X j S)
    {u : C.scheme.below (Finset.univ, j) → ExtOrd}
    {v : P.scheme.below (Finset.univ, j) → ExtOrd}
    (hu : RespectsSemanticsBelow C.rows (Finset.univ, j) u)
    (hv : RespectsSemanticsBelow P.rows (Finset.univ, j) v)
    (he : ∀ a : P.scheme.below (Finset.univ.image fP, j),
      v (CellScheme.below.mono (aP j) a) = u (CellScheme.below.mono (aC j) (e j a))) :
    Admitted X j (replace S u v) where
  private_lawful := complete_lawful _ hu
  donor_lawful := complete_lawful _ hv
  visible f := by
    cases f with
    | inl d => exact complete_visible S.privateValues (fun d => hS.visible (.inl d)) hu d
    | inr d => exact complete_visible S.donorValues (fun d => hS.visible (.inr d)) hv d
  shared := R.replace_shared hS u v he
  correct hN := (not_le.mpr hj hN).elim

/-- Private pre-activation fibre: literal prescription, all complete caps,
and literal future fields on both sides. -/
theorem private_before {j : ℕ} (hj : j < X.req.N) {S : State C.scheme P.scheme}
    (hS : Admitted X j S) {u : C.scheme.below (Finset.univ, j) → ExtOrd}
    (hu : RespectsSemanticsBelow C.rows (Finset.univ, j) u)
    {γ : ExtOrd} (hγ : SelfVis j γ)
    (hag : ∀ d, min (u d) γ = min (S.privateValues d.1) γ) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      (∀ d : C.scheme.below (Finset.univ, j), T.privateValues d.1 = u d) ∧
      S.CapEq γ T ∧
      (∀ d, j < C.scheme.grade d → T.privateValues d = S.privateValues d) ∧
      ∀ d, j < P.scheme.grade d → T.donorValues d = S.donorValues d := by
  have hlaw := (rootMap_lawful F fP hvP hP fC hvC hC j _).mp (hu.mono (aC j))
  obtain ⟨v, hv, hcap, hread⟩ := extend_cutoff P.bountiful hvP hlaw hS.donor_lawful hγ
    (fun a => by
      change min (S.donorValues a.1) γ = min (u (CellScheme.below.mono (aC j) (e j a))) γ
      rw [R.shared_at hS a]
      exact (hag (CellScheme.below.mono (aC j) (e j a))).symm)
  refine ⟨replace S u v, R.replace_admitted hj hS hu hv hread,
    complete_present S.privateValues u, ?_, complete_future S.privateValues u,
    complete_future S.donorValues v⟩
  intro f
  cases f with
  | inl d => exact complete_caps S.privateValues hag d
  | inr d => exact complete_caps S.donorValues hcap d

/-- Donor pre-activation fibre uses private bountifulness through the inverse
literal root map. This is not an exchange of the active request relation. -/
theorem donor_before {j : ℕ} (hj : j < X.req.N) {S : State C.scheme P.scheme}
    (hS : Admitted X j S) {v : P.scheme.below (Finset.univ, j) → ExtOrd}
    (hv : RespectsSemanticsBelow P.rows (Finset.univ, j) v)
    {γ : ExtOrd} (hγ : SelfVis j γ)
    (hag : ∀ d, min (v d) γ = min (S.donorValues d.1) γ) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      (∀ d : P.scheme.below (Finset.univ, j), T.donorValues d.1 = v d) ∧
      S.CapEq γ T ∧
      (∀ d, j < C.scheme.grade d → T.privateValues d = S.privateValues d) ∧
      ∀ d, j < P.scheme.grade d → T.donorValues d = S.donorValues d := by
  let p := fun a => v (CellScheme.below.mono (aP j) ((e j).symm a))
  have hlaw : RespectsSemanticsBelow C.rows (Finset.univ.image fC, j) p := by
    apply (rootMap_lawful F fP hvP hP fC hvC hC j p).mpr
    simpa only [p, Equiv.symm_apply_apply] using hv.mono (aP j)
  obtain ⟨u, hu, hcap, hread⟩ := extend_cutoff C.bountiful hvC hlaw hS.private_lawful hγ
    (fun a => by
      have hs := R.shared_at hS ((e j).symm a)
      rw [Equiv.apply_symm_apply] at hs
      change min (S.privateValues a.1) γ = min (p a) γ
      rw [← hs]
      exact (hag (CellScheme.below.mono (aP j) ((e j).symm a))).symm)
  have he (a : P.scheme.below (Finset.univ.image fP, j)) :
      v (CellScheme.below.mono (aP j) a) = u (CellScheme.below.mono (aC j) (e j a)) := by
    simpa only [p, Equiv.symm_apply_apply] using (hread (e j a)).symm
  refine ⟨replace S u v, R.replace_admitted hj hS hu hv he,
    complete_present S.donorValues v, ?_, complete_future S.privateValues u,
    complete_future S.donorValues v⟩
  intro f
  cases f with
  | inl d => exact complete_caps S.privateValues hcap d
  | inr d => exact complete_caps S.donorValues hag d

end RootAttachment
end
end VaughtConjecture.Knight.Growth

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.GrowthStableSelectedInput
section _Consolidated_016

/-! # Stable-root compatibility for selected growth donors

The donor extends the stable root, not the actual root. The stable labelling
of an actual private cover supplies a lawful compatible complete vector. This
uses the original model only, not modelhood of its stable lift. Admission is
proved below activation; calibrated request correctness above activation is
deliberately not assumed or asserted here.

The proper-field bound is at the next block. A proper stable value of an
actual top prevents replacing that bound by the original stage bound.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthStableSelectedInput
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CappedDonor
open CellScheme.restrictFace
open SharpWitnessComposition
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}
  (hM : W.IsModel) {n J : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
  (hp : W.eval t = some p) {u : Fin J ↪ M} {C : S α.1 J}
  (hC : W.eval u = some C) {f : Fin n ↪ Fin J} (hfu : f.trans u = t)
  (hf : typeMap f C = some p)
  {q : S α.nextBlock.1 (n + 1)} (hq : IsCoface (stableLiftType hM t p hp) q)

include hfu in
/-- Stable face compatibility follows from consistency of the original model;
no occurrence of the chosen donor is assumed. -/
theorem stable_face :
    typeMap f (stableLiftType hM u C hC) = some (stableLiftType hM t p hp) := by
  have h := stableLift_consistent hM u (stableLiftType hM u C hC) f
    (stableLift_eval_some hM hC)
  rw [hfu, stableLift_eval_some hM hp] at h
  exact h.symm

/-- All fields are stored, including those beyond a later physical cutoff. -/
def state : Growth.State C.scheme.scheme q.scheme.scheme :=
  ⟨W.stableValue u C, q.label⟩

include hM hC in
theorem private_lawful : RespectsSemantics C.scheme.rows (state (W := W) (u := u)
    (C := C) (q := q)).privateValues := stableLiftRespects hM hC

theorem donor_lawful : RespectsSemantics q.scheme.rows (state (W := W) (u := u)
    (C := C) (q := q)).donorValues := q.respects

include hC hfu in
/-- The two actual occurrence maps, rather than an isomorphism of label
vectors, identify the complete root. -/
theorem root_readback (d : Cell p.scheme.scheme) :
    q.label (mapCell hq d) = W.stableValue u C (mapCell hf d) := by
  exact (label_mapCell hq d).trans
    (stableValue_mapCell hM.consistent hM.covering hp hC hfu hf d).symm

include hf hq in
/-- Both ordered schemes have the literal original root scheme. Only their
labellings have moved to the next block. -/
theorem common_faces :
    ∃ (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
      (hvC : Finset.univ.image f ∈ C.scheme.scheme.plan),
      q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme ∧
      C.scheme.restrictFace f hvC = p.scheme := by
  refine ⟨visible_of_typeMap_eq_some hq, visible_of_typeMap_eq_some hf, ?_, ?_⟩
  · exact congrArg scheme (restrictFace_eq_of_typeMap_eq_some hq)
  · exact congrArg scheme (restrictFace_eq_of_typeMap_eq_some hf)

/-- Exact criterion for mistakenly using the actual private vector. -/
theorem actual_root_compatible_iff :
    (∀ d : Cell p.scheme.scheme, q.label (mapCell hq d) = C.label (mapCell hf d)) ↔
      ∀ d, W.stableValue t p d = p.label d := by
  have hr (d : Cell p.scheme.scheme) :
      q.label (mapCell hq d) = W.stableValue t p d := label_mapCell hq d
  simp only [hr, label_mapCell hf]

/-- An actual root top with proper stable value obstructs the actual-label
recipe, even though both proposed component labellings are lawful. -/
theorem actual_root_obstruction (d : Cell p.scheme.scheme) (hd : p.label d = ⊤)
    (hs : W.stableValue t p d ≠ ⊤) :
    q.label (mapCell hq d) ≠ C.label (mapCell hf d) := by
  have hr : q.label (mapCell hq d) = W.stableValue t p d := label_mapCell hq d
  rwa [hr, label_mapCell hf, hd]

include hM hC in
theorem proper_bound (a : Growth.Field C.scheme.scheme q.scheme.scheme)
    (ha : (state (W := W) (u := u) (C := C) (q := q)).profile a ≠ ⊤) :
    (state (W := W) (u := u) (C := C) (q := q)).profile a < ofOrd α.nextBlock.1 := by
  cases a with
  | inl d => exact ((stableLiftType hM u C hC).label_bound d).resolve_right ha
  | inr d => exact (q.label_bound d).resolve_right ha

include hM hC in
/-- Stable private labels have the actual private bottom pattern, even where
they do not have the actual private values. -/
theorem private_bottom (d : Cell C.scheme.scheme) :
    W.stableValue u C d = ⊥ ↔ C.label d = ⊥ := by
  have h := truncExt_stableValue hM.consistent hM.covering hC d
  rw [← h]
  exact truncExt_eq_bot_iff.symm

include hM hC in
/-- Cleaning uses the actual top cap; decoding uses its independently lawful
stable labelling. Consequently a proper stable cap is no obstruction to
constructing the lawful cleaned source and its bounded reading chart. -/
theorem exists_cleaned_source_chart (c : Cell C.scheme.scheme) (hc : C.label c = ⊤) :
    ∃ e : C.scheme.scheme.below (C.scheme.scheme.cell c) → ExtOrd,
      RespectsSemanticsBelow C.scheme.rows (C.scheme.scheme.cell c) e ∧
      (∀ d, e d = ⊥ ↔ C.label d.1 = ⊥) ∧
      (∀ d, C.label d.1 ≠ ⊥ → e d = C.scheme.rows.E c d) ∧
      ∃ θ : ExtOrd → ExtOrd, BoundedMap (C.scheme.scheme.grade c) θ ∧
        (∀ x, θ x ≤ W.stableValue u C c) ∧
        ∀ d, θ (e d) = min (W.stableValue u C d.1) (W.stableValue u C c) := by
  have hl := stableLiftRespects hM hC
  have hvis : SelfVis (C.scheme.scheme.grade c) (W.stableValue u C c) :=
    (hl.orderly c).symm
  obtain ⟨τ, hbot, hmono, hread, hcomm, -⟩ := exists_exact_capped_shifter
    (D := C.scheme.scheme.below (C.scheme.scheme.cell c))
    (grade := fun d => C.scheme.scheme.grade d.1) (p := fun d => W.stableValue u C d.1)
    (c := ⟨c, GradedLe.refl _⟩) (fun d => d.2.2) hvis (hl.locality c)
  have hcb : W.stableValue u C c ≠ ⊥ := by
    intro h
    exact top_ne_bot (hc.symm.trans ((private_bottom hM hC c).mp h))
  have hbottom (d : C.scheme.scheme.below (C.scheme.scheme.cell c)) :
      τ (C.scheme.rows.E c d) = ⊥ ↔ W.stableValue u C d.1 = ⊥ := by
    rw [hread d]
    exact ⟨fun h => (min_eq_bot.mp h).resolve_right hcb,
      fun h => by rw [h, min_eq_left bot_le]⟩
  let e : C.scheme.scheme.below (C.scheme.scheme.cell c) → ExtOrd :=
    fun d => if C.label d.1 = ⊥ then ⊥ else C.scheme.rows.E c d
  have he : RespectsSemanticsBelow C.scheme.rows (C.scheme.scheme.cell c) e := by
    have h := cleaned_respects_of_bottom_agreement (C.scheme.consistent c) (hl.toBelow _)
      (fun d => d.2.2) ⟨hbot, hmono, hcomm⟩ hbottom
    simpa only [private_bottom hM hC] using h
  have heq (d) (hd : C.label d.1 ≠ ⊥) : e d = C.scheme.rows.E c d := ite_eq_right hd
  have heb (d) : e d = ⊥ ↔ C.label d.1 = ⊥ := by
    by_cases hd : C.label d.1 = ⊥
    · simp only [e, hd, ite_true]
    · rw [heq d hd]
      exact ⟨fun h => (hd ((private_bottom hM hC d.1).mp
        ((hbottom d).mp (by rw [h, hbot])))).elim, fun h => (hd h).elim⟩
  refine ⟨e, he, heb, heq, fun x => min (τ x) (W.stableValue u C c),
    ⟨?_, ?_, ?_⟩, fun x => min_le_right _ _, ?_⟩
  · rw [hbot, min_eq_left bot_le]
  · intro x y hxy
    exact min_le_min_right _ (hmono hxy)
  · intro x k i hk hi
    rw [hcomm x k i hk hi, evr_min_of_selfVis hvis hk hi]
  · intro d
    change min (τ (e d)) (W.stableValue u C c) =
      min (W.stableValue u C d.1) (W.stableValue u C c)
    by_cases hd : C.label d.1 = ⊥
    · rw [(heb d).mpr hd, hbot, (private_bottom hM hC d.1).mpr hd]
    · rw [heq d hd, hread d, min_assoc, min_self]

include hC in
theorem no_old_stage_bound (d : Cell C.scheme.scheme) (hd : C.label d = ⊤)
    (hs : W.stableValue u C d ≠ ⊤) :
    ¬ ∀ a : Growth.Field C.scheme.scheme q.scheme.scheme,
      (state (W := W) (u := u) (C := C) (q := q)).profile a ≠ ⊤ →
      (state (W := W) (u := u) (C := C) (q := q)).profile a < ofOrd α.1 := by
  intro hb
  exact (not_lt_of_ge (le_stableValue_of_top hC hd)) (hb (.inl d) hs)

/-- Minimal obstruction to calibrating a proper new-block request with the
actual labels of an actual top reference and top cap. Stable labels are
needed for this calculation; merely installing the same scheme is not enough. -/
theorem actual_top_reference_obstruction
    (r : Requests C.scheme.scheme q.scheme.scheme)
    (hc : C.label r.C = ⊤) (d : Cell q.scheme.scheme) (hd : d ∈ r.F)
    (hr : C.label (r.ρ d).1 = ⊤) (hdp : q.label d ≠ ⊤) :
    ¬ r.Correct (r.sec C.label) q.label := by
  intro h
  have he := h.2.1 d hd
  change min (q.label d) (C.label r.C) =
    min (extVisibilityReplace (C.label (r.ρ d).1) r.N (r.off d)) (C.label r.C) at he
  rw [hc, hr, extVisibilityReplace_top, min_top_right, min_self] at he
  exact hdp he

section Attachment
variable
  (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
  (hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme)
  (hvC : Finset.univ.image f ∈ C.scheme.scheme.plan)
  (hF : C.scheme.restrictFace f hvC = p.scheme)
  (X : RelativeData C.scheme.scheme C.scheme.rows q.scheme.scheme q.scheme.rows)
  (T : Growth.RootAttachment p.scheme Fin.castSuccEmb hvP hP f hvC hF X)

include hM hp hC hfu hq T in
/-- The occurrence receipt required by `Growth.Admitted.shared`, on the
literal attachment used by the existing physical carrier. -/
theorem shared (a : q.scheme.scheme.below X.root) :
    q.label a.1 = W.stableValue u C (X.κ a).1 := by
  let b : q.scheme.scheme.below (Finset.univ.image Fin.castSuccEmb, n) :=
    ⟨a.1, T.root_eq ▸ a.2⟩
  have hP' : q.restrictFace Fin.castSuccEmb hvP = stableLiftType hM t p hp :=
    restrictFace_eq_of_typeMap_eq_some hq
  have hC' : (stableLiftType hM u C hC).restrictFace f hvC =
      stableLiftType hM t p hp :=
    restrictFace_eq_of_typeMap_eq_some (stable_face hM hp hC hfu)
  have he := (congrArg (W.stableValue u C)
    (commonFace_val Fin.castSuccEmb hvP hP f hvC hF n b)).trans
    ((StageType.label_castCell hC'.symm _).trans
    ((StageType.label_castCell hP' _).trans
      (congrArg q.label (toCell_belowEquiv_symm_val _ _ _ _ b))))
  exact he.symm.trans (congrArg (W.stableValue u C) (T.occurrence a)).symm

include hM hp hC hfu hq T in
/-- Genuine pre-activation admission: component lawfulness and the literal
root equation are derived from the actual model and the donor coface. This
does not construct the calibrated relative datum `X`. -/
theorem admitted_before {j : ℕ} (hj : j < X.req.N) :
    Growth.Admitted X j (state (W := W) (u := u) (C := C) (q := q)) where
  private_lawful := (stableLiftRespects hM hC).toBelow _
  donor_lawful := q.respects.toBelow _
  visible a := by
    cases a with
    | inl d =>
      have hv : SelfVis (C.scheme.scheme.grade d) (W.stableValue u C d) :=
        ((stableLiftRespects hM hC).orderly d).symm
      exact hv.mono (C.scheme.scheme.grade_pos d)
    | inr d =>
      have hv : SelfVis (q.scheme.scheme.grade d) (q.label d) := (q.respects.orderly d).symm
      exact hv.mono (q.scheme.scheme.grade_pos d)
  shared := shared hM hp hC hfu hq hvP hP hvC hF X T
  correct hn := (not_le_of_gt hj hn).elim

include hM hp hC hfu hq T in
/-- Audit boundary at activation: with the intended actual bottom class,
request correctness is exactly the remaining admission obligation. This is
an equivalence exposing that obligation, not a supplied-correctness producer. -/
theorem admitted_at_activation_iff {j : ℕ} (hj : X.req.N ≤ j)
    (hZ : X.ZA = {d | C.label d.1 = ⊥}) :
    Growth.Admitted X j (state (W := W) (u := u) (C := C) (q := q)) ↔
      X.req.Correct (X.req.sec (W.stableValue u C)) q.label := by
  have hc : InClass X.ZA (W.stableValue u C) := by
    intro d
    rw [hZ]
    exact private_bottom hM hC d.1
  constructor
  · intro h
    exact h.correct hj hc
  · intro h
    have hb := admitted_before hM hp hC hfu hq hvP hP hvC hF X T
      ((Nat.zero_le X.req.R).trans_lt X.req.R_lt_N)
    exact ⟨(stableLiftRespects hM hC).toBelow _, q.respects.toBelow _,
      hb.visible, hb.shared, fun _ _ => h⟩

end Attachment

/-- The hollow producer's full-width block encoder cannot represent the new
stable block below a marker in that same block at offset `L < N`. This
rejects that encoder instantiation, not the existence of a capped encoder. -/
theorem no_full_width_new_block (B : BlockCode) {μ ξ : Ordinal.{0}} {L N : ℕ}
    (hLN : L < N) (hN : B.N = N) (hμ : B.Λ μ = some ξ)
    (htop : B.htop = ξ + L) : False := by
  have hle := B.Λ_le μ ξ hμ
  rw [hN, htop] at hle
  have hlt : ξ + (L : Ordinal.{0}) < ξ + (N : Ordinal.{0}) :=
    (add_lt_add_iff_left ξ).mpr (Nat.cast_lt.mpr hLN)
  exact (not_le_of_gt hlt) hle

end
end VaughtConjecture.Knight.GrowthStableSelectedInput

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.GrowthStableCalibration
section _Consolidated_017

/-! # Actual reference acquisition for a proper stable marker

Old-block references are acquired in the original model. The new stable block
uses the attained marker itself. A subsequent growth cover contains both and
places them below an actual top cap of sufficiently high grade. No occurrence
of the chosen stable donor is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthStableCalibration
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}

/-- The stable cap bound, with the proof from integration's
`SameStageCalibration.stable_ge_of_top`, without its guard dependencies. -/
theorem stable_cap_bound (hM : W.IsModel) {m : ℕ} {u : Fin m ↪ M} {Q : S α.1 m}
    (hQ : W.eval u = some Q) {c : Cell Q.scheme.scheme} (hc : Q.label c = ⊤) :
    ofOrd (α.1 + Q.scheme.scheme.grade c) ≤ W.stableValue u Q c := by
  have hα := le_stableValue_of_top (R := W) hQ hc
  have hvis : SelfVis (Q.scheme.scheme.grade c) (W.stableValue u Q c) :=
    ((stableLiftRespects hM hQ).orderly c).symm
  rcases ExtOrd.cases (W.stableValue u Q c) with hb | ht | ⟨γ, hγ⟩
  · rw [hb] at hα; exact absurd hα (not_ofOrd_le_bot _)
  · rw [ht]; exact le_top
  · rw [hγ] at hα hvis ⊢
    rw [selfVis_ofOrd_iff] at hvis
    have hlim := limitPart_mono (ofOrd_le_ofOrd.mp hα)
    rw [limitPart_eq_self_of_isNonSuccessor (Or.inr α.2)] at hlim
    apply ofOrd_le_ofOrd.mpr
    calc α.1 + (Q.scheme.scheme.grade c : Ordinal.{0})
        ≤ limitPart γ + (Q.scheme.scheme.grade c : Ordinal.{0}) := add_le_add_left hlim _
      _ ≤ limitPart γ + finitePart γ := add_le_add_right (Nat.cast_le.mpr hvis) _
      _ = γ := limitPart_add_finitePart γ

/-- Construct all block references under one actual cap, while retaining both
the requested root and the independently supplied attained marker. The floor
`L` is chosen before this construction; the physical grade is strictly larger.
The root may be empty. -/
theorem exists_calibration (hM : W.IsModel) (hg : W.HasTopGradeGrowth)
    {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n} (hp : W.eval t = some p)
    (a : Cell p.scheme.scheme) (hatop : p.label a = ⊤) {i : ℕ}
    (ha : W.stableValue t p a = ofOrd (α.1 + i))
    {k : ℕ} (s : Fin k ↪ M) (p₀ : S α.1 k) (hs : W.eval s = some p₀)
    (S : Finset Ordinal.{0}) (hS : ∀ μ ∈ S, limitPart μ = μ)
    (hle : ∀ μ ∈ S, μ ≤ α.1) (L : ℕ) :
    ∃ (m : ℕ) (u : Fin m ↪ M) (Q : Knight.S α.1 m), W.eval u = some Q ∧
      ∃ (g : Fin k ↪ Fin m) (f : Fin n ↪ Fin m), g.trans u = s ∧ f.trans u = t ∧
        typeMap g Q = some p₀ ∧ ∃ hf : typeMap f Q = some p,
          ∃ (c : Cell Q.scheme.scheme), Q.scheme.scheme.scope c = Finset.univ ∧
            Q.label c = ⊤ ∧ L < Q.scheme.scheme.grade c ∧ i < Q.scheme.scheme.grade c ∧
            ∃ hab : GradedLe (Q.scheme.scheme.cell (mapCell hf a)) (Q.scheme.scheme.cell c),
              W.stableValue u Q (mapCell hf a) = ofOrd (α.1 + i) ∧
              ofOrd (α.1 + L) < W.stableValue u Q c ∧
              ofOrd (α.1 + i) < W.stableValue u Q c ∧
              ∃ (ref : Ordinal.{0} → Q.scheme.scheme.below (Q.scheme.scheme.cell c))
                (off : Ordinal.{0} → ℕ),
                (∀ μ ∈ S, off μ < Q.scheme.scheme.grade c ∧
                  W.stableValue u Q (ref μ).1 = ofOrd (μ + off μ) ∧
                  ofOrd (μ + off μ) < W.stableValue u Q c) ∧
                ref α.1 = ⟨mapCell hf a, hab⟩ ∧ off α.1 = i := by
  classical
  let old := S.filter (fun μ => μ < α.1)
  have hold : ∀ μ ∈ old, IsNonSuccessor μ ∧ μ < α.1 := by
    intro μ hμ
    have hm := Finset.mem_filter.mp hμ
    exact ⟨hS μ hm.1 ▸ CappedDonor.isNonSuccessor_limitPart μ, hm.2⟩
  obtain ⟨C⟩ := exists_rawReferenceContext hM p₀ hs old hold
  obtain ⟨z, hxz, ⟨g, hgu⟩, hhigh, c, hsc, hgr, hc⟩ :=
    exists_high_common_cover hM.consistent hM.covering hg ⟨n, t, p, hp⟩ C.ctx
      (max (max L C.m) (max C.offsetBound i))
  obtain ⟨f, hfu, hf⟩ := hxz
  let m := z.arity
  let u := z.tuple
  let Q := z.type
  have hQ : W.eval u = some Q := z.eval_eq
  have hfloor : max (max L C.m) (max C.offsetBound i) < Q.topGrade := hhigh
  have hi : i < Q.topGrade := by omega
  have hab : GradedLe (Q.scheme.scheme.cell (mapCell hf a)) (Q.scheme.scheme.cell c) := by
    constructor
    · change Q.scheme.scheme.scope (mapCell hf a) ⊆ Q.scheme.scheme.scope c
      rw [hsc]; exact Finset.subset_univ _
    · change Q.scheme.scheme.grade (mapCell hf a) ≤ Q.scheme.scheme.grade c
      rw [grade_mapCell, hgr]
      exact (le_csSup p.topGrades_bddAbove (grade_mem_topGrades hatop)).trans
        (topGrade_le_of_typeMap_eq_some hf)
  have hgQ : typeMap g Q = some C.p₀ := by
    have h := hM.consistent u Q g hQ
    rw [hgu, C.eval_ctx, knightTower_pull] at h
    exact h.symm
  have hroot : (C.proj.trans g).trans u = s := by
    rw [Function.Embedding.trans_assoc, hgu, C.proj_ctx]
  have hrootQ : typeMap (C.proj.trans g) Q = some p₀ := by
    have h := hM.consistent u Q (C.proj.trans g) hQ
    rw [hroot, hs, knightTower_pull] at h
    exact h.symm
  have hL : L < Q.scheme.scheme.grade c := by rw [hgr]; omega
  have hi' : i < Q.scheme.scheme.grade c := by rwa [hgr]
  have hm : C.m < Q.scheme.scheme.grade c := by rw [hgr]; omega
  have hoff : C.offsetBound < Q.scheme.scheme.grade c := by rw [hgr]; omega
  have hbound := stable_cap_bound hM hQ hc
  have hcut : ofOrd (α.1 + L) < W.stableValue u Q c :=
    (ofOrd_lt_ofOrd.mpr (add_lt_add_right (Nat.cast_lt.mpr hL) _)).trans_le hbound
  have hai : ofOrd (α.1 + i) < W.stableValue u Q c :=
    (ofOrd_lt_ofOrd.mpr (add_lt_add_right (Nat.cast_lt.mpr hi') _)).trans_le hbound
  have hmarker : W.stableValue u Q (mapCell hf a) = ofOrd (α.1 + i) := by
    rw [stableValue_mapCell' hM.consistent hQ hfu hf, ha]
  have hbelow (d : Cell C.p₀.scheme.scheme) :
      GradedLe (Q.scheme.scheme.cell (mapCell hgQ d)) (Q.scheme.scheme.cell c) := by
    constructor
    · change Q.scheme.scheme.scope (mapCell hgQ d) ⊆ Q.scheme.scheme.scope c
      rw [hsc]; exact Finset.subset_univ _
    · change Q.scheme.scheme.grade (mapCell hgQ d) ≤ Q.scheme.scheme.grade c
      rw [grade_mapCell]
      exact (C.p₀.scheme.scheme.grade_le_card_scope d).trans
        ((Finset.card_le_univ _).trans (by simpa using hm.le))
  let ref : Ordinal.{0} → Q.scheme.scheme.below (Q.scheme.scheme.cell c) := fun μ =>
    if μ = α.1 then ⟨mapCell hf a, hab⟩ else
      if hμ : μ ∈ old then ⟨mapCell hgQ (C.repBase ⟨μ, hμ⟩), hbelow _⟩ else
        ⟨c, GradedLe.refl _⟩
  let off : Ordinal.{0} → ℕ := fun μ => if μ = α.1 then i else
    if hμ : μ ∈ old then C.repOff ⟨μ, hμ⟩ else 0
  refine ⟨m, u, Q, hQ, C.proj.trans g, f, hroot, hfu, hrootQ, hf, c, hsc, hc,
    hL, hi', hab, hmarker, hcut, hai, ref, off, ?_, ?_, by simp [off]⟩
  swap
  · apply Subtype.ext
    simp [ref]
  intro μ hμ
  by_cases heq : μ = α.1
  · subst μ; simpa [ref, off] using And.intro hi' (And.intro hmarker hai)
  · have hmα := lt_of_le_of_ne (hle μ hμ) heq
    have hmem : μ ∈ old := Finset.mem_filter.mpr ⟨hμ, hmα⟩
    let b : old := ⟨μ, hmem⟩
    have hlab := C.rep_label b
    have hnt : C.p₀.label (C.repBase b) ≠ ⊤ := hlab ▸ ofOrd_ne_top _
    have hstable : W.stableValue u Q (mapCell hgQ (C.repBase b)) =
        ofOrd (μ + C.repOff b) := by
      rw [stableValue_mapCell' hM.consistent hQ hgu hgQ,
        stableValue_of_ne_top hM.consistent hM.covering C.eval_ctx hnt, hlab]
    have hlt : ofOrd (μ + C.repOff b) < W.stableValue u Q c := by
      have hb := (C.p₀.label_bound (C.repBase b)).resolve_right hnt
      rw [hlab] at hb
      exact hb.trans_le ((ofOrd_le_ofOrd.mpr le_self_add).trans hbound)
    simpa [ref, off, heq, hmem, b] using
      And.intro ((C.rep_off_le b).trans_lt hoff) (And.intro hstable hlt)

end
end VaughtConjecture.Knight.GrowthStableCalibration

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.GrowthFiniteCapRequests
section _Consolidated_018

/-! # Calibrated requests for a chosen next-block donor

The finite cutoff is chosen from the entire donor vector, not only its root.
Correctness gives separate exact-proper and high-value receipts; it does not
force donor tops to remain top.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthFiniteCapRequests
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CappedDonor
noncomputable section

theorem block_le {α : LimitStage} {β : Ordinal.{0}} (hβ : β < α.nextBlock.1) :
    limitPart β ≤ α.1 := by
  rcases lt_or_ge β α.1 with h | h
  · exact (limitPart_le β).trans h.le
  · obtain ⟨k, rfl⟩ := exists_nat_of_lt_add_omega h hβ
    rw [limitPart_add_nat_of_limit (limitPart_eq_self_of_isNonSuccessor (Or.inr α.2))]

theorem blocks_limit {α : LimitStage} {n : ℕ} (q : S α.nextBlock.1 (n + 1))
    (μ : Ordinal.{0}) (hμ : μ ∈ blocks q) : limitPart μ = μ := by
  obtain ⟨r, hr, rfl⟩ := mem_blocks.mp hμ
  exact limitPart_eq_self_of_isNonSuccessor (donorRequests_ok q r hr).1

theorem blocks_le {α : LimitStage} {n : ℕ} (q : S α.nextBlock.1 (n + 1))
    (μ : Ordinal.{0}) (hμ : μ ∈ blocks q) : μ ≤ α.1 := by
  obtain ⟨r, hr, rfl⟩ := mem_blocks.mp hμ
  obtain ⟨d, β, hd, rfl⟩ := mem_donorRequests.mp hr
  exact block_le (ofOrd_lt_ofOrd.mp (hd ▸ (q.label_bound d).resolve_right
    (hd ▸ ofOrd_ne_top _)))

/-- One finite cutoff dominates every proper donor label and every represented
offset, with an independently requested floor. -/
theorem exists_cut {α : LimitStage} {n : ℕ} (q : S α.nextBlock.1 (n + 1)) (floor : ℕ) :
    ∃ L : ℕ, floor < L ∧ n + 1 < L ∧
      (∀ d β, q.label d = ofOrd β → finitePart β < L) ∧
      ∀ d, q.label d ≠ ⊤ → q.label d < ofOrd (α.1 + L) := by
  classical
  let L := max floor (max (n + 1)
    (Finset.univ.sup (fun d : Cell q.scheme.scheme => finitePart (ordOf (q.label d))))) + 1
  have hfp (d) (β) (hd : q.label d = ofOrd β) : finitePart β < L := by
    have h := Finset.le_sup (f := fun d : Cell q.scheme.scheme =>
      finitePart (ordOf (q.label d))) (Finset.mem_univ d)
    rw [hd, ordOf_ofOrd] at h
    dsimp [L]; omega
  refine ⟨L, by dsimp [L]; omega, by dsimp [L]; omega, hfp, ?_⟩
  intro d hnt
  rcases ExtOrd.cases (q.label d) with hb | ht | ⟨β, hd⟩
  · rw [hb]; exact bot_lt_ofOrd _
  · exact (hnt ht).elim
  · have hb := block_le (ofOrd_lt_ofOrd.mp (hd ▸ (q.label_bound d).resolve_right hnt))
    rw [hd]
    apply ofOrd_lt_ofOrd.mpr
    calc β = limitPart β + finitePart β := (limitPart_add_finitePart β).symm
      _ < limitPart β + (L : Ordinal.{0}) := add_lt_add_right (Nat.cast_lt.mpr (hfp d β hd)) _
      _ ≤ α.1 + (L : Ordinal.{0}) := add_le_add_left hb _

variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}

def requests (c : Cell DA) (L : ℕ) (hL : L < DA.grade c)
    (a : DA.below (DA.cell c)) (ref : Ordinal.{0} → DA.below (DA.cell c))
    (P : Cell DQ → ExtOrd) : Requests DA DQ where
  C := c
  N := DA.grade c
  R := L
  R_lt_N := hL
  Z := {d | P d = ⊥}
  F := {d | P d ≠ ⊥ ∧ P d ≠ ⊤}
  T := {d | P d = ⊤}
  ρ d := ref (limitPart (ordOf (P d)))
  off d := finitePart (ordOf (P d))
  a := a

variable (c : Cell DA) (L : ℕ) (hL : L < DA.grade c)
  (a : DA.below (DA.cell c)) (ref : Ordinal.{0} → DA.below (DA.cell c))
  (P : Cell DQ → ExtOrd) (w : Cell DA → ExtOrd)
  {α : Ordinal.{0}} (hα : limitPart α = α) {i : ℕ} (hi : i < DA.grade c)
  (ha : w a.1 = ofOrd (α + i)) (hcut : ofOrd (α + L) < w c)
  (off : Ordinal.{0} → ℕ)
  (href : ∀ d β, P d = ofOrd β → off (limitPart β) < DA.grade c ∧
    w (ref (limitPart β)).1 = ofOrd (limitPart β + off (limitPart β)))
  (hproper : ∀ d, P d ≠ ⊤ → P d < ofOrd (α + L))

include href in
theorem tOf_eq {d : Cell DQ} (hd : P d ≠ ⊥ ∧ P d ≠ ⊤) :
    (requests c L hL a ref P).tOf ((requests c L hL a ref P).sec w) d =
      min (P d) (w c) := by
  rcases ExtOrd.cases (P d) with hb | ht | ⟨β, hβ⟩
  · exact (hd.1 hb).elim
  · exact (hd.2 ht).elim
  obtain ⟨ho, hr⟩ := href d β hβ
  change min (extVisibilityReplace (w (ref (limitPart (ordOf (P d)))).1)
    (DA.grade c) (finitePart (ordOf (P d)))) (w c) = _
  rw [hβ, ordOf_ofOrd, hr, extVisibilityReplace_of_finitePart_lt (by
    rw [finitePart_limitPart_add_nat]; exact ho), limitPart_limitPart_add_nat,
    limitPart_add_finitePart]

include hα hi ha hcut in
theorem dOf_eq :
    (requests c L hL a ref P).dOf ((requests c L hL a ref P).sec w) = ofOrd (α + L) := by
  change min (extVisibilityReplace (w a.1) (DA.grade c) L) (w c) = _
  rw [ha, extVisibilityReplace_of_finitePart_lt (by
    rw [finitePart_add_nat_of_limit hα]; exact hi), limitPart_add_nat_of_limit hα,
    min_eq_left hcut.le]

include href in
/-- The same compatible vector satisfies the activated receiving relation.
This is derived from reference readings, not assumed as admission. -/
theorem correct : (requests c L hL a ref P).Correct
    ((requests c L hL a ref P).sec w) P := by
  refine ⟨?_, ?_, ?_⟩
  · intro d hd
    change min (P d) (w c) = ⊥
    rw [hd]; exact min_eq_left bot_le
  · intro d hd
    exact (tOf_eq c L hL a ref P w off href hd).symm
  · intro d hd
    change min (extVisibilityReplace (w a.1) (DA.grade c) L) (w c) ≤ min (P d) (w c)
    rw [hd, min_top_left]
    exact min_le_right _ _

include href hproper hcut in
/-- Exact proper readback is separate from the high-request inequality. -/
theorem proper_readback {v : Cell DQ → ExtOrd}
    (h : (requests c L hL a ref P).Correct ((requests c L hL a ref P).sec w) v)
    {d : Cell DQ} (hd : P d ≠ ⊥ ∧ P d ≠ ⊤) : v d = P d := by
  have he := h.2.1 d hd
  rw [tOf_eq c L hL a ref P w off href hd] at he
  have hlt := (hproper d hd.2).trans hcut
  rw [min_eq_left hlt.le] at he
  exact eq_of_min_eq_of_lt' he hlt

include hα hi ha hcut in
/-- High requests need not be literal tops: their separate receipt is a value
at least the calibrated cutoff. -/
theorem high_readback {v : Cell DQ → ExtOrd}
    (h : (requests c L hL a ref P).Correct ((requests c L hL a ref P).sec w) v)
    {d : Cell DQ} (hd : P d = ⊤) : ofOrd (α + L) ≤ v d := by
  have he := h.2.2 d hd
  rw [dOf_eq c L hL a ref P w hα hi ha hcut] at he
  exact he.trans (min_le_left _ _)

end
end VaughtConjecture.Knight.GrowthFiniteCapRequests

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.GrowthStableTemplate
section _Consolidated_019

/-! # The relative datum on a calibrated actual context

Construct the cleaned native source, shorter donor encoding, literal root
restoration and relative datum on the same private scheme. The admitted state
is the stable private vector paired with the chosen donor, not the native
encoded template. There is no physical-receiving assertion here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthStableTemplate
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CappedDonor
open CellScheme.restrictFace
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}

theorem exists_input_at (hM : W.IsModel) {n J : ℕ} (hn : 0 < n)
    {t : Fin n ↪ M} {p : S α.1 n} (hp : W.eval t = some p)
    {u : Fin J ↪ M} {C : S α.1 J} (hC : W.eval u = some C)
    {f : Fin n ↪ Fin J} (hfu : f.trans u = t) (hf : typeMap f C = some p)
    (q : S α.nextBlock.1 (n + 1)) (hq : IsCoface (stableLiftType hM t p hp) q)
    (c : Cell C.scheme.scheme) (hsc : C.scheme.scheme.scope c = Finset.univ)
    (hc : C.label c = ⊤) (L : ℕ) (hnL : n + 1 < L) (hLN : L < C.scheme.scheme.grade c)
    (a : C.scheme.scheme.below (C.scheme.scheme.cell c)) {i : ℕ}
    (hi : i < C.scheme.scheme.grade c) (ha : W.stableValue u C a.1 = ofOrd (α.1 + i))
    (hai : ofOrd (α.1 + i) < W.stableValue u C c)
    (hcut : ofOrd (α.1 + L) < W.stableValue u C c)
    (ref : Ordinal.{0} → C.scheme.scheme.below (C.scheme.scheme.cell c))
    (off : Ordinal.{0} → ℕ)
    (href : ∀ μ ∈ blocks q, off μ < C.scheme.scheme.grade c ∧
      W.stableValue u C (ref μ).1 = ofOrd (μ + off μ) ∧
      ofOrd (μ + off μ) < W.stableValue u C c)
    (hfp : ∀ d β, q.label d = ofOrd β → finitePart β < L)
    (hproper : ∀ d, q.label d ≠ ⊤ → q.label d < ofOrd (α.1 + L)) :
    ∃ (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
      (hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme)
      (hvC : Finset.univ.image f ∈ C.scheme.scheme.plan)
      (hF : C.scheme.restrictFace f hvC = p.scheme)
      (X : RelativeData C.scheme.scheme C.scheme.rows q.scheme.scheme q.scheme.rows),
      X.req = GrowthFiniteCapRequests.requests c L hLN a ref q.label ∧
      X.top = (Finset.univ, n + 1) ∧
      Nonempty (Growth.RootAttachment p.scheme Fin.castSuccEmb hvP hP f hvC hF X) ∧
      (∀ j, Growth.Admitted X j (GrowthStableSelectedInput.state
        (W := W) (u := u) (C := C) (q := q))) ∧
      HEq X.ZA {d : C.scheme.scheme.below (C.scheme.scheme.cell c) | C.label d.1 = ⊥} := by
  classical
  obtain ⟨hvP, hvC, hP, hF⟩ := GrowthStableSelectedInput.common_faces hM hp hf hq
  let root : Finset (Fin (n + 1)) × ℕ := (Finset.univ.image Fin.castSuccEmb, n)
  let top : Finset (Fin (n + 1)) × ℕ := (Finset.univ, n + 1)
  have hbelow : GradedLe (Finset.univ.image f, n) (C.scheme.scheme.cell c) := by
    constructor
    · change Finset.univ.image f ⊆ C.scheme.scheme.scope c
      rw [hsc]; exact Finset.subset_univ _
    · exact (Nat.le_succ n).trans (hnL.le.trans hLN.le)
  let κ := Growth.literalKappa p.scheme Fin.castSuccEmb hvP hP f hvC hF c hbelow
  have hlit (d : q.scheme.scheme.below root) : q.label d.1 = W.stableValue u C (κ d).1 := by
    have hP' := restrictFace_eq_of_typeMap_eq_some hq
    have hC' := restrictFace_eq_of_typeMap_eq_some
      (GrowthStableSelectedInput.stable_face hM hp hC hfu)
    change q.label d.1 = W.stableValue u C (commonFace Fin.castSuccEmb hvP hP f hvC hF n d).1
    rw [commonFace_val]
    exact ((StageType.label_castCell hC'.symm _).trans
      ((StageType.label_castCell hP' _).trans
        (congrArg q.label (toCell_belowEquiv_symm_val _ _ _ _ d)))).symm
  have hroot : ∀ s, RespectsSemanticsBelow C.scheme.rows (C.scheme.scheme.cell c) s →
      RespectsSemanticsBelow q.scheme.rows root (fun d => s (κ d)) :=
    fun _ hs => Growth.literalKappa_lawful _ _ _ _ _ _ _ _ _ hs
  have hrmem : root ∈ Plan.gradedPlan q.scheme.scheme.plan :=
    Plan.mem_gradedPlan.mpr ⟨hvP, hn, by
      change n ≤ (Finset.univ.image Fin.castSuccEmb).card
      rw [Finset.card_image_of_injective _ Fin.castSuccEmb.injective]
      simp⟩
  have htmem : top ∈ Plan.gradedPlan q.scheme.scheme.plan :=
    Plan.mem_gradedPlan.mpr ⟨q.scheme.scheme.isPlan.domain_mem,
      Nat.succ_pos n, by simp [top]⟩
  have hrt : GradedLe root top := ⟨Finset.subset_univ _, Nat.le_succ _⟩
  have hrne : root ≠ top := fun h => Nat.succ_ne_self n (congrArg Prod.snd h).symm
  have htop (d) : GradedLe (q.scheme.scheme.cell d) top := by
    refine ⟨Finset.subset_univ _, (q.scheme.scheme.grade_le_card_scope d).trans ?_⟩
    simpa using Finset.card_le_univ (q.scheme.scheme.scope d)
  let req := GrowthFiniteCapRequests.requests c L hLN a ref q.label
  obtain ⟨e, he, hebot, heeq, τ, hτ, -, hchart⟩ :=
    GrowthStableSelectedInput.exists_cleaned_source_chart hM hC c hc
  have heproper (d) : e d ≠ ⊤ := by
    by_cases hb : C.label d.1 = ⊥
    · rw [(hebot d).mpr hb]; exact bot_ne_top
    · rw [heeq d hb]
      rcases C.scheme.rows_coded c d with h | ⟨i, j, _, h⟩
      · rw [h]; exact bot_ne_top
      · rw [h]; exact ofOrd_ne_top _
  have hebot' (d) : e d = ⊥ ↔ W.stableValue u C d.1 = ⊥ :=
    (hebot d).trans (GrowthStableSelectedInput.private_bottom hM hC d.1).symm
  have hblocks (d β) (hd : q.label d = ofOrd β) :
      limitPart β ∈ blocks q ∧ finitePart β < L :=
    ⟨mem_blocks.mpr ⟨_, mem_donorRequests.mpr ⟨d, β, hd, rfl⟩, rfl⟩, hfp d β hd⟩
  have hread (μ) (hμ : μ ∈ blocks q) : τ (e (ref μ)) = ofOrd (μ + off μ) := by
    rw [hchart, (href μ hμ).2.1, min_eq_left (href μ hμ).2.2.le]
  have hfields (d) (hd : d ∈ req.F) : ∃ β, q.label d = ofOrd β ∧
      req.ρ d = ref (limitPart β) ∧ req.off d = finitePart β := by
    rcases ExtOrd.cases (q.label d) with hb | ht | ⟨β, hβ⟩
    · exact (hd.1 hb).elim
    · exact (hd.2 ht).elim
    refine ⟨β, hβ, ?_, ?_⟩ <;>
      simp only [req, GrowthFiniteCapRequests.requests, hβ, ordOf_ofOrd]
  obtain ⟨V, hV, hVr, hVc, hframe, -, -, -⟩ :=
    GrowthFiniteCapTemplate.exists_template req e he heproper (W.stableValue u C) hebot' hτ
      hchart (limitPart_eq_self_of_isNonSuccessor (Or.inr α.2)) hi ha hai hcut
      (blocks q) (GrowthFiniteCapRequests.blocks_limit q) (GrowthFiniteCapRequests.blocks_le q)
      ref off (fun μ hμ => (href μ hμ).1) hread q.respects hblocks hproper
      hrmem htmem hrt hrne htop hnL κ hroot q.scheme.bountiful hlit
      (fun _ h => h) (fun _ h => h) hfields
  have href' (d β) (hd : q.label d = ofOrd β) :
      off (limitPart β) < C.scheme.scheme.grade c ∧
        W.stableValue u C (ref (limitPart β)).1 = ofOrd (limitPart β + off (limitPart β)) :=
    ⟨(href _ (hblocks d β hd).1).1, (href _ (hblocks d β hd).1).2.1⟩
  let X : RelativeData C.scheme.scheme C.scheme.rows q.scheme.scheme q.scheme.rows := {
    req := req
    grade_C := rfl
    ZA := {d | C.label d.1 = ⊥}
    C_notin := by change C.label c ≠ ⊥; rw [hc]; exact top_ne_bot
    a_notin := by
      intro hb
      have h := (GrowthStableSelectedInput.private_bottom hM hC a.1).mpr hb
      rw [ha] at h; exact ofOrd_ne_bot _ h
    ρ_notin := by
      intro d hd hb
      obtain ⟨β, hβ, hρ, -⟩ := hfields d hd
      have h := (GrowthStableSelectedInput.private_bottom hM hC (req.ρ d).1).mpr hb
      rw [hρ, (href' d β hβ).2] at h
      exact ofOrd_ne_bot _ h
    off_lt := by
      intro d hd
      obtain ⟨β, hβ, -, ho⟩ := hfields d hd
      rw [ho]; exact (hfp d β hβ).le.trans hLN.le
    e := e
    e_bot := hebot
    e_eq := heeq
    root := root
    top := top
    root_mem := hrmem
    top_mem := htmem
    root_le := hrt
    root_ne := hrne
    below_top := htop
    top_le_N := hnL.le.trans hLN.le
    κ := κ
    hroot := hroot
    bountiful := q.scheme.bountiful
    cover := fun d => by
      by_cases hb : q.label d = ⊥
      · exact Or.inl hb
      by_cases ht : q.label d = ⊤
      · exact Or.inr (Or.inr (Or.inl ht))
      exact Or.inr (Or.inl ⟨hb, ht⟩)
    V := V
    V_respects := hV
    V_root := hVr
    V_correct := hVc
    frame := hframe }
  refine ⟨hvP, hP, hvC, hF, X, rfl, rfl, ⟨⟨rfl, fun _ => rfl⟩⟩, ?_, HEq.rfl⟩
  intro j
  refine ⟨(stableLiftRespects hM hC).toBelow _, q.respects.toBelow _, ?_, hlit, ?_⟩
  · intro d
    cases d with
    | inl d =>
      have hv : SelfVis (C.scheme.scheme.grade d) (W.stableValue u C d) :=
        ((stableLiftRespects hM hC).orderly d).symm
      exact hv.mono (C.scheme.scheme.grade_pos d)
    | inr d =>
      have hv : SelfVis (q.scheme.scheme.grade d) (q.label d) := (q.respects.orderly d).symm
      exact hv.mono (q.scheme.scheme.grade_pos d)
  · intro _ _
    exact GrowthFiniteCapRequests.correct c L hLN a ref q.label (W.stableValue u C) off href'

/-- End-to-end scalar input acquisition. The marker is an attained proper
stable value at an actual top, and growth supplies the later cap. No calibrated
context, source alignment, encoded template or activated admission is supplied.

The final two receipts deliberately differ: non-top donor labels are recovered
exactly, whereas donor tops are only forced strictly above the requested cut.
The positive-root restriction belongs to the existing `RelativeData` geometry.
-/
theorem exists_input (hM : W.IsModel) (hg : W.HasTopGradeGrowth)
    {k : ℕ} {s : Fin k ↪ M} {p₀ : S α.1 k} (hs : W.eval s = some p₀)
    (a₀ : Cell p₀.scheme.scheme) (hatop : p₀.label a₀ = ⊤) {i : ℕ}
    (ha₀ : W.stableValue s p₀ a₀ = ofOrd (α.1 + i))
    {n : ℕ} (hn : 0 < n) {t : Fin n ↪ M} {p : S α.1 n} (hp : W.eval t = some p)
    (q : S α.nextBlock.1 (n + 1)) (hq : IsCoface (stableLiftType hM t p hp) q)
    (γ : Ordinal.{0}) (hγ : γ < α.nextBlock.1) :
    ∃ (J : ℕ) (u : Fin J ↪ M) (C : S α.1 J), W.eval u = some C ∧
      ∃ (f : Fin n ↪ Fin J), f.trans u = t ∧ typeMap f C = some p ∧
        ∃ (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
          (hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme)
          (hvC : Finset.univ.image f ∈ C.scheme.scheme.plan)
          (hF : C.scheme.restrictFace f hvC = p.scheme)
          (X : RelativeData C.scheme.scheme C.scheme.rows q.scheme.scheme q.scheme.rows),
          X.top = (Finset.univ, n + 1) ∧ n + 1 < X.req.N ∧
          C.scheme.scheme.scope X.req.C = Finset.univ ∧ C.label X.req.C = ⊤ ∧
          Nonempty (Growth.RootAttachment p.scheme Fin.castSuccEmb hvP hP f hvC hF X) ∧
          X.ZA = {d | C.label d.1 = ⊥} ∧
          (∀ j, Growth.Admitted X j (GrowthStableSelectedInput.state
            (W := W) (u := u) (C := C) (q := q))) ∧
          (∀ v : Cell q.scheme.scheme → ExtOrd,
            X.req.Correct (X.req.sec (W.stableValue u C)) v →
              (∀ d, q.label d ≠ ⊤ → v d = q.label d) ∧
              (∀ d, q.label d = ⊤ → ofOrd γ < v d)) := by
  classical
  have hfloor : ∃ b : ℕ, γ < α.1 + b := by
    rcases lt_or_ge γ α.1 with h | h
    · exact ⟨0, by simpa using h⟩
    · obtain ⟨b, rfl⟩ := exists_nat_of_lt_add_omega h hγ
      exact ⟨b + 1, add_lt_add_right (Nat.cast_lt.mpr (Nat.lt_succ_self b)) _⟩
  obtain ⟨b, hb⟩ := hfloor
  obtain ⟨L, hbL, hnL, hfp, hproper⟩ := GrowthFiniteCapRequests.exists_cut q b
  have hγL : ofOrd γ < ofOrd (α.1 + L) :=
    ofOrd_lt_ofOrd.mpr (hb.trans (add_lt_add_right (Nat.cast_lt.mpr hbL) _))
  obtain ⟨J, u, C, hC, f, g, hfu, -, hf, hg₀, c, hsc, hc, hLN, hi,
    hab, ha, hcut, hai, ref, off, href, -, -⟩ :=
    GrowthStableCalibration.exists_calibration hM hg hs a₀ hatop ha₀ t p hp (blocks q)
      (GrowthFiniteCapRequests.blocks_limit q) (GrowthFiniteCapRequests.blocks_le q) L
  let a : C.scheme.scheme.below (C.scheme.scheme.cell c) := ⟨mapCell hg₀ a₀, hab⟩
  obtain ⟨hvP, hP, hvC, hF, X, hreq, htop, hattach, hadmit, hclass⟩ :=
    exists_input_at hM hn hp hC hfu hf q hq c hsc hc L hnL hLN a hi ha hai hcut
      ref off href hfp hproper
  have hcap : X.req.C = c := congrArg Requests.C hreq
  have hN : X.req.N = C.scheme.scheme.grade c := congrArg Requests.N hreq
  refine ⟨J, u, C, hC, f, hfu, hf, hvP, hP, hvC, hF, X, htop,
    by rw [hN]; exact hnL.trans hLN, hcap.symm ▸ hsc, hcap.symm ▸ hc, hattach,
    ?_, hadmit, ?_⟩
  · cases hcap
    exact eq_of_heq hclass
  · intro v hv
    rw [hreq] at hv
    have href' (d β) (hd : q.label d = ofOrd β) :
        off (limitPart β) < C.scheme.scheme.grade c ∧
          W.stableValue u C (ref (limitPart β)).1 = ofOrd (limitPart β + off (limitPart β)) := by
      have hm := mem_blocks.mpr ⟨_, mem_donorRequests.mpr ⟨d, β, hd, rfl⟩, rfl⟩
      exact ⟨(href _ hm).1, (href _ hm).2.1⟩
    constructor
    · intro d hnt
      by_cases hb : q.label d = ⊥
      · have he := hv.1 d hb
        change min (v d) (W.stableValue u C c) = ⊥ at he
        have hcb : W.stableValue u C c ≠ ⊥ := ne_of_gt ((bot_lt_ofOrd _).trans hcut)
        exact ((min_eq_bot.mp he).resolve_right hcb).trans hb.symm
      · exact GrowthFiniteCapRequests.proper_readback c L hLN a ref q.label
          (W.stableValue u C) hcut off href' hproper hv ⟨hb, hnt⟩
    · intro d hd
      exact hγL.trans_le (GrowthFiniteCapRequests.high_readback c L hLN a ref q.label
        (W.stableValue u C) (limitPart_eq_self_of_isNonSuccessor (Or.inr α.2))
        hi ha hcut hv hd)

/-- The two downstream selected-donor receipts, kept separate. `B` can be
the literal new singleton face. The full-grade receipt does not use that
face's existence or same-grade availability. Physical correctness must still
be established before this scalar consequence is applied to stable labels.
-/
theorem selected_receipts {n : ℕ} {q : S α.nextBlock.1 (n + 1)}
    {v : Cell q.scheme.scheme → ExtOrd} {γ : Ordinal.{0}}
    (hexact : ∀ d, q.label d ≠ ⊤ → v d = q.label d)
    (hhigh : ∀ d, q.label d = ⊤ → ofOrd γ < v d) (B : Finset (Fin (n + 1))) :
    (∀ d, q.scheme.scheme.scope d ⊆ B → q.label d ≠ ⊤ → v d = q.label d) ∧
      (∀ d, q.scheme.scheme.grade d = n + 1 → ofOrd (γ + 1) ≤ q.label d → ofOrd γ < v d) := by
  refine ⟨fun d _ hd => hexact d hd, fun d _ hle => ?_⟩
  by_cases hd : q.label d = ⊤
  · exact hhigh d hd
  · rw [hexact d hd]
    exact (ofOrd_lt_ofOrd.mpr (Order.lt_add_one_iff.mpr le_rfl)).trans_le hle

end
end VaughtConjecture.Knight.GrowthStableTemplate

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.GrowthSupportedRepair
section _Consolidated_020

/-! # Supported growth catalogue insertion

The terminal-block and protected-grid calculations are adapted from
`LowOnlyTerminalSupport` and `LowOnlySupportedRepair`; their admission step is
the independently proved growth `Admitted.map`, not the LOW fibre. Top-valued
inputs are first capped above the entire protected prefix, then the whole fresh
terminal block is collapsed. No physical renderer lawfulness is assumed or claimed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open CanonicalPairedInverse
noncomputable section
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}
  {j B : ℕ}

namespace State

def freshFloor (S : State DA DQ) (h : Ordinal.{0}) : Ordinal.{0} :=
  Ordinal.omega0 * ((insert h (PairedSlotEncoding.values S.profile)).sup id + 1)

theorem freshFloor_limit (S : State DA DQ) (h : Ordinal.{0}) :
    limitPart (S.freshFloor h) = S.freshFloor h := limitPart_omega0_mul _

theorem lt_freshFloor (S : State DA DQ) (h : Ordinal.{0}) {a : Ordinal.{0}}
    (ha : a ∈ insert h (PairedSlotEncoding.values S.profile)) : a < S.freshFloor h := by
  unfold freshFloor
  set m := (insert h (PairedSlotEncoding.values S.profile)).sup id
  exact (Order.lt_add_one_iff.mpr (Finset.le_sup (f := id) ha)).trans_le
    (Ordinal.le_mul_right (m + 1) Ordinal.omega0_pos)

theorem profile_lt_freshFloor (S : State DA DQ) (h : Ordinal.{0}) (d : Field DA DQ) :
    S.profile d < ofOrd (S.freshFloor h) ∨ S.profile d = ⊤ := by
  rcases ExtOrd.cases (S.profile d) with hb | ht | ⟨a, ha⟩
  · exact Or.inl (hb ▸ bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _))
  · exact Or.inr ht
  · refine Or.inl ?_
    rw [ha, ofOrd_lt_ofOrd]
    exact S.lt_freshFloor h (Finset.mem_insert_of_mem
      (PairedSlotEncoding.mem_values.mpr ⟨d, ha⟩))

end State

variable (X : RelativeData DA semA DQ semQ)

/-- Literal-top insertion with all-output support, including unused decoder
arguments. The fresh terminal block need not lie below the final model stage. -/
theorem terminal_insertion_supported {j : ℕ} (hj : 1 ≤ j) {S : State DA DQ}
    (hS : Admitted X j S) (h : Ordinal.{0}) :
    ∃ S₀ Q : State DA DQ, Admitted X j S₀ ∧ (∀ d, S₀.profile d ≠ ⊤) ∧
      S.CapEq (ofOrd h) S₀ ∧ Q = S₀.normalize j ∧ Admitted X j Q ∧
      Q.profile ∈ CanonicalPairedProfiles.inventory (Field DA DQ) j ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧
        (∀ d, δ (Q.profile d) = S.profile d) ∧
        ∀ x, OrbitPrefixSupport.Supported j ({⊤} : Set ExtOrd) S.profile (δ x) := by
  let l := S.freshFloor h
  have hlim : limitPart l = l := S.freshFloor_limit h
  let β : ExtOrd := ofOrd (l + j)
  have hβvis : SelfVis j β := by
    change SelfVis j (ofOrd (l + j))
    rw [selfVis_ofOrd_iff]
    have he := finitePart_limitPart_add_nat l j
    rw [hlim] at he
    exact he.ge
  have hβbot : β ≠ ⊥ := ofOrd_ne_bot _
  have hlβ : ofOrd l ≤ β := ofOrd_le_ofOrd.mpr le_self_add
  let S₀ := S.map (fun x => min x β)
  have hS₀ : Admitted X j S₀ :=
    hS.map X (capWitness hβvis hβbot) hj (capWitness_reflects_bottom hβbot)
  have hproper : ∀ d, S₀.profile d ≠ ⊤ := by
    intro d
    rw [State.profile_map]
    exact fun ht => ofOrd_ne_top _ ((min_eq_top.mp ht).2)
  have hprefix : S.CapEq (ofOrd h) S₀ := by
    intro d
    rw [State.profile_map, min_assoc, min_eq_right
      ((ofOrd_le_ofOrd.mpr (S.lt_freshFloor h (Finset.mem_insert_self _ _)).le).trans hlβ)]
  refine ⟨S₀, S₀.normalize j, hS₀, hproper, hprefix, rfl,
    normalize_admitted X hj hS₀, normalize_inventory j hproper, ?_⟩
  have hG : ∀ z ∈ ({β} : Finset ExtOrd), SelfVis j z := fun z hz => by
    rw [Finset.mem_singleton.mp hz]
    exact hβvis
  refine ⟨collapseBlock l ∘ PairedSlotDecoder.decode j
    (PairedSlotEncoding.values S₀.profile) {β} β,
    Witness.comp_of_bottom_reflecting (PairedSlotDecoder.decode_witness hG hβvis)
      (collapseBlock_witness j hlim) le_rfl (collapseBlock_reflects_bottom l), ?_, ?_⟩
  · intro d
    rw [Function.comp_apply, State.profile_normalize,
      PairedSlotDecoder.decode_normalize hG hβvis hproper d, State.profile_map]
    exact collapseBlock_min hlβ (S.profile_lt_freshFloor h d)
  · intro x
    rw [Function.comp_apply]
    rcases PairedSlotDecoder.decode_supported (j := j) (K := j) (p := S₀.profile)
        le_rfl (Finset.mem_singleton_self β) x with hz | hβ | ⟨d, i, hi, he⟩
    · rw [hz]
      exact Or.inl (collapseBlock_witness j hlim).bot
    · rw [Finset.mem_singleton.mp (Finset.mem_coe.mp hβ), collapseBlock_of_le hlβ]
      exact Or.inr (Or.inl (Set.mem_singleton _))
    · rw [he, State.profile_map]
      rcases S.profile_lt_freshFloor h d with hlt | ht
      · rw [min_eq_left (hlt.le.trans hlβ),
          collapseBlock_of_lt (evr_lt_of_lt_limit hlim hlt j i)]
        exact Or.inr (Or.inr ⟨d, i, hi, rfl⟩)
      · rw [ht, min_top_left, evr_eq_self_of_selfVis hβvis i, collapseBlock_of_le hlβ]
        exact Or.inr (Or.inl (Set.mem_singleton _))

/-- A catalogue member and exact decoder with the finite bottom reflection
needed by the long padded rows, and support on every decoder argument. -/
theorem exists_supported_decoder {j : ℕ} (hj : 1 ≤ j) {S : State DA DQ}
    (hS : Admitted X j S) :
    ∃ Q : State DA DQ, Admitted X j Q ∧
      Q.profile ∈ CanonicalPairedProfiles.inventory (Field DA DQ) j ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧
        (∀ d, δ (Q.profile d) = S.profile d) ∧
        (∀ d, δ (Q.profile d) = ⊥ → Q.profile d = ⊥) ∧
        ∀ x, OrbitPrefixSupport.Supported j ({⊤} : Set ExtOrd) S.profile (δ x) := by
  obtain ⟨S₀, Q, _, _, hcap, hQeq, hQ, hcanon, δ, hδ, hread, hsupp⟩ :=
    terminal_insertion_supported X hj hS 0
  refine ⟨Q, hQ, hcanon, δ, hδ, hread, ?_, hsupp⟩
  intro d hd
  have hSd : S.profile d = ⊥ := (hread d).symm.trans hd
  have he := hcap d
  rw [hSd, min_bot_left] at he
  have hS₀ : S₀.profile d = ⊥ := (min_eq_bot.mp he).resolve_right (ofOrd_ne_bot 0)
  rw [hQeq, State.profile_normalize]
  exact (PairedSlotEncoding.normalize_bot_iff j S₀.profile d).mpr hS₀

/-- Constructed source repair, including protected unused grid endpoints. -/
structure ProtectedRepair (a : Field DA DQ → ExtOrd) (S : State DA DQ) (j B : ℕ) where
  encoded : State DA DQ
  admitted : Admitted X j encoded
  canonical : encoded.profile ∈ CanonicalPairedProfiles.inventory (Field DA DQ) j
  prefix_eq : ∀ d, min (encoded.profile d) (grid j B) = min (a d) (grid j B)
  decoder : ExtOrd → ExtOrd
  witness : Witness (gTop j) decoder
  readback : ∀ d, decoder (encoded.profile d) = S.profile d
  grid_fixed : ∀ b < B, decoder (grid j b) = grid j b
  reaches : grid j B ≤ decoder (grid j B)
  boundary_fixed : ∀ d, a d < grid j B → decoder (a d) = a d

/-- Properize above the cut, use the supported inverse, then collapse the whole
terminal block. Literal top does not sacrifice any protected grid point. -/
theorem exists_protected_repair (hj : 1 ≤ j) {a : Field DA DQ → ExtOrd}
    (ha : a ∈ CanonicalPairedProfiles.inventory (Field DA DQ) j)
    {S : State DA DQ} (hS : Admitted X j S)
    (hag : ∀ d, min (a d) (grid j B) = min (S.profile d) (grid j B)) :
    Nonempty (ProtectedRepair X a S j B) := by
  let h : Ordinal.{0} := Ordinal.omega0 * B + j
  let l := S.freshFloor h
  let β : ExtOrd := ofOrd (l + j)
  have hlim : limitPart l = l := S.freshFloor_limit h
  have hh : grid j B < ofOrd l :=
    ofOrd_lt_ofOrd.mpr (S.lt_freshFloor h (Finset.mem_insert_self _ _))
  have hβ : SelfVis j β := by
    apply selfVis_ofOrd_iff.mpr
    have he := finitePart_limitPart_add_nat l j
    rw [hlim] at he
    exact he.ge
  have hlβ : ofOrd l ≤ β := ofOrd_le_ofOrd.mpr le_self_add
  have hcutβ : grid j B ≤ β := hh.le.trans hlβ
  let V := S.map (fun x => min x β)
  have hV : Admitted X j V :=
    hS.map X (capWitness hβ (ofOrd_ne_bot _)) hj
      (capWitness_reflects_bottom (ofOrd_ne_bot _))
  have hproper : ∀ d, V.profile d ≠ ⊤ := by
    intro d
    rw [State.profile_map]
    exact fun ht => ofOrd_ne_top _ (min_eq_top.mp ht).2
  have hagV : ∀ d, min (a d) (grid j B) = min (V.profile d) (grid j B) := by
    intro d
    rw [State.profile_map, min_assoc, min_eq_right hcutβ]
    exact hag d
  obtain ⟨κ, hw, hread, hfix, hreach, _⟩ := exists_supported_inverse ha hproper hagV
  let Q := V.normalize j
  have hprefix : ∀ d, min (Q.profile d) (grid j B) = min (a d) (grid j B) := by
    intro d
    rw [State.profile_normalize]
    exact CanonicalPairedProfiles.normalize_cap (Field DA DQ) j ha hagV d
  let δ := collapseBlock l ∘ κ
  have hδ : Witness (gTop j) δ :=
    Witness.comp_of_bottom_reflecting hw (collapseBlock_witness j hlim) le_rfl
      (collapseBlock_reflects_bottom l)
  have hδread (d) : δ (Q.profile d) = S.profile d := by
    dsimp only [δ, Function.comp_apply]
    rw [State.profile_normalize, hread, State.profile_map]
    exact collapseBlock_min hlβ (S.profile_lt_freshFloor h d)
  refine ⟨{
    encoded := Q
    admitted := normalize_admitted X hj hV
    canonical := normalize_inventory j hproper
    prefix_eq := hprefix
    decoder := δ
    witness := hδ
    readback := hδread
    grid_fixed := ?_
    reaches := ?_
    boundary_fixed := ?_
  }⟩
  · intro b hb
    dsimp only [δ, Function.comp_apply]
    rw [hfix b hb]
    apply collapseBlock_of_lt
    apply lt_of_le_of_lt _ hh
    exact ofOrd_le_ofOrd.mpr (add_le_add (by gcongr) le_rfl)
  · calc
      grid j B = collapseBlock l (grid j B) := (collapseBlock_of_lt hh).symm
      _ ≤ collapseBlock l (κ (grid j B)) := (collapseBlock_witness j hlim).mono hreach
  · intro d hd
    have hqa := PairedSlotEncoding.eq_of_cap_eq_lt (hprefix d).symm hd
    have hpa := PairedSlotEncoding.eq_of_cap_eq_lt (hag d) hd
    exact (congrArg δ hqa).trans ((hδread d).trans hpa.symm)

/-- Fixation extends to every represented replacement orbit, not to arbitrary
unhosted invisible values. -/
theorem ProtectedRepair.orbit_fixed {a : Field DA DQ → ExtOrd} {S : State DA DQ}
    (r : ProtectedRepair X a S j B) (d : Field DA DQ) (hd : a d < grid j B)
    {k i : ℕ} (hk : k ≤ j) (hi : i ≤ k) :
    r.decoder (extVisibilityReplace (a d) k i) = extVisibilityReplace (a d) k i := by
  rw [r.witness.clause5 _ k (by rw [gTop_of_le hk]; exact le_top) i hi,
    r.boundary_fixed d hd]

/-- Source-level active private repair, followed by insertion into the same
fixed catalogue and a protected decoder. No admitted replacement is supplied.
The native grid cut here is not an arbitrary external physical comparison cap. -/
theorem private_protected_repair (hj : 1 ≤ j) (hN : X.req.N ≤ j)
    {S : State DA DQ} (hS : Admitted X j S)
    (hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field DA DQ) j)
    {p : DA.below (A, j) → ExtOrd} (hp : RespectsSemanticsBelow semA (A, j) p)
    (hag : ∀ d, min (p d) (grid j B) = min (S.privateValues d.1) (grid j B)) :
    ∃ T : State DA DQ, Admitted X j T ∧
      (∀ d : DA.below (A, j), T.privateValues d.1 = p d) ∧
      S.CapEq (grid j B) T ∧
      (∀ d, j < DA.grade d → T.privateValues d = S.privateValues d) ∧
      Nonempty (ProtectedRepair X S.profile T j B) := by
  obtain ⟨T, hT, hread, hcap, hfuture⟩ := private_repair X hN hS hp
    (grid_visible j B) hag
  exact ⟨T, hT, hread, hcap, hfuture,
    exists_protected_repair X hj hcanon hT (fun f => (hcap f).symm)⟩

/-- Independent bottom-cap catalogue supply, with literal top in the input and
finite bottom reflection in the outgoing decoder. This is scalar supply, not
lawfulness of a physical decoder image through long inherited rows. -/
theorem private_bottom_catalogue (hj : 1 ≤ j) (hN : X.req.N ≤ j)
    {p : DA.below (A, j) → ExtOrd} (hp : RespectsSemanticsBelow semA (A, j) p) :
    ∃ T : State DA DQ, Admitted X j T ∧
      (∀ d : DA.below (A, j), T.privateValues d.1 = p d) ∧
      ∃ a : Catalogue X j, ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧
        (∀ f, δ (a.1 f) = T.profile f) ∧
        (∀ f, δ (a.1 f) = ⊥ → a.1 f = ⊥) ∧
        ∀ x, OrbitPrefixSupport.Supported j ({⊤} : Set ExtOrd) T.profile (δ x) := by
  obtain ⟨T, hT, hread⟩ := private_bottom_supply X hN hp
  obtain ⟨U, hU, hcanon, δ, hw, hdecode, hbot, hsupp⟩ := exists_supported_decoder X hj hT
  exact ⟨T, hT, hread, ⟨U.profile, hcanon, U, hU, rfl⟩, δ, hw, hdecode, hbot, hsupp⟩

end
end VaughtConjecture.Knight.Growth

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.GrowthScalarLedger
section _Consolidated_021

/-! # Required original-face growth scalar repairs at every cutoff

Private prescriptions repair at every cutoff. Donor prescriptions at a valid
donor grade repair before activation; strict donor arity below activation
excludes the remaining active same-grade owner case. This is not an assertion
that every arbitrary donor replacement above activation preserves the relation.
No physical lifting or renderer lawfulness is asserted.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd AmalgamationPlan CanonicalPairedInverse
noncomputable section

variable {n J r : ℕ} {P : SemScheme (n + 1)} {C : SemScheme J}
  {F : SemScheme r} {fP : Fin r ↪ Fin (n + 1)}
  {hvP : Finset.univ.image fP ∈ P.scheme.plan} {hP : P.restrictFace fP hvP = F}
  {fC : Fin r ↪ Fin J} {hvC : Finset.univ.image fC ∈ C.scheme.plan}
  {hC : C.restrictFace fC hvC = F}
  {X : RelativeData C.scheme C.rows P.scheme P.rows}
  (R : RootAttachment F fP hvP hP fC hvC hC X)

namespace RootAttachment
include R

/-- All-cutoff private scalar repair. Future fields on both sides stay literal;
after activation the donor future receipt is vacuous by the actual grade bound. -/
theorem private_all {j : ℕ} {S : State C.scheme P.scheme} (hS : Admitted X j S)
    {u : C.scheme.below (Finset.univ, j) → ExtOrd}
    (hu : RespectsSemanticsBelow C.rows (Finset.univ, j) u)
    {γ : ExtOrd} (hγ : SelfVis j γ)
    (hag : ∀ d, min (u d) γ = min (S.privateValues d.1) γ) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      (∀ d : C.scheme.below (Finset.univ, j), T.privateValues d.1 = u d) ∧
      S.CapEq γ T ∧
      (∀ d, j < C.scheme.grade d → T.privateValues d = S.privateValues d) ∧
      ∀ d, j < P.scheme.grade d → T.donorValues d = S.donorValues d := by
  by_cases hj : j < X.req.N
  · exact R.private_before hj hS hu hγ hag
  · obtain ⟨T, hT, hread, hcap, hfuture⟩ := private_repair X (not_lt.mp hj) hS hu hγ hag
    exact ⟨T, hT, hread, hcap, hfuture,
      fun d hd => (not_lt.mpr ((X.grade_le d).trans (not_lt.mp hj)) hd).elim⟩

/-- A fixed canonical private source is repaired at every positive encoding
grade, with protected unused endpoints and supported orbits supplied by the
constructed `ProtectedRepair`. -/
theorem private_protected_all {j B : ℕ} (hj : 1 ≤ j) {S : State C.scheme P.scheme}
    (hS : Admitted X j S)
    (hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field C.scheme P.scheme) j)
    {u : C.scheme.below (Finset.univ, j) → ExtOrd}
    (hu : RespectsSemanticsBelow C.rows (Finset.univ, j) u)
    (hag : ∀ d, min (u d) (grid j B) = min (S.privateValues d.1) (grid j B)) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      (∀ d : C.scheme.below (Finset.univ, j), T.privateValues d.1 = u d) ∧
      S.CapEq (grid j B) T ∧
      (∀ d, j < C.scheme.grade d → T.privateValues d = S.privateValues d) ∧
      (∀ d, j < P.scheme.grade d → T.donorValues d = S.donorValues d) ∧
      Nonempty (ProtectedRepair X S.profile T j B) := by
  obtain ⟨T, hT, hread, hcap, hfa, hfq⟩ := R.private_all hS hu (grid_visible j B) hag
  exact ⟨T, hT, hread, hcap, hfa, hfq,
    exists_protected_repair X hj hcanon hT (fun f => (hcap f).symm)⟩

theorem donor_protected_before {j B : ℕ} (hj : 1 ≤ j) (hN : j < X.req.N)
    {S : State C.scheme P.scheme} (hS : Admitted X j S)
    (hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field C.scheme P.scheme) j)
    {v : P.scheme.below (Finset.univ, j) → ExtOrd}
    (hv : RespectsSemanticsBelow P.rows (Finset.univ, j) v)
    (hag : ∀ d, min (v d) (grid j B) = min (S.donorValues d.1) (grid j B)) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      (∀ d : P.scheme.below (Finset.univ, j), T.donorValues d.1 = v d) ∧
      S.CapEq (grid j B) T ∧
      (∀ d, j < C.scheme.grade d → T.privateValues d = S.privateValues d) ∧
      (∀ d, j < P.scheme.grade d → T.donorValues d = S.donorValues d) ∧
      Nonempty (ProtectedRepair X S.profile T j B) := by
  obtain ⟨T, hT, hread, hcap, hfa, hfq⟩ := R.donor_before hN hS hv (grid_visible j B) hag
  exact ⟨T, hT, hread, hcap, hfa, hfq,
    exists_protected_repair X hj hcanon hT (fun f => (hcap f).symm)⟩

/-- Independent scalar bottom supply, before any catalogue insertion or decoding. -/
theorem private_bottom_state {j : ℕ}
    {u : C.scheme.below (Finset.univ, j) → ExtOrd}
    (hu : RespectsSemanticsBelow C.rows (Finset.univ, j) u) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      ∀ d : C.scheme.below (Finset.univ, j), T.privateValues d.1 = u d := by
  obtain ⟨T, hT, hread, _, _, _⟩ := R.private_all (zero_admitted X j) hu
    (selfVis_bot j) (fun _ => by simp)
  exact ⟨T, hT, hread⟩

/-- Donor scalar bottom supply at a preactivation cutoff. -/
theorem donor_bottom_state {j : ℕ} (hN : j < X.req.N)
    {v : P.scheme.below (Finset.univ, j) → ExtOrd}
    (hv : RespectsSemanticsBelow P.rows (Finset.univ, j) v) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      ∀ d : P.scheme.below (Finset.univ, j), T.donorValues d.1 = v d := by
  obtain ⟨T, hT, hread, _, _, _⟩ := R.donor_before hN (zero_admitted X j) hv
    (selfVis_bot j) (fun _ => by simp)
  exact ⟨T, hT, hread⟩

/-- Independent bottom supply followed by exact supported terminal insertion.
It does not assert physical lawfulness of the decoded section. -/
theorem private_bottom_all {j : ℕ} (hj : 1 ≤ j)
    {u : C.scheme.below (Finset.univ, j) → ExtOrd}
    (hu : RespectsSemanticsBelow C.rows (Finset.univ, j) u) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      (∀ d : C.scheme.below (Finset.univ, j), T.privateValues d.1 = u d) ∧
      ∃ a : Catalogue X j, ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧
        (∀ f, δ (a.1 f) = T.profile f) ∧
        (∀ f, δ (a.1 f) = ⊥ → a.1 f = ⊥) ∧
        ∀ x, OrbitPrefixSupport.Supported j ({⊤} : Set ExtOrd) T.profile (δ x) := by
  obtain ⟨T, hT, hread⟩ := R.private_bottom_state hu
  obtain ⟨U, hU, hcanon, δ, hw, hdecode, hbot, hsupp⟩ := exists_supported_decoder X hj hT
  exact ⟨T, hT, hread, ⟨U.profile, hcanon, U, hU, rfl⟩, δ, hw, hdecode, hbot, hsupp⟩

theorem donor_bottom_before {j : ℕ} (hj : 1 ≤ j) (hN : j < X.req.N)
    {v : P.scheme.below (Finset.univ, j) → ExtOrd}
    (hv : RespectsSemanticsBelow P.rows (Finset.univ, j) v) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      (∀ d : P.scheme.below (Finset.univ, j), T.donorValues d.1 = v d) ∧
      ∃ a : Catalogue X j, ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧
        (∀ f, δ (a.1 f) = T.profile f) ∧
        (∀ f, δ (a.1 f) = ⊥ → a.1 f = ⊥) ∧
        ∀ x, OrbitPrefixSupport.Supported j ({⊤} : Set ExtOrd) T.profile (δ x) := by
  obtain ⟨T, hT, hread⟩ := R.donor_bottom_state hN hv
  obtain ⟨U, hU, hcanon, δ, hw, hdecode, hbot, hsupp⟩ := exists_supported_decoder X hj hT
  exact ⟨T, hT, hread, ⟨U.profile, hcanon, U, hU, rfl⟩, δ, hw, hdecode, hbot, hsupp⟩

end RootAttachment

/-- Strict donor arity is an independent geometric input, not a consequence
of the weak `RelativeData.grade_le` bound. -/
theorem donor_grade_lt {m N : ℕ} (D : SemScheme m) (hm : m < N) (d : Cell D.scheme) :
    D.scheme.grade d < N :=
  ((D.scheme.grade_le_card_scope d).trans
    (by simpa only [Finset.card_univ, Fintype.card_fin] using
      Finset.card_le_univ (D.scheme.scope d))).trans_lt hm

theorem donor_active_absent (hsmall : n + 1 < X.req.N) {j : ℕ} (hj : X.req.N ≤ j)
    (d : Cell P.scheme) : P.scheme.grade d ≠ j :=
  ((donor_grade_lt P hsmall d).trans_le hj).ne

theorem donor_index_before {m N j : ℕ} (D : SemScheme m) (hm : m < N)
    {B : Finset (Fin m)} (hB : (B, j) ∈ Plan.gradedPlan D.scheme.plan) : j < N :=
  ((Plan.mem_gradedPlan.mp hB).2.2.trans
    (by simpa only [Finset.card_univ, Fintype.card_fin] using Finset.card_le_univ B)).trans_lt hm

include R in
/-- Exhausts the actual graded donor indices, without demanding an active
donor fibre at a nonexistent donor owner. -/
theorem donor_at_index (hsmall : n + 1 < X.req.N) {j : ℕ}
    (hindex : (Finset.univ, j) ∈ Plan.gradedPlan P.scheme.plan)
    {S : State C.scheme P.scheme} (hS : Admitted X j S)
    {v : P.scheme.below (Finset.univ, j) → ExtOrd}
    (hv : RespectsSemanticsBelow P.rows (Finset.univ, j) v)
    {γ : ExtOrd} (hγ : SelfVis j γ)
    (hag : ∀ d, min (v d) γ = min (S.donorValues d.1) γ) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      (∀ d : P.scheme.below (Finset.univ, j), T.donorValues d.1 = v d) ∧
      S.CapEq γ T ∧
      (∀ d, j < C.scheme.grade d → T.privateValues d = S.privateValues d) ∧
      ∀ d, j < P.scheme.grade d → T.donorValues d = S.donorValues d :=
  R.donor_before (donor_index_before P hsmall hindex) hS hv hγ hag

end
end VaughtConjecture.Knight.Growth

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.HollowGrowthTemplate
section _Consolidated_022

/-! # Actual hollow-growth contexts supply the relative receiving template

The references, marker and root map are actual occurrences. The template's
distinguished class is the whole actual private bottom class below its cap.
This constructs scalar data, not a physical receiving scheme. The positive
root-arity hypothesis is the unchanged graded-root premise of `RelativeData`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.HollowGrowthTemplate
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CappedDonor
open CellScheme.restrictFace
noncomputable section
private theorem belowMap_val_of_heq {ιA ιB : Type*} [DecidableEq ιA] [DecidableEq ιB]
    {A : Finset ιA} {B : Finset ιB} {DA : CellScheme A} {DB : CellScheme B}
    {I J : Finset ιA × ℕ} {U V : Finset ιB × ℕ} (hIJ : I = J) (hUV : U = V)
    {f : DA.below I → DB.below U} {g : DA.below J → DB.below V}
    (hfg : HEq f g) (a : DA.below I) :
    (f a).1 = (g ⟨a.1, hIJ ▸ a.2⟩).1 := by
  subst J
  subst V
  exact congrArg Subtype.val (congrFun (eq_of_heq hfg) a)

universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}
  {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n} (q : S α.1 (n + 1)) {Nmin : ℕ}
  (D : HollowGrowthReference.Data (W := W) t p (donorRequests q) (n + 1) Nmin)

def requests : Requests D.context.type.scheme.scheme q.scheme.scheme where
  C := D.cap
  N := D.context.type.topGrade
  R := n + 1
  R_lt_N := (le_max_right n (n + 1)).trans_lt ((le_max_left _ Nmin).trans_lt D.large)
  Z := {d | q.label d = ⊥}
  F := {d | q.label d ≠ ⊥ ∧ q.label d ≠ ⊤}
  T := {d | q.label d = ⊤}
  ρ d := D.ref (limitPart (ordOf (q.label d)))
  off d := finitePart (ordOf (q.label d))
  a := D.marker

/-- The actual acquired references read the requested proper values exactly. -/
theorem actual_tOf {d : Cell q.scheme.scheme} (hd : d ∈ (requests q D).F) :
    (requests q D).tOf ((requests q D).sec D.context.type.label) d = q.label d := by
  rcases ExtOrd.cases (q.label d) with hb | ht | ⟨β, hβ⟩
  · exact (hd.1 hb).elim
  · exact (hd.2 ht).elim
  have hr := mem_donorRequests.mpr ⟨d, β, hβ, rfl⟩
  have hμ : limitPart (limitPart β) = limitPart β := limitPart_idem β
  have hoff := D.ref_off_lt _ hr
  change min (extVisibilityReplace
    (D.context.type.label (D.ref (limitPart (ordOf (q.label d)))).1)
    D.context.type.topGrade (finitePart (ordOf (q.label d))))
      (D.context.type.label D.cap) = q.label d
  rw [D.cap_top, min_top_right, hβ, ordOf_ofOrd, D.ref_label _ hr]
  rw [extVisibilityReplace_of_finitePart_lt (by
    rw [finitePart_add_nat_of_limit hμ]; exact hoff),
    limitPart_add_nat_of_limit hμ, limitPart_add_finitePart]

theorem actual_dOf :
    (requests q D).dOf ((requests q D).sec D.context.type.label) = ⊤ := by
  change min (extVisibilityReplace (D.context.type.label D.marker.1)
    D.context.type.topGrade (n + 1)) (D.context.type.label D.cap) = ⊤
  rw [D.marker_top, D.cap_top, extVisibilityReplace_top, min_self]

/-- The actual pair satisfies the request relation without a bottom-class
assumption. This does not assert physical readback or occurrence. -/
theorem actual_correct : (requests q D).Correct ((requests q D).sec D.context.type.label)
    q.label := by
  refine ⟨?_, ?_, ?_⟩
  · intro d hd
    change min (q.label d) (D.context.type.label D.cap) = ⊥
    rw [D.cap_top, min_top_right]
    exact hd
  · intro d hd
    change min (q.label d) (D.context.type.label D.cap) = _
    rw [D.cap_top, min_top_right, actual_tOf q D hd]
  · intro d hd
    rw [actual_dOf]
    change ⊤ ≤ min (q.label d) (D.context.type.label D.cap)
    rw [D.cap_top, min_top_right, hd]

/-- Scalar correctness over the actual private face is exact donor readback.
The physical construction must still establish that correctness. -/
theorem correct_iff_eq_actual (v : Cell q.scheme.scheme → ExtOrd) :
    (requests q D).Correct ((requests q D).sec D.context.type.label) v ↔ v = q.label := by
  constructor
  · intro h
    funext d
    by_cases hb : q.label d = ⊥
    · have hz := h.1 d hb
      change min (v d) (D.context.type.label D.cap) = ⊥ at hz
      rw [D.cap_top, min_top_right] at hz
      exact hz.trans hb.symm
    by_cases ht : q.label d = ⊤
    · have htop := h.2.2 d ht
      rw [actual_dOf] at htop
      change ⊤ ≤ min (v d) (D.context.type.label D.cap) at htop
      rw [D.cap_top, min_top_right] at htop
      exact (top_le_iff.mp htop).trans ht.symm
    have hp := h.2.1 d ⟨hb, ht⟩
    change min (v d) (D.context.type.label D.cap) = _ at hp
    rw [D.cap_top, min_top_right, actual_tOf q D ⟨hb, ht⟩] at hp
    exact hp
  · rintro rfl
    exact actual_correct q D

/-- Every proper donor label, every donor top, and every donor bottom is a
request; no donor coordinate is omitted by the coverage proof. -/
theorem exists_template (hn : 0 < n) (hq : IsCoface p q) :
    ∃ (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
      (hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme)
      (hvC : Finset.univ.image D.face ∈ D.context.type.scheme.scheme.plan)
      (hC : D.context.type.scheme.restrictFace D.face hvC = p.scheme)
      (X : RelativeData D.context.type.scheme.scheme D.context.type.scheme.rows
        q.scheme.scheme q.scheme.rows),
      X.req = requests q D ∧ X.top = (Finset.univ, n + 1) ∧
      Nonempty (Growth.RootAttachment p.scheme Fin.castSuccEmb hvP hP D.face hvC hC X) ∧
      HEq X.ZA {d : D.context.type.scheme.scheme.below
        (D.context.type.scheme.scheme.cell D.cap) | D.context.type.label d.1 = ⊥} := by
  classical
  let C := D.context.type
  have hvP := hq.extendsDomain.visible
  have hP' : q.restrictFace Fin.castSuccEmb hvP = p :=
    restrictFace_eq_of_typeMap_eq_some hq
  have hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme := congrArg scheme hP'
  have hvC := visible_of_typeMap_eq_some D.face_type
  have hC' : C.restrictFace D.face hvC = p := restrictFace_eq_of_typeMap_eq_some D.face_type
  have hC : C.scheme.restrictFace D.face hvC = p.scheme := congrArg scheme hC'
  let root : Finset (Fin (n + 1)) × ℕ := (Finset.univ.image Fin.castSuccEmb, n)
  let top : Finset (Fin (n + 1)) × ℕ := (Finset.univ, n + 1)
  have hnc : n ≤ C.topGrade := (Nat.le_succ n).trans (requests q D).R_lt_N.le
  have hc : GradedLe (Finset.univ.image D.face, n) (C.scheme.scheme.cell D.cap) := by
    constructor
    · change Finset.univ.image D.face ⊆ C.scheme.scheme.scope D.cap
      rw [D.cap_scope]
      exact Finset.subset_univ _
    · change n ≤ C.scheme.scheme.grade D.cap
      rw [D.cap_grade]
      exact hnc
  let κ := Growth.literalKappa p.scheme Fin.castSuccEmb hvP hP D.face hvC hC D.cap hc
  have hlit (a : q.scheme.scheme.below root) : q.label a.1 = C.label (κ a).1 := by
    change q.label a.1 = C.label (commonFace Fin.castSuccEmb hvP hP D.face hvC hC n a).1
    rw [commonFace_val]
    exact ((StageType.label_castCell hC'.symm _).trans
      ((StageType.label_castCell hP' _).trans
        (congrArg q.label (toCell_belowEquiv_symm_val _ _ _ _ a)))).symm
  have hroot : ∀ s, RespectsSemanticsBelow C.scheme.rows (C.scheme.scheme.cell D.cap) s →
      RespectsSemanticsBelow q.scheme.rows root (fun a => s (κ a)) :=
    fun _ hs => Growth.literalKappa_lawful _ _ _ _ _ _ _ _ _ hs
  have htoproot (a : q.scheme.scheme.below root) (ha : C.label (κ a).1 = ⊤) :
      extVisibilityReplace (C.scheme.rows.E D.cap D.marker) C.topGrade (n + 1) ≤
        C.scheme.rows.E D.cap (κ a) := by
    let d : Cell p.scheme.scheme := SemScheme.castCell hP ((bP Fin.castSuccEmb hvP n).symm a).1
    have he : (κ a).1 = mapCell D.face_type d := by
      change (commonFace Fin.castSuccEmb hvP hP D.face hvC hC n a).1 = _
      rw [commonFace_val]
      rfl
    have hd : p.label d = ⊤ := by
      rw [he, label_mapCell] at ha
      exact ha
    have he' : κ a = ⟨mapCell D.face_type d, D.root_below d⟩ := Subtype.ext he
    rw [he']
    exact D.top_root d hd
  have hmarker : C.scheme.rows.E D.cap D.marker ≠ ⊤ := by
    rcases C.scheme.rows_coded D.cap D.marker with h | ⟨i, j, _, h⟩
    · rw [h]; exact bot_ne_top
    · rw [h]; exact ofOrd_ne_top _
  have hS (μ) (hμ : μ ∈ blocks q) : limitPart μ = μ := by
    obtain ⟨r, hr, rfl⟩ := mem_blocks.mp hμ
    exact limitPart_eq_self_of_isNonSuccessor (donorRequests_ok q r hr).1
  have href (μ) (hμ : μ ∈ blocks q) :
      ∃ j < C.topGrade, C.label (D.ref μ).1 = ofOrd (μ + j) := by
    obtain ⟨r, hr, rfl⟩ := mem_blocks.mp hμ
    exact ⟨D.off r.block, D.ref_off_lt r hr, D.ref_label r hr⟩
  have hblocks (d) (β) (hd : q.label d = ofOrd β) :
      limitPart β ∈ blocks q ∧ finitePart β < C.topGrade := by
    have hr := mem_donorRequests.mpr ⟨d, β, hd, rfl⟩
    exact ⟨mem_blocks.mpr ⟨_, hr, rfl⟩, D.request_off_lt _ hr⟩
  have hF (d) (hd : d ∈ (requests q D).F) :
      ∃ β, q.label d = ofOrd β ∧ (requests q D).ρ d = D.ref (limitPart β) ∧
        (requests q D).off d = finitePart β := by
    rcases ExtOrd.cases (q.label d) with hb | ht | ⟨β, hβ⟩
    · exact (hd.1 hb).elim
    · exact (hd.2 ht).elim
    · exact ⟨β, hβ, by dsimp [requests]; rw [hβ, ordOf_ofOrd],
        by dsimp [requests]; rw [hβ, ordOf_ofOrd]⟩
  have hrootmem : root ∈ Plan.gradedPlan q.scheme.scheme.plan := by
    refine Plan.mem_gradedPlan.mpr ⟨hvP, hn, ?_⟩
    dsimp only [root]
    simp only [Finset.card_image_of_injective _ Fin.castSuccEmb.injective,
      Finset.card_univ, Fintype.card_fin, le_refl]
  have htopmem : top ∈ Plan.gradedPlan q.scheme.scheme.plan := by
    exact Plan.mem_gradedPlan.mpr ⟨q.scheme.scheme.isPlan.domain_mem,
      Nat.succ_pos n, by dsimp only [top]; simp only [Finset.card_univ, Fintype.card_fin, le_refl]⟩
  have hrt : GradedLe root top := ⟨Finset.subset_univ _, Nat.le_succ n⟩
  have hne : root ≠ top := fun h => Nat.ne_add_one n (congrArg Prod.snd h)
  have hbelow (d : Cell q.scheme.scheme) : GradedLe (q.scheme.scheme.cell d) top :=
    ⟨Finset.subset_univ _, (q.scheme.scheme.grade_le_card_scope d).trans
      (by simpa only [Finset.card_univ, Fintype.card_fin] using
        Finset.card_le_univ (q.scheme.scheme.scope d))⟩
  have hcover (d) : d ∈ (requests q D).Z ∨ d ∈ (requests q D).F ∨
      d ∈ (requests q D).T ∨ ∃ r : q.scheme.scheme.below root, r.1 = d := by
    by_cases hb : q.label d = ⊥
    · exact Or.inl hb
    by_cases ht : q.label d = ⊤
    · exact Or.inr (Or.inr (Or.inl ht))
    exact Or.inr (Or.inl ⟨hb, ht⟩)
  obtain ⟨X, hreq, hr, ht, hk, hz, _⟩ :=
    exists_relativeData_of_context_with_root (requests q D) D.cap_grade
      (C.scheme.consistent D.cap) C.respects D.cap_top D.marker_top hmarker
      (blocks q) hS D.ref href q.respects hrootmem htopmem hrt hne hbelow le_rfl κ hroot
      q.scheme.bountiful hcover hlit hblocks (fun _ h => h) (fun _ h => h) hF htoproot
  refine ⟨hvP, hP, hvC, hC, X, hreq, ht, ?_, hz⟩
  refine ⟨⟨hr, ?_⟩⟩
  intro a
  exact belowMap_val_of_heq hr (congrArg (fun r => C.scheme.scheme.cell r.C) hreq) hk a

end
end VaughtConjecture.Knight.HollowGrowthTemplate

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.HollowGrowthAdmission
section _Consolidated_023

/-! # Constructed hollow-growth input, admission and stage-bounded decoding

The relative template is acquired from the model. Its root attachment is
literal, its bottom class is actual, and its original actual pair is admitted
at every cutoff. The supported decoder is defined at all ordinal arguments;
this is not yet a lawful physical display or a receiving theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.HollowGrowthTemplate
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CappedDonor
open CellScheme.restrictFace Transform
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}
  {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n} (q : S α.1 (n + 1)) {Nmin : ℕ}
  (D : HollowGrowthReference.Data (W := W) t p (donorRequests q) (n + 1) Nmin)

/-- Receipts of the constructed scalar input, not a physical-probe interface. -/
structure Input where
  donor_type : typeMap Fin.castSuccEmb q = some p
  hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan
  hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme
  hvC : Finset.univ.image D.face ∈ D.context.type.scheme.scheme.plan
  hC : D.context.type.scheme.restrictFace D.face hvC = p.scheme
  relative : RelativeData D.context.type.scheme.scheme D.context.type.scheme.rows
    q.scheme.scheme q.scheme.rows
  req_eq : relative.req = requests q D
  top_eq : relative.top = (Finset.univ, n + 1)
  attachment : Growth.RootAttachment p.scheme Fin.castSuccEmb hvP hP D.face hvC hC relative
  class_eq : HEq relative.ZA {d : D.context.type.scheme.scheme.below
    (D.context.type.scheme.scheme.cell D.cap) | D.context.type.label d.1 = ⊥}

theorem exists_input (hn : 0 < n) (hq : IsCoface p q) : Nonempty (Input q D) := by
  obtain ⟨hvP, hP, hvC, hC, X, hreq, htop, ⟨R⟩, hclass⟩ := exists_template q D hn hq
  exact ⟨⟨hq, hvP, hP, hvC, hC, X, hreq, htop, R, hclass⟩⟩

/-- A model supplies every scalar input; no reference or template existence
assumption is left. Positive root arity remains explicit. -/
theorem acquire (hM : W.IsModel) (hg : W.HasTopGradeGrowth) (hh : W.IsHollow)
    (hn : 0 < n) (hp : W.eval t = some p) (hq : IsCoface p q) (floor : ℕ) :
    ∃ D : HollowGrowthReference.Data (W := W) t p (donorRequests q) (n + 1) floor,
      Nonempty (Input q D) := by
  obtain ⟨D⟩ := HollowGrowthReference.exists_data hM hg hh t p hp
    (donorRequests q) (donorRequests_ok q) (n + 1) floor
  exact ⟨D, exists_input q D hn hq⟩

def actual : Growth.State D.context.type.scheme.scheme q.scheme.scheme :=
  ⟨D.context.type.label, q.label⟩

namespace Input
variable {q D} (I : Input q D)

private theorem inClass_iff_of_heq {ι : Type*} [DecidableEq ι] {A : Finset ι}
    {DA : CellScheme A} {B C : Finset ι × ℕ} (hBC : B = C)
    {ZA : Set (DA.below B)} {ZC : Set (DA.below C)} (hZ : HEq ZA ZC)
    (u : Cell DA → ExtOrd) : InClass ZA u ↔ InClass ZC u := by
  subst C
  rw [eq_of_heq hZ]

/-- The relation is tested on the entire actual private bottom class below
the cap, not a selected or synchronized subclass. -/
theorem inClass_iff (u : Cell D.context.type.scheme.scheme → ExtOrd) :
    InClass I.relative.ZA u ↔ ∀ d : D.context.type.scheme.scheme.below
      (D.context.type.scheme.scheme.cell D.cap),
      u d.1 = ⊥ ↔ D.context.type.label d.1 = ⊥ :=
  inClass_iff_of_heq (congrArg (fun r => D.context.type.scheme.scheme.cell r.C) I.req_eq)
    I.class_eq u

theorem actual_inClass : InClass I.relative.ZA D.context.type.label :=
  (I.inClass_iff _).mpr (fun _ => Iff.rfl)

theorem donor_arity_lt : n + 1 < I.relative.req.N := by
  rw [I.req_eq]
  exact (requests q D).R_lt_N

theorem threshold_above_floor : Nmin < I.relative.req.N := by
  rw [I.req_eq]
  exact (le_max_right _ _).trans_lt D.large

/-- The complete actual pair, including both future vectors, is admitted at
every nominal cutoff. No upward-admission lemma is used. -/
theorem actual_admitted (j : ℕ) : Growth.Admitted I.relative j (actual q D) where
  private_lawful := D.context.type.respects.toBelow _
  donor_lawful := q.respects.toBelow _
  visible f := by
    cases f with
    | inl d =>
      have hv : SelfVis (D.context.type.scheme.scheme.grade d) (D.context.type.label d) :=
        (D.context.type.respects.orderly d).symm
      exact hv.mono (D.context.type.scheme.scheme.grade_pos d)
    | inr d =>
      have hv : SelfVis (q.scheme.scheme.grade d) (q.label d) := (q.respects.orderly d).symm
      exact hv.mono (q.scheme.scheme.grade_pos d)
  shared a := by
    change q.label a.1 = D.context.type.label (I.relative.κ a).1
    let b : q.scheme.scheme.below (Finset.univ.image Fin.castSuccEmb, n) :=
      ⟨a.1, I.attachment.root_eq ▸ a.2⟩
    have hP' : q.restrictFace Fin.castSuccEmb I.hvP = p :=
      restrictFace_eq_of_typeMap_eq_some I.donor_type
    have hC' : D.context.type.restrictFace D.face I.hvC = p :=
      restrictFace_eq_of_typeMap_eq_some D.face_type
    have hface := (congrArg D.context.type.label
      (commonFace_val Fin.castSuccEmb I.hvP I.hP D.face I.hvC I.hC n b)).trans
      ((StageType.label_castCell hC'.symm _).trans
      ((StageType.label_castCell hP' _).trans
        (congrArg q.label (toCell_belowEquiv_symm_val _ _ _ _ b))))
    exact hface.symm.trans (congrArg D.context.type.label (I.attachment.occurrence a)).symm
  correct _ _ := by
    change I.relative.req.Correct (I.relative.req.sec D.context.type.label) q.label
    exact I.req_eq.symm ▸ actual_correct q D

theorem actual_proper_bound (f : Growth.Field D.context.type.scheme.scheme q.scheme.scheme)
    (hf : (actual q D).profile f ≠ ⊤) : (actual q D).profile f < ofOrd α.1 := by
  cases f with
  | inl d => exact (D.context.type.label_bound d).resolve_right hf
  | inr d => exact (q.label_bound d).resolve_right hf

/-- Correctness, if extracted from the eventual physical rows over this actual
private face, reads the entire donor literally. It is not assumed extracted. -/
theorem exact_of_correct {v : Cell q.scheme.scheme → ExtOrd}
    (h : I.relative.req.Correct (I.relative.req.sec D.context.type.label) v) : v = q.label := by
  rw [I.req_eq] at h
  exact (correct_iff_eq_actual q D v).mp h

/-- Canonical insertion for the actual complete state, with an exact decoder
whose every proper output lies below the original stage. This includes unused
decoder inputs, but does not assert lawfulness on any newly installed rows. -/
theorem exists_bounded_decoder {j : ℕ} (hj : 1 ≤ j) :
    ∃ a : Growth.Catalogue I.relative j, ∃ δ : ExtOrd → ExtOrd,
      Witness (gTop j) δ ∧
      (∀ f, δ (a.1 f) = (actual q D).profile f) ∧
      (∀ x, OrbitPrefixSupport.Supported j ({⊤} : Set ExtOrd) (actual q D).profile (δ x)) ∧
      ∀ x, δ x ≠ ⊤ → δ x < ofOrd α.1 := by
  obtain ⟨S, hS, hcan, δ, hw, hread, _, hsupp⟩ :=
    Growth.exists_supported_decoder I.relative hj (I.actual_admitted j)
  refine ⟨⟨S.profile, hcan, S, hS, rfl⟩, δ, hw, hread, hsupp, ?_⟩
  intro x hx
  exact CappedDonor.Ref.supported_top_lt_limit
    (limitPart_eq_self_of_isNonSuccessor (Or.inr α.2))
    (actual_proper_bound (q := q) (D := D)) (hsupp x) hx

end Input
end
end VaughtConjecture.Knight.HollowGrowthTemplate

end

end _Consolidated_023

-- Source: VaughtConjecture.Knight.LowOnlyRetarget
section _Consolidated_024

/-! # LOW-only donor retargeting without reference-context geometry

This factors the donor surgery of `CappedDonorRetarget` through a lawful donor display,
on an arbitrary actual lower domain. No reference context or arity inequality is required.
The existing scalar shifter is reused; locality and availability are constructed on the
unchanged donor rows. Attribution: the corresponding proofs in `CappedDonorRetarget`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly

open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref

variable {n : ℕ} {P : SemScheme n} {BJ : Finset (Fin n) × ℕ}
  {p : Cell P.scheme → ExtOrd} (hp : RespectsSemantics P.rows p)

include hp in
/-- Rounded non-top sources lie below top sources in the original lawful donor. -/
theorem srcP_nonTop_lt_top (o : P.scheme.below (BJ)) (ho : p o.1 = ⊤)
    (d t : P.scheme.below (P.scheme.cell o.1)) (hd : p d.1 ≠ ⊤) (ht : p t.1 = ⊤) :
    extVisibilityReplace (P.rows.E o.1 d) (P.scheme.grade o.1) (P.scheme.grade o.1) <
      P.rows.E o.1 t := by
  have hp := hp.toBelow (BJ)
  obtain ⟨τ, hτ, -, hread⟩ := exists_bounded_exact_capped_witness
    (grade := fun d : P.scheme.below (P.scheme.cell o.1) => P.scheme.grade d.1)
    (c := ⟨o.1, GradedLe.refl _⟩) (p := fun d => p d.1) (fun d => d.2.2)
    (hp.orderly o).symm (hp.locality o)
  have hd' : τ (P.rows.E o.1 d) = p d.1 := by
    rw [hread]
    change min (p d.1) (p o.1) = _
    rw [ho, min_top_right]
  have ht' : τ (P.rows.E o.1 t) = ⊤ := by
    rw [hread]
    change min (p t.1) (p o.1) = _
    rw [ho, ht, min_top_right]
  by_contra hle
  have h := hτ.mono (not_lt.mp hle)
  rw [ht', hτ.comm_gTop _ le_rfl, hd', top_le_iff] at h
  exact TopSupport.evr_ne_top hd _ _ h

/-! ## Uniform retargeting -/

open Classical in
/-- Replace every designated donor-top value by `η`, retain every other value. -/
noncomputable def retargetTops (η : ExtOrd) (u : P.scheme.below (BJ) → ExtOrd)
    (d : P.scheme.below (BJ)) : ExtOrd :=
  if p d.1 = ⊤ then η else u d

theorem retargetTops_of_top (η : ExtOrd) (u : P.scheme.below (BJ) → ExtOrd)
    {d : P.scheme.below (BJ)} (h : p d.1 = ⊤) : retargetTops (p := p) η u d = η := by
  unfold retargetTops; rw [ite_eq_left h]

theorem retargetTops_of_nonTop (η : ExtOrd) (u : P.scheme.below (BJ) → ExtOrd)
    {d : P.scheme.below (BJ)} (h : p d.1 ≠ ⊤) : retargetTops (p := p) η u d = u d := by
  unfold retargetTops; rw [ite_eq_right h]

section Retarget

variable {K : ℕ} {u : P.scheme.below (BJ) → ExtOrd}
  {b η : ExtOrd}

/-- The hypotheses of the retargeting lemma: a lawful section whose donor non-top values lie
strictly below a positive `K`-visible `b` and whose donor-top values are at least `b`, and a
`K`-visible target `η ≥ b`. -/
structure RetargetData (u : P.scheme.below (BJ) → ExtOrd) (b η : ExtOrd) : Prop where
  respects : RespectsSemanticsBelow P.rows (BJ) u
  b_vis : SelfVis K b
  b_pos : ⊥ < b
  nonTop_lt : ∀ d, p d.1 ≠ ⊤ → u d < b
  top_ge : ∀ d, p d.1 = ⊤ → b ≤ u d
  η_vis : SelfVis K η
  b_le_η : b ≤ η

variable (hu : RetargetData (p := p) (K := K) u b η)

include hu

theorem RetargetData.retargetTops_le (d : P.scheme.below (BJ)) :
    retargetTops (p := p) η u d ≤ η := by
  by_cases h : p d.1 = ⊤
  · rw [retargetTops_of_top η u h]
  · rw [retargetTops_of_nonTop η u h]; exact ((hu.nonTop_lt d h).le.trans hu.b_le_η)

theorem RetargetData.top_pos {d : P.scheme.below (BJ)} (h : p d.1 = ⊤) : ⊥ < u d :=
  hu.b_pos.trans_le (hu.top_ge d h)

/-- The rounded non-top sources below an owner. -/
noncomputable def RetargetData.srcMax (o : P.scheme.below (BJ)) : ExtOrd :=
  letI := Fintype.ofFinite (P.scheme.below (P.scheme.cell o.1))
  (Finset.univ.filter fun d : P.scheme.below (P.scheme.cell o.1) => p d.1 ≠ ⊤).sup
    fun d => extVisibilityReplace (P.rows.E o.1 d) (P.scheme.grade o.1) (P.scheme.grade o.1)

omit hu in
theorem RetargetData.srcMax_selfVis (o : P.scheme.below (BJ)) :
    SelfVis (P.scheme.grade o.1) (RetargetData.srcMax (p := p) o) :=
  TopSupport.selfVis_sup_evr _ _ _

omit hu in
theorem RetargetData.le_srcMax (o : P.scheme.below (BJ))
    {d : P.scheme.below (P.scheme.cell o.1)} (hd : p d.1 ≠ ⊤) :
    P.rows.E o.1 d ≤ RetargetData.srcMax (p := p) o := by
  let _ := Fintype.ofFinite (P.scheme.below (P.scheme.cell o.1))
  exact (TopSupport.le_evr_self _ _).trans (Finset.le_sup (f := fun d =>
    extVisibilityReplace (P.rows.E o.1 d) (P.scheme.grade o.1) (P.scheme.grade o.1))
    (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩))

omit hu in
include hp in
/-- Every donor-top source below a donor-top owner exceeds the rounded non-top sources. -/
theorem RetargetData.srcMax_lt_top (o : P.scheme.below (BJ)) (ho : p o.1 = ⊤)
    {t : P.scheme.below (P.scheme.cell o.1)} (ht : p t.1 = ⊤) :
    RetargetData.srcMax (p := p) o < P.rows.E o.1 t := by
  let _ := Fintype.ofFinite (P.scheme.below (P.scheme.cell o.1))
  have hpos : ⊥ < P.rows.E o.1 t := by
    have hp := hp.toBelow (BJ)
    obtain ⟨τ, hτ, -, hread⟩ := exists_bounded_exact_capped_witness
      (grade := fun d : P.scheme.below (P.scheme.cell o.1) => P.scheme.grade d.1)
      (c := ⟨o.1, GradedLe.refl _⟩) (p := fun d => p d.1) (fun d => d.2.2)
      (hp.orderly o).symm (hp.locality o)
    have h := hread t
    change τ (P.rows.E o.1 t) = min (p t.1) (p o.1) at h
    rw [ht, ho, min_top_right] at h
    apply bot_lt_iff_ne_bot.mpr
    intro hbot
    rw [hbot, hτ.bot] at h
    exact bot_ne_top h
  unfold RetargetData.srcMax
  rw [Finset.sup_lt_iff hpos]
  intro d hd
  exact srcP_nonTop_lt_top hp o ho d t (Finset.mem_filter.mp hd).2 ht

include hp in
/-- **Uniform top retargeting is lawful** (audit16 §2, note §3.1). -/
theorem RetargetData.retargetTops_respects
    (htop : ∀ d, p d = ⊤ → P.scheme.grade d ≤ K) :
    RespectsSemanticsBelow P.rows (BJ) (retargetTops (p := p) η u) where
  orderly d := by
    by_cases h : p d.1 = ⊤
    · rw [retargetTops_of_top η u h]
      exact (hu.η_vis.mono ((htop d.1 h).trans_eq' rfl)).symm
    · rw [retargetTops_of_nonTop η u h]; exact hu.respects.orderly d
  locality o := by
    by_cases ho : p o.1 = ⊤
    · -- a donor-top owner: per-owner surgery on the exact witness
      obtain ⟨τ, hτ, -, hread⟩ := exists_bounded_exact_capped_witness
        (grade := fun d : P.scheme.below (P.scheme.cell o.1) => P.scheme.grade d.1)
        (c := ⟨o.1, GradedLe.refl _⟩) (p := fun d => u (CellScheme.below.incl o d))
        (fun d => d.2.2) (hu.respects.orderly o).symm (hu.respects.locality o)
      have hko : P.scheme.grade o.1 ≤ K := htop o.1 ho
      have hτa : τ (RetargetData.srcMax (p := p) o) ≤ b := by
        let _ := Fintype.ofFinite (P.scheme.below (P.scheme.cell o.1))
        unfold RetargetData.srcMax
        rw [Finset.apply_sup_eq_sup_comp τ (fun _ _ => hτ.mono.map_max) hτ.bot]
        refine Finset.sup_le fun d hd => ?_
        simp only [Function.comp_apply]
        rw [hτ.comm_gTop _ le_rfl, hread]
        change extVisibilityReplace (min (u (CellScheme.below.incl o d)) (u o)) _ _ ≤ b
        exact evr_le_of_le_selfVis hu.b_vis hko le_rfl ((min_le_left _ _).trans
          (hu.nonTop_lt _ (Finset.mem_filter.mp hd).2).le)
      have hw := retargetShifter_witness hτ (RetargetData.srcMax_selfVis (p := p) o) hτa
        hu.b_le_η (hu.η_vis.mono hko) (hu.b_pos.trans_le hu.b_le_η)
      refine hw.transformsTo fun d => ?_
      have hg : gTop (P.scheme.grade (⟨o.1, GradedLe.refl _⟩ :
          P.scheme.below (P.scheme.cell o.1)).1) (P.scheme.grade d.1) = ⊤ :=
        gTop_of_le d.2.2
      rw [hg, min_top_right, retargetTops_of_top η u ho]
      by_cases hd : p d.1 = ⊤
      · rw [retargetTops_of_top η u (d := CellScheme.below.incl o d) hd, min_self]
        have hne : τ (P.rows.E o.1 d) ≠ ⊥ := by
          rw [hread]
          change min (u (CellScheme.below.incl o d)) (u o) ≠ ⊥
          exact ne_bot_of_gt (lt_min (hu.top_pos hd) (hu.top_pos ho))
        rw [retargetShifter_of_lt hne (RetargetData.srcMax_lt_top (p := p) hp o ho hd)]
      · rw [retargetTops_of_nonTop η u (d := CellScheme.below.incl o d) hd,
          retargetShifter_of_le (RetargetData.le_srcMax (p := p) o hd), hread]
        change min (u (CellScheme.below.incl o d)) η = min (u (CellScheme.below.incl o d)) (u o)
        rw [min_eq_left ((hu.nonTop_lt _ hd).le.trans hu.b_le_η),
          min_eq_left ((hu.nonTop_lt _ hd).le.trans (hu.top_ge o ho))]
    · -- a donor non-top owner: the capped target is unchanged
      have key := hu.respects.locality o
      have heq : (fun d : P.scheme.below (P.scheme.cell o.1) =>
          min (retargetTops (p := p) η u (CellScheme.below.incl o d))
            (retargetTops (p := p) η u o)) =
          fun d => min (u (CellScheme.below.incl o d)) (u o) := by
        funext d
        rw [retargetTops_of_nonTop η u ho]
        by_cases hd : p d.1 = ⊤
        · rw [retargetTops_of_top η u (d := CellScheme.below.incl o d) hd,
            min_eq_right ((hu.nonTop_lt o ho).le.trans hu.b_le_η),
            min_eq_right ((hu.nonTop_lt o ho).le.trans (hu.top_ge _ hd))]
        · rw [retargetTops_of_nonTop η u (d := CellScheme.below.incl o d) hd]
      rw [heq]; exact key
  availability Sig Xi₀ hs hg := by
    by_cases hS : p Sig.1 = ⊤
    · obtain ⟨Xi, hcell, hle⟩ := (hp.toBelow (BJ)).availability Sig Xi₀ hs hg
      have hX : p Xi.1 = ⊤ := top_le_iff.mp (hS ▸ hle)
      refine ⟨Xi, hcell, ?_⟩
      rw [retargetTops_of_top η u hS, retargetTops_of_top η u hX]
    · obtain ⟨Xi, hcell, hle⟩ := hu.respects.availability Sig Xi₀ hs hg
      refine ⟨Xi, hcell, ?_⟩
      rw [retargetTops_of_nonTop η u hS]
      by_cases hX : p Xi.1 = ⊤
      · rw [retargetTops_of_top η u hX]
        exact (hu.nonTop_lt Sig hS).le.trans hu.b_le_η
      · rw [retargetTops_of_nonTop η u hX]; exact hle

end Retarget

end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_024

-- Source: VaughtConjecture.Knight.LowOnlyFaceRestoration
section _Consolidated_025

/-! # Whole-root restoration after LOW-only donor retargeting

The face is an actual face of the original donor, not a reference-context surrogate.
Only its grade-at-most-`K` portion is restored at the retargeting cap; higher original
rows are retained using their unchanged capped targets. Empty faces need no lift.
The proof factors `CappedDonor.Ref.exists_retarget_restore` without its `Ref` geometry.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly

open Transform Value ExtOrd AmalgamationPlan CappedDonor

variable {n : ℕ} {P : SemScheme n}

/-- The present part of an actual root scope. -/
def faceIndex (A : Finset (Fin n)) (j : ℕ) : Finset (Fin n) × ℕ :=
  (A, min A.card j)

theorem faceIndex_le (A : Finset (Fin n)) (j : ℕ) :
    GradedLe (faceIndex A j) (effC n j) :=
  ⟨Finset.subset_univ _, le_min (min_le_right _ _)
    ((min_le_left _ _).trans (by simpa using Finset.card_le_univ A))⟩

theorem faceIndex_mono (A : Finset (Fin n)) {i j : ℕ} (h : i ≤ j) :
    GradedLe (faceIndex A i) (faceIndex A j) := ⟨le_rfl, min_le_min_left _ h⟩

theorem faceIndex_mem {A : Finset (Fin n)} (hA : A ∈ P.scheme.plan) {j : ℕ}
    (hj : 0 < min A.card j) : faceIndex A j ∈ Plan.gradedPlan P.scheme.plan :=
  Plan.mem_gradedPlan.mpr ⟨hA, hj, min_le_left _ _⟩

theorem faceIndex_absent {A : Finset (Fin n)} {j : ℕ} (h : ¬ 0 < min A.card j)
    (d : P.scheme.below (faceIndex A j)) : False :=
  h ((P.scheme.grade_pos d.1).trans_le d.2.2)

/-- Restore an arbitrary lawful whole-root prescription after retargeting designated tops.
No second scheme, receiving reference, or output bountifulness is an input. -/
theorem RetargetData.exists_retarget_restore
    {p : Cell P.scheme → ExtOrd} (hp : RespectsSemantics P.rows p)
    {K j : ℕ} (hK : 0 < K) (hn : 0 < n) (hj : K ≤ j)
    (ht : ∀ d, p d = ⊤ → P.scheme.grade d ≤ K)
    {u : P.scheme.below (effC n j) → ExtOrd} {b η : ExtOrd}
    (hu : RetargetData (p := p) (K := K) u b η)
    {A : Finset (Fin n)} (hA : A ∈ P.scheme.plan)
    {v : P.scheme.below (faceIndex A j) → ExtOrd}
    (hv : RespectsSemanticsBelow P.rows (faceIndex A j) v)
    (hnon : ∀ a, p a.1 ≠ ⊤ → v a = u (CellScheme.below.mono (faceIndex_le A j) a))
    (htop : ∀ a, p a.1 = ⊤ → η ≤ v a) :
    ∃ u' : P.scheme.below (effC n j) → ExtOrd,
      RespectsSemanticsBelow P.rows (effC n j) u' ∧
      (∀ d, p d.1 ≠ ⊤ → u' d = u d) ∧ (∀ d, p d.1 = ⊤ → η ≤ u' d) ∧
      ∀ a, u' (CellScheme.below.mono (faceIndex_le A j) a) = v a := by
  have hw := hu.retargetTops_respects hp ht
  have hKj : GradedLe (effC n K) (effC n j) := ⟨le_rfl, min_le_min_right _ hj⟩
  have hwK := hw.mono hKj
  have hηK : SelfVis (effC n K).2 η := hu.η_vis.mono (min_le_left _ _)
  have hrest : ∃ w : P.scheme.below (effC n K) → ExtOrd,
      RespectsSemanticsBelow P.rows (effC n K) w ∧
      (∀ d, min (w d) η = min (retargetTops (p := p) η u
        (CellScheme.below.mono hKj d)) η) ∧
      ∀ a : P.scheme.below (faceIndex A K),
        w (CellScheme.below.mono (faceIndex_le A K) a) =
          v (CellScheme.below.mono (faceIndex_mono A hj) a) := by
    by_cases hk : 0 < min A.card K
    · apply P.bountiful.extend (faceIndex_mem hA hk) (effC_mem hK hn) (faceIndex_le A K)
        (hv.mono (faceIndex_mono A hj)) hwK hηK
      intro a
      by_cases hat : p a.1 = ⊤
      · rw [retargetTops_of_top η u hat, min_self]
        exact (min_eq_right (htop _ hat)).symm
      · rw [retargetTops_of_nonTop η u hat]
        exact congrArg (fun x => min x η)
          (hnon (CellScheme.below.mono (faceIndex_mono A hj) a) hat).symm
    · exact ⟨_, hwK, fun _ => rfl, fun a => (faceIndex_absent hk a).elim⟩
  obtain ⟨w, hw, hcap, hface⟩ := hrest
  have hlowNon : ∀ d : P.scheme.below (effC n K), p d.1 ≠ ⊤ →
      w d = u (CellScheme.below.mono hKj d) := by
    intro d hd
    have h := hcap d
    rw [retargetTops_of_nonTop η u hd] at h
    exact eq_of_capAgree_of_lt h.symm ((hu.nonTop_lt _ hd).trans_le hu.b_le_η)
  have hlowTop : ∀ d : P.scheme.below (effC n K), p d.1 = ⊤ → η ≤ w d := by
    intro d hd
    have h := hcap d
    rw [retargetTops_of_top η u hd, min_self] at h
    exact h.symm ▸ min_le_left _ _
  have hhighNon : ∀ d : P.scheme.below (effC n j),
      ¬ GradedLe (P.scheme.cell d.1) (effC n K) → p d.1 ≠ ⊤ := by
    intro d hd htop
    exact hd ⟨Finset.subset_univ _, le_min (ht d.1 htop) (gradeC_le d.1)⟩
  refine ⟨glueSection w u, hu.respects.glue hKj rfl hw ?_, ?_, ?_, ?_⟩
  · intro Sig hS d hd
    have hSn := hhighNon Sig hS
    by_cases hdt : p d.1 = ⊤
    · rw [min_eq_right ((hu.nonTop_lt Sig hSn).le.trans (hu.b_le_η.trans
        (hlowTop ⟨d.1, hd⟩ hdt))),
        min_eq_right ((hu.nonTop_lt Sig hSn).le.trans (hu.top_ge _ hdt))]
    · rw [hlowNon ⟨d.1, hd⟩ hdt]; rfl
  · intro d hd
    by_cases h : GradedLe (P.scheme.cell d.1) (effC n K)
    · rw [glueSection_of_le w u h, hlowNon ⟨d.1, h⟩ hd]; rfl
    · rw [glueSection_of_not_le w u h]
  · intro d hd
    have h : GradedLe (P.scheme.cell d.1) (effC n K) :=
      ⟨Finset.subset_univ _, le_min (ht d.1 hd) (gradeC_le d.1)⟩
    rw [glueSection_of_le w u h]
    exact hlowTop ⟨d.1, h⟩ hd
  · intro a
    by_cases hK : P.scheme.grade a.1 ≤ K
    · have hg : GradedLe (P.scheme.cell a.1) (effC n K) :=
        ⟨Finset.subset_univ _, le_min hK (gradeC_le a.1)⟩
      rw [glueSection_of_le w u hg]
      exact hface ⟨a.1, a.2.1, le_min (a.2.2.trans (min_le_left _ _)) hK⟩
    · have hg : ¬ GradedLe (P.scheme.cell a.1) (effC n K) := fun hg =>
        hK (hg.2.trans (min_le_left _ _))
      rw [glueSection_of_not_le w u hg]
      exact (hnon a fun ht' => hK (ht a.1 ht')).symm

/-- The retarget-and-restore operation preserves every external cap once both the
old and repaired top values lie above it. In particular the retargeting floor may
be strictly above this external cap. -/
theorem RetargetData.exists_retarget_restore_caps
    {p : Cell P.scheme → ExtOrd} (hp : RespectsSemantics P.rows p)
    {K j : ℕ} (hK : 0 < K) (hn : 0 < n) (hj : K ≤ j)
    (ht : ∀ d, p d = ⊤ → P.scheme.grade d ≤ K)
    {u : P.scheme.below (effC n j) → ExtOrd} {b η γ : ExtOrd}
    (hu : RetargetData (p := p) (K := K) u b η) (hγη : γ ≤ η)
    (hold : ∀ d, p d.1 = ⊤ → γ ≤ u d)
    {A : Finset (Fin n)} (hA : A ∈ P.scheme.plan)
    {v : P.scheme.below (faceIndex A j) → ExtOrd}
    (hv : RespectsSemanticsBelow P.rows (faceIndex A j) v)
    (hnon : ∀ a, p a.1 ≠ ⊤ → v a = u (CellScheme.below.mono (faceIndex_le A j) a))
    (htop : ∀ a, p a.1 = ⊤ → η ≤ v a) :
    ∃ u' : P.scheme.below (effC n j) → ExtOrd,
      RespectsSemanticsBelow P.rows (effC n j) u' ∧
      (∀ d, min (u' d) γ = min (u d) γ) ∧
      (∀ d, p d.1 ≠ ⊤ → u' d = u d) ∧ (∀ d, p d.1 = ⊤ → η ≤ u' d) ∧
      ∀ a, u' (CellScheme.below.mono (faceIndex_le A j) a) = v a := by
  obtain ⟨u', hu', hnon', htop', hface⟩ :=
    hu.exists_retarget_restore hp hK hn hj ht hA hv hnon htop
  refine ⟨u', hu', ?_, hnon', htop', hface⟩
  intro d
  by_cases hd : p d.1 = ⊤
  · rw [min_eq_right (hγη.trans (htop' d hd)), min_eq_right (hold d hd)]
  · rw [hnon' d hd]

end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_025

-- Source: VaughtConjecture.Knight.LowOnlyFrontier
section _Consolidated_026

/-! # Private source gaps independently of receiving reference records

This is precisely the original-row data needed for LOW-only frontier release. There is
no upper threshold, reference-block inventory, or inequality between the two facet arities.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly

open Transform Value ExtOrd SharpWitnessComposition AmalgamationPlan CappedDonor

/-- A private owner and a strictly lower rounded source on its actual row. -/
structure SourceGap {n : ℕ} (C : SemScheme n) (K : ℕ) where
  c : Cell C.scheme
  c_grade : C.scheme.grade c = K
  r : C.scheme.below (C.scheme.cell c)
  gap_c : extVisibilityReplace (C.rows.E c r) K K <
    C.rows.E c ⟨c, GradedLe.refl _⟩

namespace SourceGap

variable {n K : ℕ} {C : SemScheme n} (L : SourceGap C K)

abbrev Dom := C.scheme.below (C.scheme.cell L.c)

def cL : L.Dom := ⟨L.c, GradedLe.refl _⟩

include L in
theorem K_pos : 0 < K := (C.scheme.grade_pos L.c).trans_eq L.c_grade

include L in
theorem K_le : K ≤ n := L.c_grade.symm.trans_le (gradeC_le L.c)

theorem grade_dom (d : L.Dom) : C.scheme.grade d.1 ≤ K := d.2.2.trans_eq L.c_grade

noncomputable def h : ExtOrd := extVisibilityReplace (C.rows.E L.c L.r) K K

theorem h_selfVis : SelfVis K L.h := TopSupport.selfVis_evr_self K _

theorem h_lt_c : L.h < C.rows.E L.c L.cL := L.gap_c

theorem srcE_r_le_h : C.rows.E L.c L.r ≤ L.h := TopSupport.le_evr_self _ K

noncomputable def e (v : L.Dom → ExtOrd) : ExtOrd :=
  min (v L.cL) (extVisibilityReplace (v L.r) K K)

theorem e_le_c (v : L.Dom → ExtOrd) : L.e v ≤ v L.cL := min_le_left _ _

theorem e_min {γ : ExtOrd} (hγ : SelfVis K γ) (v : L.Dom → ExtOrd) :
    L.e (fun d => min (v d) γ) = min (L.e v) γ := by
  unfold e
  rw [evr_min_of_selfVis hγ le_rfl le_rfl, min_min_min_comm, min_self]

theorem c_selfVis {v : L.Dom → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) v) :
    SelfVis K (v L.cL) := by
  have h := (hv.orderly L.cL).symm
  change SelfVis (C.scheme.grade L.c) (v L.cL) at h
  rwa [L.c_grade] at h

theorem e_selfVis {v : L.Dom → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) v) : SelfVis K (L.e v) :=
  selfVis_min (L.c_selfVis hv) (TopSupport.selfVis_evr_self K _)

theorem exists_witness {v : L.Dom → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) v) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop K) τ ∧ (∀ x, τ x ≤ v L.cL) ∧
      ∀ d : L.Dom, τ (C.rows.E L.c d) = min (v d) (v L.cL) := by
  have h := exists_bounded_exact_capped_witness (grade := fun d : L.Dom => C.scheme.grade d.1)
    (c := L.cL) (p := v) (fun d => d.2.2) (hv.orderly L.cL).symm (hv.locality L.cL)
  have hg : C.scheme.grade L.cL.1 = K := L.c_grade
  rwa [hg] at h

theorem e_eq_read {v : L.Dom → ExtOrd} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop K) τ)
    (hread : ∀ d : L.Dom, τ (C.rows.E L.c d) = min (v d) (v L.cL))
    (hvis : SelfVis K (v L.cL)) : L.e v = τ L.h := by
  unfold e h
  rw [hτ.comm_gTop _ le_rfl, hread, evr_min_of_selfVis hvis le_rfl le_rfl, min_comm]

/-- The original strict gap, not the numerical top flag, supplies this bound. -/
theorem e_le_of_gap {v : L.Dom → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) v)
    (d : L.Dom) (hd : L.h < C.rows.E L.c d) : L.e v ≤ v d := by
  obtain ⟨τ, hτ, -, hread⟩ := L.exists_witness hv
  rw [L.e_eq_read hτ hread (L.c_selfVis hv)]
  exact (hτ.mono hd.le).trans ((hread d).le.trans (min_le_left _ _))

theorem domLe {j : ℕ} (hj : K ≤ j) : GradedLe (C.scheme.cell L.c) (effC n j) :=
  ⟨Finset.subset_univ _, L.c_grade.trans_le (le_min hj L.K_le)⟩

def lowD {j : ℕ} (hj : K ≤ j) (v : C.scheme.below (effC n j) → ExtOrd)
    (d : L.Dom) : ExtOrd := v (CellScheme.below.mono (L.domLe hj) d)

theorem lowD_respects {j : ℕ} (hj : K ≤ j) {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) :
    RespectsSemanticsBelow C.rows (C.scheme.cell L.c) (L.lowD hj v) := hv.mono (L.domLe hj)

def cC {j : ℕ} (hj : K ≤ j) : C.scheme.below (effC n j) :=
  CellScheme.below.mono (L.domLe hj) L.cL

def rC {j : ℕ} (hj : K ≤ j) : C.scheme.below (effC n j) :=
  CellScheme.below.mono (L.domLe hj) L.r

noncomputable def eC {j : ℕ} (hj : K ≤ j) (v : C.scheme.below (effC n j) → ExtOrd) : ExtOrd :=
  L.e (L.lowD hj v)

theorem le_r_of_lt_e {v : L.Dom → ExtOrd} {γ : ExtOrd} (hγ : SelfVis K γ)
    (he : γ < L.e v) : γ ≤ v L.r := by
  by_contra hlt
  have h1 : extVisibilityReplace (v L.r) K K ≤ γ :=
    evr_le_of_le_selfVis hγ le_rfl le_rfl (not_le.mp hlt).le
  exact absurd ((he.trans_le (min_le_right _ _)).trans_le h1) (lt_irrefl _)

end SourceGap

end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_026
