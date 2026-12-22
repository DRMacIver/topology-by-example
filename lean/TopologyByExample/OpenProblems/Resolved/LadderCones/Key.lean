/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LadderCones.Stage
public import TopologyByExample.OpenProblems.Resolved.LadderCones.Tower
public import Mathlib.Order.Monotone.Basic

/-!
# New tips with generic ladders

Given a dense open set of conditions for each level, every condition has an extension with a new
tip, such that on each level of its ladder the extension already meets the assigned dense set
below the tip.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.LadderCones

variable {Ω : Type} [Long Ω]

variable (Ω) in
/-- States of the main construction. -/
structure Stage where
  /-- The coordinates which are guessed. -/
  K : Finset (Crd Ω)
  /-- The system of conditions. -/
  S : Sys K
  /-- All coordinates are good. -/
  good : ∀ c ∈ K, Good c
  /-- The last length bound. -/
  k : ℕ

/-- The coordinates occurring in a state. -/
def Stage.occ (z : Stage Ω) : Set (Crd Ω) := {d | ∃ s, d ∈ supp (z.S.r s)}

theorem Stage.occ_countable (z : Stage Ω) : z.occ.Countable := by
  obtain ⟨l, hl⟩ := exists_patterns z.K
  refine ((l.finite_toSet).countable.biUnion fun s _ ↦ (z.S.cond s).count).mono ?_
  rintro d ⟨s, hs⟩
  obtain ⟨s', hs', h⟩ := hl s
  rw [z.S.eq_of_agree h] at hs
  exact mem_iUnion₂.2 ⟨s', hs', hs⟩

/-- One step of the main construction. -/
structure Move (D : Lev Ω → Set (Raw Ω (Crd Ω))) (z : Stage Ω) (c : Option (Crd Ω))
    (z' : Stage Ω) (i : Lev Ω) (w : List Ω) (L : ℕ) : Prop where
  /-- More coordinates are guessed. -/
  sub : z.K ⊆ z'.K
  /-- The scheduled coordinate is guessed. -/
  sched : ∀ d, c = some d → d ∈ z'.K
  /-- The system is extended. -/
  le : ∀ s, z'.S.r s ≤ z.S.r s
  /-- The level is fresh. -/
  low : z.S.ht ≤ i.1
  /-- The level is below the new height. -/
  high : i.1 < z'.S.ht
  /-- The length bounds increase. -/
  inc : z.k < i.2
  /-- The length bound is recorded. -/
  rec_eq : z'.k = i.2
  /-- There is room for the new tip. -/
  room : w.length + 1 ≤ L
  /-- The length is bounded by the level. -/
  len : L ≤ i.2
  /-- The dense set of the level is met. -/
  meet : ∀ s, z'.S.r s ∈ D i
  /-- All guessed coordinates obey the patterns. -/
  obeys : ∀ c ∈ z'.K, ∀ s, Obeys i c (z'.S.r s) w L (s c)

theorem exists_move {D : Lev Ω → Set (Raw Ω (Crd Ω))} (hD : ∀ i, DenseOpen (D i)) (z : Stage Ω)
    (c : Option (Crd Ω)) (hc : ∀ d, c = some d → d ∈ z.occ) :
    ∃ z' i w L, Move D z c z' i w L := by
  obtain ⟨K', S', i, w, L, h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈, h₉, h₁₀, h₁₁⟩ :=
    stage D hD z.S z.good c (fun d hd ↦ by
      obtain ⟨s, hs⟩ := hc d hd
      exact (z.S.cond s).good d hs) z.k
  exact ⟨⟨K', S', h₃, i.2⟩, i, w, L, h₁, h₂, h₄, h₅, h₆, h₇, rfl, h₈, h₉, h₁₀, h₁₁⟩

/-- Extensions of restrictions. -/
theorem res_le_res {J : Type} {Y : Set J} {q r : Raw Ω J} (h : LeOn Y q r) :
    q.res Y ≤ r.res Y := by
  refine le_def.2 ⟨h.1, fun d ↦ ?_⟩
  by_cases hd : d ∈ Y
  · rw [res_val_mem hd, res_val_mem hd]; exact h.2 d hd
  · rw [res_val_notMem (r := r) hd]; exact .none _

/-- New tips with ladders generic for given dense sets. -/
theorem exists_generic_tip {D : Lev Ω → Set (Raw Ω (Crd Ω))} (hD : ∀ i, DenseOpen (D i))
    {r₀ : Raw Ω (Crd Ω)} (hr₀ : Cond r₀) :
    ∃ q, Cond q ∧ q ≤ r₀ ∧ ∃ δ, Tip q δ ∧
      ∀ i, q.fr δ i ≠ none → ∃ r ∈ D i, q ≤ r ∧ r.ht < δ := by
  classical
  let z₀ : Stage Ω := ⟨∅, ⟨fun _ ↦ r₀, r₀.ht, r₀.fr, fun _ ↦ hr₀, fun _ ↦ rfl, fun _ ↦ rfl,
    fun _ _ _ _ ↦ rfl⟩, fun c hc ↦ by simp at hc, 0⟩
  obtain ⟨z, c, hz₀, hR, hc⟩ := exists_bookkeeping Stage.occ Stage.occ_countable
    (fun _ z c z' ↦ ∃ i w L, Move D z c z' i w L)
    (fun _ z c z' ⟨_, _, _, h⟩ d ⟨s, hs⟩ ↦ ⟨s, supp_mono (h.le s) hs⟩)
    (fun _ z c h ↦ exists_move hD z c h) z₀
  choose i w L hM using hR
  -- monotonicity of the sequence
  have hle : ∀ m n, m ≤ n → ∀ s, (z n).S.r s ≤ (z m).S.r s := by
    intro m n hmn s
    induction hmn with
    | refl => exact le_rfl
    | step _ ih => exact ((hM _).le s).trans ih
  have hsub : ∀ m n, m ≤ n → (z m).K ⊆ (z n).K := by
    intro m n hmn
    induction hmn with
    | refl => exact Finset.Subset.refl _
    | step _ ih => exact ih.trans (hM _).sub
  have hht : ∀ m n, m ≤ n → (z m).S.ht ≤ (z n).S.ht := by
    intro m n hmn
    have := (hle m n hmn fun _ ↦ true).1.1
    rwa [Sys.ht_eq, Sys.ht_eq] at this
  have hlt : ∀ m n, m < n → (i m).1 < (i n).1 := fun m n hmn ↦
    ((hM m).high.trans_le (hht (m + 1) n hmn)).trans_le (hM n).low
  have hk : StrictMono fun n ↦ (i n).2 := strictMono_nat_of_lt_succ fun n ↦ by
    have := (hM (n + 1)).inc
    rwa [(hM n).rec_eq] at this
  have hinj : Function.Injective i := fun m n h ↦ hk.injective (congrArg Prod.snd h)
  obtain ⟨δ, hδ, hcof⟩ := exists_sup fun n ↦ (z n).S.ht
  have hiδ : ∀ n, (i n).1 < δ := fun n ↦ (hM n).high.trans (hδ (n + 1))
  -- the ladder of the new tip
  let T : Lev Ω → Option (List Ω) := fun j ↦
    if h : ∃ n, i n = j then some (w h.choose ++ [δ]) else none
  have hTi : ∀ n, T (i n) = some (w n ++ [δ]) := by
    intro n
    have hex : ∃ m, i m = i n := ⟨n, rfl⟩
    simp only [T, hex, ↓reduceDIte, hinj hex.choose_spec]
  have hTn : ∀ j, T j ≠ none → ∃ n, i n = j := by
    intro j hj
    by_contra h
    exact hj (by simp [T, h])
  have hTw : ∀ j u, T j = some u → ∃ n, i n = j ∧ u = w n ++ [δ] := by
    intro j u hj
    obtain ⟨n, rfl⟩ := hTn j (by simp [hj])
    rw [hTi] at hj
    cases hj
    exact ⟨n, rfl, rfl⟩
  have hT : TopOK δ T := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro j u hj
      obtain ⟨n, rfl, -⟩ := hTw j u hj
      exact hiδ n
    · intro j u hj
      obtain ⟨n, -, rfl⟩ := hTw j u hj
      simp
    · intro j u hj
      obtain ⟨n, rfl, rfl⟩ := hTw j u hj
      simpa using (hM n).room.trans (hM n).len
    · intro j j' hj hj' h
      obtain ⟨n, rfl⟩ := hTn j hj
      obtain ⟨m, rfl⟩ := hTn j' hj'
      rw [hk.injective h]
    · intro β hβ
      obtain ⟨n, hn⟩ := hcof β hβ
      refine ((finite_le_nat n).image i).subset ?_
      rintro j ⟨hj, hjβ⟩
      obtain ⟨m, rfl⟩ := hTn j hj
      refine mem_image_of_mem i (show m ≤ n from ?_)
      by_contra hmn
      push Not at hmn
      exact ((((hM n).low.trans (hlt n m hmn).le).trans hjβ).trans hn).not_gt
        (((hM n).low.trans_lt (hlt n m hmn)).trans_le (hjβ.trans hn))
    · intro _ l
      exact ⟨i l, hk.id_le l, by simp [hTi]⟩
  -- the limit of the systems
  let r : (Crd Ω → Bool) → ℕ → Raw Ω (Crd Ω) := fun s n ↦ (z n).S.r s
  have hL : ∀ s, LimSeq δ (r s) := fun s ↦ by
    refine ⟨fun m n hmn ↦ hle m n hmn s, fun n ↦ ?_, fun β hβ ↦ ?_⟩
    · simp only [r, Sys.ht_eq]; exact hδ n
    · simp only [r, Sys.ht_eq]; exact hcof β hβ
  have hOK : ∀ s n, OK (r s n) := fun s n ↦ ((z n).S.cond s).toOK
  let R : (Crd Ω → Bool) → Raw Ω (Crd Ω) := fun s ↦ lim δ T (r s)
  have hRle : ∀ s n, R s ≤ r s n := fun s n ↦ (hL s).lim_le (hOK s) n
  have hfr : ∀ s, (R s).fr = (R fun _ ↦ true).fr := by
    intro s
    funext η
    rcases lt_trichotomy η δ with hη | rfl | hη
    · obtain ⟨n, hn⟩ := hcof η hη
      rw [(hL s).lim_fr (n := n) (by simpa only [r, Sys.ht_eq] using hn),
        (hL _).lim_fr (n := n) (by simpa only [r, Sys.ht_eq] using hn)]
      simp only [r, Sys.fr_eq]
    · rw [(hL s).lim_fr_top, (hL _).lim_fr_top]
    · rw [(hL s).lim_fr_above hη, (hL _).lim_fr_above hη]
  have hocc : ∀ s, ∀ d ∈ supp (R s), ∃ n, d ∈ (z n).occ := by
    intro s d hd
    obtain ⟨n, hn⟩ := limVal_ne.1 hd
    exact ⟨n, s, hn⟩
  have hguess : ∀ s, ∀ d ∈ supp (R s), ∃ n₀, ∀ n ≥ n₀, d ∈ (z (n + 1)).K := by
    intro s d hd
    obtain ⟨n, hn⟩ := hocc s d hd
    obtain ⟨m, -, hm⟩ := hc n d hn 0
    exact ⟨m, fun n hn ↦ hsub _ _ (by omega) ((hM m).sched d hm)⟩
  have hfrδ : ∀ s, (R s).fr δ = T := fun s ↦ (hL s).lim_fr_top
  have hval : ∀ s d x, (R s).val d = some x → ∀ n y, (r s n).val d = some y →
      ∀ j : Lev Ω, j.1 < y.h → x.f j = y.f j := fun s d x hx n y hy j hj ↦
    limVal_f (fun m n hmn ↦ (le_def.1 (hle m n hmn s)).2 d) hx hy hj
  have hhas : ∀ s d n, d ∈ (z (n + 1)).K → ∃ v, Has (i n) d (r s (n + 1)) v := by
    intro s d n hd
    rcases (hM n).obeys d hd s with ⟨-, h⟩ | ⟨-, b, h, -⟩ | ⟨-, h, -⟩
    · exact ⟨_, h⟩
    · exact ⟨_, h⟩
    · exact h
  let W : Tower Ω :=
    { R := R
      δ := δ
      fr := (R fun _ ↦ true).fr
      ht_eq := fun _ ↦ rfl
      fr_eq := hfr
      frame := (hL _).frameOK (hOK _) hT
      coh := fun s s' d h ↦ by
        have : (fun n ↦ (r s n).val d) = fun n ↦ (r s' n).val d := funext fun n ↦
          (z n).S.coh s s' d fun c _ hc ↦ h c hc
        simp only [R, lim, this]
      count := (countable_iUnion fun n ↦ (z n).occ_countable).mono fun d ⟨s, hd⟩ ↦
        mem_iUnion.2 (hocc s d hd)
      good := fun s c hc ↦ by
        obtain ⟨n, hn⟩ := limVal_ne.1 hc
        exact ((z n).S.cond s).good c hn
      h_eq := fun s c x hx ↦ limVal_h hx
      old := fun s c x hx η hη hlt' ↦ by
        obtain ⟨n₀, hn₀⟩ := hguess s c (mem_supp hx)
        obtain ⟨n, hn⟩ := hcof η hlt'
        let m := max n₀ n
        obtain ⟨v, y, hy, hyi, -⟩ := hhas s c m (hn₀ m (le_max_left _ _))
        have hηi : η ≤ (i m).1 :=
          (hn.trans (hht _ _ (le_max_right _ _))).trans (hM m).low
        have hηm : η ≤ (r s (m + 1)).ht := by
          simp only [r, Sys.ht_eq]
          exact hηi.trans (hM m).high.le
        have hηy : η ≤ y.h := hηi.trans hyi.le
        exact ((hOK s (m + 1)).settled c y hy η ((tip_iff (hRle s (m + 1)).1 hηm).1 hη)
          hηy).mono (((z (m + 1)).S.cond s).good c (mem_supp hy)) (hOK s (m + 1)).frame
          (leOn_of_le (hRle s (m + 1)) _) hηm fun j hj ↦
            hval s c x hx (m + 1) y hy j (hj.trans_le hηy)
      top := fun s c x hx q hq hqR hd ↦ by
        obtain ⟨n₀, hn₀⟩ := hguess s c (mem_supp hx)
        refine ⟨s c, hd, (i n₀).2, fun j u hj hl ↦ ?_⟩
        have hqδ : q.fr δ = T := (hqR.1.2 δ le_rfl).trans (hfrδ s)
        rw [hqδ] at hj
        obtain ⟨n, rfl, rfl⟩ := hTw j u hj
        have hn : n₀ ≤ n := hk.le_iff_le.1 hl
        have hcK := hn₀ n hn
        have hc := (z (n + 1)).good c hcK
        have hqr : LeOn (bl c) q (r s (n + 1)) := hqR.trans (leOn_of_le (hRle s (n + 1)) _)
        have hx' : ∀ v, Has (i n) c (r s (n + 1)) v → x.f (i n) = v := by
          rintro v ⟨y, hy, hyi, hv⟩
          exact (hval s c x hx (n + 1) y hy (i n) hyi).trans hv
        rcases (hM n).obeys c hcK s with ⟨hv, h⟩ | ⟨hv, b, h, u, hu, hp, hdb⟩ | ⟨hv, -, h⟩
        · exact ⟨fun h' ↦ (by rw [hv] at h'; cases h'), fun _ ↦ hx' _ h⟩
        · refine ⟨fun _ ↦ ⟨b, u, hx' _ h, fr_mono (hOK s (n + 1)).frame hqr.1 hu,
            hp.trans (List.prefix_append _ _), hc.dec_mono hqr hdb⟩, fun h' ↦ ?_⟩
          rw [hv] at h'; cases h'
        · refine (h (q.res (bl c)) (hq.res (closed_bl c)) (supp_res _ _) (res_le_res hqr) δ
            (w n ++ [δ]) ?_ (List.prefix_append _ _) (by simpa using (hM n).room) ?_).elim
          · change q.fr δ (i n) = _
            rw [hqδ, hTi]
          · refine dec_congr (r := q.res (bl c)) (s := q) rfl rfl (fun e he ↦ res_val_mem he) ?_
            rw [← hv]; exact hd
      tip := ⟨i 0, by rw [hfrδ, hTi]; simp⟩ }
  obtain ⟨s, q, hq, hqR⟩ := W.exists_branch
  have hqr : ∀ n, q ≤ r s n := fun n ↦ le_trans hqR (hRle s n)
  have hqδ : q.fr δ = T := (hqR.1.2 δ le_rfl).trans (hfrδ s)
  refine ⟨q, hq, ?_, δ, ⟨i 0, by rw [hqδ, hTi]; simp⟩, fun j hj ↦ ?_⟩
  · have h0 : r s 0 = r₀ := by simp only [r]; rw [hz₀]
    exact h0 ▸ hqr 0
  · rw [hqδ] at hj
    obtain ⟨n, rfl⟩ := hTn j hj
    exact ⟨_, (hM n).meet s, hqr (n + 1), by rw [Sys.ht_eq]; exact hδ (n + 1)⟩

end TopologyByExample.LadderCones
