/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LadderCones.Raise
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Tactic.Ring

/-!
# Finite systems of conditions

A finite set `K` of coordinates has `2 ^ K` patterns, which guess whether a future tip belongs to
the sets named by the coordinates in `K`. A system assigns a condition to each pattern, such that
the value of a coordinate only depends on the pattern at and below it. One step of the
construction picks a fresh level and a word on it, and extends the system such that every
coordinate in `K` selects either a representative whose word is an initial segment of the word, or
no representative, according to the pattern. In the first case a representative may fail to exist.
Then no extension of the word below a certain length can belong to a tip in the named set.
The word stays short because each question halves the remaining length.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.LadderCones

variable {Ω : Type} [Long Ω]

omit [Long Ω] in
theorem Raw.ext' {J : Type} {r s : Raw Ω J} (h₁ : r.ht = s.ht) (h₂ : r.fr = s.fr)
    (h₃ : ∀ c, r.val c = s.val c) : r = s := by
  cases r; cases s
  simp only [Raw.mk.injEq]
  exact ⟨h₁, h₂, funext h₃⟩

theorem res_mono {J : Type} {r s : Raw Ω J} (h : r ≤ s) (Y : Set J) : r.res Y ≤ s.res Y := by
  refine le_def.2 ⟨(le_def.1 h).1, fun c ↦ ?_⟩
  by_cases hc : c ∈ Y
  · rw [res_val_mem hc, res_val_mem hc]; exact (le_def.1 h).2 c
  · rw [res_val_notMem hc, res_val_notMem hc]; exact .refl _

/-- Two patterns agree at and below a coordinate. -/
def Agree (K : Finset (Crd Ω)) (d : Crd Ω) (s s' : Crd Ω → Bool) : Prop :=
  ∀ c ∈ K, c ∈ cl d → s c = s' c

/-- A coherent system of conditions with a common frame. -/
structure Sys (K : Finset (Crd Ω)) where
  /-- The condition of each pattern. -/
  r : (Crd Ω → Bool) → Raw Ω (Crd Ω)
  /-- The common height. -/
  ht : Ω
  /-- The common frame. -/
  fr : Frame Ω
  /-- All conditions are valid. -/
  cond : ∀ s, Cond (r s)
  /-- The height is common. -/
  ht_eq : ∀ s, (r s).ht = ht
  /-- The frame is common. -/
  fr_eq : ∀ s, (r s).fr = fr
  /-- Coherence. -/
  coh : ∀ s s' d, Agree K d s s' → (r s).val d = (r s').val d

variable {K : Finset (Crd Ω)}

theorem Sys.eq_of_agree (S : Sys K) {s s' : Crd Ω → Bool} (h : ∀ c ∈ K, s c = s' c) :
    S.r s = S.r s' :=
  Raw.ext' ((S.ht_eq s).trans (S.ht_eq s').symm) ((S.fr_eq s).trans (S.fr_eq s').symm)
    fun d ↦ S.coh s s' d fun c hc _ ↦ h c hc

omit [Long Ω] in
theorem Agree.down {d e : Crd Ω} {s s' : Crd Ω → Bool} (h : Agree K d s s') (he : e ∈ cl d) :
    Agree K e s s' := fun c hc hce ↦ h c hc (cl_subset_cl he hce)

/-- Extend a system by extending one of its conditions. -/
theorem Sys.extend (S : Sys K) (s₀ : Crd Ω → Bool) {q : Raw Ω (Crd Ω)} (hq : Cond q)
    (hle : q ≤ S.r s₀) : ∃ S' : Sys K, S'.r s₀ = q ∧ (∀ s, S'.r s ≤ S.r s) ∧
      ∀ s d, (Agree K d s s₀ ∧ (S'.r s).val d = q.val d) ∨ (S'.r s).val d = (S.r s).val d := by
  let Y := fun s ↦ {d | Agree K d s s₀}
  have hY : ∀ s, Closed (Y s) := fun s d hd e he ↦ Agree.down hd (Or.inr he)
  have hres : ∀ s, q ≤ (S.r s).res (Y s) := by
    intro s
    refine le_def.2 ⟨?_, fun d ↦ ?_⟩
    · have := (le_def.1 hle).1
      simp only [FrameLe, S.ht_eq, S.fr_eq] at this
      simpa only [FrameLe, Raw.res, S.ht_eq, S.fr_eq] using this
    · by_cases hd : d ∈ Y s
      · rw [res_val_mem hd, S.coh s s₀ d hd]
        exact (le_def.1 hle).2 d
      · rw [res_val_notMem hd]; exact .none _
  refine ⟨⟨fun s ↦ glue (Y s) q (S.r s), q.ht, q.fr, fun s ↦ hq.glue (hY s) (S.cond s) (hres s),
    fun _ ↦ rfl, fun _ ↦ rfl, fun s s' d h ↦ ?_⟩, ?_, fun s ↦ glue_le_right (hres s),
    fun s d ↦ ?_⟩
  · by_cases hd : d ∈ Y s
    · have hd' : d ∈ Y s' := fun c hc hcd ↦ (h c hc hcd).symm.trans (hd c hc hcd)
      exact (glue_mem hd).trans (glue_mem hd').symm
    · have hd' : d ∉ Y s' := fun hd' ↦ hd fun c hc hcd ↦ (h c hc hcd).trans (hd' c hc hcd)
      exact (glue_notMem hd).trans ((S.coh s s' d h).trans (glue_notMem hd').symm)
  · exact Raw.ext' rfl rfl fun d ↦ glue_mem (Y := Y s₀) fun _ _ _ ↦ rfl
  · by_cases hd : d ∈ Y s
    · exact Or.inl ⟨hd, glue_mem hd⟩
    · exact Or.inr (glue_notMem hd)

omit [Long Ω] in
/-- Finitely many patterns suffice. -/
theorem exists_patterns (K : Finset (Crd Ω)) :
    ∃ l : List (Crd Ω → Bool), ∀ s : Crd Ω → Bool, ∃ s' ∈ l, ∀ c ∈ K, s c = s' c := by
  classical
  refine ⟨(Finset.univ : Finset (K → Bool)).toList.map
    fun g c ↦ if h : c ∈ K then g ⟨c, h⟩ else false, fun s ↦ ?_⟩
  refine ⟨_, List.mem_map.2 ⟨fun c ↦ s c, by simp, rfl⟩, fun c hc ↦ ?_⟩
  simp [hc]

/-! ### Representatives and questions -/

/-- `b` represents the word `w` on the level `i` for the coordinate `c`. -/
def Rep (i : Lev Ω) (c : Crd Ω) (r : Raw Ω (Crd Ω)) (w : List Ω) (b : Ω) : Prop :=
  ∃ u, r.fr b i = some u ∧ u <+: w ∧ Dec c r b true

/-- No extension of `w` of length at most `L` can be the word of a member of the set
named by `c`. -/
def NoExt (i : Lev Ω) (c : Crd Ω) (r : Raw Ω (Crd Ω)) (w : List Ω) (L : ℕ) : Prop :=
  ∀ q, Cond q → supp q ⊆ bl c → q ≤ r.res (bl c) → ∀ b u, q.fr b i = some u → w <+: u →
    u.length ≤ L → ¬ Dec c q b true

theorem Rep.mono {i : Lev Ω} {c : Crd Ω} (hc : Good c) {r r' : Raw Ω (Crd Ω)} (hr : Cond r)
    {w w' : List Ω} {b : Ω} (h : Rep i c r w b) (hle : r' ≤ r) (hw : w <+: w') :
    Rep i c r' w' b := by
  obtain ⟨u, hu, hp, hd⟩ := h
  exact ⟨u, fr_mono hr.frame hle.1 hu, hp.trans hw, hc.dec_mono (leOn_of_le hle _) hd⟩

theorem NoExt.mono {i : Lev Ω} {c : Crd Ω} {r r' : Raw Ω (Crd Ω)} {w w' : List Ω} {L L' : ℕ}
    (h : NoExt i c r w L) (hle : r' ≤ r) (hw : w <+: w') (hL : L' ≤ L) : NoExt i c r' w' L' :=
  fun q hq hs hqr b u hu hp hl ↦
    h q hq hs (hqr.trans (res_mono hle _)) b u hu (hw.trans hp) (hl.trans hL)

/-- Progress on a level, changing only coordinates in `Y`. -/
structure Prog (Y : Set (Crd Ω)) (S S' : Sys K) (w w' : List Ω) (L L' : ℕ) : Prop where
  /-- The system is extended. -/
  le : ∀ s, S'.r s ≤ S.r s
  /-- The word is extended. -/
  pre : w <+: w'
  /-- The length bound decreases. -/
  len : L' ≤ L
  /-- Other coordinates are unchanged. -/
  same : ∀ s d, d ∉ Y → (S'.r s).val d = (S.r s).val d

theorem Prog.refl (Y : Set (Crd Ω)) (S : Sys K) (w : List Ω) (L : ℕ) : Prog Y S S w w L L :=
  ⟨fun _ ↦ le_rfl, List.prefix_rfl, le_rfl, fun _ _ _ ↦ rfl⟩

theorem Prog.trans {Y : Set (Crd Ω)} {S S' S'' : Sys K} {w w' w'' : List Ω} {L L' L'' : ℕ}
    (h : Prog Y S S' w w' L L') (h' : Prog Y S' S'' w' w'' L' L'') : Prog Y S S'' w w'' L L'' :=
  ⟨fun s ↦ (h'.le s).trans (h.le s), h.pre.trans h'.pre, h'.len.trans h.len,
    fun s d hd ↦ (h'.same s d hd).trans (h.same s d hd)⟩

theorem Prog.mono {Y Z : Set (Crd Ω)} {S S' : Sys K} {w w' : List Ω} {L L' : ℕ}
    (h : Prog Y S S' w w' L L') (hY : Y ⊆ Z) : Prog Z S S' w w' L L' :=
  ⟨h.le, h.pre, h.len, fun s d hd ↦ h.same s d fun h ↦ hd (hY h)⟩

/-- One question, at the cost of half of the remaining length. -/
theorem question {i : Lev Ω} {c : Crd Ω} (hc : Good c) (s : Crd Ω → Bool) (S : Sys K)
    {w : List Ω} {L t : ℕ} (hL : w.length + 2 ^ (t + 1) ≤ L) :
    ∃ (S' : Sys K) (w' : List Ω) (L' : ℕ), Prog (bl c) S S' w w' L L' ∧ w'.length + 2 ^ t ≤ L' ∧
      ((∃ b, Rep i c (S'.r s) w' b) ∨ NoExt i c (S'.r s) w' L') := by
  have hp : 2 ^ (t + 1) = 2 ^ t + 2 ^ t := by ring
  have hp' := Nat.one_le_two_pow (n := t)
  by_cases h : NoExt i c (S.r s) w (w.length + 2 ^ t)
  · exact ⟨S, w, _, ⟨fun _ ↦ le_rfl, List.prefix_rfl, by omega, fun _ _ _ ↦ rfl⟩, le_rfl,
      Or.inr h⟩
  · simp only [NoExt] at h
    push Not at h
    obtain ⟨q, hq, hs, hqr, b, u, hu, hwu, hul, hd⟩ := h
    have hg := hq.glue (closed_bl c) (S.cond s) hqr
    obtain ⟨S', hS', hle, hval⟩ := S.extend s hg (glue_le_right hqr)
    refine ⟨S', u, L, ⟨hle, hwu, le_rfl, fun s' d hd ↦ ?_⟩, by omega,
      Or.inl ⟨b, u, ?_, List.prefix_rfl, ?_⟩⟩
    · rcases hval s' d with ⟨ha, hv⟩ | hv
      · rw [hv, glue_notMem hd]
        exact (S.coh s' s d ha).symm
      · exact hv
    · rw [hS']; exact hu
    · rw [hS']
      exact hc.dec_mono (leOn_of_le (glue_le_left hs) _) hd

/-- Ask the question for a list of patterns. -/
theorem questions {i : Lev Ω} {c : Crd Ω} (hc : Good c) (l : List (Crd Ω → Bool)) :
    ∀ (S : Sys K) (w : List Ω) (L t : ℕ), w.length + 2 ^ (t + l.length) ≤ L →
      ∃ (S' : Sys K) (w' : List Ω) (L' : ℕ), Prog (bl c) S S' w w' L L' ∧
        w'.length + 2 ^ t ≤ L' ∧
        ∀ s ∈ l, (∃ b, Rep i c (S'.r s) w' b) ∨ NoExt i c (S'.r s) w' L' := by
  induction l with
  | nil => exact fun S w L t h ↦ ⟨S, w, L, .refl _ _ _ _, h, fun s hs ↦ by simp at hs⟩
  | cons s l ih =>
    intro S w L t h
    obtain ⟨S₁, w₁, L₁, h₁, hl₁, ha₁⟩ := question (i := i) hc s S (t := t + l.length)
      (by simpa only [List.length_cons, ← add_assoc] using h)
    obtain ⟨S₂, w₂, L₂, h₂, hl₂, ha₂⟩ := ih S₁ w₁ L₁ t hl₁
    refine ⟨S₂, w₂, L₂, h₁.trans h₂, hl₂, fun s' hs' ↦ ?_⟩
    rcases List.mem_cons.1 hs' with rfl | hs'
    · rcases ha₁ with ⟨b, hb⟩ | ha₁
      · exact Or.inl ⟨b, hb.mono hc (S₁.cond _) (h₂.le _) h₂.pre⟩
      · exact Or.inr (ha₁.mono (h₂.le _) h₂.pre h₂.len)
    · exact ha₂ s' hs'

/-- The coordinate `c` has not reached the level `i`. -/
def Unf (i : Lev Ω) (c : Crd Ω) (r : Raw Ω (Crd Ω)) : Prop :=
  ∀ x, r.val c = some x → x.h ≤ i.1

/-- The coordinate `c` takes the value `z` on the level `i`. -/
def Has (i : Lev Ω) (c : Crd Ω) (r : Raw Ω (Crd Ω)) (z : Option Ω) : Prop :=
  ∃ y, r.val c = some y ∧ i.1 < y.h ∧ y.f i = z

theorem Has.mono {i : Lev Ω} {c : Crd Ω} {r r' : Raw Ω (Crd Ω)} {z : Option Ω}
    (h : Has i c r z) (hle : r' ≤ r) : Has i c r' z := by
  obtain ⟨y, hy, hi, hz⟩ := h
  obtain ⟨x, hx, hh, hf⟩ := (le_def.1 hle).2 c y hy
  exact ⟨x, hx, hi.trans_le hh, (hf i hi).trans hz⟩

/-- Give the coordinate `c` prescribed coherent values on a fresh level. -/
theorem fill {i : Lev Ω} {c : Crd Ω} (hc : Good c) (z : (Crd Ω → Bool) → Option Ω)
    (hz : ∀ s s', Agree K c s s' → z s = z s') (l : List (Crd Ω → Bool)) :
    ∀ S : Sys K, i.1 < S.ht → (∀ s, Unf i c (S.r s) ∨ Has i c (S.r s) (z s)) →
      ∃ S' : Sys K, (∀ s, S'.r s ≤ S.r s) ∧
        (∀ s d, d ∉ cl c → (S'.r s).val d = (S.r s).val d) ∧
        (∀ s, Unf i c (S'.r s) ∨ Has i c (S'.r s) (z s)) ∧ ∀ s ∈ l, Has i c (S'.r s) (z s) := by
  induction l with
  | nil => exact fun S _ h ↦ ⟨S, fun _ ↦ le_rfl, fun _ _ _ ↦ rfl, h, fun s hs ↦ by simp at hs⟩
  | cons s l ih =>
    intro S hi hinv
    have hone : ∃ S₁ : Sys K, (∀ s, S₁.r s ≤ S.r s) ∧
        (∀ s d, d ∉ cl c → (S₁.r s).val d = (S.r s).val d) ∧
        (∀ s, Unf i c (S₁.r s) ∨ Has i c (S₁.r s) (z s)) ∧ Has i c (S₁.r s) (z s) := by
      rcases hinv s with hu | hh
      · obtain ⟨q, hq, hqS, hqv, y, hy, hyh, hyz⟩ := hc.raises (S.r s) (S.cond s) i (z s) hu
        have hiS : i.1 < (S.r s).ht := by rwa [S.ht_eq]
        have hqh : Has i c q (z s) := ⟨y, hy, hiS.trans_le hyh, hyz hiS⟩
        obtain ⟨S₁, hS₁, hle, hval⟩ := S.extend s hq hqS
        refine ⟨S₁, hle, fun s' d hd ↦ ?_, fun s' ↦ ?_, hS₁ ▸ hqh⟩
        · rcases hval s' d with ⟨ha, hv⟩ | hv
          · rw [hv, hqv d hd]
            exact (S.coh s' s d ha).symm
          · exact hv
        · rcases hval s' c with ⟨ha, hv⟩ | hv
          · refine Or.inr ?_
            rw [hz s' s ha]
            simpa only [Has, hv] using hqh
          · simpa only [Unf, Has, hv] using hinv s'
      · exact ⟨S, fun _ ↦ le_rfl, fun _ _ _ ↦ rfl, hinv, hh⟩
    obtain ⟨S₁, h₁, h₂, h₃, h₄⟩ := hone
    have hi₁ : i.1 < S₁.ht := by
      have := (h₁ s).1.1
      rw [S.ht_eq, S₁.ht_eq] at this
      exact hi.trans_le this
    obtain ⟨S₂, h₅, h₆, h₇, h₈⟩ := ih S₁ hi₁ h₃
    refine ⟨S₂, fun s ↦ (h₅ s).trans (h₁ s), fun s d hd ↦ (h₆ s d hd).trans (h₂ s d hd), h₇,
      fun s' hs' ↦ ?_⟩
    rcases List.mem_cons.1 hs' with rfl | hs'
    · exact h₄.mono (h₅ _)
    · exact h₈ s' hs'

/-- The value of the coordinate `c` on the level `i` follows the guess `v`. -/
def Obeys (i : Lev Ω) (c : Crd Ω) (r : Raw Ω (Crd Ω)) (w : List Ω) (L : ℕ) (v : Bool) : Prop :=
  (v = false ∧ Has i c r none) ∨ (v = true ∧ ∃ b, Has i c r (some b) ∧ Rep i c r w b) ∨
    (v = true ∧ (∃ z, Has i c r z) ∧ NoExt i c r w L)

theorem Obeys.mono {i : Lev Ω} {c : Crd Ω} (hc : Good c) {r r' : Raw Ω (Crd Ω)} (hr : Cond r)
    {w w' : List Ω} {L L' : ℕ} {v : Bool} (h : Obeys i c r w L v) (hle : r' ≤ r)
    (hw : w <+: w') (hL : L' ≤ L) : Obeys i c r' w' L' v := by
  rcases h with ⟨hv, h⟩ | ⟨hv, b, h, h'⟩ | ⟨hv, ⟨z, h⟩, h'⟩
  · exact Or.inl ⟨hv, h.mono hle⟩
  · exact Or.inr (Or.inl ⟨hv, b, h.mono hle, h'.mono hc hr hle hw⟩)
  · exact Or.inr (Or.inr ⟨hv, ⟨z, h.mono hle⟩, h'.mono hle hw hL⟩)

open Classical in
/-- A member of a set, if there is one. -/
noncomputable def pick (P : Ω → Prop) : Option Ω := if h : ∃ b, P b then some h.choose else none

omit [Long Ω] in
theorem pick_spec {P : Ω → Prop} (h : ∃ b, P b) : ∃ b, pick P = some b ∧ P b :=
  ⟨h.choose, by simp [pick, h], h.choose_spec⟩

/-- Treat one coordinate on the level `i`. -/
theorem treat {i : Lev Ω} {c : Crd Ω} (hc : Good c) (hcK : c ∈ K) {l : List (Crd Ω → Bool)}
    (hl : ∀ s : Crd Ω → Bool, ∃ s' ∈ l, ∀ c ∈ K, s c = s' c) (S : Sys K) (hi : i.1 < S.ht)
    (hu : ∀ s, Unf i c (S.r s)) {w : List Ω} {L t : ℕ} (hL : w.length + 2 ^ (t + l.length) ≤ L) :
    ∃ (S' : Sys K) (w' : List Ω) (L' : ℕ), Prog (cl c) S S' w w' L L' ∧ w'.length + 2 ^ t ≤ L' ∧
      ∀ s, Obeys i c (S'.r s) w' L' (s c) := by
  obtain ⟨S₁, w₁, L₁, h₁, hL₁, ha₁⟩ := questions (i := i) hc l S w L t hL
  let z : (Crd Ω → Bool) → Option Ω := fun s ↦
    if s c = true then pick (Rep i c (S₁.r s) w₁) else none
  have hz : ∀ s s', Agree K c s s' → z s = z s' := by
    intro s s' h
    have hs : s c = s' c := h c hcK (self_mem_cl c)
    have hcong : ∀ s s', Agree K c s s' → ∀ b, Rep i c (S₁.r s) w₁ b → Rep i c (S₁.r s') w₁ b := by
      rintro s s' h b ⟨u, hu, hp, hd⟩
      refine ⟨u, ?_, hp, ?_⟩
      · rw [S₁.fr_eq] at hu ⊢; exact hu
      · exact dec_congr ((S₁.ht_eq _).trans (S₁.ht_eq _).symm)
          ((S₁.fr_eq _).trans (S₁.fr_eq _).symm)
          (fun e he ↦ (S₁.coh s s' e (h.down (Or.inr he))).symm) hd
    have : Rep i c (S₁.r s) w₁ = Rep i c (S₁.r s') w₁ := funext fun b ↦
      propext ⟨hcong s s' h b, hcong s' s (fun c hc hcd ↦ (h c hc hcd).symm) b⟩
    simp only [z, hs, this]
  have hi₁ : i.1 < S₁.ht := by
    have := (h₁.le fun _ ↦ true).1.1
    rw [S.ht_eq, S₁.ht_eq] at this
    exact hi.trans_le this
  obtain ⟨S₂, h₂, h₃, -, h₄⟩ := fill hc z hz l S₁ hi₁ fun s ↦ Or.inl (by
    simpa only [Unf, h₁.same s c (not_below_self c)] using hu s)
  refine ⟨S₂, w₁, L₁, (h₁.mono (bl_subset_cl c)).trans ⟨h₂, List.prefix_rfl, le_rfl, h₃⟩, hL₁,
    fun s ↦ ?_⟩
  obtain ⟨s', hs', hss⟩ := hl s
  rw [S₂.eq_of_agree hss, hss c hcK]
  have hh := h₄ s' hs'
  cases hv : s' c with
  | false => exact Or.inl ⟨rfl, by simpa [z, hv] using hh⟩
  | true =>
    simp only [z, hv, ↓reduceIte] at hh
    rcases ha₁ s' hs' with hb | hn
    · obtain ⟨b, hb, hr⟩ := pick_spec hb
      rw [hb] at hh
      exact Or.inr (Or.inl ⟨rfl, b, hh, hr.mono hc (S₁.cond _) (h₂ _) List.prefix_rfl⟩)
    · exact Or.inr (Or.inr ⟨rfl, ⟨_, hh⟩, hn.mono (h₂ _) List.prefix_rfl le_rfl⟩)

/-- Treat a finite set of coordinates on the level `i`, beginning with the lowest ones. -/
theorem treat_all {i : Lev Ω} (hK : ∀ c ∈ K, Good c) {l : List (Crd Ω → Bool)}
    (hl : ∀ s : Crd Ω → Bool, ∃ s' ∈ l, ∀ c ∈ K, s c = s' c) (n : ℕ) :
    ∀ U ⊆ K, U.card = n → ∀ S : Sys K, i.1 < S.ht → (∀ c ∈ U, ∀ s, Unf i c (S.r s)) →
      ∀ (w : List Ω) (L t : ℕ), w.length + 2 ^ (t + n * l.length) ≤ L →
      ∃ (S' : Sys K) (w' : List Ω) (L' : ℕ), Prog univ S S' w w' L L' ∧
        w'.length + 2 ^ t ≤ L' ∧ ∀ c ∈ U, ∀ s, Obeys i c (S'.r s) w' L' (s c) := by
  classical
  induction n with
  | zero =>
    intro U _ hU S _ _ w L t hL
    rw [Finset.card_eq_zero] at hU
    subst hU
    exact ⟨S, w, L, .refl _ _ _ _, by simpa using hL, fun c hc ↦ by simp at hc⟩
  | succ n ih =>
    intro U hUK hU S hi hu w L t hL
    have hne : (U : Set (Crd Ω)).Nonempty := by
      rw [Finset.coe_nonempty, ← Finset.card_pos]; omega
    obtain ⟨c, hcU, hmin⟩ := below_wf.has_min (U : Set (Crd Ω)) hne
    have hcU : c ∈ U := hcU
    obtain ⟨S₁, w₁, L₁, h₁, hL₁, ho₁⟩ := treat (hK c (hUK hcU)) (hUK hcU) hl S hi (hu c hcU)
      (w := w) (L := L) (t := t + n * l.length) (by
        have : t + n * l.length + l.length = t + (n + 1) * l.length := by ring
        rwa [this])
    have hi₁ : i.1 < S₁.ht := by
      have := (h₁.le fun _ ↦ true).1.1
      rw [S.ht_eq, S₁.ht_eq] at this
      exact hi.trans_le this
    obtain ⟨S₂, w₂, L₂, h₂, hL₂, ho₂⟩ := ih (U.erase c) ((Finset.erase_subset _ _).trans hUK)
      (by rw [Finset.card_erase_of_mem hcU, hU]; rfl) S₁ hi₁ (fun d hd s ↦ by
        obtain ⟨hdc, hdU⟩ := Finset.mem_erase.1 hd
        have : d ∉ cl c := by
          rintro (h | h)
          · exact hdc h
          · exact hmin d hdU h
        exact fun x hx ↦ hu d hdU s x ((h₁.same s d this).symm.trans hx)) w₁ L₁ t hL₁
    refine ⟨S₂, w₂, L₂, (h₁.mono (subset_univ _)).trans h₂, hL₂, fun d hd s ↦ ?_⟩
    by_cases hdc : d = c
    · subst hdc
      exact (ho₁ s).mono (hK d (hUK hcU)) (S₁.cond s) (h₂.le s) h₂.pre h₂.len
    · exact ho₂ d (Finset.mem_erase.2 ⟨hdc, hd⟩) s

/-- Dense open sets of conditions. -/
def DenseOpen (D : Set (Raw Ω (Crd Ω))) : Prop :=
  (∀ r, Cond r → ∃ s, s ≤ r ∧ Cond s ∧ s ∈ D) ∧ ∀ r s, r ∈ D → s ≤ r → s ∈ D

/-- Extend a system into a dense open set. -/
theorem Sys.meet {D : Set (Raw Ω (Crd Ω))} (hD : DenseOpen D) (l : List (Crd Ω → Bool)) :
    ∀ S : Sys K, ∃ S' : Sys K, (∀ s, S'.r s ≤ S.r s) ∧ ∀ s ∈ l, S'.r s ∈ D := by
  induction l with
  | nil => exact fun S ↦ ⟨S, fun _ ↦ le_rfl, fun s hs ↦ by simp at hs⟩
  | cons s l ih =>
    intro S
    obtain ⟨q, hqS, hq, hqD⟩ := hD.1 (S.r s) (S.cond s)
    obtain ⟨S₁, h₁, hle, -⟩ := S.extend s hq hqS
    obtain ⟨S₂, h₂, h₃⟩ := ih S₁
    refine ⟨S₂, fun s ↦ (h₂ s).trans (hle s), fun s' hs' ↦ ?_⟩
    rcases List.mem_cons.1 hs' with rfl | hs'
    · exact hD.2 _ _ hqD ((h₂ _).trans h₁.le)
    · exact h₃ s' hs'

/-- One step of the construction. -/
theorem stage (D : Lev Ω → Set (Raw Ω (Crd Ω))) (hD : ∀ i, DenseOpen (D i)) (S : Sys K)
    (hK : ∀ c ∈ K, Good c) (c₀ : Option (Crd Ω)) (hc₀ : ∀ c, c₀ = some c → Good c) (k₀ : ℕ) :
    ∃ (K' : Finset (Crd Ω)) (S' : Sys K') (i : Lev Ω) (w : List Ω) (L : ℕ), K ⊆ K' ∧
      (∀ c, c₀ = some c → c ∈ K') ∧ (∀ c ∈ K', Good c) ∧ (∀ s, S'.r s ≤ S.r s) ∧
      S.ht ≤ i.1 ∧ i.1 < S'.ht ∧ k₀ < i.2 ∧ w.length + 1 ≤ L ∧ L ≤ i.2 ∧
      (∀ s, S'.r s ∈ D i) ∧ ∀ c ∈ K', ∀ s, Obeys i c (S'.r s) w L (s c) := by
  classical
  obtain ⟨K', hKK', hc', hK'⟩ : ∃ K' : Finset (Crd Ω), K ⊆ K' ∧ (∀ c, c₀ = some c → c ∈ K') ∧
      ∀ c ∈ K', Good c := by
    cases c₀ with
    | none => exact ⟨K, Finset.Subset.refl _, fun c h ↦ (by cases h), hK⟩
    | some c =>
      refine ⟨insert c K, Finset.subset_insert _ _, fun d hd ↦ ?_, fun d hd ↦ ?_⟩
      · cases hd; exact Finset.mem_insert_self _ _
      · rcases Finset.mem_insert.1 hd with rfl | hd
        · exact hc₀ _ rfl
        · exact hK d hd
  obtain ⟨γ, hγ⟩ := exists_gt' S.ht
  obtain ⟨l, hl⟩ := exists_patterns K'
  let S₁ : Sys K' :=
    { r := fun s ↦ ⟨γ, (S.r s).fr, (S.r s).val⟩
      ht := γ
      fr := S.fr
      cond := fun s ↦ ((S.cond s).lift (by rw [S.ht_eq]; exact hγ.le)).1
      ht_eq := fun _ ↦ rfl
      fr_eq := S.fr_eq
      coh := fun s s' d h ↦ S.coh s s' d fun c hc ↦ h c (hKK' hc) }
  have hS₁ : ∀ s, S₁.r s ≤ S.r s := fun s ↦
    ((S.cond s).lift (by rw [S.ht_eq]; exact hγ.le)).2
  let k := k₀ + 1 + 2 ^ (0 + K'.card * l.length)
  let i : Lev Ω := (S.ht, k)
  obtain ⟨S₂, w, L, h₂, hL, ho⟩ := treat_all (i := i) hK' hl K'.card K'
    (Finset.Subset.refl _) rfl S₁ hγ (fun c _ s x hx ↦ by
      have := (S.cond s).h_le c x hx
      rwa [S.ht_eq] at this) [] k 0 (by simp only [List.length_nil, k]; omega)
  obtain ⟨S₃, h₃, h₄⟩ := S₂.meet (hD i) l
  have hp := Nat.one_le_two_pow (n := 0 + K'.card * l.length)
  refine ⟨K', S₃, i, w, L, hKK', hc', hK', fun s ↦ ((h₃ s).trans (h₂.le s)).trans (hS₁ s),
    le_rfl, ?_, by simp only [i, k]; omega, by simpa using hL, h₂.len, fun s ↦ ?_,
    fun c hc s ↦ (ho c hc s).mono (hK' c hc) (S₂.cond s) (h₃ s) List.prefix_rfl le_rfl⟩
  · have := ((h₃ fun _ ↦ true).trans (h₂.le fun _ ↦ true)).1.1
    rw [S₃.ht_eq] at this
    exact hγ.trans_le this
  · obtain ⟨s', hs', hss⟩ := hl s
    rw [S₃.eq_of_agree hss]
    exact h₄ s' hs'

end TopologyByExample.LadderCones
