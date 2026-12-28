/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.OpenProblems.Resolved.LadderCones.Sentence

/-!
# Generic extensions satisfy the ladder principle

If a countable transitive model satisfies the forcing statement of
`LadderCones.Sentence`, then its generic extensions by the partial order
provided by this statement satisfy the ladder principle.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.LadderCones

open Forcing TransitiveModel

/-- A uniformly definable property with parameters in a model is definable in it. -/
theorem definable1_of_pure {M : Set ZFSet.{0}} [TransitiveModel M]
    {P : (ℕ → ZFSet.{0}) → Prop} (hP : PureDelta0 P) {σ : ℕ → ZFSet.{0}} (hσ : ∀ i, σ i ∈ M) :
    Definable1 M fun x ↦ P (envCons x σ) := by
  obtain ⟨φ, -, hφ⟩ := hP.exists_formula
  refine ⟨φ.reindex fun | 0 => 0 | n + 1 => 2 * n + 1, σ, hσ, fun η hη ↦ ?_⟩
  rw [realize_reindex]
  have : interleave η σ ∘ (fun | 0 => 0 | n + 1 => 2 * n + 1) = envCons (η 0) σ := by
    funext n
    cases n with
    | zero => exact interleave_even η σ 0
    | succ n => exact interleave_odd η σ n
  rw [this]
  exact (hφ M trans _ fun i ↦ by cases i <;> [exact hη 0; exact hσ _]).symm

theorem cons_mem {M : Set ZFSet.{0}} {x : ZFSet.{0}} (hx : x ∈ M) {σ : ℕ → ZFSet.{0}}
    (hσ : ∀ i, σ i ∈ M) : ∀ i, envCons x σ i ∈ M := by
  intro i; cases i <;> [exact hx; exact hσ _]

section Names

variable {M : CTM.{0}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{0}}

/-- Evaluate a name given by a set of pairs of a condition and an element. -/
theorem exists_proj (hG : IsGeneric P G) {W : ZFSet.{0}} (hW : W ∈ M.carrier) :
    ∃ V ∈ (M.extend P hG).carrier, ∀ t, t ∈ V ↔ ∃ r ∈ G, ZFSet.pair r t ∈ W := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hg : genericSet P G ∈ (M.extend P hG).carrier :=
    genericSet_mem_genericExtension P hG.toIsFilter
  have hd : Definable1 (M.extend P hG).carrier
      fun t ↦ ∃ r ∈ genericSet P G, ZFSet.pair r t ∈ W :=
    definable1_of_pure (P := fun ρ ↦ ∃ r ∈ ρ 1, ZFSet.pair r (ρ 0) ∈ ρ 2)
      (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3))
      (cons_mem hg (cons_mem (hsub hW) fun _ ↦ empty_mem _))
  refine ⟨_, sep_mem_of_definable hd (hsub (ran_mem hW)), fun t ↦ ?_⟩
  rw [ZFSet.mem_sep, mem_ran]
  simp only [mem_genericSet hG.subset]
  exact ⟨fun h ↦ h.2, fun ⟨r, h, h'⟩ ↦ ⟨⟨r, h'⟩, r, h, h'⟩⟩

/-- Subsets of ground model sets are given by monotone sets of pairs. -/
theorem exists_down (hG : IsGeneric P G) {S A : ZFSet.{0}} (hA : A ∈ M.carrier)
    (hS : S ∈ (M.extend P hG).carrier) :
    ∃ W ∈ M.carrier,
      (∀ r s a, P.Le s r → ZFSet.pair r a ∈ W → ZFSet.pair s a ∈ W) ∧
      ∀ a ∈ A, (a ∈ S ↔ ∃ r ∈ G, ZFSet.pair r a ∈ W) := by
  have : TransitiveModel M.carrier := M.model
  obtain ⟨τ, hτ, hn, rfl⟩ := hS
  have hd : Definable2 M.carrier fun q x ↦ ForcesMem P q (check P.one x) τ := by
    have hc := definable2_check (M := M.carrier) P.one_mem
    have hf : Definable2 M.carrier fun q c ↦ ForcesMem P q c τ :=
      ((definable3_forcesMem P).reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτ
        |>.of_iff fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine (DefinablePred.ex
      ((hc.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        (hf.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun ρ hρ ↦ ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact ⟨fun ⟨c, _, hc, hF⟩ ↦ hc ▸ hF, fun hF ↦ ⟨_, check_mem P.one_mem (hρ 1), rfl, hF⟩⟩
  have hiff : ∀ r a, ZFSet.pair r a ∈
      ZFSet.pairSep (fun q x ↦ ForcesMem P q (check P.one x) τ) P.P A ↔
        r ∈ P.P ∧ a ∈ A ∧ ForcesMem P r (check P.one a) τ := by
    intro r a
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨r', hr, a', ha, h, h'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 h
      exact ⟨hr, ha, h'⟩
    · exact fun ⟨hr, ha, h⟩ ↦ ⟨r, hr, a, ha, rfl, h⟩
  refine ⟨_, pairSep_mem hd P.P_mem hA, fun r s a hs h ↦ ?_, fun a ha ↦ ?_⟩
  · rw [hiff] at h ⊢
    exact ⟨hs.mem_left, h.2.1, h.2.2.mono hs⟩
  · have h := truth_mem hG (check_mem P.one_mem (trans hA ha)) hτ
      (isName_check P.one_mem_P a) hn
    rw [val_check hG.one_mem] at h
    simp only [h, hiff]
    exact ⟨fun ⟨p, hp, hf⟩ ↦ ⟨p, hp, hG.subset hp, ha, hf⟩,
      fun ⟨p, hp, _, _, hf⟩ ↦ ⟨p, hp, hf⟩⟩

end Names

section Main

variable {M : CTM.{0}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{0}}
variable {w O H Q : ZFSet.{0}}

theorem onLev_mono (hN : NameOK w P.P P.le O H) {r s a β k : ZFSet.{0}} (hs : P.Le s r)
    (ha : a ∈ O) (hβ : β ∈ O) (hk : k ∈ w) (h : OnLev w (At H r) a β k) :
    OnLev w (At H s) a β k := by
  obtain ⟨n, hn, h⟩ := h
  exact ⟨n, hn, ((hN r hs.mem_right).2.2 s hs.mem_left hs).1 a ha a ha β hβ k hk n hn h⟩

theorem isTip_mono (hN : NameOK w P.P P.le O H) {r s a : ZFSet.{0}} (hs : P.Le s r)
    (ha : a ∈ O) (h : IsTip O w (At H r) a) : IsTip O w (At H s) a := by
  obtain ⟨β, hβ, k, hk, h⟩ := h
  exact ⟨β, hβ, k, hk, onLev_mono hN hs ha hβ hk h⟩

theorem onLev_eval (hQ : ∀ t, t ∈ Q ↔ ∃ r ∈ G, ZFSet.pair r t ∈ H) {a β k : ZFSet.{0}} :
    OnLev w (fun b a β k n ↦ tup b a β k n ∈ Q) a β k ↔ ∃ r ∈ G, OnLev w (At H r) a β k := by
  constructor
  · rintro ⟨n, hn, h⟩
    obtain ⟨r, hr, h⟩ := (hQ _).1 h
    exact ⟨r, hr, n, hn, h⟩
  · rintro ⟨r, hr, n, hn, h⟩
    exact ⟨n, hn, (hQ _).2 ⟨r, hr, h⟩⟩

theorem isTip_eval (hQ : ∀ t, t ∈ Q ↔ ∃ r ∈ G, ZFSet.pair r t ∈ H) {a : ZFSet.{0}} :
    IsTip O w (fun b a β k n ↦ tup b a β k n ∈ Q) a ↔ ∃ r ∈ G, IsTip O w (At H r) a := by
  constructor
  · rintro ⟨β, hβ, k, hk, h⟩
    obtain ⟨r, hr, h⟩ := (onLev_eval hQ).1 h
    exact ⟨r, hr, β, hβ, k, hk, h⟩
  · rintro ⟨r, hr, β, hβ, k, hk, h⟩
    exact ⟨β, hβ, k, hk, (onLev_eval hQ).2 ⟨r, hr, h⟩⟩

/-- The ladder of a tip is determined by any condition in the generic filter which has the tip. -/
theorem onLev_complete (hG : IsGeneric P G) (hN : NameOK w P.P P.le O H)
    (hQ : ∀ t, t ∈ Q ↔ ∃ r ∈ G, ZFSet.pair r t ∈ H) {r a β k : ZFSet.{0}} (hr : r ∈ G)
    (ha : a ∈ O) (ht : IsTip O w (At H r) a) (hβ : β ∈ O) (hk : k ∈ w)
    (h : OnLev w (fun b a β k n ↦ tup b a β k n ∈ Q) a β k) : OnLev w (At H r) a β k := by
  obtain ⟨s, hs, h⟩ := (onLev_eval hQ).1 h
  obtain ⟨t, -, htr, hts⟩ := hG.directed hr hs
  obtain ⟨n, hn, h⟩ := onLev_mono hN hts ha hβ hk h
  exact ⟨n, hn, ((hN r htr.mem_right).2.2 t htr.mem_left htr).2 a ha ht β hβ k hk n hn h⟩

theorem coh_eval (hG : IsGeneric P G) (hN : NameOK w P.P P.le O H)
    (hQ : ∀ t, t ∈ Q ↔ ∃ r ∈ G, ZFSet.pair r t ∈ H) :
    Coh O w fun b a β k n ↦ tup b a β k n ∈ Q := by
  have up : ∀ {r s b a β k n}, P.Le s r → b ∈ O → a ∈ O → β ∈ O → k ∈ w → n ∈ w →
      At H r b a β k n → At H s b a β k n := fun hs hb ha hβ hk hn h ↦
    ((hN _ hs.mem_right).2.2 _ hs.mem_left hs).1 _ hb _ ha _ hβ _ hk _ hn h
  intro b hb a ha β hβ k hk n hn h
  obtain ⟨r, hr, h⟩ := (hQ _).1 h
  obtain ⟨h₁, h₂, h₃, -, -⟩ := (hN r (hG.subset hr)).1 b hb a ha β hβ k hk n hn h
  refine ⟨h₁, (onLev_eval hQ).2 ⟨r, hr, h₂⟩, (hQ _).2 ⟨r, hr, h₃⟩, fun b' hb' h' ↦ ?_,
    fun c hc m hm ↦ ?_⟩
  · obtain ⟨s, hs, h'⟩ := (hQ _).1 h'
    obtain ⟨t, ht, htr, hts⟩ := hG.directed hr hs
    exact ((hN t (hG.subset ht)).1 b hb a ha β hβ k hk n hn (up htr hb ha hβ hk hn h)).2.2.2.1
      b' hb' (up hts hb' ha hβ hk hn h')
  · constructor
    · intro h'
      obtain ⟨s, hs, h'⟩ := (hQ _).1 h'
      obtain ⟨t, ht, htr, hts⟩ := hG.directed hr hs
      have := ((((hN t (hG.subset ht)).1 b hb a ha β hβ k hk n hn
        (up htr hb ha hβ hk hn h)).2.2.2.2) c hc m hm).1 (up hts hc hb hβ hk hm h')
      exact ⟨(hQ _).2 ⟨t, ht, this.1⟩, this.2⟩
    · rintro ⟨h', hmn⟩
      obtain ⟨s, hs, h'⟩ := (hQ _).1 h'
      obtain ⟨t, ht, htr, hts⟩ := hG.directed hr hs
      exact (hQ _).2 ⟨t, ht, ((((hN t (hG.subset ht)).1 b hb a ha β hβ k hk n hn
        (up htr hb ha hβ hk hn h)).2.2.2.2) c hc m hm).2 ⟨up hts hc ha hβ hk hm h', hmn⟩⟩

theorem lad_eval (hG : IsGeneric P G) (hN : NameOK w P.P P.le O H)
    (hQ : ∀ t, t ∈ Q ↔ ∃ r ∈ G, ZFSet.pair r t ∈ H) :
    Lad O w fun b a β k n ↦ tup b a β k n ∈ Q := by
  constructor
  · intro a ha β hβ k hk β' hβ' h h'
    obtain ⟨r, hr, h⟩ := (onLev_eval hQ).1 h
    obtain ⟨s, hs, h'⟩ := (onLev_eval hQ).1 h'
    obtain ⟨t, ht, htr, hts⟩ := hG.directed hr hs
    exact (hN t (hG.subset ht)).2.1.1 a ha β hβ k hk β' hβ' (onLev_mono hN htr ha hβ hk h)
      (onLev_mono hN hts ha hβ' hk h')
  · intro a ha h l hl
    obtain ⟨r, hr, h⟩ := (isTip_eval hQ).1 h
    obtain ⟨β, hβ, k, hk, hlk, h⟩ := (hN r (hG.subset hr)).2.1.2 a ha h l hl
    exact ⟨β, hβ, k, hk, hlk, (onLev_eval hQ).2 ⟨r, hr, h⟩⟩

theorem selects_eval (hG : IsGeneric P G) (hN : NameOK w P.P P.le O H) (hw : w ∈ M.carrier)
    (hw₀ : ∃ l, l ∈ w)
    (hO : O ∈ M.carrier) (hH : H ∈ M.carrier)
    (hQ : ∀ t, t ∈ Q ↔ ∃ r ∈ G, ZFSet.pair r t ∈ H)
    (hF : ∀ S ∈ M.carrier, Down P.P P.le O S → ∃ F ∈ M.carrier, NameSel w P.P P.le O H S F) :
    ∀ S ∈ (M.extend P hG).carrier, ∃ F ∈ (M.extend P hG).carrier, Selects O w Q S F := by
  have : TransitiveModel M.carrier := M.model
  intro S hS
  obtain ⟨W, hW, hdown, hWS⟩ := exists_down hG hO hS
  obtain ⟨F, hFM, hF₁, hF₂⟩ := hF W hW fun r _ s _ hs a _ h ↦ hdown r s a hs h
  obtain ⟨V, hV, hVF⟩ := exists_proj hG hFM
  refine ⟨V, hV, ?_, fun a ha ↦ ?_⟩
  · intro β hβ k hk b hb b' hb' h h'
    obtain ⟨r, hr, h⟩ := (hVF _).1 h
    obtain ⟨s, hs, h'⟩ := (hVF _).1 h'
    obtain ⟨t, ht, htr, hts⟩ := hG.directed hr hs
    have h₁ := (hF₁ r (hG.subset hr) β hβ k hk b hb h).1 t (hG.subset ht) htr
    have h₂ := (hF₁ s (hG.subset hs) β hβ k hk b' hb' h').1 t (hG.subset ht) hts
    exact (hF₁ t (hG.subset ht) β hβ k hk b hb h₁).2 b' hb' h₂
  by_cases hta : IsTip O w (fun b a β k n ↦ tup b a β k n ∈ Q) a
  swap
  · obtain ⟨l, hl⟩ := hw₀
    exact ⟨l, hl, fun β hβ k hk _ h ↦ (hta ⟨β, hβ, k, hk, h⟩).elim⟩
  obtain ⟨r₀, hr₀, ht₀⟩ := (isTip_eval hQ).1 hta
  have hd : Definable1 M.carrier fun r ↦ Correct w P.P P.le O H W F r a :=
    definable1_of_pure (P := fun ρ ↦
        Correct (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 0) (ρ 8))
      (correct_def 1 2 3 4 5 6 7 0 8)
      (cons_mem hw (cons_mem P.P_mem (cons_mem P.le_mem (cons_mem hO (cons_mem hH
        (cons_mem hW (cons_mem hFM (cons_mem (trans hO ha) fun _ ↦ empty_mem _))))))))
  obtain ⟨r, hr, hc, hrr⟩ := hG.meets_definable_denseBelow hr₀ hd
    fun q hq _ ↦ hF₂ a ha q hq
  have ht := isTip_mono hN hrr ha ht₀
  obtain ⟨l, hl, ⟨hS₁, h⟩ | ⟨hS₁, h⟩⟩ := hc ht
  · refine ⟨l, hl, fun β hβ k hk hlk hi ↦ ⟨fun _ ↦ ?_, fun hn ↦
      (hn ((hWS a ha).2 ⟨r, hr, hS₁⟩)).elim⟩⟩
    obtain ⟨b, hb, h₁, h₂, n, hn, h₃⟩ := h β hβ k hk hlk (onLev_complete hG hN hQ hr ha ht hβ hk hi)
    exact ⟨b, hb, (hWS b hb).2 ⟨r, hr, h₁⟩, (hVF _).2 ⟨r, hr, h₂⟩, n, hn, (hQ _).2 ⟨r, hr, h₃⟩⟩
  · refine ⟨l, hl, fun β hβ k hk hlk hi ↦ ⟨fun haS ↦ ?_, fun _ b hb hf ↦ ?_⟩⟩
    · obtain ⟨s, hs, h'⟩ := (hWS a ha).1 haS
      obtain ⟨t, ht, htr, hts⟩ := hG.directed hr hs
      exact (hS₁ t (hG.subset ht) htr (hdown s t a hts h')).elim
    · obtain ⟨s, hs, h'⟩ := (hVF _).1 hf
      obtain ⟨t, htG, htr, hts⟩ := hG.directed hr hs
      exact h β hβ k hk hlk (onLev_complete hG hN hQ hr ha ht hβ hk hi) b hb t (hG.subset htG)
        htr ((hF₁ s (hG.subset hs) β hβ k hk b hb h').1 t (hG.subset htG) hts)

theorem unbounded_eval (hG : IsGeneric P G) (hN : NameOK w P.P P.le O H) (hw : w ∈ M.carrier)
    (hO : O ∈ M.carrier) (hH : H ∈ M.carrier)
    (hQ : ∀ t, t ∈ Q ↔ ∃ r ∈ G, ZFSet.pair r t ∈ H)
    (hC : ∀ g ∈ M.carrier, DownLev w P.P P.le O g → ∀ p ∈ P.P, ∃ q ∈ P.P, ZFSet.pair q p ∈ P.le ∧
      ∃ a ∈ O, Catches w P.P P.le O H g q a) :
    ∀ g ∈ (M.extend P hG).carrier, Unbounded O w Q g := by
  have : TransitiveModel M.carrier := M.model
  intro g hg hch
  have hA : ZFSet.prod O (ZFSet.prod O w) ∈ M.carrier := prod_mem hO (prod_mem hO hw)
  obtain ⟨W, hW, hdown, hWg⟩ := exists_down hG hA hg
  have hd : Definable1 M.carrier fun q ↦ ∃ a ∈ O, Catches w P.P P.le O H W q a :=
    definable1_of_pure (P := fun ρ ↦ ∃ a ∈ ρ 4,
        Catches (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 0) a)
      (PureDelta0.bex 4 (catches_def 2 3 4 5 6 7 1 0))
      (cons_mem hw (cons_mem P.P_mem (cons_mem P.le_mem (cons_mem hO (cons_mem hH
        (cons_mem hW fun _ ↦ empty_mem _))))))
  obtain ⟨q, hq, ⟨a, ha, ht, hc⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd
    fun p hp _ ↦ hC W hW (fun r _ s _ hs a _ β _ k _ h ↦ hdown r s _ hs h) p hp
  obtain ⟨β, hβ, k, hk, hgk, hi⟩ := hch a ha ((isTip_eval hQ).2 ⟨q, hq, ht⟩)
  have hmem : ∀ b ∈ O, trip b β k ∈ ZFSet.prod O (ZFSet.prod O w) := fun b hb ↦
    ZFSet.pair_mem_prod.2 ⟨hb, ZFSet.pair_mem_prod.2 ⟨hβ, hk⟩⟩
  refine ⟨β, hβ, k, hk, fun μ hμ ↦ ?_⟩
  rcases hc β hβ k hk (onLev_complete hG hN hQ hq ha ht hβ hk hi) with h | h
  · obtain ⟨r, hr, h'⟩ := (hWg _ (hmem a ha)).1 hgk
    obtain ⟨t, ht, htq, htr⟩ := hG.directed hq hr
    exact (h t (hG.subset ht) htq (hdown r t _ htr h')).elim
  · have hd' : Definable1 M.carrier fun s ↦ ∃ b ∈ O, μ ∈ b ∧ ZFSet.pair s (trip b β k) ∈ W :=
      definable1_of_pure (P := fun ρ ↦ ∃ b ∈ ρ 1, ρ 2 ∈ b ∧
          ZFSet.pair (ρ 0) (trip b (ρ 3) (ρ 4)) ∈ ρ 5)
        (PureDelta0.bex 1 ((PureDelta0.mem 3 0).and (at_trip 1 0 4 5 6)))
        (cons_mem hO (cons_mem (trans hO hμ) (cons_mem (trans hO hβ) (cons_mem (trans hw hk)
          (cons_mem hW fun _ ↦ empty_mem _)))))
    obtain ⟨s, hs, ⟨b, hb, hμb, hsb⟩, -⟩ := hG.meets_definable_denseBelow hq hd'
      fun r hr hrq ↦ h μ hμ r hr hrq
    exact ⟨b, hb, hμb, (hWg _ (hmem b hb)).2 ⟨s, hs, hsb⟩⟩

end Main

/-- A model of the forcing statement for given sets has a larger model with the ladder principle
for the same index set. -/
theorem exists_ladder_extension (M : CTM.{0}) {w P L o O H : ZFSet.{0}}
    (hw : w ∈ M.carrier) (hwo : w = ZFSet.omega) (hP : P ∈ M.carrier)
    (hL : L ∈ M.carrier) (ho : o ∈ M.carrier) (hO : O ∈ M.carrier) (hH : H ∈ M.carrier)
    (hM : ForcingAt M.carrier w P L o O H) :
    ∃ N : CTM.{0}, M.carrier ⊆ N.carrier ∧ ∃ Q ∈ N.carrier, LadderAt N.carrier w O Q := by
  have : TransitiveModel M.carrier := M.model
  obtain ⟨⟨ho', hsub, hrefl, htrans, htop⟩, hN, hF, hC⟩ := hM
  have hsub' : L ⊆ ZFSet.prod P P := fun z hz ↦ by
    obtain ⟨p, hp, q, hq, rfl⟩ := hsub z hz
    exact ZFSet.pair_mem_prod.2 ⟨hp, hq⟩
  let F : ForcingPoset M.carrier := ⟨P, L, o, hP, hL, ho, ho', hsub', hrefl, fun p q r h h' ↦
    htrans p (ZFSet.pair_mem_prod.1 (hsub' h)).1 q (ZFSet.pair_mem_prod.1 (hsub' h)).2 r
      (ZFSet.pair_mem_prod.1 (hsub' h')).2 h h', htop⟩
  obtain ⟨G, hG, -⟩ := exists_generic M F ho'
  have hs : M.carrier ⊆ (M.extend F hG).carrier := subset_genericExtension F hG.one_mem
  obtain ⟨Q, hQN, hQ⟩ := exists_proj hG hH
  have hw₀ : ∃ l, l ∈ w := ⟨∅, hwo ▸ ZFSet.omega_zero⟩
  exact ⟨M.extend F hG, hs, Q, hQN, coh_eval hG hN hQ, lad_eval hG hN hQ,
    selects_eval hG hN hw hw₀ hO hH hQ hF, unbounded_eval hG hN hw hO hH hQ hC⟩

/-- Models of the forcing statement have generic extensions satisfying the ladder principle. -/
theorem exists_ladder_model (M : CTM.{0}) (hM : ForcingIn M.carrier) :
    ∃ N : CTM.{0}, LadderIn N.carrier := by
  obtain ⟨w, hw, hwo, P, hP, L, hL, o, ho, O, hO, H, hH, h⟩ := hM
  obtain ⟨N, hs, Q, hQ, hN⟩ := exists_ladder_extension M hw hwo hP hL ho hO hH h
  exact ⟨N, w, hs hw, hwo, O, hs hO, Q, hQ, hN⟩

end TopologyByExample.LadderCones
