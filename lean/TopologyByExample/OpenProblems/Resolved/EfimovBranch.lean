/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.EfimovStep

/-!
# A strategy for coherent sequences of simple extensions

Dow and Shelah (*An Efimov space from Martin's Axiom*) describe the construction of coherent
sequences as a game, in which one player proposes a cut at each stage and the other player chooses
the side of the cut in which the point at infinity stays. Here a branch `t : Ω → Bool` records the
choices of the second player, and `play h t` is the resulting sequence when the cuts are proposed by
the recursion below. The cut at a stage only depends on the choices made at earlier stages.

The function `h` lists the sequences that are to be split. As long as there is a sequence converging
to the point at infinity, the proposed cut splits one, and it splits `h α` if this set converges at
stage `α`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.CoherentEfimov

variable {Ω : Type*} [LinearOrder Ω]

section Congr

variable {p q : Ω → Stage Ω} {α β σ : Ω} {A S U : Set Ω}

theorem e_congr (h : p β = q β) : e p β = e q β := by simp only [e, h]

theorem Respects.of_agree (h : ∀ γ ≤ β, p γ = q γ) (hp : Respects p A β) : Respects q A β := by
  obtain ⟨F, hF, hFA⟩ := hp
  refine ⟨F, hF, fun x hx hxF ↦ hFA x (by rwa [e_congr (h β le_rfl)]) fun γ hγ ↦ ?_⟩
  rw [e_congr (h γ (hF γ hγ).le)]
  exact hxF γ hγ

theorem Bdd.of_agree (h : ∀ γ < α, p γ = q γ) (hp : Bdd p α A) : Bdd q α A := by
  obtain ⟨F, hF, hFA⟩ := hp
  refine ⟨F, hF, fun x hx ↦ ?_⟩
  obtain ⟨γ, hγ, hxγ⟩ := hFA x hx
  exact ⟨γ, hγ, by rwa [← e_congr (h γ (hF γ hγ))]⟩

theorem exists_cover_of_agree (h : ∀ γ < α, p γ = q γ)
    (hp : ∃ C : Set Ω, C.Countable ∧ (∀ β ∈ C, β < α) ∧ ∀ x ∈ A, ∃ β ∈ C, x ∈ e p β) :
    ∃ C : Set Ω, C.Countable ∧ (∀ β ∈ C, β < α) ∧ ∀ x ∈ A, ∃ β ∈ C, x ∈ e q β := by
  obtain ⟨C, hC, hCα, hCx⟩ := hp
  refine ⟨C, hC, hCα, fun x hx ↦ ?_⟩
  obtain ⟨γ, hγ, hxγ⟩ := hCx x hx
  exact ⟨γ, hγ, by rwa [← e_congr (h γ (hCα γ hγ))]⟩

theorem Sig.of_agree (h : ∀ γ < σ, p γ = q γ) (hp : Sig p σ) : Sig q σ :=
  exists_cover_of_agree (A := Iio σ) h hp

theorem InC.of_agree (h : ∀ γ < α, p γ = q γ) (hp : InC p α σ) : InC q α σ :=
  ⟨hp.1.of_agree fun γ hγ ↦ h γ (hγ.trans_le hp.2.1), hp.2.1, fun δ h1 h2 h3 ↦ by
    rw [← h δ h2] at h3 ⊢
    exact hp.2.2 δ h1 h2 h3⟩

theorem Conv.of_agree (h : ∀ γ < α, p γ = q γ) (hp : Conv p α S) : Conv q α S :=
  ⟨hp.countable, hp.infinite, hp.lt, fun β hβ ↦ by rw [← e_congr (h β hβ)]; exact hp.finite β hβ⟩

theorem Same.of_agree {x y : Ω} (h : ∀ γ < σ, p γ = q γ) (hn : (p σ).num = (q σ).num)
    (hp : Same p σ x y) : Same q σ x y :=
  ⟨hp.1, hp.2.1, fun σ' h1 h2 ↦ hp.2.2.1 σ' (h1.of_agree fun γ hγ ↦ (h γ hγ).symm) h2,
    hn ▸ hp.2.2.2⟩

theorem Nice.of_agree {D D' : Set Ω} (h : ∀ γ < α, p γ = q γ) (hg : ∀ γ < α, Good q γ)
    (hD : ∀ σ ∈ D', σ ∈ D ∧ σ < α) (hp : Nice p α D A) : Nice q α D' A where
  bdd := hp.bdd.of_agree h
  resp β := by
    rcases lt_or_ge β α with hβ | hβ
    · exact (hp.resp β).of_agree fun γ hγ ↦ h γ (hγ.trans_lt hβ)
    · exact (hp.bdd.of_agree h).respects hg hβ
  sat σ hσ x y hxy := hp.sat σ (hD σ hσ).1 x y (hxy.of_agree
    (fun γ hγ ↦ (h γ (hγ.trans (hD σ hσ).2)).symm) (by rw [h σ (hD σ hσ).2]))

theorem Num.of_agree (h : ∀ γ < α, p γ = q γ) (hn : (p α).num = (q α).num)
    (hg : ∀ γ < α, Good q γ) (hp : Num p α) : Num q α := fun m ↦ by
  have hD : ∀ σ ∈ {ρ | InC q α ρ ∧ ρ < α}, σ ∈ {ρ | InC p α ρ ∧ ρ < α} ∧ σ < α := fun σ hσ ↦
    ⟨⟨hσ.1.of_agree fun γ hγ ↦ (h γ hγ).symm, hσ.2⟩, hσ.2⟩
  have h1 := (hp m).of_agree h hg hD
  rwa [part, hn] at h1

theorem IsCut.of_agree {τ : Ω} (h : ∀ γ < α, p γ = q γ) (hn : (p α).num = (q α).num)
    (hp : IsCut p α U τ) : IsCut q α U τ where
  sub := hp.sub
  resp β hβ := (hp.resp β hβ).of_agree fun γ hγ ↦ h γ (hγ.trans_lt hβ)
  cover := exists_cover_of_agree h hp.cover
  level_mem := hp.level_mem.of_agree h
  level σ hσ := hp.level σ (hσ.of_agree fun γ hγ ↦ (h γ hγ).symm)
  sat σ hσ x y hxy := hp.sat σ (InC.of_agree (fun γ hγ ↦ (h γ hγ).symm) hσ) x y
    (hxy.of_agree (fun γ hγ ↦ (h γ (hγ.trans_le hσ.2.1)).symm) (by
      rcases hσ.2.1.eq_or_lt with rfl | hlt
      · exact hn.symm
      · rw [h σ hlt]))

theorem Good.of_isCut (hn : Sig p α → Num p α) (h : IsCut p α (p α).cut (p α).level) :
    Good p α where
  num := hn
  sub := h.sub
  resp := h.resp
  cover := h.cover
  level_mem := h.level_mem
  level := h.level
  sat := h.sat

theorem Good.isCut (h : Good p α) : IsCut p α (p α).cut (p α).level :=
  ⟨h.sub, h.resp, h.cover, h.level_mem, h.level, h.sat⟩

theorem good_of_agree [WellFoundedLT Ω] (h : ∀ γ < α, p γ = q γ) (hg : ∀ γ < α, Good p γ) :
    ∀ γ < α, Good q γ := by
  intro γ
  induction γ using WellFoundedLT.induction with
  | ind γ ih =>
  intro hγ
  have h1 : ∀ δ < γ, p δ = q δ := fun δ hδ ↦ h δ (hδ.trans hγ)
  have h2 : p γ = q γ := h γ hγ
  refine Good.of_isCut (fun hs ↦ ((hg γ hγ).num (hs.of_agree fun δ hδ ↦ (h1 δ hδ).symm)).of_agree
    h1 (by rw [h2]) fun δ hδ ↦ ih δ hδ (hδ.trans hγ)) ?_
  rw [← h2]
  exact (hg γ hγ).isCut.of_agree h1 (by rw [h2])

end Congr

/-- The set `U` splits a convergent sequence, namely `h α` if this one converges. -/
@[expose] def Splits (h : Ω → Set Ω) (p : Ω → Stage Ω) (α : Ω) (U : Set Ω) : Prop :=
  ∃ S, Conv p α S ∧ (Conv p α (h α) → S = h α) ∧ (S ∩ U).Infinite ∧ (S \ U).Infinite

/-- A trivial stage. -/
@[expose] def trivialStage (β : Ω) : Stage Ω := ⟨false, ∅, β, fun _ ↦ 0⟩

/-- The sequence `p` followed by trivial stages from `α` on. -/
@[expose] def trunc (p : Ω → Stage Ω) (α β : Ω) : Stage Ω :=
  open Classical in if β < α then p β else trivialStage β

/-- The partition proposed at stage `α`. -/
@[expose] noncomputable def nextNum (p : Ω → Stage Ω) (α : Ω) : Ω → ℕ :=
  open Classical in
  if h : ∃ f : Ω → ℕ, ∀ m, Nice p α {ρ | InC p α ρ ∧ ρ < α} {x | x < α ∧ f x = m} then h.choose
  else fun _ ↦ 0

/-- The sequence `p` followed by a stage with the partition proposed at stage `α`. -/
@[expose] noncomputable def withNum (p : Ω → Stage Ω) (α β : Ω) : Stage Ω :=
  open Classical in if β < α then p β else ⟨false, ∅, β, nextNum (trunc p α) α⟩

/-- The cut and the bound proposed at stage `α`. -/
@[expose] noncomputable def nextCut (h : Ω → Set Ω) (p : Ω → Stage Ω) (α : Ω) : Set Ω × Ω :=
  open Classical in
  if H : ∃ c : Set Ω × Ω, IsCut (withNum p α) α c.1 c.2 ∧ Splits h (withNum p α) α c.1 then
    H.choose
  else (∅, α)

variable [WellFoundedLT Ω]

/-- The coherent sequence obtained from the branch `t`. -/
noncomputable def play (h : Ω → Set Ω) (t : Ω → Bool) : Ω → Stage Ω :=
  wellFounded_lt.fix fun α ih ↦
    let p : Ω → Stage Ω := fun β ↦ open Classical in if hβ : β < α then ih β hβ else trivialStage β
    ⟨t α, (nextCut h p α).1, (nextCut h p α).2, nextNum (trunc p α) α⟩

variable {h : Ω → Set Ω} {t s : Ω → Bool} {α β γ : Ω}

theorem play_eq (h : Ω → Set Ω) (t : Ω → Bool) (α : Ω) :
    play h t α = ⟨t α, (nextCut h (trunc (play h t) α) α).1, (nextCut h (trunc (play h t) α) α).2,
      nextNum (trunc (trunc (play h t) α) α) α⟩ := by
  have h1 := wellFounded_lt.fix_eq (fun (α : Ω) (ih : ∀ β, β < α → Stage Ω) ↦
    let p : Ω → Stage Ω := fun β ↦ open Classical in if hβ : β < α then ih β hβ else trivialStage β
    (⟨t α, (nextCut h p α).1, (nextCut h p α).2, nextNum (trunc p α) α⟩ : Stage Ω)) α
  exact h1

theorem play_side (h : Ω → Set Ω) (t : Ω → Bool) (α : Ω) : (play h t α).side = t α := by
  rw [play_eq]

omit [WellFoundedLT Ω] in
theorem trunc_of_lt {p : Ω → Stage Ω} (hβ : β < α) : trunc p α β = p β := by simp [trunc, hβ]

omit [WellFoundedLT Ω] in
theorem trunc_trunc (p : Ω → Stage Ω) (α : Ω) : trunc (trunc p α) α = trunc p α := by
  ext1 β
  by_cases hβ : β < α <;> simp [trunc, hβ]

omit [WellFoundedLT Ω] in
theorem withNum_trunc (p : Ω → Stage Ω) (α : Ω) : withNum (trunc p α) α = withNum p α := by
  ext1 β
  by_cases hβ : β < α
  · simp [withNum, hβ, trunc]
  · simp [withNum, hβ, trunc_trunc]

omit [WellFoundedLT Ω] in
theorem nextCut_trunc (h : Ω → Set Ω) (p : Ω → Stage Ω) (α : Ω) :
    nextCut h (trunc p α) α = nextCut h p α := by
  unfold nextCut
  rw [withNum_trunc]

/-- The sequence below `α` only depends on the branch below `α`. -/
theorem play_congr (hst : ∀ β < α, s β = t β) : ∀ β < α, play h s β = play h t β := by
  intro β
  induction β using WellFoundedLT.induction with
  | ind β ih =>
  intro hβ
  have h1 : trunc (play h s) β = trunc (play h t) β := by
    ext1 γ
    by_cases hγ : γ < β
    · rw [trunc_of_lt hγ, trunc_of_lt hγ, ih γ hγ (hγ.trans hβ)]
    · simp [trunc, hγ]
  rw [play_eq h s, play_eq h t, h1, hst β hβ]

/-- The cut at `α` only depends on the branch below `α`. -/
theorem play_cut_congr (hst : ∀ β < α, s β = t β) :
    (play h s α).cut = (play h t α).cut := by
  have h1 : trunc (play h s) α = trunc (play h t) α := by
    ext1 γ
    by_cases hγ : γ < α
    · rw [trunc_of_lt hγ, trunc_of_lt hγ, play_congr hst γ hγ]
    · simp [trunc, hγ]
  rw [play_eq h s, play_eq h t, h1]

/-- At every stage up to `α` with infinitely many earlier points, some sequence converges to the
point at infinity. -/
@[expose] def Live (h : Ω → Set Ω) (t : Ω → Bool) (α : Ω) : Prop :=
  ∀ γ ≤ α, (Iio γ).Infinite → ∃ S, Conv (play h t) γ S

theorem Live.mono (hα : Live h t α) (hβ : β ≤ α) : Live h t β :=
  fun γ hγ ↦ hα γ (hγ.trans hβ)

theorem Live.congr (hst : ∀ β < α, s β = t β) (hα : Live h s α) : Live h t α := by
  intro γ hγ hinf
  obtain ⟨S, hS⟩ := hα γ hγ hinf
  exact ⟨S, hS.of_agree (play_congr fun β hβ ↦ hst β (hβ.trans_le hγ))⟩

/-- Every family of functions indexed by an initial segment of `Ω` is eventually bounded. -/
@[expose] def Bounding (Ω : Type*) [LinearOrder Ω] : Prop :=
  ∀ (α : Ω) (F : Iio α → ℕ → ℕ), ∃ g : ℕ → ℕ, ∀ β, ∀ᶠ n in atTop, F β n ≤ g n

omit [WellFoundedLT Ω] in
theorem Conv.mono {p : Ω → Stage Ω} {S T : Set Ω} (hS : Conv p α S) (hT : T ⊆ S)
    (hinf : T.Infinite) : Conv p α T :=
  ⟨hS.countable.mono hT, hinf, fun x hx ↦ hS.lt x (hT hx),
    fun β hβ ↦ (hS.finite β hβ).subset (inter_subset_inter_left _ hT)⟩

/-- At live stages the choices satisfy the requirements, and a convergent sequence is split. -/
theorem Live.good_and_splits (hb : Bounding Ω) (hα : Live h t α) :
    Good (play h t) α ∧ ((Iio α).Infinite → Splits h (play h t) α (play h t α).cut) := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
  have hg : ∀ γ < α, Good (play h t) γ := fun γ hγ ↦ (ih γ hγ (hα.mono hγ.le)).1
  let p := play h t
  let p' := withNum p α
  have hagree : ∀ γ < α, p' γ = p γ := fun γ hγ ↦ by simp [p', withNum, hγ]
  have hagree' : ∀ γ < α, trunc p α γ = p γ := fun γ hγ ↦ trunc_of_lt hγ
  have hg' : ∀ γ < α, Good p' γ := good_of_agree (fun γ hγ ↦ (hagree γ hγ).symm) hg
  have hgt : ∀ γ < α, Good (trunc p α) γ := good_of_agree (fun γ hγ ↦ (hagree' γ hγ).symm) hg
  have hnum : (p α).num = (p' α).num := by
    simp only [p, p']
    rw [play_eq]
    simp [withNum, trunc_trunc]
  have hn' : Sig p' α → Num p' α := by
    intro hs
    have h1 : ∃ f : Ω → ℕ, ∀ m, Nice (trunc p α) α {ρ | InC (trunc p α) α ρ ∧ ρ < α}
        {x | x < α ∧ f x = m} :=
      exists_num hgt (hs.of_agree fun γ hγ ↦ (hagree γ hγ).trans (hagree' γ hγ).symm)
    have h2 : (p' α).num = h1.choose := by simp only [p', withNum, lt_irrefl, ite_false, nextNum,
      dite_eq_left h1]
    intro m
    have hD : ∀ σ ∈ {ρ | InC p' α ρ ∧ ρ < α},
        σ ∈ {ρ | InC (trunc p α) α ρ ∧ ρ < α} ∧ σ < α := fun σ hσ ↦
      ⟨⟨hσ.1.of_agree fun γ hγ ↦ (hagree γ hγ).trans (hagree' γ hγ).symm, hσ.2⟩, hσ.2⟩
    have h3 := (h1.choose_spec m).of_agree
      (fun γ hγ ↦ (hagree' γ hγ).trans (hagree γ hγ).symm) hg' hD
    rwa [part, h2]
  have hcut : ((p α).cut, (p α).level) = nextCut h p α := by
    simp only [p]
    rw [play_eq, nextCut_trunc]
  by_cases hinf : (Iio α).Infinite
  · have hex : ∃ c : Set Ω × Ω, IsCut p' α c.1 c.2 ∧ Splits h p' α c.1 := by
      obtain ⟨S₀, hS₀⟩ := hα α le_rfl hinf
      have hS₀ := hS₀.of_agree fun γ hγ ↦ (hagree γ hγ).symm
      obtain ⟨S, hS, hSh⟩ : ∃ S, Conv p' α S ∧ (Conv p' α (h α) → S = h α) := by
        by_cases hc : Conv p' α (h α)
        · exact ⟨h α, hc, fun _ ↦ rfl⟩
        · exact ⟨S₀, hS₀, fun h' ↦ absurd h' hc⟩
      obtain ⟨U, τ, hU, h1, h2⟩ := exists_isCut hg' hn' hS (hb α)
      exact ⟨(U, τ), hU, S, hS, hSh, h1, h2⟩
    have hspec := hex.choose_spec
    have hcut' : ((p α).cut, (p α).level) = hex.choose := by
      rw [hcut]
      exact dite_eq_left hex
    rw [← hcut'] at hspec
    refine ⟨Good.of_isCut (fun hs ↦ (hn' (hs.of_agree fun γ hγ ↦ (hagree γ hγ).symm)).of_agree
      hagree hnum.symm hg) (hspec.1.of_agree hagree hnum.symm), fun _ ↦ ?_⟩
    obtain ⟨S, hS, hSh, h1, h2⟩ := hspec.2
    exact ⟨S, hS.of_agree hagree, fun hc ↦ hSh (hc.of_agree fun γ hγ ↦ (hagree γ hγ).symm),
      h1, h2⟩
  · have hex : ¬ ∃ c : Set Ω × Ω, IsCut p' α c.1 c.2 ∧ Splits h p' α c.1 := by
      rintro ⟨c, -, S, hS, -⟩
      exact hinf (hS.infinite.mono hS.lt)
    have hcut' : ((p α).cut, (p α).level) = (∅, α) := by
      rw [hcut]
      exact dite_eq_right hex
    have hsig : Sig p' α := ⟨Iio α, (not_infinite.mp hinf).countable, fun _ hβ ↦ hβ,
      fun x hx ↦ ⟨x, hx, self_mem_e p' x⟩⟩
    refine ⟨Good.of_isCut (fun hs ↦ (hn' (hs.of_agree fun γ hγ ↦ (hagree γ hγ).symm)).of_agree
      hagree hnum.symm hg) ?_, fun h' ↦ absurd h' hinf⟩
    rw [show (play h t α).cut = ∅ from congrArg Prod.fst hcut',
      show (play h t α).level = α from congrArg Prod.snd hcut']
    exact (IsCut.empty hsig).of_agree hagree hnum.symm

end TopologyByExample.OpenProblems.Resolved.CoherentEfimov
