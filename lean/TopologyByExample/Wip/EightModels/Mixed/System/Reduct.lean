/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.System.Stage

/-!
# Reductions in a mixed iteration

We prove that every condition of a mixed iteration has a reduction at each earlier cut outside `Z`.
So the poset at such a cut is a complete suborder of the later ones. For threads this uses that a
thread can be restricted to the part below one of its pairs.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel

namespace Frame

variable {M : CTM.{u}} {F : Frame M} {C B i j a a' p r q q' h h' k k' ζ θ ν ξ ρ : ZFSet.{u}}

/-- The condition with the tail `h'` and the prefix `q'` is stronger than the one with the tail `h`
and the prefix `q`. -/
@[expose] def LE (F : Frame M) (C h' q' h q : ZFSet.{u}) : Prop := F.P.Le q' q ∧ F.HLe C q' h' h

theorem orders_κ (hC : F.IsSystem C) : F.Orders C F.κ := hC.orders (fun _ ↦ id) F.κ_ord

theorem LE.trans (hC : F.IsSystem C) {h₁ q₁ h₂ q₂ h₃ q₃ : ZFSet.{u}} (hh₁ : InH C F.κ h₁)
    (hh₂ : InH C F.κ h₂) (hh₃ : InH C F.κ h₃) (h₁₂ : F.LE C h₁ q₁ h₂ q₂)
    (h₂₃ : F.LE C h₂ q₂ h₃ q₃) : F.LE C h₁ q₁ h₃ q₃ :=
  ⟨h₁₂.1.trans h₂₃.1, (orders_κ hC).trans _ h₁₂.1.mem_left _ _ _ hh₁ hh₂ hh₃ h₁₂.2
    ((orders_κ hC).mono _ _ h₁₂.1 _ _ hh₂ hh₃ h₂₃.2)⟩

theorem LE.refl (hC : F.IsSystem C) (hh : InH C F.κ h) (hq : q ∈ F.P.P) : F.LE C h q h q :=
  ⟨F.P.le_refl q hq, (orders_κ hC).refl h hh q hq⟩

/-- Below a condition with an earlier tail the prefix can be strengthened. -/
theorem LE.of_le (hC : F.IsSystem C) (hh : InH C F.κ h) (hq : F.P.Le q' q) :
    F.LE C h q' h q := ⟨hq, (orders_κ hC).refl h hh q' hq.mem_left⟩

/-- The prefix of a condition can be restricted to a cut which bounds the tails. -/
theorem LE.restrict (hC : F.IsSystem C) (hξ : ξ ∈ F.κ) (hh' : InH C ξ h') (hh : InH C ξ h)
    (hq : F.Pre ξ q) (hle : F.LE C h' q' h q) : F.LE C h' (restrict q' ξ) h q := by
  have h₁ := F.restrict_mono _ _ hle.1 ξ hξ
  rw [hq.restrict_eq] at h₁
  exact ⟨h₁, (hC.hLe_restrict hξ hh' hh).mpr hle.2⟩

/-- The condition with the tail `h₀` and the prefix `q₀` is a reduction to the cut `ζ` of the
condition with the tail `h` and the prefix `q`. -/
@[expose] def IsReduct (F : Frame M) (C ζ i h₀ q₀ h q : ZFSet.{u}) : Prop :=
  InH C ζ h₀ ∧ F.P.Le q₀ q ∧ ∀ h' q', InH C ζ h' → F.LE C h' q' h₀ q₀ →
    ∃ h₂ q₂, InH C i h₂ ∧ F.LE C h₂ q₂ h' q' ∧ F.LE C h₂ q₂ h q

/-! ### Restricting a thread -/

theorem IsThread.pair (hB : F.IsThread C ξ B) (h : ZFSet.pair ν (ZFSet.pair k p) ∈ B) :
    F.Cut ξ ν ∧ InH C ν k ∧ F.Pre ξ p := by
  obtain ⟨ν', k', s', he, h₁, h₂, h₃⟩ := hB.sub _ h
  obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact ⟨h₁, h₂, h₃⟩

theorem IsThread.full_mono (hB : F.IsThread C ξ B) (hν : F.Cut ξ ν) (h : θ ∈ ν)
    (hf : ∀ q, F.Pre ξ q → ∃ h' q', ZFSet.pair θ (ZFSet.pair h' q') ∈ B ∧ F.P.Le q' q)
    (q : ZFSet.{u}) (hq : F.Pre ξ q) :
    ∃ h' q', ZFSet.pair ν (ZFSet.pair h' q') ∈ B ∧ F.P.Le q' q := by
  obtain ⟨k, p, hk, hp⟩ := hf q hq
  obtain ⟨k', p', hk', hp', -⟩ := hB.up θ k p ν hk h hν
  exact ⟨k', p', hk', hp'.trans hp⟩

/-- **Restricting a thread.** Below a pair which belongs to a thread there is a stronger thread. It
agrees with the given one below prefixes which are incompatible with this pair. -/
theorem IsThread.exists_below (hC : F.IsSystem C) (hξ : ξ ∈ F.κ) (hZ : ξ ∈ F.Z)
    (hB : F.IsThread C ξ B) (hθ : F.Cut ξ θ)
    (hf : ∀ q, F.Pre ξ q → ∃ h' q', ZFSet.pair θ (ZFSet.pair h' q') ∈ B ∧ F.P.Le q' q)
    (hap : ZFSet.pair θ (ZFSet.pair a p) ∈ B)
    (hred : ∀ ν ν', F.Cut ξ ν → F.Cut ξ ν' → ν ∈ ν' → ∀ h q k r k' r', InH C ν' h → q ∈ F.P.P →
      InH C ν k → InH C ν k' → F.LE C h q k r → F.LE C h q k' r' → ∃ h₀ q₀,
        F.IsReduct C ν ν' h₀ q₀ h q ∧ F.LE C h₀ q₀ k r ∧ F.LE C h₀ q₀ k' r') :
    ∃ B', F.IsThread C ξ B' ∧ F.HLe C p (F.elt ξ B') (F.elt ξ B) ∧
      ∀ k, InH C ξ k → F.HLe C p a k → F.HLe C p (F.elt ξ B') k := by
  have hξo := F.κ_ord.mem hξ
  have hξs := F.κ_ord.isTransitive _ hξ
  have hO := orders_κ hC
  obtain ⟨-, ha, hp⟩ := hB.pair hap
  have hθs {ν : ZFSet.{u}} (hν : F.Cut ξ ν) {k : ZFSet.{u}} (hk : InH C ν k) : InH C F.κ k :=
    hk.mono ((hξo.isTransitive _ hν.1).trans hξs)
  have haκ := hθs hθ ha
  have hθM := trans F.κ_mem (hξs hθ.1)
  have haM := ha.mem hC.mem
  have hpM := trans F.P.P_mem hp.1
  let Φ (z : ZFSet.{u}) : Prop := ∃ ν ∈ M.carrier, ∃ k ∈ M.carrier, ∃ s ∈ M.carrier,
    z = ZFSet.pair ν (ZFSet.pair k s) ∧ θ ⊆ ν ∧
      (F.P.Le s p ∧ F.HLe C s k a ∨ ¬∃ t ∈ F.P.P, F.P.Le t s ∧ F.P.Le t p)
  have hΦ : Definable1 M.carrier Φ := by
    have hPM := F.P.P_mem
    have hle := definable_le F.P
    refine .ex' (.ex' (.ex' (.and (by zfdef) (.and (by zfdef) (.or (.and ?_ ?_) (.not ?_))))))
    · exact hle.app (.var 0) (.const hpM)
    · exact definable_hLe (.const hC.mem) (.var 0) (.var 1) (.const haM)
    · exact .bex' (.const hPM) (.and (hle.app (.var 0) (.var 1)) (hle.app (.var 0) (.const hpM)))
  have hmem {ν k s : ZFSet.{u}} : ZFSet.pair ν (ZFSet.pair k s) ∈ ZFSet.sep Φ B ↔
      ZFSet.pair ν (ZFSet.pair k s) ∈ B ∧ θ ⊆ ν ∧
        (F.LE C k s a p ∨ ¬∃ t ∈ F.P.P, F.P.Le t s ∧ F.P.Le t p) := by
    rw [ZFSet.mem_sep]
    refine and_congr_right fun hz ↦ ⟨fun ⟨ν', _, k', _, s', _, he, h⟩ ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact h
    · have h₁ := of_pair_mem (TransitiveModel.trans hB.mem hz)
      have h₂ := of_pair_mem h₁.2
      exact ⟨ν, h₁.1, k, h₂.1, s, h₂.2, rfl, h⟩
  have hsub {ν k s : ZFSet.{u}} (h : ZFSet.pair ν (ZFSet.pair k s) ∈ B) :
      F.Cut ξ ν ∧ InH C ν k ∧ F.Pre ξ s := hB.pair h
  have hkeep {k s k' s' : ZFSet.{u}} (hk : InH C F.κ k) (hk' : InH C F.κ k')
      (hle : F.LE C k' s' k s)
      (h : F.LE C k s a p ∨ ¬∃ t ∈ F.P.P, F.P.Le t s ∧ F.P.Le t p) :
      F.LE C k' s' a p ∨ ¬∃ t ∈ F.P.P, F.P.Le t s' ∧ F.P.Le t p :=
    h.imp (fun h ↦ hle.trans hC hk' hk haκ h)
      fun h ⟨t, ht, h₁, h₂⟩ ↦ h ⟨t, ht, h₁.trans hle.1, h₂⟩
  have hthread : F.IsThread C ξ (ZFSet.sep Φ B) := by
    refine ⟨sep_mem_of_definable hΦ hB.mem, fun z hz ↦ hB.sub z (ZFSet.mem_sep.mp hz).1,
      fun ν k s k' s' h hk' hs' hs hks ↦ ?_, fun ν k s ν' h hν hν' ↦ ?_, ⟨θ, hθ, fun q hq ↦ ?_⟩,
        ?_⟩
    · obtain ⟨h₁, h₂, h₃⟩ := hmem.mp h
      obtain ⟨hc, hk, -⟩ := hsub h₁
      exact hmem.mpr ⟨hB.down _ _ _ _ _ h₁ hk' hs' hs hks, h₂,
        hkeep (hθs hc hk) (hθs hc hk') ⟨hs, hks⟩ h₃⟩
    · obtain ⟨h₁, h₂, h₃⟩ := hmem.mp h
      obtain ⟨hc, hk, -⟩ := hsub h₁
      obtain ⟨k', s', h₄, h₅, h₆⟩ := hB.up _ _ _ _ h₁ hν hν'
      exact ⟨k', s', hmem.mpr ⟨h₄, h₂.trans ((hξo.mem hν'.1).isTransitive _ hν),
        hkeep (hθs hc hk) (hθs hν' (hsub h₄).2.1) ⟨h₅, h₆⟩ h₃⟩, h₅, h₆⟩
    · by_cases hqp : ∃ t ∈ F.P.P, F.P.Le t q ∧ F.P.Le t p
      · obtain ⟨t, ht, htq, htp⟩ := hqp
        have hs := pre_restrict hξ ht
        have hsq := F.restrict_mono _ _ htq ξ hξ
        have hsp := F.restrict_mono _ _ htp ξ hξ
        rw [hq.restrict_eq] at hsq
        rw [hp.restrict_eq] at hsp
        exact ⟨a, _, hmem.mpr ⟨hB.down _ _ _ _ _ hap ha hs hsp (hO.refl a haκ _ hs.1),
          fun _ ↦ id, .inl (LE.of_le hC haκ hsp)⟩, hsq⟩
      · obtain ⟨k, s, h₁, h₂⟩ := hf q hq
        exact ⟨k, s, hmem.mpr ⟨h₁, fun _ ↦ id, .inr fun ⟨t, ht, h₃, h₄⟩ ↦
          hqp ⟨t, ht, h₃.trans h₂, h₄⟩⟩, h₂⟩
    · obtain ⟨ν₀, hν₀, hb⟩ := hB.back
      obtain ⟨μ, hμ, h₁, h₂⟩ := exists_bound hξo hθ.1 hν₀.1
      obtain ⟨ν₁, hν₁, hμν⟩ := Frame.exists_cut hξ hZ hμ
      have hμs := (hξo.mem hν₁.1).isTransitive _ hμν
      refine ⟨ν₁, hν₁, fun ν ν' hν hνν hνν' h q h' q' hh hq hz h₃ h₄ ↦ ?_⟩
      have hθν : θ ⊆ ν := h₁.trans (hμs.trans hνν)
      have hν₀ν : ν₀ ⊆ ν := h₂.trans (hμs.trans hνν)
      obtain ⟨hz', -, h₅⟩ := hmem.mp hz
      obtain ⟨hν', hh', hq'⟩ := hsub hz'
      rcases h₅ with h₅ | h₅
      · obtain ⟨h₀, q₀, ⟨hh₀, hq₀, h₆⟩, h₇, h₈⟩ := hred ν ν' hν hν' hνν' h' q' h q a p hh' hq'.1 hh
          (ha.mono hθν) ⟨h₃, h₄⟩ h₅
        have hsξ {ν : ZFSet.{u}} (hν : F.Cut ξ ν) : ν ⊆ ξ := hξo.isTransitive _ hν.1
        have hh₀ξ := hh₀.mono (hsξ hν)
        obtain ⟨h₂, q₂, hh₂, h₉, h₁₀⟩ := h₆ h₀ q₀ hh₀ (LE.refl hC (hθs hν hh₀) hq₀.mem_left)
        have hr := pre_restrict hξ hq₀.mem_left
        have h₁₁ : F.LE C h₂ q₂ h₀ (restrict q₀ ξ) :=
          ⟨h₉.1.trans (F.le_restrict _ hq₀.mem_left ξ hξ), h₉.2⟩
        have h₁₂ := h₁₀.restrict hC hξ (hh₂.mono (hsξ hν')) (hh'.mono (hsξ hν')) hq'
        have h₁₃ := h₁₁.restrict hC hξ (hh₂.mono (hsξ hν')) hh₀ξ hr
        obtain ⟨k, s, hks, h₁₄, h₁₅⟩ := hb ν ν' hν hν₀ν hνν' h₀ _ h₂ _ hh₀ hr
          (hB.down _ _ _ _ _ hz' hh₂ (pre_restrict hξ h₉.1.mem_left) h₁₂.1 h₁₂.2) h₁₃.1 h₁₃.2
        have hk := (hsub hks).2.1
        have h₁₆ := h₇.restrict hC hξ hh₀ξ (hh.mono (hsξ hν)) hq
        have h₁₇ := h₈.restrict hC hξ hh₀ξ (ha.mono (hsξ hθ)) hp
        have h₁₈ : F.LE C k s h q := LE.trans hC (hθs hν hk) (hθs hν hh₀) (hθs hν hh) ⟨h₁₄, h₁₅⟩ h₁₆
        exact ⟨k, s, hmem.mpr ⟨hks, hθν, .inl (LE.trans hC (hθs hν hk) (hθs hν hh₀) haκ
          ⟨h₁₄, h₁₅⟩ h₁₇)⟩, h₁₈.1, h₁₈.2⟩
      · obtain ⟨k, s, hks, h₆, h₇⟩ := hb ν ν' hν hν₀ν hνν' h q' h' q' hh hq' hz'
          (F.P.le_refl _ hq'.1) h₄
        exact ⟨k, s, hmem.mpr ⟨hks, hθν, .inr fun ⟨t, ht, h₈, h₉⟩ ↦ h₅ ⟨t, ht, h₈.trans h₆, h₉⟩⟩,
          h₆.trans h₃, h₇⟩
  have hborn {D : ZFSet.{u}} (hD : F.IsThread C ξ D) : InH C (insert ξ ξ) (F.elt ξ D) :=
    inH_succ.mpr (.inr ((hC.born ξ hξ _).mpr ⟨D, rfl, .inl ⟨hZ, hD⟩⟩))
  have hoξ : F.Orders C ξ := hC.orders hξs hξo
  have hrel {k : ZFSet.{u}} (hk : InH C (insert ξ ξ) k)
      (h : F.ThreadRel C ξ p (F.elt ξ (ZFSet.sep Φ B)) k) :
      F.HLe C p (F.elt ξ (ZFSet.sep Φ B)) k := by
    rw [hC.hLe_iff_rel' hξ hoξ hp.1 (hborn hthread) hk, hp.restrict_eq]
    exact .inl ⟨hZ, h⟩
  have hinV {D ν k s : ZFSet.{u}} : F.InV C ξ (F.elt ξ D) ν k s ↔
      ZFSet.pair ν (ZFSet.pair k s) ∈ D := by
    refine ⟨fun h ↦ ?_, fun h ↦ .inl ⟨D, rfl, h⟩⟩
    rcases h with ⟨D', he, h⟩ | ⟨h, -⟩
    · obtain ⟨-, rfl⟩ := elt_inj.mp he
      exact h
    · exact (h D rfl).elim
  refine ⟨_, hthread, hrel (hborn hB) ⟨θ, hθ.1, fun ν _ _ k s _ _ _ h ↦ ?_⟩, fun k hk hak ↦
    hrel (inH_succ.mpr (.inl hk)) ⟨θ, hθ.1, fun ν hν _ k' s hk' hs hsp h ↦ ?_⟩⟩
  · exact hinV.mpr (hmem.mp (hinV.mp h)).1
  · refine (inV_old hC hξ hk).mpr ?_
    obtain ⟨-, -, h₃⟩ := hmem.mp (hinV.mp h)
    have h₄ := h₃.resolve_right fun h ↦ h ⟨s, hs.1, F.P.le_refl s hs.1, hsp⟩
    exact hO.trans s hs.1 _ _ _ (hθs hν hk') haκ (hk.mono hξs) h₄.2
      (hO.mono _ _ hsp _ _ haκ (hk.mono hξs) hak)

/-! ### Reductions -/

/-- One step of the construction of reductions, at a stage of an iterand. -/
private theorem reduct_step (hC : F.IsSystem C) (hξ : ξ ∈ F.κ) (hZ : ξ ∉ F.Z) (hζ : ζ ⊆ ξ)
    (hh : InH C (insert ξ ξ) h) (hq : q ∈ F.P.P) :
    ∃ a, InH C ξ a ∧ (∀ k, InH C ζ k → F.HLe C q h k → F.HLe C q a k) ∧
      ∀ h₀ q₀, F.IsReduct C ζ ξ h₀ q₀ a q → F.IsReduct C ζ (insert ξ ξ) h₀ q₀ h q := by
  have hξs := F.κ_ord.isTransitive _ hξ
  have ho : F.Orders C ξ := hC.orders hξs (F.κ_ord.mem hξ)
  obtain ⟨A, Q, e₁, e₂, e₃, e₄, e₅, e₆, e₇⟩ := hC.exists_data hξ ho
  have hD : F.IsData C ξ A Q := ⟨e₁, e₂, e₃, e₄, e₅, e₆, e₇⟩
  obtain ⟨a, ρ, hv, ha, hρ⟩ := hD.exists_view hC hξ hZ hh
  have hold {k : ZFSet.{u}} (hk : InH C ξ k) : F.View C ξ k k Q.qOne :=
    .inr ⟨hC.ne_elt hξ hk, rfl, hD.qOne_eq⟩
  have hrel {q' h' k : ZFSet.{u}} (hq' : q' ∈ F.P.P) (hh' : InH C (insert ξ ξ) h')
      (hk : InH C (insert ξ ξ) k) :
      F.HLe C q' h' k ↔ F.StepRel C ξ (restrict q' ξ) h' k := by
    rw [hC.hLe_iff_rel' hξ ho hq' hh' hk]
    exact ⟨fun h ↦ h.elim (fun h ↦ (hZ h.1).elim) And.right, fun h ↦ .inr ⟨hZ, h⟩⟩
  refine ⟨a, ha, fun k hk hhk ↦ ?_, fun h₀ q₀ ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, h₂, fun h' q' hh' hle ↦ ?_⟩⟩
  · have hk' := hk.mono hζ
    rw [hrel hq hh (inH_succ.mpr (.inl hk')), hD.stepRel_iff hC hξ (pre_restrict hξ hq) hv ha
      (hold hk') hρ isCondName_one] at hhk
    exact (hC.hLe_restrict hξ ha hk').mp hhk.1
  · obtain ⟨a₂, q₂, ha₂, h₄, h₅⟩ := h₃ h' q' hh' hle
    have hq₂ := h₄.1.mem_left
    by_cases hb : F.b ⊆ ξ
    · have h1 : F.Pre ξ ∅ := ⟨F.one ▸ F.P.one_mem_P, fun x hx ↦ by simp [mem_dom] at hx⟩
      have hnew : InH C (insert ξ ξ) (F.elt ξ (ZFSet.pair a₂ ρ)) := by
        refine inH_succ.mpr (.inr ((hC.born ξ hξ _).mpr ⟨_, rfl, .inr ⟨hZ, hb, a₂, ρ, rfl, ha₂,
          hD.B_eq ▸ hρ.1, ?_⟩⟩))
        rw [← hD.qP_eq, hD.frc_iff hC hξ h1 inH_empty (trans Q.B_mem hρ.1) Q.Q_P_mem]
        have := hρ.2
        rw [hD.one_eq] at this
        rwa [show (∅ : ZFSet.{u}) ∪ ∅ = ∅ by ext; simp]
      have hv₂ : F.View C ξ (F.elt ξ (ZFSet.pair a₂ ρ)) a₂ ρ := .inl rfl
      have hp := pre_restrict hξ hq₂
      refine ⟨_, q₂, hnew, ⟨h₄.1, ?_⟩, h₅.1, ?_⟩
      · have hh'ξ := hh'.mono hζ
        rw [hrel hq₂ hnew (inH_succ.mpr (.inl hh'ξ)), hD.stepRel_iff hC hξ hp hv₂ ha₂ (hold hh'ξ)
          hρ isCondName_one]
        refine ⟨(hC.hLe_restrict hξ ha₂ hh'ξ).mpr h₄.2, fun G hG _ ↦ ?_⟩
        rw [← Q.eval_one hG]
        exact (Q.eval hG).le_one _ (hρ.val_mem hG)
      · rw [hrel hq₂ hnew hh, hD.stepRel_iff hC hξ hp hv₂ ha₂ hv hρ hρ]
        exact ⟨(hC.hLe_restrict hξ ha₂ ha).mpr h₅.2, fun G hG _ ↦
          (Q.eval hG).le_refl _ (hρ.val_mem hG)⟩
    · have hhξ : InH C ξ h := (inH_succ.mp hh).resolve_right fun h ↦ by
        obtain ⟨y, -, ⟨hZ', -⟩ | ⟨-, hb', -⟩⟩ := (hC.born ξ hξ _).mp h
        · exact hZ hZ'
        · exact hb hb'
      obtain ⟨rfl, -⟩ := hv.unique (hold hhξ)
      exact ⟨a₂, q₂, inH_succ.mpr (.inl ha₂), h₄, h₅⟩

/-- **Reductions.** Let `ζ` be a cut outside `Z`. A condition with a tail born before `i` which is
stronger than two conditions with tails born before `ζ` has a reduction to `ζ` which is stronger
than these two. -/
theorem IsSystem.exists_reduct (hC : F.IsSystem C) (hi : i ⊆ F.κ) (hio : ZFSet.IsOrdinal i)
    (hζ : ζ ⊆ i) (hζo : ζ.IsOrdinal) (hbζ : F.b ⊆ ζ) (hζZ : ζ ∉ F.Z) (hh : InH C i h)
    (hq : q ∈ F.P.P) (hk : InH C ζ k) (hk' : InH C ζ k') (h₁ : F.LE C h q k p)
    (h₂ : F.LE C h q k' r) : ∃ h₀ q₀, F.IsReduct C ζ i h₀ q₀ h q ∧ F.LE C h₀ q₀ k p ∧
      F.LE C h₀ q₀ k' r := by
  induction hρ : ZFSet.rank i using WellFoundedLT.induction generalizing i h q ζ k k' p r with
  | ind e ih =>
    subst hρ
    by_cases hhζ : InH C ζ h
    · exact ⟨h, q, ⟨hhζ, F.P.le_refl q hq, fun h' q' hh' hle ↦ ⟨h', q', hh'.mono hζ,
        LE.refl hC (hh'.mono (hζ.trans hi)) hle.1.mem_left, hle⟩⟩, h₁, h₂⟩
    obtain ⟨ξ, hξi, hb⟩ := hh.resolve_left fun h ↦ hhζ (h ▸ inH_empty)
    have hξ := hi hξi
    have hξo := F.κ_ord.mem hξ
    have hξs := F.κ_ord.isTransitive _ hξ
    have hhs : InH C (insert ξ ξ) h := .inr ⟨ξ, ZFSet.mem_insert _ _, hb⟩
    have hsi : insert ξ ξ ⊆ i := fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hξi)
      (hio.isTransitive _ hξi ·)
    have hζξ : ζ ⊆ ξ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hξo hζo with h | rfl | h
      · exact (hhζ (.inr ⟨ξ, h, hb⟩)).elim
      · exact fun _ ↦ id
      · exact hξo.isTransitive _ h
    by_cases hZ : ξ ∈ F.Z
    · obtain ⟨B, rfl, ⟨-, hB⟩ | ⟨hZ', -⟩⟩ := (hC.born ξ hξ _).mp hb
      swap
      · exact (hZ' hZ).elim
      have hζξ' : ζ ∈ ξ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous hξo hζo with h | rfl | h
        · exact (ZFSet.mem_irrefl _ (hζξ h)).elim
        · exact (hζZ hZ).elim
        · exact h
      have ho : F.Orders C ξ := hC.orders hξs hξo
      have hqξ := pre_restrict hξ hq
      have hth {k : ZFSet.{u}} (hk : InH C ζ k) (h : F.HLe C q (F.elt ξ B) k) :
          ∃ η ∈ ξ, ∀ θ, F.Cut ξ θ → η ⊆ θ → ∀ a s, ZFSet.pair θ (ZFSet.pair a s) ∈ B →
            F.P.Le s (restrict q ξ) → F.HLe C s a k := by
        have hkξ := hk.mono hζξ
        rw [hC.hLe_iff_rel' hξ ho hq hhs (inH_succ.mpr (.inl hkξ))] at h
        obtain ⟨-, η, hη, h⟩ := h.resolve_right fun h ↦ h.1 hZ
        refine ⟨η, hη, fun θ hθ hηθ a s has hs ↦ ?_⟩
        obtain ⟨-, ha, hs'⟩ := hB.pair has
        exact (inV_old hC hξ hkξ).mp (h θ hθ hηθ a s ha hs' hs (.inl ⟨B, rfl, has⟩))
      obtain ⟨η₁, hη₁, hB₁⟩ := hth hk h₁.2
      obtain ⟨η₂, hη₂, hB₂⟩ := hth hk' h₂.2
      obtain ⟨θ₀, hθ₀, hf⟩ := hB.full
      obtain ⟨ν₁, hν₁, h₃, h₄⟩ := exists_bound hξo hη₁ hη₂
      obtain ⟨θ₁, hθ₁, hνθ₁⟩ := Frame.exists_cut hξ hZ hν₁
      obtain ⟨θ₂, hθ₂, hθ₁θ₂⟩ := Frame.exists_cut hξ hZ hζξ'
      obtain ⟨ν₂, hν₂, h₅, h₆⟩ := exists_bound hξo hθ₁.1 hθ₂.1
      obtain ⟨ν₃, hν₃, h₇, h₈⟩ := exists_bound hξo hν₂ hθ₀.1
      obtain ⟨θ', hθ', hνθ'⟩ := Frame.exists_cut hξ hZ hν₃
      obtain ⟨θ₃, hθ₃, hθ₀θ₃⟩ := Frame.exists_cut hξ hZ hθ₀.1
      obtain ⟨ν₄, hν₄, h₉, h₁₀⟩ := exists_bound hξo hθ'.1 hθ₃.1
      obtain ⟨θ, hθ, hνθ⟩ := Frame.exists_cut hξ hZ hν₄
      have hθo := hξo.mem hθ.1
      have hν₄θ := hθo.isTransitive _ hνθ
      have hν₃θ : ν₃ ⊆ θ := ((hξo.mem hθ'.1).isTransitive _ hνθ').trans (h₉.trans hν₄θ)
      have hθ₀θ : θ₀ ∈ θ := hν₄θ (h₁₀ hθ₀θ₃)
      have hν₁θ : ν₁ ⊆ θ := ((hξo.mem hθ₁.1).isTransitive _ hνθ₁).trans
        (h₅.trans (h₇.trans hν₃θ))
      have hζθ : ζ ⊆ θ := ((hξo.mem hθ₂.1).isTransitive _ hθ₁θ₂).trans
        (h₆.trans (h₇.trans hν₃θ))
      have hfθ := hB.full_mono hθ hθ₀θ hf
      obtain ⟨a, s, has, hs⟩ := hfθ _ hqξ
      obtain ⟨-, ha, hsp⟩ := hB.pair has
      obtain ⟨q', hq'q, hq's⟩ := F.glue ξ hξ (hξo.isTransitive _ (F.limit ξ hZ).1) q hq s hsp.1
        hsp.2 hs
      have hO := orders_κ hC
      have hθκ : θ ⊆ F.κ := (hξo.isTransitive _ hθ.1).trans hξs
      have hle {k p : ZFSet.{u}} (hk : InH C ζ k) (hp : F.P.Le q p) (h : F.HLe C s a k) :
          F.LE C a q' k p :=
        ⟨hq'q.trans hp, hO.mono _ _ hq's _ _ (ha.mono hθκ) (hk.mono (hζθ.trans hθκ)) h⟩
      obtain ⟨h₀, q₀, ⟨hr₁, hr₂, hr₃⟩, h₁₁, h₁₂⟩ := ih _
        (ZFSet.rank_lt_of_mem (hio.isTransitive _ hξi hθ.1)) hθκ hθo hζθ hζo hbζ hζZ ha
          hq'q.mem_left hk hk'
        (hle hk h₁.1 (hB₁ θ hθ (h₃.trans hν₁θ) a s has hs))
        (hle hk' h₂.1 (hB₂ θ hθ (h₄.trans hν₁θ) a s has hs)) rfl
      refine ⟨h₀, q₀, ⟨hr₁, hr₂.trans hq'q, fun h' r' hh' hle' ↦ ?_⟩, h₁₁, h₁₂⟩
      obtain ⟨a₂, r₂, ha₂, hle₁, hle₂⟩ := hr₃ h' r' hh' hle'
      have hr₂P := hle₁.1.mem_left
      have hr₂s : F.P.Le (restrict r₂ ξ) s := by
        have := F.restrict_mono _ _ (hle₂.1.trans hq's) ξ hξ
        rwa [hsp.restrict_eq] at this
      have hin : ZFSet.pair θ (ZFSet.pair a₂ (restrict r₂ ξ)) ∈ B :=
        hB.down _ _ _ _ _ has ha₂ (pre_restrict hξ hr₂P) hr₂s
          ((hC.hLe_restrict hξ (ha₂.mono (hξo.isTransitive _ hθ.1))
            (ha.mono (hξo.isTransitive _ hθ.1))).mpr hle₂.2)
      obtain ⟨B', hB', h₁₃, h₁₄⟩ := hB.exists_below hC hξ hZ hθ hfθ hin
        fun ν ν' hν hν' hνν' h q k r k' r' hh hq hk hk' h₁ h₂ ↦ by
          have hν'o := hξo.mem hν'.1
          exact ih _ (ZFSet.rank_lt_of_mem (hio.isTransitive _ hξi hν'.1))
            ((hξo.isTransitive _ hν'.1).trans hξs) hν'o (hν'o.isTransitive _ hνν') (hξo.mem hν.1)
              hν.2.1 hν.2.2 hh hq hk hk' h₁ h₂ rfl
      have hnew : InH C i (F.elt ξ B') :=
        .inr ⟨ξ, hξi, (hC.born ξ hξ _).mpr ⟨B', rfl, .inl ⟨hZ, hB'⟩⟩⟩
      have hup : F.P.Le r₂ (restrict r₂ ξ) := F.le_restrict r₂ hr₂P ξ hξ
      refine ⟨F.elt ξ B', r₂, hnew, ⟨hle₁.1, ?_⟩, hle₂.1.trans hq'q, ?_⟩
      · refine hO.mono _ _ hup _ _ (hnew.mono hi) (hh'.mono (hζθ.trans hθκ)) (h₁₄ h'
          (hh'.mono hζξ) ((hC.hLe_restrict hξ (ha₂.mono (hξo.isTransitive _ hθ.1))
            (hh'.mono hζξ)).mpr hle₁.2))
      · exact hO.mono _ _ hup _ _ (hnew.mono hi) (hh.mono hi) h₁₃
    · obtain ⟨a, ha, hak, hred⟩ := reduct_step hC hξ hZ hζξ hhs hq
      obtain ⟨h₀, q₀, hr, h₃, h₄⟩ := ih _ (ZFSet.rank_lt_of_mem hξi) hξs hξo hζξ hζo hbζ hζZ
        ha hq hk hk' ⟨h₁.1, hak k hk h₁.2⟩ ⟨h₂.1, hak k' hk' h₂.2⟩ rfl
      obtain ⟨h₅, h₆, h₇⟩ := hred h₀ q₀ hr
      refine ⟨h₀, q₀, ⟨h₅, h₆, fun h' q' hh' hle ↦ ?_⟩, h₃, h₄⟩
      obtain ⟨x, y, hx, hxy⟩ := h₇ h' q' hh' hle
      exact ⟨x, y, hx.mono hsi, hxy⟩

end Frame

end TopologyByExample.Forcing.EightModels.Mixed

end
