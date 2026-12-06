/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch26
import Halbeisen.Ch26.I26_3

/-!
# Halbeisen 26.4: ugly Mathias conditions can be extended to completely ugly ones

The item asserts that an ugly Mathias condition `(s, x)` has an extension `(s, y)` with the same stem
that is completely ugly. Both notions are relative to a set `O` of conditions, which the book takes to
be open; here openness is the glossary's `IsUpperSet O`, and the family `E` is the Ramsey family of the
chapter, so `IsRamseyFamily E` is assumed. The statement is about a condition `p` of the Mathias poset
`M_E`, and its extension `q` is a condition with `p ≤ q` and the same stem. The stated conclusion
includes that `q` is a condition, which the glossary's `MathiasPoset` guarantees.

The proof follows the book. The Maiden's strategy is built move by move: at each stage the finitely
many conditions with stem `s ∪ t`, for `t` a subset of the numbers Death has already played, are each
either made ugly (by Lemma 26.3, applied to the bad ones) or have their basic set inside `Ō` (a good
condition is shrunk to its witness). Since the Maiden's moves are in `E` and decrease, and Death's
moves increase, Ramsey's hypothesis gives a run in which Death wins, so the set `y` of Death's moves
lies in `E`. A minimal-counterexample argument over the finite subsets of `y` then shows that every
extension `(s ∪ F, y ∖ (max F)⁺)` is bad, which is complete ugliness of `(s, y)`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

section Helpers

variable {E : Set (Set ℕ)} {O : Set (MathiasPoset E)}

/-- Halbeisen 26.4 (support). Goodness is upward closed in the reservoir: a witness inside a smaller set is
a witness inside a larger one. new. -/
private lemma good_mono {u : Finset ℕ} {X X' : Set ℕ} (hXX : X' ⊆ X)
    (h : MathiasGood E O u X') : MathiasGood E O u X := by
  obtain ⟨w, hw, hwX, hsub⟩ := h
  exact ⟨w, hw, hwX.trans hXX, hsub⟩

/-- Halbeisen 26.4 (support). Badness is downward closed in the reservoir. new. -/
private lemma bad_anti {u : Finset ℕ} {X X' : Set ℕ} (hXX : X' ⊆ X)
    (h : MathiasBad E O u X) : MathiasBad E O u X' :=
  fun hg => h (good_mono hXX hg)

/-- Halbeisen 26.4 (support). The basic set `[u, X']^ω` is inside `[u, X]^ω` when `X' ⊆ X`. new. -/
private lemma basicOpen_mono {u : Finset ℕ} {X X' : Set ℕ} (hXX : X' ⊆ X) :
    basicOpen u X' ⊆ basicOpen u X := by
  rintro z ⟨h1, h2, h3⟩
  exact ⟨h1, h2, h3.trans (Set.union_subset_union_right _ hXX)⟩

/-- Halbeisen 26.4 (support). Ugliness passes to smaller reservoirs. new. -/
private lemma ugly_anti {u : Finset ℕ} {X X' : Set ℕ} (hXX : X' ⊆ X)
    (h : MathiasUgly E O u X) : MathiasUgly E O u X' := by
  intro a ha
  exact bad_anti (sdiff_subset_sdiff_left hXX) (h a (hXX ha))

/-- Halbeisen 26.4 (support). An ugly pair is bad, provided the pair is a condition over a free family. This
is the remark that ugly conditions are bad, proved directly: a good witness `w` contains some `a`, and the
pair `(u ∪ {a}, w ∖ a⁺)` is then a good witness for the reservoir `x ∖ a⁺`. new. -/
private lemma bad_of_ugly (hE : IsFreeFamily E) (u : Finset ℕ) (x : Set ℕ)
    (hu : MathiasUgly E O u x) : MathiasBad E O u x := by
  intro hg
  obtain ⟨w, hw, hwx', hsub⟩ := hg
  obtain ⟨a, ha⟩ := (hE.infinite_of_mem hw.1).nonempty
  refine hu a (hwx' ha) ⟨w \ Set.Iio (a + 1), ?_, sdiff_subset_sdiff_left hwx', ?_⟩
  · exact mathiasCond_insert_sdiff_Iio hE hw a ha
  · intro z hz
    apply hsub
    obtain ⟨h1, h2, h3⟩ := hz
    refine ⟨h1, ?_, ?_⟩
    · exact (Finset.coe_subset.2 (Finset.subset_insert a u)).trans h2
    · intro n hn
      rcases h3 hn with h | h
      · rw [Finset.mem_coe, Finset.mem_insert] at h
        rcases h with rfl | h
        · exact Or.inr ha
        · exact Or.inl (Finset.mem_coe.2 h)
      · exact Or.inr h.1

/-- Halbeisen 26.4 (support). The stems `s ∪ t` for `t` a subset of `T`. new. -/
private def stemFamily (s T : Finset ℕ) : Finset (Finset ℕ) :=
  T.powerset.image (fun t => s ∪ t)

/-- Halbeisen 26.4 (support). Every element of a stem of `stemFamily s T` is an element of `s ∪ T`. new. -/
private lemma stems_hyp {s T : Finset ℕ} {X : Set ℕ} (h : ∀ c ∈ s ∪ T, ∀ b ∈ X, c < b) :
    ∀ u ∈ stemFamily s T, ∀ c ∈ u, ∀ b ∈ X, c < b := by
  intro u hu c hc b hb
  obtain ⟨t, ht, rfl⟩ := Finset.mem_image.1 hu
  have hcs : c ∈ s ∪ T := by
    rcases Finset.mem_union.1 hc with h1 | h1
    · exact Finset.mem_union_left _ h1
    · exact Finset.mem_union_right _ (Finset.mem_powerset.1 ht h1)
  exact h c hcs b hb

/-- Halbeisen 26.4 (support). Shrinking every member of a finite family of stems to a common reservoir can be
done so that each stem is ugly or has its basic set inside `Ō`. Each stem is handled by Lemma 26.3 when it is
bad, and by passing to its witness when it is good; the properties survive later shrinking. new. -/
private lemma handle (hE : IsRamseyFamily E) (hO : IsUpperSet O) (U : Finset (Finset ℕ)) :
    ∀ X : Set ℕ, X ∈ E → (∀ u ∈ U, ∀ c ∈ u, ∀ b ∈ X, c < b) →
      ∃ X' : Set ℕ, X' ∈ E ∧ X' ⊆ X ∧
        ∀ u ∈ U, MathiasUgly E O u X' ∨ basicOpen u X' ⊆ MathiasPoset.bigUnion O := by
  induction U using Finset.induction_on with
  | empty =>
    intro X hX _
    exact ⟨X, hX, subset_rfl, by intro v hv; simp at hv⟩
  | insert u U hu ih =>
    intro X hX hyp
    obtain ⟨X1, hX1E, hX1X, hprop⟩ :=
      ih X hX (fun v hv => hyp v (Finset.mem_insert_of_mem hv))
    by_cases hg : MathiasGood E O u X1
    · obtain ⟨w, hw, hwX1, hsub⟩ := hg
      refine ⟨w, hw.1, hwX1.trans hX1X, ?_⟩
      intro v hv
      rcases Finset.mem_insert.1 hv with rfl | hv'
      · exact Or.inr hsub
      · rcases hprop v hv' with h | h
        · exact Or.inl (ugly_anti hwX1 h)
        · exact Or.inr ((basicOpen_mono hwX1).trans h)
    · have hcond : MathiasCond E u X1 :=
        ⟨hX1E, fun c hc b hb => hyp u (Finset.mem_insert_self _ _) c hc b (hX1X hb)⟩
      obtain ⟨q, hpq, hqs, hqU⟩ :=
        exists_ugly_extension_of_bad hE hO (MathiasPoset.mk u X1 hcond) hg
      have hqX : q.reservoir ⊆ X1 := ((MathiasPoset.le_iff _ _).1 hpq).2.1
      have hqE : q.reservoir ∈ E := q.2.1
      have hst : q.stem = u := hqs
      have hqU' : MathiasUgly E O u q.reservoir := by
        rw [hst] at hqU
        exact hqU
      refine ⟨q.reservoir, hqE, hqX.trans hX1X, ?_⟩
      intro v hv
      rcases Finset.mem_insert.1 hv with rfl | hv'
      · exact Or.inl hqU'
      · rcases hprop v hv' with h | h
        · exact Or.inl (ugly_anti hqX h)
        · exact Or.inr ((basicOpen_mono hqX).trans h)

open scoped Classical in
/-- Halbeisen 26.4 (support). The Maiden's next reservoir: given the set `X` (already cut above Death's last
number) and the finite set `T` of Death's numbers so far, a shrinking `X'` of `X` in `E` with every
`s ∪ t`, `t ⊆ T`, ugly or with basic set inside `Ō`, when the stems lie below `X`; otherwise `X` itself. new. -/
private noncomputable def stageMove (hE : IsRamseyFamily E) (hO : IsUpperSet O) (s T : Finset ℕ)
    (X : Set ℕ) : Set ℕ :=
  if hyp : X ∈ E ∧ ∀ c ∈ s ∪ T, ∀ b ∈ X, c < b then
    Classical.choose (handle hE hO (stemFamily s T) X hyp.1 (stems_hyp hyp.2))
  else X

/-- Halbeisen 26.4 (support). The specification of `stageMove` when its hypothesis holds. new. -/
private lemma stageMove_spec (hE : IsRamseyFamily E) (hO : IsUpperSet O) (s T : Finset ℕ) (X : Set ℕ)
    (hyp : X ∈ E ∧ ∀ c ∈ s ∪ T, ∀ b ∈ X, c < b) :
    stageMove hE hO s T X ∈ E ∧ stageMove hE hO s T X ⊆ X ∧
      ∀ t ⊆ T, MathiasUgly E O (s ∪ t) (stageMove hE hO s T X) ∨
        basicOpen (s ∪ t) (stageMove hE hO s T X) ⊆ MathiasPoset.bigUnion O := by
  have hc := Classical.choose_spec (handle hE hO (stemFamily s T) X hyp.1 (stems_hyp hyp.2))
  unfold stageMove
  split_ifs
  obtain ⟨h1, h2, h3⟩ := hc
  refine ⟨h1, h2, fun t ht => h3 (s ∪ t) ?_⟩
  exact (Finset.mem_image_of_mem (fun t => s ∪ t) (Finset.mem_powerset.2 ht) : s ∪ t ∈ stemFamily s T)

/-- Halbeisen 26.4 (support). The stage move is in `E` when its input is. new. -/
private lemma stageMove_mem (hE : IsRamseyFamily E) (hO : IsUpperSet O) (s T : Finset ℕ) {X : Set ℕ}
    (hX : X ∈ E) : stageMove hE hO s T X ∈ E := by
  by_cases hyp : X ∈ E ∧ ∀ c ∈ s ∪ T, ∀ b ∈ X, c < b
  · exact (stageMove_spec hE hO s T X hyp).1
  · unfold stageMove
    split_ifs
    exact hX

/-- Halbeisen 26.4 (support). The stage move is contained in its input. new. -/
private lemma stageMove_sub (hE : IsRamseyFamily E) (hO : IsUpperSet O) (s T : Finset ℕ) (X : Set ℕ) :
    stageMove hE hO s T X ⊆ X := by
  by_cases hyp : X ∈ E ∧ ∀ c ∈ s ∪ T, ∀ b ∈ X, c < b
  · exact (stageMove_spec hE hO s T X hyp).2.1
  · unfold stageMove
    split_ifs
    exact subset_rfl

/-- Halbeisen 26.4 (support). The Maiden's strategy: after a position whose last round is `(X, a)`, she plays
the stage move on `X ∖ a⁺` with Death's numbers so far; before any round she plays `x0`. new. -/
private noncomputable def maidenMove (hE : IsRamseyFamily E) (hO : IsUpperSet O) (s : Finset ℕ)
    (x0 : Set ℕ) : MaidenStrategy (Set ℕ) ℕ := fun h =>
  match h.getLast? with
  | none => x0
  | some p => stageMove hE hO s (h.map Prod.snd).toFinset (p.1 \ Set.Iio (p.2 + 1))

/-- Halbeisen 26.4 (support). The strategy plays after a round by the stage move. new. -/
private lemma maidenMove_snoc (hE : IsRamseyFamily E) (hO : IsUpperSet O) (s : Finset ℕ) (x0 : Set ℕ)
    (h : List (Set ℕ × ℕ)) (p : Set ℕ × ℕ) :
    maidenMove hE hO s x0 (h ++ [p]) =
      stageMove hE hO s ((h ++ [p]).map Prod.snd).toFinset (p.1 \ Set.Iio (p.2 + 1)) := by
  simp [maidenMove]

/-- Halbeisen 26.4 (support). The strategy is into `E`. new. -/
private lemma maidenMove_into (hE : IsRamseyFamily E) (hO : IsUpperSet O) (s : Finset ℕ) (x0 : Set ℕ)
    (hx0 : x0 ∈ E) : IsStrategyInto E (maidenMove hE hO s x0) := by
  intro h hh
  cases hl : h.getLast? with
  | none =>
    simp only [maidenMove, hl]
    exact hx0
  | some p =>
    have hX : p.1 ∈ E := hh p (List.mem_of_getLast? hl)
    simp only [maidenMove, hl]
    exact stageMove_mem hE hO _ _ (isFreeFamily_sdiff_Iio hE.1 hX _)

/-- Halbeisen 26.4 (support). Extending a run history by one round. new. -/
private lemma runHistory_succ {r : Run (Set ℕ) ℕ} (n : ℕ) :
    runHistory r (n + 1) = runHistory r n ++ [r n] := by
  unfold runHistory
  rw [List.range_succ, List.map_append]
  simp

/-- Halbeisen 26.4 (support). The numbers Death has played in the first `n + 1` rounds. new. -/
private lemma mem_snd_toFinset {r : Run (Set ℕ) ℕ} (n : ℕ) (c : ℕ) :
    c ∈ ((runHistory r (n + 1)).map Prod.snd).toFinset ↔ ∃ j < n + 1, (r j).2 = c := by
  unfold runHistory
  constructor
  · intro h
    obtain ⟨p, hp, hpc⟩ := List.mem_map.1 (List.mem_toFinset.1 h)
    obtain ⟨j, hj, hrj⟩ := List.mem_map.1 hp
    refine ⟨j, List.mem_range.1 hj, ?_⟩
    rw [← hrj] at hpc
    exact hpc
  · rintro ⟨j, hj, hc⟩
    exact List.mem_toFinset.2 (List.mem_map.2 ⟨r j, List.mem_map.2 ⟨j, List.mem_range.2 hj, rfl⟩, hc⟩)

/-- Halbeisen 26.4 (support). Along a run following the Maiden's strategy, each reservoir is in `E`, inside
`x0`, decreasing, contains Death's move of its round, and is stage-ugly for the numbers Death has played
before it. new. -/
private lemma run_invariants (hE : IsRamseyFamily E) (hO : IsUpperSet O) (s : Finset ℕ) (x0 : Set ℕ)
    (hx0 : x0 ∈ E) (hcond : ∀ c ∈ s, ∀ b ∈ x0, c < b) (hugly : MathiasUgly E O s x0)
    (r : Run (Set ℕ) ℕ) (hf : FollowsStrategy (maidenMove hE hO s x0) r) (hdl : maidenDeathLegal r) :
    (∀ n, (r n).1 ∈ E ∧ (r n).1 ⊆ x0) ∧ (∀ n, (r n).2 ∈ (r n).1) ∧
      StrictMono (fun n => (r n).2) ∧ Antitone (fun n => (r n).1) ∧
      (∀ n (t : Finset ℕ), (∀ c ∈ t, ∃ j < n, (r j).2 = c) →
        MathiasUgly E O (s ∪ t) (r n).1 ∨ basicOpen (s ∪ t) (r n).1 ⊆ MathiasPoset.bigUnion O) := by
  have hmem : ∀ n, (r n).2 ∈ (r n).1 := fun n => (hdl n).1
  have hmono : StrictMono (fun n => (r n).2) := strictMono_nat_of_lt_succ (fun n => (hdl n).2)
  have hnil : (r 0).1 = x0 := by
    rw [hf 0]
    have h0 : runHistory r 0 = [] := by simp [runHistory]
    rw [h0]
    rfl
  have hstep : ∀ n, (r (n + 1)).1 = stageMove hE hO s ((runHistory r (n + 1)).map Prod.snd).toFinset
      ((r n).1 \ Set.Iio ((r n).2 + 1)) := by
    intro n
    rw [hf (n + 1), runHistory_succ n]
    exact maidenMove_snoc hE hO s x0 (runHistory r n) (r n)
  have hP : ∀ n, (r n).1 ∈ E ∧ (r n).1 ⊆ x0 := by
    intro n
    induction n with
    | zero => rw [hnil]; exact ⟨hx0, subset_rfl⟩
    | succ n ih =>
      rw [hstep n]
      exact ⟨stageMove_mem hE hO _ _ (isFreeFamily_sdiff_Iio hE.1 ih.1 _),
        (stageMove_sub hE hO _ _ _).trans (sdiff_subset.trans ih.2)⟩
  have hsub : ∀ n, (r (n + 1)).1 ⊆ (r n).1 := by
    intro n
    rw [hstep n]
    exact (stageMove_sub hE hO _ _ _).trans sdiff_subset
  have hstage : ∀ n (t : Finset ℕ), (∀ c ∈ t, ∃ j < n, (r j).2 = c) →
      MathiasUgly E O (s ∪ t) (r n).1 ∨ basicOpen (s ∪ t) (r n).1 ⊆ MathiasPoset.bigUnion O := by
    intro n
    cases n with
    | zero =>
      intro t ht
      have ht0 : t = ∅ := by
        apply Finset.eq_empty_of_forall_notMem
        intro c hc
        obtain ⟨j, hj, _⟩ := ht c hc
        omega
      subst ht0
      rw [hnil, Finset.union_empty]
      exact Or.inl hugly
    | succ n =>
      intro t ht
      have hyp : (r n).1 \ Set.Iio ((r n).2 + 1) ∈ E ∧
          ∀ c ∈ s ∪ ((runHistory r (n + 1)).map Prod.snd).toFinset,
            ∀ b ∈ (r n).1 \ Set.Iio ((r n).2 + 1), c < b := by
        refine ⟨isFreeFamily_sdiff_Iio hE.1 (hP n).1 _, ?_⟩
        intro c hc b hb
        rcases Finset.mem_union.1 hc with hcs | hcT
        · exact hcond c hcs b ((hP n).2 hb.1)
        · obtain ⟨j, hj, hcj⟩ := (mem_snd_toFinset n c).1 hcT
          have h1 : (r j).2 ≤ (r n).2 := hmono.monotone (by omega : j ≤ n)
          have h2 : ¬ b < (r n).2 + 1 := hb.2
          rw [← hcj]
          omega
      have hspec := stageMove_spec hE hO s _ _ hyp
      rw [← hstep n] at hspec
      exact hspec.2.2 t (fun c hc => (mem_snd_toFinset n c).2 (ht c hc))
  exact ⟨hP, hmem, hmono, antitone_nat_of_succ_le hsub, hstage⟩

/-- Halbeisen 26.4 (support). Iterating: a completely ugly condition is obtained from a run in which Death's
numbers form a set `y ∈ E`. The argument is by induction on the size of a finite set `F ⊆ y`: the reservoir
`y ∖ c` is bad over `s ∪ F` for the largest element `c` of `F`, since otherwise either the stage property
makes `(s ∪ F ∖ {c}, y ∖ c)` good in a smaller case, or the ugliness at stage `m` (with `c = a m`) makes
`(s ∪ F, y ∖ c⁺)` bad. new. -/
private lemma completely_ugly_of_run (hE : IsRamseyFamily E) (s : Finset ℕ) (x0 : Set ℕ)
    (hbad : MathiasBad E O s x0) (hcond : ∀ c ∈ s, ∀ b ∈ x0, c < b)
    (y : Set ℕ) (hy : y ∈ E) (hyx : y ⊆ x0) (a : ℕ → ℕ) (ha : StrictMono a)
    (hrange : Set.range a = y) (X : ℕ → Set ℕ) (hX : Antitone X) (haX : ∀ m, a m ∈ X m)
    (hstage : ∀ m (t : Finset ℕ), (∀ c ∈ t, ∃ j < m, a j = c) →
      MathiasUgly E O (s ∪ t) (X m) ∨ basicOpen (s ∪ t) (X m) ⊆ MathiasPoset.bigUnion O) :
    MathiasCompletelyUgly E O s y := by
  have main : ∀ n (F : Finset ℕ) (c : ℕ), F.card ≤ n → (F : Set ℕ) ⊆ y → c ∈ F →
      (∀ b ∈ F, b ≤ c) → MathiasBad E O (s ∪ F) (y \ Set.Iio (c + 1)) := by
    intro n
    induction n with
    | zero =>
      intro F c hF _ hc _
      have := Finset.card_pos.2 ⟨c, hc⟩
      omega
    | succ n ih =>
      intro F c hF hFy hc hmax hG
      have hcy0 : c ∈ y := hFy hc
      have hcy : c ∈ Set.range a := by rw [hrange]; exact hcy0
      obtain ⟨m, hm⟩ := hcy
      have hFe : (F.erase c).card ≤ n := by
        rw [Finset.card_erase_of_mem hc]
        omega
      have hF'y : ((F.erase c : Finset ℕ) : Set ℕ) ⊆ y := fun d hd => hFy (Finset.mem_of_mem_erase hd)
      have hstg : ∀ d ∈ F.erase c, ∃ j < m, a j = d := by
        intro d hd
        have hdF := Finset.mem_of_mem_erase hd
        have hdlt : d < c := lt_of_le_of_ne (hmax d hdF) (Finset.ne_of_mem_erase hd)
        have hdy : d ∈ y := hFy hdF
        have hdr : d ∈ Set.range a := by rw [hrange]; exact hdy
        obtain ⟨j, hj⟩ := hdr
        refine ⟨j, ?_, hj⟩
        rw [← hm, ← hj] at hdlt
        exact ha.lt_iff_lt.1 hdlt
      have hZX : (y \ Set.Iio c) ⊆ X m := by
        intro b hb
        obtain ⟨hby, hbc⟩ := hb
        have hbr : b ∈ Set.range a := by rw [hrange]; exact hby
        obtain ⟨j, rfl⟩ := hbr
        have hbc' : ¬ a j < c := fun h => hbc (Set.mem_Iio.2 h)
        have h1 : a m ≤ a j := by
          rw [hm]
          exact not_lt.1 hbc'
        exact hX (ha.le_iff_le.1 h1) (haX j)
      have hZE : (y \ Set.Iio c) ∈ E := isFreeFamily_sdiff_Iio hE.1 hy c
      have hcond' : ∀ d ∈ s ∪ F.erase c, ∀ b ∈ y \ Set.Iio c, d < b := by
        intro d hd b hb
        have hbc : c ≤ b := by
          have : ¬ b < c := fun h => hb.2 (Set.mem_Iio.2 h)
          omega
        rcases Finset.mem_union.1 hd with hds | hdF
        · exact hcond d hds b (hyx hb.1)
        · obtain ⟨j, hjm, hj⟩ := hstg d hdF
          have h1 := ha hjm
          rw [← hj]
          omega
      rcases hstage m (F.erase c) hstg with hU | hB
      · have hcU : MathiasUgly E O (s ∪ F.erase c) (y \ Set.Iio c) := ugly_anti hZX hU
        have hcZ : c ∈ y \ Set.Iio c := ⟨hcy0, fun h => lt_irrefl c h⟩
        have hbad' := hcU c hcZ
        have hFeq : insert c (s ∪ F.erase c) = s ∪ F := by
          ext d
          by_cases hd : d = c
          · subst hd
            simp [hc]
          · simp [hd]
        have hZ2 : (y \ Set.Iio c) \ Set.Iio (c + 1) = y \ Set.Iio (c + 1) := by
          ext b
          simp only [Set.mem_sdiff, Set.mem_Iio]
          constructor
          · rintro ⟨⟨h1, _⟩, h3⟩
            exact ⟨h1, h3⟩
          · rintro ⟨h1, h3⟩
            exact ⟨⟨h1, by omega⟩, h3⟩
        rw [hFeq, hZ2] at hbad'
        exact hbad' hG
      · have hGood : MathiasGood E O (s ∪ F.erase c) (y \ Set.Iio c) :=
          ⟨y \ Set.Iio c, ⟨hZE, hcond'⟩, subset_rfl, (basicOpen_mono hZX).trans hB⟩
        by_cases hne : (F.erase c).Nonempty
        · obtain ⟨c', hc'mem, hc'max⟩ : ∃ c', c' ∈ F.erase c ∧ ∀ b ∈ F.erase c, b ≤ c' :=
            ⟨(F.erase c).max' hne, Finset.max'_mem _ _, fun b hb => Finset.le_max' _ _ hb⟩
          have hlt : c' < c := lt_of_le_of_ne (hmax c' (Finset.mem_of_mem_erase hc'mem))
            (Finset.ne_of_mem_erase hc'mem)
          have hsub' : y \ Set.Iio c ⊆ y \ Set.Iio (c' + 1) := by
            intro b hb
            refine ⟨hb.1, ?_⟩
            intro h
            have h' : b < c' + 1 := Set.mem_Iio.1 h
            exact hb.2 (Set.mem_Iio.2 (by omega))
          exact ih (F.erase c) c' hFe hF'y hc'mem hc'max (good_mono hsub' hGood)
        · have hempty : F.erase c = ∅ := Finset.not_nonempty_iff_eq_empty.1 hne
          rw [hempty, Finset.union_empty] at hGood
          have hsubZ : y \ Set.Iio c ⊆ x0 := fun b hb => hyx hb.1
          exact hbad (good_mono hsubZ hGood)
  unfold MathiasCompletelyUgly
  intro F c hFy hcF hmax
  exact main _ F c le_rfl hFy hcF hmax

end Helpers

/-- Halbeisen 26.4. Let `E` be a Ramsey family and `O` an open set of Mathias conditions. If a
Mathias condition `p` is ugly with respect to `O`, then some Mathias condition `q` extending `p` with
the same stem is completely ugly with respect to `O`. -/
theorem exists_completely_ugly_extension_of_ugly {E : Set (Set ℕ)} (hE : IsRamseyFamily E)
    {O : Set (MathiasPoset E)} (hO : IsUpperSet O) (p : MathiasPoset E)
    (hp : MathiasUgly E O p.stem p.reservoir) :
    ∃ q : MathiasPoset E, p ≤ q ∧ q.stem = p.stem ∧
      MathiasCompletelyUgly E O q.stem q.reservoir := by
  have hcs := p.mathiasCond_stem_reservoir
  have hbad : MathiasBad E O p.stem p.reservoir := bad_of_ugly hE.1 _ _ hp
  have hσ : IsStrategyInto E (maidenMove hE hO p.stem p.reservoir) :=
    maidenMove_into hE hO p.stem p.reservoir hcs.1
  have hnw : ¬ IsWinningStrategy maidenDeathLegal (maidenLegal E) (maidenDeathWins E)
      (maidenMove hE hO p.stem p.reservoir) := fun hw => hE.2 ⟨_, hσ, hw⟩
  obtain ⟨r, hf, hdl, hn⟩ : ∃ r, FollowsStrategy (maidenMove hE hO p.stem p.reservoir) r ∧
      maidenDeathLegal r ∧ ¬ (maidenLegal E r ∧ ¬ maidenDeathWins E r) := by
    by_contra hcon
    apply hnw
    intro r hf hdl
    by_contra hn
    exact hcon ⟨r, hf, hdl, hn⟩
  obtain ⟨hP, hmem, hmono, hanti, hstage⟩ :=
    run_invariants hE hO p.stem p.reservoir hcs.1 hcs.2 hp r hf hdl
  have hLegal : maidenLegal E r := by
    intro i
    exact ⟨(hP i).1, hmem i, hanti (Nat.le_succ i), (hdl i).2⟩
  have hdW : maidenDeathWins E r := by
    by_contra hdw
    exact hn ⟨hLegal, hdw⟩
  have hyx : Set.range (fun i => (r i).2) ⊆ p.reservoir := by
    rintro b ⟨i, rfl⟩
    exact (hP i).2 (hmem i)
  have hcondy : ∀ c ∈ p.stem, ∀ b ∈ Set.range (fun i => (r i).2), c < b := by
    rintro c hc b ⟨i, rfl⟩
    exact hcs.2 c hc _ (hyx ⟨i, rfl⟩)
  refine ⟨MathiasPoset.mk p.stem (Set.range fun i => (r i).2) ⟨hdW, hcondy⟩, ?_, rfl, ?_⟩
  · refine (MathiasPoset.le_iff _ _).2 ⟨subset_rfl, hyx, ?_⟩
    intro b hb
    obtain ⟨h1, h2⟩ := Finset.mem_sdiff.1 (Finset.mem_coe.1 hb)
    exact absurd h1 h2
  · exact completely_ugly_of_run hE p.stem p.reservoir hbad hcs.2 _ hdW hyx (fun i => (r i).2) hmono
      rfl (fun i => (r i).1) hanti hmem hstage

end Halbeisen
