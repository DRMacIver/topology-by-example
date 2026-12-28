/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RichTrees

/-!
# Finite frames in rich trees

A frame is a finite tree in which some nodes are marked as good. A frame lies in a rich tree if its
marked nodes are good in the tree and its nodes above the letter at infinity, at a marked node, are
present above all numbers that are not yet treated by the frame. We show that every frame in a rich
tree has an extension that makes progress at all its nodes, and that the union of a sequence of
such extensions is a rich tree in which all the frames lie, also if the rich tree decreases from
step to step.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter OnePoint

namespace TopologyByExample.OpenProblems.Resolved.RichTrees

/-- Finite frames. A node is absent, a leaf, or it has explicit successors for all numbers below a
bound and for the letter at infinity; in the last case it may be marked as good. -/
inductive Frame
  | absent : Frame
  | leaf : Frame
  | branch (k : ℕ) (C : Fin k → Frame) (I : Frame) : Frame
  | good (k : ℕ) (C : Fin k → Frame) (I : Frame) : Frame

namespace Frame

/-- The frame above a letter, for a given list of successors. -/
def kids (k : ℕ) (C : Fin k → Frame) (I : Frame) (v : Letter) : Frame :=
  @OnePoint.rec ℕ (fun _ ↦ Frame) I (fun i ↦ if h : i < k then C ⟨i, h⟩ else absent) v

/-- The frame above a letter. -/
def child : Frame → Letter → Frame
  | absent, _ => absent
  | leaf, _ => absent
  | branch k C I, v => kids k C I v
  | good k C I, v => kids k C I v

/-- The frame above a word. -/
def sub : Frame → Word → Frame
  | F, [] => F
  | F, v :: t => sub (child F v) t

/-- The nodes of a frame. -/
def nodes (F : Frame) : Set Word := {t | sub F t ≠ absent}

variable {κ : Bool} {F F' : Frame} {T R : Set Word} {k k' : ℕ} {C : Fin k → Frame} {I : Frame}
  {v : Letter} {t s : Word}

theorem kids_infty : kids k C I ∞ = I := rfl

theorem kids_coe {i : ℕ} (h : i < k) : kids k C I (i : Letter) = C ⟨i, h⟩ := dite_eq_left h

theorem kids_fin (i : Fin k) : kids k C I ((i : ℕ) : Letter) = C i := kids_coe i.isLt

theorem kids_coe_of_le {i : ℕ} (h : k ≤ i) : kids k C I (i : Letter) = absent :=
  dite_eq_right h.not_gt

theorem sub_absent (t : Word) : sub absent t = absent := by
  induction t with
  | nil => rfl
  | cons v t ih => exact ih

theorem sub_append (F : Frame) (s t : Word) : sub F (s ++ t) = sub (sub F s) t := by
  induction s generalizing F with
  | nil => rfl
  | cons v s ih => exact ih _

theorem cons_mem_nodes : v :: t ∈ nodes F ↔ t ∈ nodes (child F v) := Iff.rfl

theorem nil_mem_nodes : [] ∈ nodes F ↔ F ≠ absent := Iff.rfl

theorem singleton_mem_nodes : [v] ∈ nodes F ↔ child F v ≠ absent := Iff.rfl

theorem quot_nodes : quot (nodes F) v = nodes (child F v) := rfl

theorem ne_absent_of_mem (h : t ∈ nodes F) : F ≠ absent := by
  rintro rfl
  exact h (sub_absent t)

theorem nodes_pre (h : s ++ t ∈ nodes F) : s ∈ nodes F := fun hs ↦
  h (by rw [sub_append, hs, sub_absent])

theorem nodes_finite (F : Frame) : (nodes F).Finite := by
  have key (k : ℕ) (C : Fin k → Frame) (I : Frame) (hC : ∀ i, (nodes (C i)).Finite)
      (hI : (nodes I).Finite) (F : Frame) (hF : ∀ v, child F v = kids k C I v) :
      (nodes F).Finite := by
    refine (((finite_singleton []).union (hI.image (List.cons ∞))).union
      (finite_iUnion fun i : Fin k ↦ (hC i).image (List.cons ((i : ℕ) : Letter)))).subset ?_
    rintro (_ | ⟨v, t⟩) ht
    · exact .inl (.inl rfl)
    · rw [cons_mem_nodes, hF] at ht
      induction v using OnePoint.rec with
      | infty => exact .inl (.inr ⟨t, ht, rfl⟩)
      | coe a =>
        rcases lt_or_ge a k with h | h
        · rw [kids_coe h] at ht
          exact .inr (mem_iUnion.mpr ⟨⟨a, h⟩, t, ht, rfl⟩)
        · rw [kids_coe_of_le h] at ht
          exact (ne_absent_of_mem ht rfl).elim
  induction F with
  | absent => exact finite_empty.subset fun t ht ↦ ne_absent_of_mem ht rfl
  | leaf =>
    refine (finite_singleton []).subset ?_
    rintro (_ | ⟨v, t⟩) ht
    · rfl
    · exact (ne_absent_of_mem (F := child leaf v) ht rfl).elim
  | branch k C I hC hI => exact key k C I hC hI _ fun _ ↦ rfl
  | good k C I hC hI => exact key k C I hC hI _ fun _ ↦ rfl

/-- The frame lies in the tree. -/
def Fits (κ : Bool) : Frame → Set Word → Prop
  | absent, _ => True
  | leaf, T => Rich κ T ∧ [] ∈ T
  | branch k C I, T => (Rich κ T ∧ [] ∈ T) ∧ Fits κ I (quot T ∞) ∧
      (∀ i : Fin k, Fits κ (C i) (quot T ((i : ℕ) : Letter))) ∧ (I ≠ absent ∨ ∃ i, C i ≠ absent)
  | good k C I, T => (Rich κ T ∧ [] ∈ T) ∧ Fits κ I (quot T ∞) ∧
      (∀ i : Fin k, Fits κ (C i) (quot T ((i : ℕ) : Letter))) ∧ Good κ T ∧ I ≠ absent ∧
      (∀ i : Fin k, [((i : ℕ) : Letter)] ∈ T → C i ≠ absent) ∧
      ∀ a : ℕ, k ≤ a → [(a : Letter)] ∈ T → nodes I ⊆ quot T a

theorem Fits.rich (h : Fits κ F T) (hF : F ≠ absent) : Rich κ T ∧ [] ∈ T := by
  cases F with
  | absent => exact (hF rfl).elim
  | leaf => exact h
  | branch k C I => exact h.1
  | good k C I => exact h.1

theorem Fits.child (h : Fits κ F T) (v : Letter) : Fits κ (child F v) (quot T v) := by
  have key (k : ℕ) (C : Fin k → Frame) (I : Frame) (hI : Fits κ I (quot T ∞))
      (hC : ∀ i : Fin k, Fits κ (C i) (quot T ((i : ℕ) : Letter))) :
      Fits κ (kids k C I v) (quot T v) := by
    induction v using OnePoint.rec with
    | infty => exact hI
    | coe a =>
      rcases lt_or_ge a k with h | h
      · rw [kids_coe h]
        exact hC ⟨a, h⟩
      · rw [kids_coe_of_le h]
        trivial
  cases F with
  | absent => trivial
  | leaf => trivial
  | branch k C I => exact key k C I h.2.1 h.2.2.1
  | good k C I => exact key k C I h.2.1 h.2.2.1

theorem Fits.sub (h : Fits κ F T) (t : Word) : Fits κ (sub F t) (res T t) := by
  induction t generalizing F T with
  | nil => exact h
  | cons v t ih => exact ih (h.child v)

theorem Fits.nodes_subset (h : Fits κ F T) : nodes F ⊆ T := fun t ht ↦ by
  have h1 := ((h.sub t).rich ht).2
  rwa [mem_res, List.append_nil] at h1

/-- The frame without marks. -/
def dull : Frame → Frame
  | absent => absent
  | leaf => leaf
  | branch k C I => branch k (fun i ↦ dull (C i)) (dull I)
  | good k C I => branch k (fun i ↦ dull (C i)) (dull I)

theorem dull_eq_absent : dull F = absent ↔ F = absent := by cases F <;> simp [dull]

theorem child_dull : child (dull F) v = dull (child F v) := by
  have key (k : ℕ) (C : Fin k → Frame) (I : Frame) :
      kids k (fun i ↦ dull (C i)) (dull I) v = dull (kids k C I v) := by
    induction v using OnePoint.rec with
    | infty => rfl
    | coe a =>
      rcases lt_or_ge a k with h | h
      · rw [kids_coe h, kids_coe h]
      · rw [kids_coe_of_le h, kids_coe_of_le h]
        rfl
  cases F with
  | absent => rfl
  | leaf => rfl
  | branch k C I => exact key k C I
  | good k C I => exact key k C I

theorem nodes_dull : nodes (dull F) = nodes F := by
  ext t
  induction t generalizing F with
  | nil => exact not_congr dull_eq_absent
  | cons v t ih => rw [cons_mem_nodes, child_dull, ih, cons_mem_nodes]

theorem Fits.dull (h : Fits κ F T) (hF : F ≠ absent) (hR : Rich κ R) (hn : nodes F ⊆ R) :
    Fits κ (dull F) R := by
  have h0 : [] ∈ R := hn hF
  induction F generalizing T R with
  | absent => trivial
  | leaf => exact ⟨hR, h0⟩
  | branch k C I hC hI =>
    refine ⟨⟨hR, h0⟩, ?_, fun i ↦ ?_, h.2.2.2.imp (mt dull_eq_absent.mp)
      fun ⟨i, hi⟩ ↦ ⟨i, mt dull_eq_absent.mp hi⟩⟩
    · by_cases hIa : I = absent
      · subst hIa
        trivial
      · have h1 : nodes I ⊆ quot R ∞ := quot_mono hn ∞
        exact hI h.2.1 hIa (hR.quot _) h1 (h1 hIa)
    · change Fits κ (Frame.dull (C i)) _
      by_cases hCa : C i = absent
      · rw [hCa]
        trivial
      · have h1 : nodes (C i) ⊆ quot R ((i : ℕ) : Letter) := by
          have : nodes (kids k C I ((i : ℕ) : Letter)) ⊆ quot R ((i : ℕ) : Letter) :=
            quot_mono hn ((i : ℕ) : Letter)
          rwa [kids_fin] at this
        exact hC i (h.2.2.1 i) hCa (hR.quot _) h1 (h1 hCa)
  | good k C I hC hI =>
    refine ⟨⟨hR, h0⟩, ?_, fun i ↦ ?_, .inl (mt dull_eq_absent.mp h.2.2.2.2.1)⟩
    · have h1 : nodes I ⊆ quot R ∞ := quot_mono hn ∞
      exact hI h.2.1 h.2.2.2.2.1 (hR.quot _) h1 (h1 h.2.2.2.2.1)
    · change Fits κ (Frame.dull (C i)) _
      by_cases hCa : C i = absent
      · rw [hCa]
        trivial
      · have h1 : nodes (C i) ⊆ quot R ((i : ℕ) : Letter) := by
          have : nodes (kids k C I ((i : ℕ) : Letter)) ⊆ quot R ((i : ℕ) : Letter) :=
            quot_mono hn ((i : ℕ) : Letter)
          rwa [kids_fin] at this
        exact hC i (h.2.2.1 i) hCa (hR.quot _) h1 (h1 hCa)

/-- The frame has a marked node. -/
def HasGood : Frame → Prop
  | absent => False
  | leaf => False
  | branch _ C I => HasGood I ∨ ∃ i, HasGood (C i)
  | good _ _ _ => True

/-- The second frame extends the first one, with progress at all leaves and at all marked nodes. -/
def Ext (κ : Bool) : Frame → Frame → Prop
  | absent, F' => F' = absent
  | leaf, F' => HasGood F'
  | branch k C I, F' => ∃ C' I', F' = branch k C' I' ∧ Ext κ I I' ∧ ∀ i, Ext κ (C i) (C' i)
  | good k C I, F' => ∃ k' C' I', F' = good k' C' I' ∧ k < k' ∧ Ext κ I I' ∧
      (∀ i : Fin k, Ext κ (C i) (kids k' C' I' ((i : ℕ) : Letter))) ∧
      Prog κ k k' {a : ℕ | kids k' C' I' (a : Letter) ≠ absent} ∧
      ∀ a : ℕ, k ≤ a → kids k' C' I' (a : Letter) ≠ absent → nodes I ⊆ nodes (kids k' C' I' a)

theorem HasGood.ne_absent (h : HasGood F) : F ≠ absent := by
  rintro rfl
  exact h

theorem Ext.ne_absent (h : Ext κ F F') (hF : F ≠ absent) : F' ≠ absent := by
  cases F with
  | absent => exact (hF rfl).elim
  | leaf => exact h.ne_absent
  | branch k C I =>
    obtain ⟨C', I', rfl, -⟩ := h
    simp
  | good k C I =>
    obtain ⟨k', C', I', rfl, -⟩ := h
    simp

theorem Ext.child (h : Ext κ F F') (hv : child F v ≠ absent) :
    Ext κ (child F v) (Frame.child F' v) := by
  cases F with
  | absent => exact (hv rfl).elim
  | leaf => exact (hv rfl).elim
  | branch k C I =>
    obtain ⟨C', I', rfl, hI, hC⟩ := h
    induction v using OnePoint.rec with
    | infty => exact hI
    | coe a =>
      have ha : a < k := not_le.mp fun h ↦ hv (kids_coe_of_le h)
      simp only [Frame.child, kids_coe ha]
      exact hC _
  | good k C I =>
    obtain ⟨k', C', I', rfl, -, hI, hC, -⟩ := h
    induction v using OnePoint.rec with
    | infty => exact hI
    | coe a =>
      have ha : a < k := not_le.mp fun h ↦ hv (kids_coe_of_le h)
      simp only [Frame.child, kids_coe ha]
      exact hC ⟨a, ha⟩

theorem Ext.nodes_subset (h : Ext κ F F') : nodes F ⊆ nodes F' := by
  intro t ht
  induction t generalizing F F' with
  | nil => exact h.ne_absent ht
  | cons v t ih =>
    have hv : Frame.child F v ≠ absent := ne_absent_of_mem (cons_mem_nodes.mp ht)
    exact ih (h.child hv) ht

theorem exists_frame_of_good (h : Rich κ T) (ht : t ∈ T) (hg : Good κ (res T t)) :
    ∃ F, Fits κ F T ∧ HasGood F := by
  induction t generalizing T with
  | nil =>
    refine ⟨good 0 Fin.elim0 leaf, ⟨⟨h, ht⟩, ⟨h.quot _, hg.infty⟩, fun i ↦ i.elim0, hg, by simp,
      fun i ↦ i.elim0, fun a _ ha ↦ ?_⟩, trivial⟩
    rintro (_ | ⟨v, t⟩) ht'
    · exact ha
    · exact (ne_absent_of_mem (F := child leaf v) ht' rfl).elim
  | cons v t ih =>
    obtain ⟨F, hF, hFg⟩ := ih (h.quot v) ht hg
    induction v using OnePoint.rec with
    | infty =>
      exact ⟨branch 0 Fin.elim0 F, ⟨⟨h, h.nil ht⟩, hF, fun i ↦ i.elim0, .inl hFg.ne_absent⟩,
        .inl hFg⟩
    | coe a =>
      refine ⟨branch (a + 1) (fun i ↦ if i.val = a then F else absent) absent,
        ⟨⟨h, h.nil ht⟩, trivial, fun i ↦ ?_, .inr ⟨⟨a, by lia⟩, ?_⟩⟩, .inr ⟨⟨a, by lia⟩, ?_⟩⟩
      · change Fits κ (if i.val = a then F else absent) _
        by_cases hi : i.val = a
        · rw [ite_eq_left hi, hi]
          exact hF
        · rw [ite_eq_right hi]
          trivial
      · simpa using hFg.ne_absent
      · simpa using hFg

/-- Every frame in a rich tree has an extension that makes progress. -/
theorem Fits.exists_ext (h : Fits κ F T) : ∃ F', Ext κ F F' ∧ Fits κ F' T := by
  classical
  induction F generalizing T with
  | absent => exact ⟨absent, rfl, trivial⟩
  | leaf =>
    obtain ⟨t, ht, hg⟩ := h.1.good [] h.2
    obtain ⟨F, hF, hFg⟩ := exists_frame_of_good h.1 ht hg
    exact ⟨F, hFg, hF⟩
  | branch k C I hC hI =>
    obtain ⟨I', hI', hIF⟩ := hI h.2.1
    choose C' hC' hCF using fun i ↦ hC i (h.2.2.1 i)
    exact ⟨branch k C' I', ⟨C', I', rfl, hI', hC'⟩, h.1, hIF, hCF,
      h.2.2.2.imp hI'.ne_absent fun ⟨i, hi⟩ ↦ ⟨i, (hC' i).ne_absent hi⟩⟩
  | good k C I hC hI =>
    obtain ⟨hT, hIT, hCT, hg, hIa, hCa, htight⟩ := h
    obtain ⟨I', hI', hIF⟩ := hI hIT
    choose C' hC' hCF using fun i ↦ hC i (hCT i)
    have h1 : ∀ᶠ a : ℕ in atTop, ∀ r ∈ nodes I', [(a : Letter)] ∈ T → (a : Letter) :: r ∈ T :=
      (eventually_all_finite (nodes_finite I')).mpr fun r hr ↦ hg.conv r (hIF.nodes_subset hr)
    obtain ⟨N, hN⟩ := eventually_atTop.mp h1
    obtain ⟨k', hk'N, hkk', hprog⟩ := hg.big.exists_prog k N
    let D (i : Fin k') : Frame := if hi : i.val < k then C' ⟨i, hi⟩ else
      if [((i : ℕ) : Letter)] ∈ T then Frame.dull I else absent
    have hD1 {i : ℕ} (hi : i < k) : D ⟨i, hi.trans hkk'⟩ = C' ⟨i, hi⟩ := dite_eq_left hi
    have hD2 {i : ℕ} (hi : k ≤ i) (hi' : i < k') : D ⟨i, hi'⟩ =
        if [(i : Letter)] ∈ T then Frame.dull I else absent := dite_eq_right hi.not_gt
    have hD3 {i : ℕ} (hi : i < k') (hT : [(i : Letter)] ∈ T) : D ⟨i, hi⟩ ≠ absent := by
      rcases lt_or_ge i k with h | h
      · rw [hD1 h]
        exact (hC' _).ne_absent (hCa ⟨i, h⟩ hT)
      · rw [hD2 h hi, ite_eq_left hT]
        exact mt dull_eq_absent.mp hIa
    refine ⟨good k' D I', ⟨k', D, I', rfl, hkk', hI', fun i ↦ ?_, ?_, fun a ha ha' ↦ ?_⟩,
      hT, hIF, ?_, hg, hI'.ne_absent hIa, fun i ↦ hD3 i.isLt, fun a ha hTa r hr ↦ ?_⟩
    · rw [kids_coe (i.isLt.trans hkk'), hD1 i.isLt]
      exact hC' i
    · refine hprog.congr fun i hi hTi ↦ ?_
      rw [mem_ofPred_eq, kids_coe hi]
      exact hD3 hi hTi
    · have hak : a < k' := not_le.mp fun h ↦ ha' (kids_coe_of_le h)
      rw [kids_coe hak, hD2 ha hak] at ha' ⊢
      split_ifs at ha' ⊢ with hTa
      · exact nodes_dull.ge
      · exact (ha' rfl).elim
    · rintro ⟨i, hi⟩
      rcases lt_or_ge i k with h | h
      · rw [hD1 h]
        exact hCF ⟨i, h⟩
      · rw [hD2 h hi]
        split_ifs with hTi
        · exact hIT.dull hIa (hT.1.quot _) (htight i h hTi)
        · trivial
    · exact hN a (hk'N.trans ha) r hr hTa

/-! ### Fusion -/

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
  | good k C I => exact ⟨[], ⟨0, by rw [hF, nil_mem_nodes]; simp⟩, h.good ⟨C, I, hF⟩⟩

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
  | leaf => exact ⟨h.rich, 0, by rw [hF, nil_mem_nodes]; simp⟩
  | branch k C I hC hI =>
    have h1 := h.fits 0
    rw [hF] at h1
    refine ⟨⟨h.rich, 0, by rw [hF, nil_mem_nodes]; simp⟩, ?_, fun i ↦ ?_, h1.2.2.2⟩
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
    refine ⟨⟨h.rich, 0, by rw [hF, nil_mem_nodes]; simp⟩,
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

end TopologyByExample.OpenProblems.Resolved.RichTrees
