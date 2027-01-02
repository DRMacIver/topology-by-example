/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.RichTrees.Basic

/-!
# Finite frames in rich trees

A frame is a finite tree in which some nodes are marked as good. A frame lies in a rich tree if its
marked nodes are good in the tree and its nodes above the letter at infinity, at a marked node, are
present above all numbers left to treat. Every such frame extends to
make progress at each leaf and at each marked node.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter OnePoint

namespace TopologyByExample.RichTrees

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

theorem dull_eq_absent : dull F = absent ↔ F = absent := by
  cases F <;> simp only [dull, reduceCtorEq]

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
    simp only [ne_eq, reduceCtorEq, not_false_eq_true]
  | good k C I =>
    obtain ⟨k', C', I', rfl, -⟩ := h
    simp only [ne_eq, reduceCtorEq, not_false_eq_true]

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
    refine ⟨good 0 Fin.elim0 leaf, ⟨⟨h, ht⟩, ⟨h.quot _, hg.infty⟩, fun i ↦ i.elim0, hg, nofun,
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
      · simpa only [↓reduceIte, ne_eq] using hFg.ne_absent
      · simpa only [↓reduceIte] using hFg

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

end Frame

end TopologyByExample.RichTrees
