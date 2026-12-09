/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# A normal space weakly determined by a selection: the space and its selection

The point set is `Pt`: a point `p`, the finite binary strings `str s`, and the infinite binary
sequences `br c`. The weak selection `psi` chooses

* between two strings, the one with the smaller code (`Encodable.encode`), and a string over `p`;
* between two sequences, the lexicographically smaller one;
* `p` over a sequence;
* between a string `s` and a sequence `b`: `b` if `s` is a prefix of `b`, and `s` otherwise.

`Pt` carries the selection topology of `psi`, so it is weakly determined by a selection by
definition. This file computes the rays of `psi` and the neighbourhoods of `p`: every
neighbourhood of `p` contains a set `nbhdP F H` obtained by removing finitely many strings and the
prefixes of finitely many sequences.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. It is not taken from a published source, is
not claimed as new, and has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WdsNotDs

open TopologyByExample.OpenProblems.RecentProgress3Part2

/-- The points: `p`, the finite binary strings, and the infinite binary sequences. -/
inductive Pt : Type
  /-- The special point. -/
  | p : Pt
  /-- A finite binary string (an isolated point). -/
  | str : List Bool → Pt
  /-- An infinite binary sequence (a point of the Cantor set). -/
  | br : (ℕ → Bool) → Pt

/-- `IsPre s c`: the string `s` is a prefix of the sequence `c`. -/
def IsPre (s : List Bool) (c : ℕ → Bool) : Prop :=
  ∀ i (h : i < s.length), c i = s[i]

/-- The string of the first `n` values of `c`. -/
def pre (c : ℕ → Bool) (n : ℕ) : List Bool :=
  List.ofFn fun i : Fin n => c i

@[simp] theorem length_pre (c : ℕ → Bool) (n : ℕ) : (pre c n).length = n := by
  simp [pre]

theorem isPre_pre_iff {c d : ℕ → Bool} {n : ℕ} : IsPre (pre c n) d ↔ ∀ i < n, d i = c i := by
  simp [IsPre, pre]

theorem isPre_pre (c : ℕ → Bool) (n : ℕ) : IsPre (pre c n) c :=
  isPre_pre_iff.2 fun _ _ => rfl

/-- The weak selection on `Pt`. -/
noncomputable def psi : Pt × Pt → Pt
  | (.p, .p) => .p
  | (.p, .str s) => .str s
  | (.str s, .p) => .str s
  | (.p, .br _) => .p
  | (.br _, .p) => .p
  | (.str s, .str t) => by
      classical exact if Encodable.encode s ≤ Encodable.encode t then .str s else .str t
  | (.br c, .br d) => by
      classical exact if toLex c ≤ toLex d then .br c else .br d
  | (.str s, .br b) => by
      classical exact if IsPre s b then .br b else .str s
  | (.br b, .str s) => by
      classical exact if IsPre s b then .br b else .str s

theorem isWeakSelectionMap_psi : IsWeakSelectionMap psi := by
  classical
  refine ⟨?_, ?_⟩
  · rintro (_ | s | c) (_ | t | d) <;> simp only [psi]
    · split_ifs with h₁ h₂ h₂
      · exact congrArg Pt.str (Encodable.encode_injective (le_antisymm h₁ h₂))
      · rfl
      · rfl
      · exact ((le_total _ _).elim h₁ h₂).elim
    · split_ifs with h₁ h₂ h₂
      · exact congrArg Pt.br (toLex.injective (le_antisymm h₁ h₂))
      · rfl
      · rfl
      · exact ((le_total _ _).elim h₁ h₂).elim
  · rintro (_ | s | c) (_ | t | d) <;> simp only [psi] <;> (try split_ifs) <;> simp

/-- The topology of `Pt`: the selection topology of `psi`. -/
noncomputable instance : TopologicalSpace Pt := selectionTopology psi

/-- `Pt` is weakly determined by a selection. -/
theorem isWdsSpace : IsWdsSpace Pt := ⟨psi, isWeakSelectionMap_psi, rfl⟩

/-- The left ray at `x`: the points selected over `x`. -/
def rayL (x : Pt) : Set Pt := {y | y ≠ x ∧ psi (y, x) = y}

/-- The right ray at `x`: the points over which `x` is selected. -/
def rayR (x : Pt) : Set Pt := {y | y ≠ x ∧ psi (x, y) = x}

theorem isOpen_rayL (x : Pt) : IsOpen (rayL x) :=
  TopologicalSpace.GenerateOpen.basic _ (Or.inl ⟨x, rfl⟩)

theorem isOpen_rayR (x : Pt) : IsOpen (rayR x) :=
  TopologicalSpace.GenerateOpen.basic _ (Or.inr ⟨x, rfl⟩)

/-! ### The ray table -/

section rays

variable {s t : List Bool} {b c : ℕ → Bool}

@[simp] theorem p_notMem_rayL_str : Pt.p ∉ rayL (.str s) := by simp [rayL, psi]
@[simp] theorem p_mem_rayR_str : Pt.p ∈ rayR (.str s) := by simp [rayR, psi]

@[simp] theorem str_mem_rayL_str :
    Pt.str t ∈ rayL (.str s) ↔ Encodable.encode t < Encodable.encode s := by
  classical
  simp only [rayL, psi, mem_ofPred_eq, ne_eq, Pt.str.injEq]
  constructor
  · rintro ⟨hne, h⟩
    split_ifs at h with hle
    · exact lt_of_le_of_ne hle fun he => hne (Encodable.encode_injective he)
    · exact absurd (Pt.str.inj h).symm hne
  · intro h
    exact ⟨fun he => by subst he; exact lt_irrefl _ h, by simp [h.le]⟩

@[simp] theorem str_mem_rayR_str :
    Pt.str t ∈ rayR (.str s) ↔ Encodable.encode s < Encodable.encode t := by
  classical
  simp only [rayR, psi, mem_ofPred_eq, ne_eq, Pt.str.injEq]
  constructor
  · rintro ⟨hne, h⟩
    split_ifs at h with hle
    · exact lt_of_le_of_ne hle fun he => hne (Encodable.encode_injective he).symm
    · exact absurd (Pt.str.inj h) hne
  · intro h
    exact ⟨fun he => by subst he; exact lt_irrefl _ h, by simp [h.le]⟩

@[simp] theorem br_mem_rayL_str : Pt.br c ∈ rayL (.str s) ↔ IsPre s c := by
  classical
  simp only [rayL, psi, mem_ofPred_eq, ne_eq, reduceCtorEq, not_false_eq_true, true_and]
  split_ifs with h <;> simp [h]

@[simp] theorem br_mem_rayR_str : Pt.br c ∈ rayR (.str s) ↔ ¬ IsPre s c := by
  classical
  simp only [rayR, psi, mem_ofPred_eq, ne_eq, reduceCtorEq, not_false_eq_true, true_and]
  split_ifs with h <;> simp [h]

@[simp] theorem p_notMem_rayL_p : Pt.p ∉ rayL .p := by simp [rayL]
@[simp] theorem p_notMem_rayR_p : Pt.p ∉ rayR .p := by simp [rayR]
@[simp] theorem str_mem_rayL_p : Pt.str s ∈ rayL .p := by simp [rayL, psi]
@[simp] theorem str_notMem_rayR_p : Pt.str s ∉ rayR .p := by simp [rayR, psi]
@[simp] theorem br_notMem_rayL_p : Pt.br c ∉ rayL .p := by simp [rayL, psi]
@[simp] theorem br_mem_rayR_p : Pt.br c ∈ rayR .p := by simp [rayR, psi]

@[simp] theorem p_mem_rayL_br : Pt.p ∈ rayL (.br b) := by simp [rayL, psi]
@[simp] theorem p_notMem_rayR_br : Pt.p ∉ rayR (.br b) := by simp [rayR, psi]

@[simp] theorem str_mem_rayL_br : Pt.str s ∈ rayL (.br b) ↔ ¬ IsPre s b := by
  classical
  simp only [rayL, psi, mem_ofPred_eq, ne_eq, reduceCtorEq, not_false_eq_true, true_and]
  split_ifs with h <;> simp [h]

@[simp] theorem str_mem_rayR_br : Pt.str s ∈ rayR (.br b) ↔ IsPre s b := by
  classical
  simp only [rayR, psi, mem_ofPred_eq, ne_eq, reduceCtorEq, not_false_eq_true, true_and]
  split_ifs with h <;> simp [h]

@[simp] theorem br_mem_rayL_br : Pt.br c ∈ rayL (.br b) ↔ toLex c < toLex b := by
  classical
  simp only [rayL, psi, mem_ofPred_eq, ne_eq, Pt.br.injEq]
  constructor
  · rintro ⟨hne, h⟩
    split_ifs at h with hle
    · exact lt_of_le_of_ne hle fun he => hne (toLex.injective he)
    · exact absurd (Pt.br.inj h).symm hne
  · intro h
    exact ⟨fun he => by subst he; exact lt_irrefl _ h, by simp [h.le]⟩

@[simp] theorem br_mem_rayR_br : Pt.br c ∈ rayR (.br b) ↔ toLex b < toLex c := by
  classical
  simp only [rayR, psi, mem_ofPred_eq, ne_eq, Pt.br.injEq]
  constructor
  · rintro ⟨hne, h⟩
    split_ifs at h with hle
    · exact lt_of_le_of_ne hle fun he => hne (toLex.injective he).symm
    · exact absurd (Pt.br.inj h) hne
  · intro h
    exact ⟨fun he => by subst he; exact lt_irrefl _ h, by simp [h.le]⟩

end rays

/-! ### The two pieces -/

/-- The compact piece: the infinite sequences. -/
def K : Set Pt := range Pt.br

@[simp] theorem p_notMem_K : Pt.p ∉ K := by simp [K]
@[simp] theorem str_notMem_K (s : List Bool) : Pt.str s ∉ K := by simp [K]
@[simp] theorem br_mem_K (c : ℕ → Bool) : Pt.br c ∈ K := ⟨c, rfl⟩

theorem rayR_p : rayR .p = K := by
  ext (_ | s | c) <;> simp

theorem isOpen_K : IsOpen K := rayR_p ▸ isOpen_rayR _

theorem isOpen_compl_K : IsOpen Kᶜ := by
  have h : Kᶜ = rayL .p ∪ rayL (.br fun _ => false) := by
    ext (_ | s | c)
    · simp
    · simp
    · simp only [mem_compl_iff, br_mem_K, not_true_eq_false, mem_union, br_notMem_rayL_p,
        br_mem_rayL_br, false_or, false_iff]
      exact not_lt.2 (Pi.toLex_monotone (β := fun _ : ℕ => Bool) fun _ => Bool.false_le _)
  exact h ▸ (isOpen_rayL _).union (isOpen_rayL _)

theorem isClopen_K : IsClopen K := ⟨isOpen_compl_iff.1 isOpen_compl_K, isOpen_K⟩

/-! ### Neighbourhoods of `p` -/

/-- The basic neighbourhood of `p` that omits the strings in `F` and the prefixes of the
sequences in `H`. -/
def nbhdP (F : Finset (List Bool)) (H : Finset (ℕ → Bool)) : Set Pt :=
  {y | y = .p ∨ ∃ s, y = .str s ∧ s ∉ F ∧ ∀ c ∈ H, ¬ IsPre s c}

theorem nbhdP_anti {F F' : Finset (List Bool)} {H H' : Finset (ℕ → Bool)} (hF : F ⊆ F')
    (hH : H ⊆ H') : nbhdP F' H' ⊆ nbhdP F H := by
  rintro y (rfl | ⟨s, rfl, hs, hc⟩)
  · exact Or.inl rfl
  · exact Or.inr ⟨s, rfl, fun h => hs (hF h), fun c hc' => hc c (hH hc')⟩

/-- A generic form of `nhds_generateFrom`: a filter containing every generator through `a`
is finer than the neighbourhood filter of `a`. -/
theorem le_nhds_selectionTopology {Y : Type*} (f : Y × Y → Y) (a : Y) (G : Filter Y)
    (h : ∀ x, a ≠ x → f (a, x) = a → {y : Y | y ≠ x ∧ f (y, x) = y} ∈ G)
    (h' : ∀ x, a ≠ x → f (x, a) = x → {y : Y | y ≠ x ∧ f (x, y) = x} ∈ G) :
    G ≤ @nhds Y (selectionTopology f) a := by
  rw [TopologicalSpace.nhds_generateFrom]
  refine le_iInf₂ fun g ⟨hag, hg⟩ => le_principal_iff.2 ?_
  rcases hg with ⟨x, rfl⟩ | ⟨x, rfl⟩
  · exact h x hag.1 hag.2
  · exact h' x hag.1 hag.2

/-- Every neighbourhood of `p` contains a set `nbhdP F H`. -/
theorem exists_nbhdP_subset {S : Set Pt} (hS : S ∈ 𝓝 Pt.p) :
    ∃ F H, nbhdP F H ⊆ S := by
  classical
  set G : Filter Pt := ⨅ FH : Finset (List Bool) × Finset (ℕ → Bool), 𝓟 (nbhdP FH.1 FH.2)
  have hdir : Directed (· ≥ ·) fun FH : Finset (List Bool) × Finset (ℕ → Bool) =>
      𝓟 (nbhdP FH.1 FH.2) := by
    intro FH FH'
    refine ⟨(FH.1 ∪ FH'.1, FH.2 ∪ FH'.2), ?_, ?_⟩ <;> simp only [ge_iff_le, principal_mono]
    · exact nbhdP_anti Finset.subset_union_left Finset.subset_union_left
    · exact nbhdP_anti Finset.subset_union_right Finset.subset_union_right
  have hmem : ∀ T : Set Pt, (∃ F H, nbhdP F H ⊆ T) → T ∈ G := by
    rintro T ⟨F, H, hT⟩
    exact mem_iInf_of_mem (F, H) (mem_principal.2 hT)
  have hle : G ≤ 𝓝 Pt.p := by
    refine le_nhds_selectionTopology psi Pt.p G (fun x hx hpx => hmem _ ?_)
      (fun x hx hpx => hmem _ ?_)
    · -- left rays through `p`: only at sequences
      rcases x with _ | s | b
      · exact absurd rfl hx
      · exact absurd ⟨hx, hpx⟩ (p_notMem_rayL_str (s := s))
      · refine ⟨∅, {b}, ?_⟩
        rintro y (rfl | ⟨t, rfl, -, ht⟩)
        · exact p_mem_rayL_br
        · exact str_mem_rayL_br.2 (ht b (Finset.mem_singleton_self b))
    · -- right rays through `p`: only at strings
      rcases x with _ | s | b
      · exact absurd rfl hx
      · have hfin : {t : List Bool | Encodable.encode t ≤ Encodable.encode s}.Finite :=
          (Set.finite_Iic _).preimage Encodable.encode_injective.injOn
        refine ⟨hfin.toFinset, ∅, ?_⟩
        rintro y (rfl | ⟨t, rfl, ht, -⟩)
        · exact p_mem_rayR_str
        · simp only [Finite.mem_toFinset, mem_ofPred_eq, not_le] at ht
          exact str_mem_rayR_str.2 ht
      · exact absurd ⟨hx, hpx⟩ (p_notMem_rayR_br (b := b))
  obtain ⟨FH, hFH⟩ := (mem_iInf_of_directed hdir S).1 (hle hS)
  exact ⟨FH.1, FH.2, mem_principal.1 hFH⟩

end TopologyByExample.OpenProblems.Solutions.WdsNotDs
