/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import Mathlib.Tactic

/-!
# Second-countable Hausdorff spaces with only constant maps into a given one

For every second-countable Hausdorff space `R` there is a nondegenerate second-countable
Hausdorff space all of whose continuous maps into `R` are constant. This answers the
second-countable case of a question of Iliadis and Tzannes.

The space consists of the countable set `D` of eventually zero sequences of natural numbers and
of one further point for each binary sequence `t`. The position of that point is a sequence in the
tail class of a code of `t`, and its neighbourhoods also contain a remote part of `D` which
depends on `t` only. Two positions for the same `t` cannot be separated by neighbourhoods. The
position is chosen by diagonalisation against the maps from `D` to `R`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.VitaliExtension

/-- The sequences of natural numbers which are eventually zero. -/
private abbrev D : Type := {z : ℕ → ℕ // ∃ N, ∀ n, N ≤ n → z n = 0}

private instance : Countable D := by
  refine Function.Surjective.countable (f := fun l : List ℕ ↦
    (⟨fun n ↦ l.getD n 0, l.length, fun n hn ↦ by simp [hn]⟩ : D)) ?_
  rintro ⟨z, N, hN⟩
  refine ⟨List.ofFn fun i : Fin N ↦ z i, Subtype.ext (funext fun n ↦ ?_)⟩
  by_cases hn : n < N
  · simp [List.getD, hn]
  · simp [List.getD, hn, hN n (not_lt.1 hn)]

/-- The first `n` entries of `x`, followed by zeros. -/
private def cut (x : ℕ → ℕ) (n : ℕ) : D :=
  ⟨fun i ↦ if i < n then x i else 0, n, fun i hi ↦ by simp [not_lt.2 hi]⟩

/-- Agreement of two sequences in the first `m` places. -/
private def Agree {α : Type} (m : ℕ) (x y : ℕ → α) : Prop := ∀ i, i < m → x i = y i

private theorem agree_cut (x : ℕ → ℕ) (n : ℕ) : Agree n (cut x n).val x := by
  intro i hi
  simp [cut, hi]

private theorem Agree.mono {α : Type} {m n : ℕ} {x y : ℕ → α} (h : Agree n x y) (hm : m ≤ n) :
    Agree m x y := fun i hi ↦ h i (hi.trans_le hm)

private theorem Agree.trans {α : Type} {m : ℕ} {x y z : ℕ → α} (h : Agree m x y)
    (h' : Agree m y z) : Agree m x z := fun i hi ↦ (h i hi).trans (h' i hi)

private theorem Agree.symm {α : Type} {m : ℕ} {x y : ℕ → α} (h : Agree m x y) :
    Agree m y x := fun i hi ↦ (h i hi).symm

private theorem exists_not_agree {α : Type} {x y : ℕ → α} (h : x ≠ y) : ∃ m, ¬ Agree m x y := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 h
  exact ⟨i + 1, fun h ↦ hi (h i (Nat.lt_succ_self i))⟩

/-- The binary word coded by a number. -/
private def word (j : ℕ) : List Bool := ((Encodable.decode j : Option (List Bool))).getD []

/-- The code of the first `m` entries of a binary sequence. -/
private def code (t : ℕ → Bool) (m : ℕ) : ℕ := Encodable.encode (List.ofFn fun i : Fin m ↦ t i)

/-- The number `j` codes an extension of the first `m` entries of `t`. -/
private def Near (t : ℕ → Bool) (m j : ℕ) : Prop := ∀ i, i < m → (word j)[i]? = some (t i)

private theorem near_code (t : ℕ → Bool) {m n : ℕ} (h : m ≤ n) : Near t m (code t n) := by
  intro i hi
  simp [word, code, hi.trans_le h]

private theorem Near.mono {t : ℕ → Bool} {m n j : ℕ} (h : Near t n j) (hm : m ≤ n) :
    Near t m j := fun i hi ↦ h i (hi.trans_le hm)

private theorem not_near (t : ℕ → Bool) (j : ℕ) : ¬ Near t ((word j).length + 1) j := by
  intro h
  simpa using h _ (Nat.lt_succ_self _)

private theorem Near.agree {t t' : ℕ → Bool} {m j : ℕ} (h : Near t m j) (h' : Near t' m j) :
    Agree m t t' := fun i hi ↦ Option.some_injective _ ((h i hi).symm.trans (h' i hi))

private theorem Near.congr {t t' : ℕ → Bool} {m j : ℕ} (h : Near t m j) (h' : Agree m t t') :
    Near t' m j := fun i hi ↦ (h i hi).trans (congrArg some (h' i hi))

/-- The admissible positions of the point belonging to `t`. -/
private def Pos (t : ℕ → Bool) (x : ℕ → ℕ) : Prop := ∃ N, ∀ n, N ≤ n → x n = code t n + 1

private theorem Pos.unique {t t' : ℕ → Bool} {x : ℕ → ℕ} (h : Pos t x) (h' : Pos t' x) :
    t = t' := by
  obtain ⟨N, hN⟩ := h
  obtain ⟨N', hN'⟩ := h'
  funext i
  have h1 := hN (max (max N N') (i + 1)) (by omega)
  have h2 := hN' (max (max N N') (i + 1)) (by omega)
  have h3 : code t (max (max N N') (i + 1)) = code t' (max (max N N') (i + 1)) := by omega
  have h4 := near_code t (le_refl (max (max N N') (i + 1)))
  rw [h3] at h4
  exact h4.agree (near_code t' le_rfl) i (by omega)

private theorem Pos.ne {t : ℕ → Bool} {x : ℕ → ℕ} (h : Pos t x) (d : D) : d.val ≠ x := by
  rintro rfl
  obtain ⟨N, hN⟩ := h
  obtain ⟨N', hN'⟩ := d.property
  have h1 := hN (max N N') (le_max_left _ _)
  have h2 := hN' (max N N') (le_max_right _ _)
  omega

/-- The part of `D` in the `m`-th neighbourhood of a point for `t` with position `x`. -/
private def W (t : ℕ → Bool) (x : ℕ → ℕ) (m : ℕ) (d : D) : Prop :=
  Agree m d.val x ∨ Near t m (d.val 0)

private theorem W.mono {t : ℕ → Bool} {x : ℕ → ℕ} {m n : ℕ} {d : D} (h : W t x n d)
    (hm : m ≤ n) : W t x m d := h.imp (fun h ↦ h.mono hm) (fun h ↦ h.mono hm)

section Space

variable (pos : (ℕ → Bool) → ℕ → ℕ)

/-- The space obtained from `D` by adding a point for each binary sequence. The parameter
gives the positions of these points. -/
private inductive X (pos : (ℕ → Bool) → ℕ → ℕ) : Type
  | old : D → X pos
  | new : (ℕ → Bool) → X pos

open X

private instance : TopologicalSpace (X pos) where
  IsOpen O := (∀ d, old d ∈ O → ∃ m, ∀ d' : D, Agree m d'.val d.val → old d' ∈ O) ∧
    ∀ t, new t ∈ O → ∃ m, (∀ d, W t (pos t) m d → old d ∈ O) ∧
      ∀ t', Agree m (pos t') (pos t) → Agree m t' t → new t' ∈ O
  isOpen_univ := ⟨fun _ _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩,
    fun _ _ ↦ ⟨0, fun _ _ ↦ mem_univ _, fun _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter := by
    rintro O O' ⟨h1, h2⟩ ⟨h1', h2'⟩
    refine ⟨fun d hd ↦ ?_, fun t ht ↦ ?_⟩
    · obtain ⟨m, hm⟩ := h1 d hd.1
      obtain ⟨m', hm'⟩ := h1' d hd.2
      exact ⟨max m m', fun d' h ↦ ⟨hm d' (h.mono (le_max_left _ _)),
        hm' d' (h.mono (le_max_right _ _))⟩⟩
    · obtain ⟨m, hm, hn⟩ := h2 t ht.1
      obtain ⟨m', hm', hn'⟩ := h2' t ht.2
      exact ⟨max m m', fun d h ↦ ⟨hm d (h.mono (le_max_left _ _)),
        hm' d (h.mono (le_max_right _ _))⟩, fun t' h h' ↦
        ⟨hn t' (h.mono (le_max_left _ _)) (h'.mono (le_max_left _ _)),
          hn' t' (h.mono (le_max_right _ _)) (h'.mono (le_max_right _ _))⟩⟩
  isOpen_sUnion := by
    intro 𝒪 h
    refine ⟨?_, ?_⟩
    · rintro d ⟨O, hO, hd⟩
      obtain ⟨m, hm⟩ := (h O hO).1 d hd
      exact ⟨m, fun d' h ↦ ⟨O, hO, hm d' h⟩⟩
    · rintro t ⟨O, hO, hd⟩
      obtain ⟨m, hm, hn⟩ := (h O hO).2 t hd
      exact ⟨m, fun d h ↦ ⟨O, hO, hm d h⟩, fun t' h h' ↦ ⟨O, hO, hn t' h h'⟩⟩

private theorem isOpen_iff {O : Set (X pos)} : IsOpen O ↔
    (∀ d, old d ∈ O → ∃ m, ∀ d' : D, Agree m d'.val d.val → old d' ∈ O) ∧
    ∀ t, new t ∈ O → ∃ m, (∀ d, W t (pos t) m d → old d ∈ O) ∧
      ∀ t', Agree m (pos t') (pos t) → Agree m t' t → new t' ∈ O := Iff.rfl

/-- The basic neighbourhoods of the points of `D`. -/
private def nOld (d : D) (m : ℕ) : Set (X pos) :=
  {p | match p with
    | old d' => Agree m d'.val d.val
    | new _ => False}

/-- The basic neighbourhoods of the new points, indexed by finite data. -/
private def nNew (m : ℕ) (x : ℕ → ℕ) (t : ℕ → Bool) : Set (X pos) :=
  {p | match p with
    | old d => W t x m d
    | new t' => Agree m (pos t') x ∧ Agree m t' t}

private theorem isOpen_nOld (d : D) (m : ℕ) : IsOpen (nOld pos d m) :=
  ⟨fun _ hd ↦ ⟨m, fun _ h ↦ h.trans hd⟩, fun _ ht ↦ ht.elim⟩

private theorem isOpen_nNew (m : ℕ) (x : ℕ → ℕ) (t : ℕ → Bool) : IsOpen (nNew pos m x t) := by
  refine ⟨fun d hd ↦ ⟨m + 1, fun d' h ↦ ?_⟩, fun t' ht ↦ ⟨m, fun d h ↦ ?_, fun t'' h h' ↦ ?_⟩⟩
  · refine hd.imp (fun hd ↦ (h.mono (Nat.le_succ m)).trans hd) fun hd ↦ ?_
    rwa [h 0 (Nat.succ_pos m)]
  · exact h.imp (fun h ↦ h.trans ht.1) fun h ↦ h.congr ht.2
  · exact ⟨h.trans ht.1, h'.trans ht.2⟩

private theorem mem_nOld (d : D) (m : ℕ) : old d ∈ nOld pos d m := fun _ _ ↦ rfl

private theorem mem_nNew (t : ℕ → Bool) (m : ℕ) : new t ∈ nNew pos m (pos t) t :=
  ⟨fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩

private instance : SecondCountableTopology (X pos) := by
  let ext {α : Type} [Inhabited α] {m : ℕ} (w : Fin m → α) (i : ℕ) : α :=
    if h : i < m then w ⟨i, h⟩ else default
  let B : Set (Set (X pos)) := range (fun p : D × ℕ ↦ nOld pos p.1 p.2) ∪
    range (fun p : (m : ℕ) × (Fin m → ℕ) × (Fin m → Bool) ↦
      nNew pos p.1 (ext p.2.1) (ext p.2.2))
  have hext {α : Type} [Inhabited α] (m : ℕ) (x : ℕ → α) :
      Agree m (ext fun i : Fin m ↦ x i) x := fun i hi ↦ by simp [ext, hi]
  have hB : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ (⟨p, rfl⟩ | ⟨p, rfl⟩)
      · exact isOpen_nOld _ _ _
      · exact isOpen_nNew _ _ _ _
    · rintro (d | t) O hp hO
      · obtain ⟨m, hm⟩ := ((isOpen_iff pos).1 hO).1 d hp
        refine ⟨_, Or.inl ⟨(d, m), rfl⟩, mem_nOld _ _ _, ?_⟩
        rintro (d' | t') h
        · exact hm d' h
        · exact h.elim
      · obtain ⟨m, hm, hn⟩ := ((isOpen_iff pos).1 hO).2 t hp
        refine ⟨_, Or.inr ⟨⟨m, fun i ↦ pos t i, fun i ↦ t i⟩, rfl⟩,
          ⟨(hext m (pos t)).symm, (hext m t).symm⟩, ?_⟩
        rintro (d' | t') h
        · exact hm d' (h.imp (fun h ↦ h.trans (hext m (pos t))) fun h ↦ h.congr (hext m t))
        · exact hn t' (h.1.trans (hext m (pos t))) (h.2.trans (hext m t))
  exact hB.secondCountableTopology ((countable_range _).union (countable_range _))

private theorem t2Space (hpos : ∀ t, Pos t (pos t)) : T2Space (X pos) := by
  have sep_old_new (d : D) (t : ℕ → Bool) :
      ∃ U V : Set (X pos), IsOpen U ∧ IsOpen V ∧ old d ∈ U ∧ new t ∈ V ∧ Disjoint U V := by
    obtain ⟨m, hm⟩ := exists_not_agree ((hpos t).ne d)
    let n := max m ((word (d.val 0)).length + 1)
    refine ⟨_, _, isOpen_nOld pos d n, isOpen_nNew pos n (pos t) t, mem_nOld _ _ _,
      mem_nNew _ _ _, Set.disjoint_left.2 ?_⟩
    rintro (d' | t') h h'
    · rcases h' with h' | h'
      · exact hm ((h.symm.trans h').mono (le_max_left _ _))
      · have h0 : d'.val 0 = d.val 0 := h 0 (by omega)
        rw [h0] at h'
        exact not_near _ _ (h'.mono (le_max_right _ _))
    · exact h
  constructor
  rintro (d | t) (d' | t') hne
  · obtain ⟨m, hm⟩ := exists_not_agree (x := d.val) (y := d'.val)
      fun h ↦ hne (congrArg old (Subtype.ext h))
    refine ⟨_, _, isOpen_nOld pos d m, isOpen_nOld pos d' m, mem_nOld _ _ _, mem_nOld _ _ _,
      Set.disjoint_left.2 ?_⟩
    rintro (e | t') h h'
    · exact hm (h.symm.trans h')
    · exact h
  · exact sep_old_new d t'
  · obtain ⟨U, V, hU, hV, h, h', hd⟩ := sep_old_new d' t
    exact ⟨V, U, hV, hU, h', h, hd.symm⟩
  · have htt : t ≠ t' := fun h ↦ hne (congrArg new h)
    obtain ⟨m, hm⟩ := exists_not_agree htt
    obtain ⟨m', hm'⟩ := exists_not_agree (x := pos t) (y := pos t') fun h ↦
      htt ((hpos t).unique (h ▸ hpos t'))
    let n := max (max m m')
      (max ((word (pos t 0)).length + 1) ((word (pos t' 0)).length + 1))
    refine ⟨_, _, isOpen_nNew pos n (pos t) t, isOpen_nNew pos n (pos t') t', mem_nNew _ _ _,
      mem_nNew _ _ _, Set.disjoint_left.2 ?_⟩
    rintro (d | s) h h'
    · rcases h with h | h <;> rcases h' with h' | h'
      · exact hm' ((h.symm.trans h').mono (by omega))
      · rw [h 0 (by omega)] at h'
        exact not_near _ _ (h'.mono (by omega))
      · rw [h' 0 (by omega)] at h
        exact not_near _ _ (h.mono (by omega))
      · exact hm ((h.agree h').mono (by omega))
    · exact hm ((h.2.symm.trans h'.2).mono (by omega))

private theorem dense_old : DenseRange (old : D → X pos) := by
  refine dense_iff_inter_open.2 ?_
  rintro O hO ⟨d | t, hp⟩
  · exact ⟨_, hp, mem_range_self d⟩
  · obtain ⟨m, hm, -⟩ := ((isOpen_iff pos).1 hO).2 t hp
    exact ⟨_, hm (cut (pos t) m) (Or.inl (agree_cut _ _)), mem_range_self _⟩

end Space

section Diagonal

variable {R : Type} [TopologicalSpace R]

/-- The map `f` on `D` has a limit at a point for `t` with position `x`. -/
private def Good (f : D → R) (t : ℕ → Bool) (x : ℕ → ℕ) : Prop :=
  ∃ r, ∀ U : Set R, IsOpen U → r ∈ U → ∃ m, ∀ d, W t x m d → f d ∈ U

private theorem const_of_good [T2Space R] (f : D → R) (t : ℕ → Bool)
    (hf : ∀ d (U : Set R), IsOpen U → f d ∈ U → ∃ m, ∀ d' : D, Agree m d'.val d.val → f d' ∈ U)
    (h : ∀ x, Pos t x → Good f t x) : ∀ d d', f d = f d' := by
  obtain ⟨r, hr⟩ := h (fun n ↦ code t n + 1) ⟨0, fun _ _ ↦ rfl⟩
  suffices H : ∀ d, f d = r from fun d d' ↦ (H d).trans (H d').symm
  intro d
  by_contra hne
  obtain ⟨U, V, hU, hV, hdU, hrV, hUV⟩ := t2_separation hne
  obtain ⟨n, hn⟩ := hf d U hU hdU
  let x : ℕ → ℕ := fun i ↦ if i < n then d.val i else code t i + 1
  have hx : Pos t x := ⟨n, fun i hi ↦ by simp [x, not_lt.2 hi]⟩
  obtain ⟨r', hr'⟩ := h x hx
  have hrr : r' = r := by
    by_contra hne'
    obtain ⟨U', V', hU', hV', hrU', hrV', hUV'⟩ := t2_separation hne'
    obtain ⟨m, hm⟩ := hr' U' hU' hrU'
    obtain ⟨m', hm'⟩ := hr V' hV' hrV'
    let e : D := cut (fun _ ↦ code t (max m m')) 1
    have he : e.val 0 = code t (max m m') := by simp [e, cut]
    refine Set.disjoint_left.1 hUV' (hm e (Or.inr ?_)) (hm' e (Or.inr ?_))
    · rw [he]; exact near_code t (le_max_left _ _)
    · rw [he]; exact near_code t (le_max_right _ _)
  obtain ⟨m, hm⟩ := hr' V hV (hrr ▸ hrV)
  have hc := agree_cut x (max m n)
  refine Set.disjoint_left.1 hUV (hn (cut x (max m n)) ?_)
    (hm (cut x (max m n)) (Or.inl (hc.mono (le_max_left _ _))))
  refine (hc.mono (le_max_right _ _)).trans fun i hi ↦ ?_
  simp [x, hi]

private theorem exists_surjection [SecondCountableTopology R] [T2Space R] [Nonempty R] :
    ∃ F : (ℕ → Bool) → D → R, Function.Surjective F := by
  classical
  let B := countableBasis R
  have hB := isBasis_countableBasis R
  have : Countable B := (countable_countableBasis R).to_subtype
  obtain ⟨e, he⟩ := exists_injective_nat (D × B)
  let G : (D → R) → ℕ → Bool := fun f n ↦ decide (∃ p : D × B, e p = n ∧ f p.1 ∈ p.2.val)
  have hG : Function.Injective G := by
    intro f g h
    funext d
    by_contra hne
    obtain ⟨U, V, hU, hV, hdU, hrV, hUV⟩ := t2_separation hne
    obtain ⟨u, hu, hdu, huU⟩ := hB.exists_subset_of_mem_open hdU hU
    have h1 : G f (e (d, ⟨u, hu⟩)) = true := decide_eq_true ⟨_, rfl, hdu⟩
    rw [h] at h1
    obtain ⟨p, hp, hgp⟩ := of_decide_eq_true h1
    rw [he hp] at hgp
    exact Set.disjoint_left.1 hUV (huU hgp) hrV
  exact ⟨Function.invFun G, Function.invFun_surjective hG⟩

end Diagonal

/-- For every second-countable Hausdorff space `R` there is a nondegenerate second-countable
Hausdorff space with only constant continuous maps into `R`. -/
public theorem op4442 :
    HoustonAndNadlerContinua.IliadisSecondCountableHausdorffRMonolithicSpace := by
  intro R _ _ _
  rcases isEmpty_or_nonempty R with hR | hR
  · exact ⟨Bool, inferInstance, inferInstance, inferInstance, inferInstance,
      fun f _ x _ ↦ (hR.false (f x)).elim⟩
  classical
  obtain ⟨F, hF⟩ := exists_surjection (R := R)
  let pos (t : ℕ → Bool) : ℕ → ℕ :=
    if h : ∃ x, Pos t x ∧ ¬ Good (F t) t x then h.choose else fun n ↦ code t n + 1
  have hpos (t) : Pos t (pos t) := by
    by_cases h : ∃ x, Pos t x ∧ ¬ Good (F t) t x
    · simp only [pos, dite_eq_left h]; exact h.choose_spec.1
    · simp only [pos, dite_eq_right h]; exact ⟨0, fun _ _ ↦ rfl⟩
  refine ⟨X pos, inferInstance, ?_, inferInstance, t2Space pos hpos, ?_⟩
  · exact ⟨X.old (cut (fun _ ↦ 0) 0), X.new fun _ ↦ true, by simp⟩
  intro g hg
  obtain ⟨t, ht⟩ := hF fun d ↦ g (X.old d)
  have good : Good (F t) t (pos t) := by
    refine ⟨g (X.new t), fun U hU hr ↦ ?_⟩
    obtain ⟨m, hm, -⟩ := ((isOpen_iff pos).1 (hU.preimage hg)).2 t hr
    exact ⟨m, fun d hd ↦ by rw [ht]; exact hm d hd⟩
  have all : ∀ x, Pos t x → Good (F t) t x := by
    intro x hx
    by_contra hbad
    have h : ∃ x, Pos t x ∧ ¬ Good (F t) t x := ⟨x, hx, hbad⟩
    simp only [pos, dite_eq_left h] at good
    exact h.choose_spec.2 good
  have hconst := const_of_good (F t) t (fun d U hU hd ↦ by
    rw [ht] at hd ⊢
    exact ((isOpen_iff pos).1 (hU.preimage hg)).1 d hd) all
  rw [ht] at hconst
  have key : g = fun _ ↦ g (X.old (cut (fun _ ↦ 0) 0)) :=
    (dense_old pos).equalizer hg continuous_const (funext fun d ↦ hconst d _)
  intro x y
  rw [key]

end TopologyByExample.OpenProblems.Resolved.VitaliExtension
