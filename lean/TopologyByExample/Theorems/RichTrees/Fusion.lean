/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.RichTrees.Frames

/-!
# Fusion of finite frames

The union of successive extensions of finite frames is a rich tree
in which all the frames fit, even when the ambient rich trees
decrease from step to step. We also show there are only countably
many frames.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter OnePoint

namespace TopologyByExample.RichTrees

namespace Frame

variable {κ : Bool} {F F' : Frame} {T R : Set Word} {k k' : ℕ} {C : Fin k → Frame} {I : Frame}
  {v : Letter} {t s : Word}

/-- The set of all nodes of the members of a sequence of frames. -/
def lim (F : ℕ → Frame) : Set Word := {t | ∃ n, t ∈ nodes (F n)}

/-- A sequence of extensions of frames in trees. -/
structure Chain (κ : Bool) (F : ℕ → Frame) (T : ℕ → Set Word) : Prop where
  ext : ∀ n, Ext κ (F n) (F (n + 1))
  fits : ∀ n, Fits κ (F n) (T n)

section Chain

variable {F : ℕ → Frame} {T : ℕ → Set Word}

theorem Chain.nodes_mono (h : Chain κ F T) : Monotone fun n ↦ nodes (F n) :=
  monotone_nat_of_le_succ fun n ↦ (h.ext n).nodes_subset

theorem Chain.shift (h : Chain κ F T) (n : ℕ) :
    Chain κ (fun i ↦ F (i + n)) fun i ↦ T (i + n) :=
  ⟨fun i ↦ by rw [show i + 1 + n = i + n + 1 by lia]; exact h.ext _, fun i ↦ h.fits _⟩

theorem Chain.lim_shift (h : Chain κ F T) (n : ℕ) : lim (fun i ↦ F (i + n)) = lim F := by
  ext t
  exact ⟨fun ⟨i, hi⟩ ↦ ⟨_, hi⟩, fun ⟨i, hi⟩ ↦ ⟨i, h.nodes_mono (Nat.le_add_right i n) hi⟩⟩

theorem Chain.child (h : Chain κ F T) (hv : child (F 0) v ≠ absent) :
    Chain κ (fun n ↦ Frame.child (F n) v) fun n ↦ quot (T n) v := by
  have h1 (n : ℕ) : Frame.child (F n) v ≠ absent :=
    singleton_mem_nodes.mp (h.nodes_mono (Nat.zero_le n) (singleton_mem_nodes.mpr hv))
  exact ⟨fun n ↦ (h.ext n).child (h1 n), fun n ↦ (h.fits n).child v⟩

/-- The root of the frame is marked, with a given bound. -/
def IsGood (F : Frame) (k : ℕ) : Prop := ∃ C I, F = good k C I

theorem Ext.isGood {F F' : Frame} (h : Ext κ F F') (hF : IsGood F k) : ∃ k', IsGood F' k' := by
  obtain ⟨C, I, rfl⟩ := hF
  obtain ⟨k', C', I', rfl, -⟩ := h
  exact ⟨k', C', I', rfl⟩

theorem Ext.good_data {F F' : Frame} (h : Ext κ F F') (hF : IsGood F k) (hF' : IsGood F' k') :
    k < k' ∧ Prog κ k k' {a : ℕ | Frame.child F' a ≠ absent} ∧
      (∀ a : ℕ, k ≤ a → Frame.child F' a ≠ absent →
        nodes (Frame.child F ∞) ⊆ nodes (Frame.child F' a)) ∧
      ∀ a : ℕ, a < k → Frame.child F a = absent → Frame.child F' a = absent := by
  obtain ⟨C, I, rfl⟩ := hF
  obtain ⟨C'', I'', rfl⟩ := hF'
  obtain ⟨k'', C', I', he, h1, -, h2, h3, h4⟩ := h
  obtain ⟨rfl, h5, rfl⟩ := Frame.good.inj he
  obtain rfl := eq_of_heq h5
  refine ⟨h1, h3, h4, fun a ha hC ↦ ?_⟩
  have h6 := h2 ⟨a, ha⟩
  rw [show C ⟨a, ha⟩ = absent from (kids_coe ha).symm.trans hC] at h6
  exact h6

theorem Chain.exists_bounds (h : Chain κ F T) (h0 : IsGood (F 0) k) :
    ∃ b : ℕ → ℕ, StrictMono b ∧ b 0 = k ∧ ∀ n, IsGood (F n) (b n) := by
  have h1 (n : ℕ) : ∃ b, IsGood (F n) b := by
    induction n with
    | zero => exact ⟨k, h0⟩
    | succ n ih => exact (h.ext n).isGood ih.choose_spec
  choose b hb using h1
  refine ⟨b, strictMono_nat_of_lt_succ fun n ↦ ((h.ext n).good_data (hb n) (hb _)).1, ?_, hb⟩
  obtain ⟨C, I, h2⟩ := h0
  obtain ⟨C', I', h3⟩ := hb 0
  exact (Frame.good.inj (h3.symm.trans h2)).1

theorem Chain.tight (h : Chain κ F T) (h0 : IsGood (F 0) k) {a : ℕ} (ha : k ≤ a)
    (haU : [(a : Letter)] ∈ lim F) : nodes (Frame.child (F 0) ∞) ⊆ quot (lim F) a := by
  classical
  obtain ⟨b, hb, rfl, hbF⟩ := h.exists_bounds h0
  have hex : ∃ m, a < b m := ⟨a + 1, (Nat.lt_succ_self a).trans_le hb.le_apply⟩
  obtain ⟨n, hn⟩ : ∃ n, Nat.find hex = n + 1 := by
    refine Nat.exists_eq_succ_of_ne_zero fun h ↦ ?_
    have := Nat.find_spec hex
    rw [h] at this
    exact this.not_ge ha
  have h1 : a < b (n + 1) := hn ▸ Nat.find_spec hex
  have h2 : b n ≤ a := not_lt.mp (Nat.find_min hex (by lia))
  have h3 : Frame.child (F (n + 1)) a ≠ absent := by
    intro hab
    have h4 (m : ℕ) : Frame.child (F (n + 1 + m)) a = absent := by
      induction m with
      | zero => exact hab
      | succ m ih =>
        refine ((h.ext (n + 1 + m)).good_data (hbF _) (hbF _)).2.2.2 a ?_ ih
        exact h1.trans_le (hb.monotone (Nat.le_add_right _ _))
    obtain ⟨m, hm⟩ := haU
    exact singleton_mem_nodes.mp (h.nodes_mono (Nat.le_add_left m (n + 1)) hm) (h4 m)
  refine (quot_mono (h.nodes_mono (Nat.zero_le n)) ∞).trans
    ((((h.ext n).good_data (hbF n) (hbF _)).2.2.1 a h2 h3).trans fun t ht ↦ ⟨n + 1, ht⟩)

theorem Chain.good (h : Chain κ F T) (h0 : IsGood (F 0) k) : Good κ (lim F) := by
  obtain ⟨b, hb, rfl, hbF⟩ := h.exists_bounds h0
  refine ⟨⟨0, ?_⟩, big_of_prog hb fun n ↦
    ((h.ext n).good_data (hbF n) (hbF _)).2.1.mono fun a ha ↦ ⟨n + 1, ha⟩, fun r ⟨n, hn⟩ ↦ ?_⟩
  · obtain ⟨C, I, h1⟩ := h0
    have h2 := h.fits 0
    rw [h1] at h2 ⊢
    exact h2.2.2.2.2.1
  · filter_upwards [eventually_ge_atTop (b n)] with a ha haU
    have h1 : IsGood ((fun i ↦ F (i + n)) 0) (b n) := by
      simpa only [Nat.zero_add] using hbF n
    have h2 := (h.shift n).tight h1 ha (by rwa [h.lim_shift])
    rw [h.lim_shift] at h2
    exact h2 (by rw [Nat.zero_add]; exact hn)

theorem exists_good_of_child
    (hg : ∃ t ∈ lim fun n ↦ Frame.child (F n) v,
      Good κ (res (lim fun n ↦ Frame.child (F n) v) t)) :
    ∃ t ∈ lim F, Good κ (res (lim F) t) := by
  obtain ⟨t, ht, hg⟩ := hg
  exact ⟨v :: t, ht, hg⟩

theorem Chain.exists_good_of_hasGood (h : Chain κ F T) (h0 : HasGood (F 0)) :
    ∃ t ∈ lim F, Good κ (res (lim F) t) := by
  induction hF : F 0 generalizing F T with
  | absent => rw [hF] at h0; exact h0.elim
  | leaf => rw [hF] at h0; exact h0.elim
  | branch k C I hC hI =>
    rw [hF] at h0
    rcases h0 with h0 | ⟨i, h0⟩
    · have h1 : Frame.child (F 0) ∞ = I := by rw [hF]; rfl
      have h2 : Frame.child (F 0) ∞ ≠ absent := h1 ▸ h0.ne_absent
      exact exists_good_of_child (hI (h.child h2) (h1 ▸ h0) h1)
    · have h1 : Frame.child (F 0) ((i : ℕ) : Letter) = C i := by rw [hF]; exact kids_fin i
      have h2 : Frame.child (F 0) ((i : ℕ) : Letter) ≠ absent := h1 ▸ h0.ne_absent
      exact exists_good_of_child (hC i (h.child h2) (h1 ▸ h0) h1)
  | good k C I => exact ⟨[], ⟨0, by rw [hF, nil_mem_nodes]; exact nofun⟩, h.good ⟨C, I, hF⟩⟩

theorem Chain.exists_good (h : Chain κ F T) (h0 : F 0 ≠ absent) :
    ∃ t ∈ lim F, Good κ (res (lim F) t) := by
  induction hF : F 0 generalizing F T with
  | absent => exact (h0 hF).elim
  | leaf =>
    have h1 := h.ext 0
    rw [hF] at h1
    have h2 := (h.shift 1).exists_good_of_hasGood h1
    rwa [h.lim_shift] at h2
  | branch k C I hC hI =>
    have h1 := (h.fits 0)
    rw [hF] at h1
    rcases h1.2.2.2 with h1 | ⟨i, h1⟩
    · have h3 : Frame.child (F 0) ∞ = I := by rw [hF]; rfl
      have h2 : Frame.child (F 0) ∞ ≠ absent := h3 ▸ h1
      exact exists_good_of_child (hI (h.child h2) h2 h3)
    · have h3 : Frame.child (F 0) ((i : ℕ) : Letter) = C i := by rw [hF]; exact kids_fin i
      have h2 : Frame.child (F 0) ((i : ℕ) : Letter) ≠ absent := h3 ▸ h1
      exact exists_good_of_child (hC i (h.child h2) h2 h3)
  | good k C I => exact ⟨[], ⟨0, h0⟩, h.good ⟨C, I, hF⟩⟩

theorem Chain.rich (h : Chain κ F T) : Rich κ (lim F) := by
  have key (s : Word) : ∀ {F : ℕ → Frame} {T : ℕ → Set Word}, Chain κ F T → s ∈ nodes (F 0) →
      ∃ t, s ++ t ∈ lim F ∧ Good κ (res (lim F) (s ++ t)) := by
    induction s with
    | nil => exact fun h hs ↦ h.exists_good hs
    | cons v s ih =>
      intro F T h hs
      exact ih (h.child (ne_absent_of_mem hs)) hs
  refine ⟨fun s t ⟨n, hn⟩ ↦ ⟨n, nodes_pre hn⟩, fun s ⟨n, hn⟩ ↦ ?_⟩
  have h1 := key s (h.shift n) (by simpa only [Nat.zero_add] using hn)
  rwa [h.lim_shift] at h1

theorem Chain.fits_lim (h : Chain κ F T) : Fits κ (F 0) (lim F) := by
  have hsub (n : ℕ) : nodes (F n) ⊆ lim F := fun t ht ↦ ⟨n, ht⟩
  induction hF : F 0 generalizing F T with
  | absent => trivial
  | leaf => exact ⟨h.rich, 0, by rw [hF, nil_mem_nodes]; exact nofun⟩
  | branch k C I hC hI =>
    have h1 := h.fits 0
    rw [hF] at h1
    refine ⟨⟨h.rich, 0, by rw [hF, nil_mem_nodes]; exact nofun⟩, ?_, fun i ↦ ?_, h1.2.2.2⟩
    · by_cases hIa : I = absent
      · subst hIa
        trivial
      · have h3 : Frame.child (F 0) ∞ = I := by rw [hF]; rfl
        exact hI (h.child (h3 ▸ hIa)) (fun n t ht ↦ ⟨n, ht⟩) h3
    · by_cases hCa : C i = absent
      · rw [hCa]
        trivial
      · have h3 : Frame.child (F 0) ((i : ℕ) : Letter) = C i := by rw [hF]; exact kids_fin i
        exact hC i (h.child (h3 ▸ hCa)) (fun n t ht ↦ ⟨n, ht⟩) h3
  | good k C I hC hI =>
    have h0 : IsGood (F 0) k := ⟨C, I, hF⟩
    have h1 := h.fits 0
    rw [hF] at h1
    have hIa := h1.2.2.2.2.1
    have h3 : Frame.child (F 0) ∞ = I := by rw [hF]; rfl
    refine ⟨⟨h.rich, 0, by rw [hF, nil_mem_nodes]; exact nofun⟩,
      hI (h.child (h3 ▸ hIa)) (fun n t ht ↦ ⟨n, ht⟩) h3, fun i ↦ ?_, h.good h0, hIa,
      fun i ⟨n, hn⟩ hCa ↦ ?_, fun a ha haU ↦ h3 ▸ h.tight h0 ha haU⟩
    · by_cases hCa : C i = absent
      · rw [hCa]
        trivial
      · have h3 : Frame.child (F 0) ((i : ℕ) : Letter) = C i := by rw [hF]; exact kids_fin i
        exact hC i (h.child (h3 ▸ hCa)) (fun n t ht ↦ ⟨n, ht⟩) h3
    · obtain ⟨b, hb, rfl, hbF⟩ := h.exists_bounds h0
      have h4 (m : ℕ) : Frame.child (F m) ((i : ℕ) : Letter) = absent := by
        induction m with
        | zero => rw [hF]; exact (kids_fin i).trans hCa
        | succ m ih =>
          exact ((h.ext m).good_data (hbF _) (hbF _)).2.2.2 i
            (i.isLt.trans_le (hb.monotone (Nat.zero_le m))) ih
      exact hn (h4 n)

end Chain

/-- **Fusion.** If every frame in a tree of one family lies in a smaller tree of the next family,
then every frame in a tree of the first family lies in a rich tree that is contained in trees of
all the families. -/
theorem fusion {S : ℕ → Set (Set Word)}
    (hS : ∀ n, ∀ T ∈ S n, ∀ F, F ≠ absent → Fits κ F T → ∃ T' ∈ S (n + 1), T' ⊆ T ∧ Fits κ F T')
    (hT : T ∈ S 0) (hF : F ≠ absent) (h : Fits κ F T) :
    ∃ T', Fits κ F T' ∧ T' ⊆ T ∧ ∀ n, ∃ R ∈ S n, T' ⊆ R := by
  let P (n : ℕ) := {p : Set Word × Frame // p.1 ∈ S n ∧ p.2 ≠ absent ∧ Fits κ p.2 p.1}
  have step (n : ℕ) (p : P n) : ∃ q : P (n + 1), q.val.1 ⊆ p.val.1 ∧ Ext κ p.val.2 q.val.2 := by
    obtain ⟨T', hT', hTT', hFT'⟩ := hS n _ p.property.1 _ p.property.2.1 p.property.2.2
    obtain ⟨F', hFF', hF'⟩ := hFT'.exists_ext
    exact ⟨⟨(T', F'), hT', hFF'.ne_absent p.property.2.1, hF'⟩, hTT', hFF'⟩
  choose next h1 h2 using step
  let p : ∀ n, P n := Nat.rec ⟨(T, F), hT, hF, h⟩ next
  have hc : Chain κ (fun n ↦ (p n).val.2) fun n ↦ (p n).val.1 :=
    ⟨fun n ↦ h2 n (p n), fun n ↦ (p n).property.2.2⟩
  have hanti : Antitone fun n ↦ (p n).val.1 := antitone_nat_of_succ_le fun n ↦ h1 n (p n)
  have hsub (n : ℕ) : lim (fun n ↦ (p n).val.2) ⊆ (p n).val.1 := by
    rintro t ⟨m, hm⟩
    rcases le_total m n with h | h
    · exact (hc.fits n).nodes_subset (hc.nodes_mono h hm)
    · exact hanti h ((hc.fits m).nodes_subset hm)
  exact ⟨_, hc.fits_lim, hsub 0, fun n ↦ ⟨_, (p n).property.1, hsub n⟩⟩

/-! ### Countability -/

/-- Frames of bounded depth. -/
def level : ℕ → Set Frame
  | 0 => ∅
  | n + 1 => {absent, leaf} ∪
      ⋃ k, (range fun p : (Fin k → level n) × level n ↦ branch k (fun i ↦ (p.1 i).val) p.2.val) ∪
        range fun p : (Fin k → level n) × level n ↦ good k (fun i ↦ (p.1 i).val) p.2.val

theorem level_countable (n : ℕ) : (level n).Countable := by
  induction n with
  | zero => exact countable_empty
  | succ n ih =>
    have := ih.to_subtype
    exact ((countable_singleton _).insert _).union
      (countable_iUnion fun k ↦ (countable_range _).union (countable_range _))

theorem level_mono : Monotone level := by
  refine monotone_nat_of_le_succ fun n ↦ ?_
  induction n with
  | zero => exact empty_subset _
  | succ n ih =>
    rintro F (hF | hF)
    · exact .inl hF
    · obtain ⟨k, hF⟩ := mem_iUnion.mp hF
      refine .inr (mem_iUnion.mpr ⟨k, ?_⟩)
      rcases hF with ⟨p, rfl⟩ | ⟨p, rfl⟩
      · exact .inl ⟨(fun i ↦ ⟨_, ih (p.1 i).property⟩, ⟨_, ih p.2.property⟩), rfl⟩
      · exact .inr ⟨(fun i ↦ ⟨_, ih (p.1 i).property⟩, ⟨_, ih p.2.property⟩), rfl⟩

theorem exists_level (F : Frame) : ∃ n, F ∈ level n := by
  have key (k : ℕ) (C : Fin k → Frame) (I : Frame) (hC : ∀ i, ∃ n, C i ∈ level n)
      (hI : ∃ n, I ∈ level n) : ∃ n, I ∈ level n ∧ ∀ i, C i ∈ level n := by
    choose m hm using hC
    obtain ⟨n, hn⟩ := hI
    exact ⟨max n (Finset.univ.sup m), level_mono (le_max_left _ _) hn, fun i ↦
      level_mono ((Finset.le_sup (Finset.mem_univ i)).trans (le_max_right _ _)) (hm i)⟩
  induction F with
  | absent => exact ⟨1, .inl (.inl rfl)⟩
  | leaf => exact ⟨1, .inl (.inr rfl)⟩
  | branch k C I hC hI =>
    obtain ⟨n, hn, hn'⟩ := key k C I hC hI
    exact ⟨n + 1, .inr (mem_iUnion.mpr ⟨k, .inl ⟨(fun i ↦ ⟨_, hn' i⟩, ⟨_, hn⟩), rfl⟩⟩)⟩
  | good k C I hC hI =>
    obtain ⟨n, hn, hn'⟩ := key k C I hC hI
    exact ⟨n + 1, .inr (mem_iUnion.mpr ⟨k, .inr ⟨(fun i ↦ ⟨_, hn' i⟩, ⟨_, hn⟩), rfl⟩⟩)⟩

/-- There are countably many frames. -/
theorem countable_frame : Countable Frame :=
  countable_univ_iff.mp <| (countable_iUnion level_countable).mono fun F _ ↦
    mem_iUnion.mpr (exists_level F)

end Frame

end TopologyByExample.RichTrees
