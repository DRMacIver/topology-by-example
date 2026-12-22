/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LadderCones.Raise

/-!
# Choosing a branch through a tower of guesses

A tower is the limit of coherent systems of conditions, indexed by all patterns, whose common
frame has a new tip on top. Its coordinates are settled at the new tip as soon as the tip is
decided according to the pattern. By recursion on coordinates we decide the new tip and choose
the pattern to agree with the decisions. This yields a condition below one branch of the tower.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.LadderCones

variable {Ω : Type} [Long Ω]

variable (Ω) in
/-- The limit of a sequence of coherent systems. -/
structure Tower where
  /-- The raw condition of each pattern. -/
  R : (Crd Ω → Bool) → Raw Ω (Crd Ω)
  /-- The new tip. -/
  δ : Ω
  /-- The common frame. -/
  fr : Frame Ω
  /-- The height is the new tip. -/
  ht_eq : ∀ s, (R s).ht = δ
  /-- The frame is common. -/
  fr_eq : ∀ s, (R s).fr = fr
  /-- The frame is valid. -/
  frame : FrameOK δ fr
  /-- Coherence. -/
  coh : ∀ s s' d, (∀ c ∈ cl d, s c = s' c) → (R s).val d = (R s').val d
  /-- Only countably many coordinates occur. -/
  count : {d | ∃ s, d ∈ supp (R s)}.Countable
  /-- All coordinates are good. -/
  good : ∀ s, ∀ c ∈ supp (R s), Good c
  /-- All coordinates have full height. -/
  h_eq : ∀ s c x, (R s).val c = some x → x.h = δ
  /-- Old tips are settled. -/
  old : ∀ s c x, (R s).val c = some x → ∀ η, Tip (R s) η → η < δ → Settled c x (R s) η
  /-- The new tip is settled if it is decided according to the pattern. -/
  top : ∀ s c x, (R s).val c = some x → ∀ q, Cond q → LeOn (bl c) q (R s) →
    Dec c q δ (s c) → Settled c x q δ
  /-- The new tip is a tip. -/
  tip : ∃ i, fr δ i ≠ none

namespace Tower

variable (T : Tower Ω)

/-- A pattern and a condition below its branch, on a set of coordinates. -/
structure Sol (Y : Set (Crd Ω)) (s : Crd Ω → Bool) (q : Raw Ω (Crd Ω)) : Prop where
  /-- A valid condition. -/
  cond : Cond q
  /-- It is supported in the given set. -/
  sub : supp q ⊆ Y
  /-- It extends the frame of the tower. -/
  frame : FrameLe q (T.R s)
  /-- It extends the coordinates of the branch. -/
  val : ∀ d ∈ Y, ValLe (q.val d) ((T.R s).val d)

variable {T}

theorem Sol.of_le {Y : Set (Crd Ω)} {s : Crd Ω → Bool} {q q' : Raw Ω (Crd Ω)}
    (h : T.Sol Y s q) (hq : Cond q') (hs : supp q' ⊆ Y) (hle : q' ≤ q) : T.Sol Y s q' :=
  ⟨hq, hs, hle.1.trans h.frame, fun d hd ↦ ((le_def.1 hle).2 d).trans (h.val d hd)⟩

theorem frameLe_congr {q : Raw Ω (Crd Ω)} {s : Crd Ω → Bool} (h : FrameLe q (T.R s))
    (s' : Crd Ω → Bool) : FrameLe q (T.R s') := by
  simpa only [FrameLe, T.ht_eq, T.fr_eq] using h

variable (T) in
/-- Solutions extend to the coordinates at and below `d`. -/
def One (d : Crd Ω) : Prop :=
  ∀ Y s q, Closed Y → T.Sol Y s q → ∃ s' q', T.Sol (Y ∪ cl d) s' q' ∧ (∀ e ∈ Y, s' e = s e) ∧
    q' ≤ q

variable (T) in
/-- States of the construction. -/
structure State where
  /-- The coordinates treated so far. -/
  Y : Set (Crd Ω)
  /-- The pattern. -/
  s : Crd Ω → Bool
  /-- The condition. -/
  q : Raw Ω (Crd Ω)
  /-- The set is closed. -/
  closed : Closed Y
  /-- The state is a solution. -/
  sol : T.Sol Y s q

theorem iterate {J : Set (Crd Ω)} (hJ : Closed J) (h : ∀ d ∈ J, T.One d) {Y : Set (Crd Ω)}
    {s : Crd Ω → Bool} {q : Raw Ω (Crd Ω)} (hY : Closed Y) (hq : T.Sol Y s q) :
    ∃ s' q', T.Sol (Y ∪ J) s' q' ∧ (∀ e ∈ Y, s' e = s e) ∧ q' ≤ q := by
  classical
  obtain ⟨e, he, he'⟩ := exists_enum (T.count.mono (inter_subset_left (t := J)))
  let Z := {z : T.State // z.Y ⊆ Y ∪ J}
  obtain ⟨z, hz, hE, hD, q', hq', hle, hsupp⟩ := fusion (Z := Z) (fun z ↦ z.val.q)
    (fun z ↦ z.val.sol.cond)
    (fun x y ↦ x.val.Y ⊆ y.val.Y ∧ (∀ d ∈ x.val.Y, y.val.s d = x.val.s d) ∧ y.val.q ≤ x.val.q)
    (fun x y z h h' ↦ ⟨h.1.trans h'.1, fun d hd ↦ (h'.2.1 d (h.1 hd)).trans (h.2.1 d hd),
      h'.2.2.trans h.2.2⟩)
    (fun x y h ↦ h.2.2) (fun n z ↦ ∀ d, e n = some d → d ∈ z.val.Y)
    (fun n z ↦ by
      cases hn : e n with
      | none => exact ⟨z, ⟨Subset.rfl, fun _ _ ↦ rfl, le_rfl⟩, fun d hd ↦ by cases hd⟩
      | some d =>
        have hd := he' n d hn
        obtain ⟨s₁, q₁, h₁, h₂, h₃⟩ := h d hd.2 _ _ _ z.val.closed z.val.sol
        refine ⟨⟨⟨_, s₁, q₁, z.val.closed.union (closed_cl d), h₁⟩, union_subset z.property ?_⟩,
          ⟨subset_union_left, h₂, h₃⟩, fun d' hd' ↦ ?_⟩
        · exact (hJ.cl_subset hd.2).trans subset_union_right
        · cases hd'
          exact Or.inr (self_mem_cl d))
    (fun z c hc ↦ by
      have hcY := z.val.sol.sub hc
      obtain ⟨q₁, h₁, h₂, h₃, y, hy, hh, -⟩ := (z.val.sol.cond.good c hc).raises z.val.q
        z.val.sol.cond (z.val.q.ht, 0) none fun x hx ↦ z.val.sol.cond.h_le c x hx
      refine ⟨⟨⟨z.val.Y, z.val.s, q₁, z.val.closed, z.val.sol.of_le h₁ (fun d hd ↦ ?_) h₂⟩,
        z.property⟩, ⟨Subset.rfl, fun _ _ ↦ rfl, h₂⟩, y, hy, hh⟩
      by_cases hdc : d ∈ cl c
      · exact z.val.closed.cl_subset hcY hdc
      · exact z.val.sol.sub fun h ↦ hd ((h₃ d hdc).trans h))
    (fun z ↦ by
      obtain ⟨γ, hγ⟩ := exists_gt' z.val.q.ht
      obtain ⟨h₁, h₂⟩ := z.val.sol.cond.lift hγ.le
      exact ⟨⟨⟨z.val.Y, z.val.s, _, z.val.closed, z.val.sol.of_le h₁ z.val.sol.sub h₂⟩,
        z.property⟩, ⟨Subset.rfl, fun _ _ ↦ rfl, h₂⟩, hγ⟩)
    ⟨⟨Y, s, q, hY, hq⟩, subset_union_left⟩
  have hmono : ∀ m n, m ≤ n → (z m).val.Y ⊆ (z n).val.Y ∧
      ∀ d ∈ (z m).val.Y, (z n).val.s d = (z m).val.s d := by
    intro m n hmn
    induction hmn with
    | refl => exact ⟨Subset.rfl, fun _ _ ↦ rfl⟩
    | step _ ih =>
      exact ⟨ih.1.trans (hE _).1, fun d hd ↦ ((hE _).2.1 d (ih.1 hd)).trans (ih.2 d hd)⟩
  let s' : Crd Ω → Bool := fun d ↦ if h : ∃ n, d ∈ (z n).val.Y then (z (Nat.find h)).val.s d
    else true
  have hs' : ∀ n, ∀ d ∈ (z n).val.Y, s' d = (z n).val.s d := by
    intro n d hd
    have hex : ∃ n, d ∈ (z n).val.Y := ⟨n, hd⟩
    simp only [s', hex, ↓reduceDIte]
    exact ((hmono _ _ (Nat.find_min' hex hd)).2 d (Nat.find_spec hex)).symm
  have h0 : (z 0).val.Y = Y ∧ (z 0).val.s = s ∧ (z 0).val.q = q := by rw [hz]; exact ⟨rfl, rfl, rfl⟩
  refine ⟨s', q', ⟨hq', fun c hc ↦ ?_, ?_, fun d hd ↦ ?_⟩, fun d hd ↦ ?_, ?_⟩
  · obtain ⟨n, hn⟩ := hsupp c hc
    exact (z n).property ((z n).val.sol.sub hn)
  · exact frameLe_congr ((hle 0).1.trans (z 0).val.sol.frame) s'
  · by_cases hex : ∃ n, d ∈ (z n).val.Y
    · obtain ⟨n, hn⟩ := hex
      rw [T.coh s' (z n).val.s d fun c hc ↦ hs' n c ((z n).val.closed.cl_subset hn hc)]
      exact ((le_def.1 (hle n)).2 d).trans ((z n).val.sol.val d hn)
    · have : (T.R s').val d = none := by
        by_contra hne
        rcases hd with hd | hd
        · exact hex ⟨0, by rw [h0.1]; exact hd⟩
        · obtain ⟨n, hn⟩ := he d ⟨⟨s', hne⟩, hd⟩
          obtain ⟨z', hz', -, h', -⟩ := hD n
          exact hex ⟨n + 1, h' (hz' d hn)⟩
      rw [this]
      exact .none _
  · rw [hs' 0 d (by rw [h0.1]; exact hd), h0.2.1]
  · rw [← h0.2.2]; exact hle 0

theorem one_of_good {c : Crd Ω} (hc : Good c) : T.One c := by
  classical
  induction c using below_wf.induction with
  | _ c ih =>
  intro Y s q hY hq
  by_cases hcY : c ∈ Y
  · have : Y ∪ cl c = Y := union_eq_self_of_subset_right (hY.cl_subset hcY)
    rw [this]
    exact ⟨s, q, hq, fun _ _ ↦ rfl, le_rfl⟩
  obtain ⟨s₁, q₁, h₁, hs₁, hq₁⟩ := iterate (closed_bl c)
    (fun d hd ↦ ih d hd (hc.of_below d hd)) hY hq
  have hc₁ : c ∉ Y ∪ bl c := by
    rintro (h | h)
    · exact hcY h
    · exact not_below_self c h
  have hcl : Y ∪ cl c = insert c (Y ∪ bl c) := by
    ext d
    simp only [cl, bl, mem_union, mem_ofPred_eq, mem_insert_iff]
    tauto
  have hY₁ : Closed (Y ∪ bl c) := hY.union (closed_bl c)
  by_cases hex : ∃ s, c ∈ supp (T.R s)
  · -- decide the new tip and follow the decision
    have hbl : bl c ⊆ Y ∪ bl c := subset_union_right
    have hδq : T.δ ≤ q₁.ht := by have := h₁.frame.1; rwa [T.ht_eq] at this
    have htip : ∀ {J : Type} {r : Raw Ω J}, FrameLe r (T.R s₁) → Tip r T.δ := by
      intro J r hr
      refine (tip_iff hr (by rw [T.ht_eq])).2 ?_
      rw [Tip, T.fr_eq]
      exact T.tip
    obtain ⟨p, hp, hpc, hps, v, hv⟩ := hc.total (h₁.cond.res (closed_bl c)).toOK (supp_res _ _)
      (htip (r := q₁.res (bl c)) h₁.frame)
    set q₂ := glue (bl c) p q₁
    have hq₂ : Cond q₂ := hpc.glue (closed_bl c) h₁.cond hp
    have hle₂ : q₂ ≤ q₁ := glue_le_right hp
    have hv₂ : Dec c q₂ T.δ v := hc.dec_mono (leOn_of_le (glue_le_left hps) _) hv
    have hq₂c : q₂.val c = none := by
      rw [show q₂.val c = q₁.val c from glue_notMem (not_below_self c)]
      by_contra h
      exact hc₁ (h₁.sub h)
    have hs₂ : supp q₂ ⊆ Y ∪ bl c := by
      intro d hd
      rcases supp_glue _ _ _ hd with h | h
      · exact Or.inr (hps h)
      · exact h₁.sub h
    let s₂ : Crd Ω → Bool := Function.update s₁ c v
    have hs₂' : ∀ d ∈ Y ∪ bl c, s₂ d = s₁ d := fun d hd ↦
      Function.update_of_ne (fun h : d = c ↦ hc₁ (by rwa [h] at hd)) _ _
    have hval : ∀ d ∈ Y ∪ bl c, (T.R s₂).val d = (T.R s₁).val d := fun d hd ↦
      T.coh _ _ d fun e he ↦ hs₂' e (hY₁.cl_subset hd he)
    have hfr₂ : FrameLe q₂ (T.R s₂) := frameLe_congr (hle₂.1.trans h₁.frame) s₂
    have hval₂ : ∀ d ∈ Y ∪ bl c, ValLe (q₂.val d) ((T.R s₂).val d) := fun d hd ↦ by
      rw [hval d hd]
      exact ((le_def.1 hle₂).2 d).trans (h₁.val d hd)
    have hon : LeOn (bl c) q₂ (T.R s₂) := ⟨hfr₂, fun d hd ↦ hval₂ d (hbl hd)⟩
    cases hx : (T.R s₂).val c with
    | none =>
      refine ⟨s₂, q₂, ⟨hq₂, hs₂.trans (union_subset_union_right Y (bl_subset_cl c)), hfr₂,
        fun d hd ↦ ?_⟩, fun d hd ↦ (hs₂' d (Or.inl hd)).trans (hs₁ d hd), hle₂.trans hq₁⟩
      rw [hcl] at hd
      rcases hd with rfl | hd
      · rw [hx]; exact .none _
      · exact hval₂ d hd
    | some x =>
      have hxh := T.h_eq s₂ c x hx
      have hvle : ValLe (some x) (q₂.val c) := by rw [hq₂c]; exact .none _
      have hR : FrameOK (T.R s₂).ht (T.R s₂).fr := by rw [T.ht_eq, T.fr_eq]; exact T.frame
      have h₃ : Cond (q₂.set c x) := by
        refine hq₂.set hc hvle (by rw [hxh]; exact hδq.trans hle₂.1.1) fun η hη hηx ↦ ?_
        rw [hxh] at hηx
        rcases hηx.lt_or_eq with hlt | rfl
        · have hη' : η ≤ (T.R s₂).ht := by rw [T.ht_eq]; exact hηx
          exact (T.old s₂ c x hx η ((tip_iff hfr₂ hη').1 hη) hlt).mono hc hR hon hη'
            fun _ _ ↦ rfl
        · exact T.top s₂ c x hx q₂ hq₂ hon (by simpa [s₂] using hv₂)
      refine ⟨s₂, q₂.set c x, ⟨h₃, fun d hd ↦ ?_, hfr₂, fun d hd ↦ ?_⟩,
        fun d hd ↦ (hs₂' d (Or.inl hd)).trans (hs₁ d hd), ((set_le hvle).trans hle₂).trans hq₁⟩
      · rw [hcl]
        by_cases hdc : d = c
        · exact Or.inl hdc
        · exact Or.inr (hs₂ fun h ↦ hd ((set_ne _ _ hdc).trans h))
      · rw [hcl] at hd
        by_cases hdc : d = c
        · subst hdc
          rw [set_self, hx]; exact .refl _
        · rw [set_ne _ _ hdc]
          exact hval₂ d (hd.resolve_left hdc)
  · refine ⟨s₁, q₁, ⟨h₁.cond, h₁.sub.trans (union_subset_union_right Y (bl_subset_cl c)),
      h₁.frame, fun d hd ↦ ?_⟩, hs₁, hq₁⟩
    rw [hcl] at hd
    rcases hd with rfl | hd
    · have : (T.R s₁).val d = none := by
        by_contra h
        exact hex ⟨s₁, h⟩
      rw [this]; exact .none _
    · exact h₁.val d hd

variable (T) in
/-- Some branch of a tower has a valid extension. -/
theorem exists_branch : ∃ s q, Cond q ∧ q ≤ T.R s := by
  have hJ : Closed {d : Crd Ω | Good d} := fun c hc d hd ↦ Good.of_below hc d hd
  have h0 : T.Sol ∅ (fun _ ↦ true) ⟨T.δ, T.fr, fun _ ↦ none⟩ := by
    refine ⟨cond_of_local T.frame (by simp [supp]) fun c x h ↦ (by cases h), by simp [supp], ?_,
      fun d hd ↦ hd.elim⟩
    simp only [FrameLe, T.ht_eq, T.fr_eq]
    exact ⟨le_rfl, fun _ _ ↦ trivial⟩
  obtain ⟨s, q, hq, -, -⟩ := iterate hJ (fun d hd ↦ one_of_good hd)
    (Y := ∅) (fun c hc ↦ hc.elim) h0
  refine ⟨s, q, hq.cond, le_def.2 ⟨hq.frame, fun c ↦ ?_⟩⟩
  by_cases hc : c ∈ supp (T.R s)
  · exact hq.val c (Or.inr (T.good s c hc))
  · have : (T.R s).val c = none := by by_contra h; exact hc h
    rw [this]; exact .none _

end Tower

end TopologyByExample.LadderCones
