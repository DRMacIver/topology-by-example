/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions

/-!
# A Moore space of finite lists

Given a type `P` with neighbourhood data (`NbhdData`: a system `B n s` of basic
neighbourhoods of the points of `P`, and two sequences `Up n`, `Um n` of punctured
neighbourhoods of two missing ends), we put a topology on `List P`. The basic neighbourhoods of
a list `s :: w` are the lists `β ++ v :: w` with `v ∈ B n s` and all entries of `β` in `Up n`;
those of the empty list are the lists `β`, and the lists `β ++ t :: x` with `t ∈ Um n`, where
again all entries of `β` lie in `Up n`.

For each list `w`, the map sending the lower end to `[]`, a point `s` to `s :: w` and the upper
end to `w` is continuous (the facts `tendsto_nil`, `tendsto_cons`, `tendsto_self` below). So
`List P` joins every list to the empty list by a copy of the space `P` with its two ends. The
main result is that `List P` is a Moore space (`isMooreSpace`).

This construction replaces the iteration `M_{k+1} = S(M_k)` of §3 of H. Brandenburg and A. Mysior,
*For every Hausdorff space Y there exists a non-trivial Moore space on which all continuous
functions into Y are constant*, Pacific J. Math. 111 (1984) 1–8; it is the agents' own and is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.BrandenburgMysior

/-- Neighbourhood data on a type `P`: basic neighbourhoods `B n s` of the points, and sets `Up n`,
`Um n` playing the role of punctured neighbourhoods of two added end points. -/
structure NbhdData (P : Type) where
  /-- The basic neighbourhoods of the points. -/
  B : ℕ → P → Set P
  /-- Punctured neighbourhoods of the upper end. -/
  Up : ℕ → Set P
  /-- Punctured neighbourhoods of the lower end. -/
  Um : ℕ → Set P
  /-- Each point lies in its basic neighbourhoods. -/
  mem_B : ∀ n s, s ∈ B n s
  /-- Basic neighbourhoods decrease. -/
  B_anti : ∀ s, Antitone fun n => B n s
  /-- Basic neighbourhoods are open. -/
  B_open : ∀ n s t, t ∈ B n s → ∃ m, B m t ⊆ B n s
  /-- Regularity. -/
  B_reg : ∀ s n, ∃ m, ∀ t, t ∉ B n s → ∃ k, Disjoint (B k t) (B m s)
  /-- `T₁` separation. -/
  B_t1 : ∀ s t, t ≠ s → ∃ n, t ∉ B n s
  /-- Heath's development condition. -/
  B_dev : ∀ s n, ∃ m, ∀ t, s ∈ B m t → B m t ⊆ B n s
  /-- `Up` decreases. -/
  Up_anti : Antitone Up
  /-- `Um` decreases. -/
  Um_anti : Antitone Um
  /-- Each `Up n` is open. -/
  Up_open : ∀ n t, t ∈ Up n → ∃ m, B m t ⊆ Up n
  /-- Each `Um n` is open. -/
  Um_open : ∀ n t, t ∈ Um n → ∃ m, B m t ⊆ Um n
  /-- The two ends have disjoint punctured neighbourhoods. -/
  disj : ∀ n, Disjoint (Up n) (Um n)
  /-- Points outside `Up n` are away from `Up (n + 1)`. -/
  Up_sep : ∀ n t, t ∉ Up n → ∃ k, Disjoint (B k t) (Up (n + 1))
  /-- Points outside `Um n` are away from `Um (n + 1)`. -/
  Um_sep : ∀ n t, t ∉ Um n → ∃ k, Disjoint (B k t) (Um (n + 1))
  /-- Every point is eventually away from both ends. -/
  eventually : ∀ s, ∃ n, s ∉ Up n ∧ s ∉ Um n

/-- The lists `β ++ c` with `c ∈ A` and every entry of `β` in `U`. -/
def Tl {P : Type} (U : Set P) (A : Set (List P)) : Set (List P) :=
  {L | ∃ β c, (∀ u ∈ β, u ∈ U) ∧ c ∈ A ∧ L = β ++ c}

section Tl

variable {P : Type} {U U' : Set P} {A A' : Set (List P)}

/-- `A` lies in its tail closure. -/
theorem subset_Tl : A ⊆ Tl U A := fun L h => ⟨[], L, by simp, h, rfl⟩

/-- The tail closure is monotone. -/
theorem Tl_mono (hU : U ⊆ U') (hA : A ⊆ A') : Tl U A ⊆ Tl U' A' := by
  rintro L ⟨β, c, hβ, hc, rfl⟩
  exact ⟨β, c, fun u hu => hU (hβ u hu), hA hc, rfl⟩

/-- The tail closure is idempotent. -/
theorem Tl_Tl : Tl U (Tl U A) ⊆ Tl U A := by
  rintro L ⟨β, c, hβ, ⟨β', c', hβ', hc', rfl⟩, rfl⟩
  refine ⟨β ++ β', c', fun u hu => ?_, hc', by simp⟩
  rcases List.mem_append.1 hu with h | h
  exacts [hβ u h, hβ' u h]

/-- Prepending an entry of `U` stays in the tail closure. -/
theorem cons_mem_Tl {u : P} {L : List P} (hu : u ∈ U) (hL : L ∈ Tl U A) : u :: L ∈ Tl U A := by
  obtain ⟨β, c, hβ, hc, rfl⟩ := hL
  refine ⟨u :: β, c, fun x hx => ?_, hc, rfl⟩
  rcases List.mem_cons.1 hx with rfl | h
  exacts [hu, hβ x h]

/-- A member of `Tl U A` whose head is outside `U` belongs to `A`. -/
theorem mem_of_cons_mem_Tl {u : P} {L : List P} (hu : u ∉ U) (h : u :: L ∈ Tl U A) :
    u :: L ∈ A := by
  obtain ⟨β, c, hβ, hc, he⟩ := h
  cases β with
  | nil => simpa using he ▸ hc
  | cons b β =>
    simp only [List.cons_append, List.cons.injEq] at he
    exact absurd (he.1 ▸ hβ b (by simp)) hu

/-- A list is in `Tl U A` if it is not of the special shape. -/
theorem not_mem_Tl_nil {L γ ρ : List P} {e : P} {k : Set P} (hL : L = γ ++ e :: ρ)
    (hγ : ∀ u ∈ γ, u ∉ k) (he : e ∉ U) (he' : e ∉ k) :
    L ∉ Tl U ({L | L = []} ∪ {L | ∃ t x, t ∈ k ∧ L = t :: x}) := by
  rintro ⟨β, c, hβ, hc, he2⟩
  rcases hc with rfl | ⟨t, x, ht, rfl⟩
  · simp only [List.append_nil] at he2
    exact he (hβ e (by rw [← he2, hL]; simp))
  · rw [hL] at he2
    rcases List.append_eq_append_iff.1 he2 with ⟨as, h1, h2⟩ | ⟨bs, h1, h2⟩
    · cases as with
      | nil =>
        simp only [List.nil_append, List.cons.injEq] at h2
        exact he' (by rw [h2.1]; exact ht)
      | cons a as =>
        simp only [List.cons_append, List.cons.injEq] at h2
        exact he (hβ e (by rw [h1, h2.1]; simp))
    · cases bs with
      | nil =>
        simp only [List.nil_append, List.cons.injEq] at h2
        exact he' (by rw [← h2.1]; exact ht)
      | cons b bs =>
        simp only [List.cons_append, List.cons.injEq] at h2
        exact hγ b (by rw [h1]; simp) (by rw [← h2.1]; exact ht)

end Tl

/-- If some entry of `L` lies outside `U`, then `L` splits at the first such entry. -/
theorem exists_first {P : Type} (U : Set P) :
    ∀ L : List P, (∃ u ∈ L, u ∉ U) →
      ∃ α e ρ, L = α ++ e :: ρ ∧ (∀ u ∈ α, u ∈ U) ∧ e ∉ U
  | [], ⟨_, h, _⟩ => absurd h (by simp)
  | a :: L, h => by
    by_cases ha : a ∈ U
    · obtain ⟨α, e, ρ, rfl, hα, he⟩ := exists_first U L (by
        obtain ⟨u, hu, hu'⟩ := h
        rcases List.mem_cons.1 hu with rfl | h
        exacts [absurd ha hu', ⟨u, h, hu'⟩])
      refine ⟨a :: α, e, ρ, rfl, fun u hu => ?_, he⟩
      rcases List.mem_cons.1 hu with rfl | h
      exacts [ha, hα u h]
    · exact ⟨[], a, L, rfl, by simp, ha⟩

/-- Choosing an index only when a hypothesis holds. -/
theorem exists_imp_of_imp {p : Prop} {q : ℕ → Prop} (h : p → ∃ k, q k) : ∃ k, p → q k := by
  by_cases hp : p
  · obtain ⟨k, hk⟩ := h hp
    exact ⟨k, fun _ => hk⟩
  · exact ⟨0, fun h' => absurd h' hp⟩

namespace NbhdData

variable {P : Type} (D : NbhdData P)

/-- The core of the `n`-th basic neighbourhood of a list. -/
def core (n : ℕ) : List P → Set (List P)
  | [] => {L | L = []} ∪ {L | ∃ t x, t ∈ D.Um n ∧ L = t :: x}
  | s :: w => {L | ∃ v ∈ D.B n s, L = v :: w}

/-- The `n`-th basic neighbourhood of a list. -/
def N (n : ℕ) (ℓ : List P) : Set (List P) := Tl (D.Up n) (D.core n ℓ)

variable {D}

/-- Basic neighbourhoods decrease. -/
theorem B_le {m n : ℕ} (h : n ≤ m) (s : P) : D.B m s ⊆ D.B n s := D.B_anti s h

/-- The sets `Up n` decrease. -/
theorem Up_le {m n : ℕ} (h : n ≤ m) : D.Up m ⊆ D.Up n := D.Up_anti h

/-- The sets `Um n` decrease. -/
theorem Um_le {m n : ℕ} (h : n ≤ m) : D.Um m ⊆ D.Um n := D.Um_anti h

/-- A list lies in each of its cores. -/
theorem mem_core_self (n : ℕ) : ∀ ℓ : List P, ℓ ∈ D.core n ℓ
  | [] => Or.inl rfl
  | s :: _ => ⟨s, D.mem_B n s, rfl⟩

/-- A list lies in each of its basic neighbourhoods. -/
theorem mem_N_self (n : ℕ) (ℓ : List P) : ℓ ∈ D.N n ℓ := subset_Tl (mem_core_self n ℓ)

/-- The cores decrease with `n`. -/
theorem core_anti {m n : ℕ} (h : n ≤ m) : ∀ ℓ : List P, D.core m ℓ ⊆ D.core n ℓ
  | [] => by
    rintro L (hL | ⟨t, x, ht, rfl⟩)
    exacts [Or.inl hL, Or.inr ⟨t, x, Um_le h ht, rfl⟩]
  | s :: _ => by
    rintro L ⟨v, hv, rfl⟩
    exact ⟨v, B_le h s hv, rfl⟩

/-- The basic neighbourhoods decrease with `n`. -/
theorem N_anti {m n : ℕ} (h : n ≤ m) (ℓ : List P) : D.N m ℓ ⊆ D.N n ℓ :=
  Tl_mono (Up_le h) (core_anti h ℓ)

/-- Changing the head within `B n s` stays in the basic neighbourhood. -/
theorem cons_mem_N {s : P} {w : List P} {n : ℕ} {v : P} (hv : v ∈ D.B n s) :
    v :: w ∈ D.N n (s :: w) := subset_Tl ⟨v, hv, rfl⟩

/-- The neighbourhood `N m (t :: x)` lies in `Tl (Up n) {v :: x | v ∈ C}` once `B m t ⊆ C`. -/
theorem N_cons_subset {t : P} {x : List P} {m n : ℕ} {C : Set P} (hmn : n ≤ m)
    (hC : D.B m t ⊆ C) : D.N m (t :: x) ⊆ Tl (D.Up n) {L | ∃ v ∈ C, L = v :: x} := by
  refine Tl_mono (Up_le hmn) ?_
  rintro L ⟨v, hv, rfl⟩
  exact ⟨v, hC hv, rfl⟩

/-- Every point of a basic neighbourhood has a basic neighbourhood inside it. -/
theorem N_open_step {n : ℕ} {ℓ L : List P} (hL : L ∈ D.N n ℓ) : ∃ m, D.N m L ⊆ D.N n ℓ := by
  obtain ⟨β, c, hβ, hc, rfl⟩ := hL
  cases β with
  | cons u β =>
    have hu : u ∈ D.Up n := hβ u (by simp)
    obtain ⟨m0, hm0⟩ := D.Up_open n u hu
    refine ⟨max m0 n, ?_⟩
    have hrest : β ++ c ∈ D.N n ℓ := ⟨β, c, fun x hx => hβ x (by simp [hx]), hc, rfl⟩
    refine (N_cons_subset (le_max_right _ _) ((B_le (le_max_left _ _) u).trans hm0)).trans ?_
    refine (Tl_mono subset_rfl ?_).trans Tl_Tl
    rintro L ⟨v, hv, rfl⟩
    exact cons_mem_Tl hv hrest
  | nil =>
    simp only [List.nil_append]
    cases ℓ with
    | nil =>
      rcases hc with rfl | ⟨t, x, ht, rfl⟩
      · exact ⟨n, subset_rfl⟩
      · obtain ⟨m0, hm0⟩ := D.Um_open n t ht
        refine ⟨max m0 n, (N_cons_subset (le_max_right _ _)
          ((B_le (le_max_left _ _) t).trans hm0)).trans (Tl_mono subset_rfl ?_)⟩
        rintro L ⟨v, hv, rfl⟩
        exact Or.inr ⟨v, x, hv, rfl⟩
    | cons s w =>
      obtain ⟨v, hv, rfl⟩ := hc
      obtain ⟨m0, hm0⟩ := D.B_open n s v hv
      exact ⟨max m0 n, N_cons_subset (le_max_right _ _) ((B_le (le_max_left _ _) v).trans hm0)⟩

/-- `List P` with the topology given by `D`. -/
@[nolint unusedArguments]
def Sp (_ : NbhdData P) : Type := List P

/-- The topology on `List P`: a set is open when it contains a basic neighbourhood of each of its
points. -/
instance : TopologicalSpace D.Sp where
  IsOpen O := ∀ ℓ ∈ O, ∃ n, D.N n ℓ ⊆ O
  isOpen_univ := fun _ _ => ⟨0, subset_univ _⟩
  isOpen_inter := fun O O' hO hO' ℓ hℓ => by
    obtain ⟨n, hn⟩ := hO ℓ hℓ.1
    obtain ⟨n', hn'⟩ := hO' ℓ hℓ.2
    exact ⟨max n n', subset_inter ((N_anti (le_max_left _ _) ℓ).trans hn)
      ((N_anti (le_max_right _ _) ℓ).trans hn')⟩
  isOpen_sUnion := fun 𝒪 h ℓ hℓ => by
    obtain ⟨O, hO, hℓO⟩ := hℓ
    obtain ⟨n, hn⟩ := h O hO ℓ hℓO
    exact ⟨n, hn.trans (subset_sUnion_of_mem hO)⟩

/-- Basic neighbourhoods are open. -/
theorem isOpen_N (n : ℕ) (ℓ : List P) : IsOpen (X := D.Sp) (D.N n ℓ) :=
  fun _ hL => N_open_step hL

/-- The basic neighbourhoods form a neighbourhood basis. -/
theorem hasBasis_nhds (ℓ : D.Sp) : (𝓝 ℓ).HasBasis (fun _ : ℕ => True) (D.N · ℓ) := by
  refine ⟨fun O => ⟨fun h => ?_, fun ⟨n, _, hn⟩ => mem_of_superset
    ((isOpen_N n ℓ).mem_nhds (mem_N_self n ℓ)) hn⟩⟩
  obtain ⟨t, htO, ht, hℓ⟩ := mem_nhds_iff.1 h
  obtain ⟨n, hn⟩ := ht ℓ hℓ
  exact ⟨n, trivial, hn.trans htO⟩

/-- Every neighbourhood contains a basic neighbourhood. -/
theorem exists_N_subset {ℓ : D.Sp} {O : Set D.Sp} (h : O ∈ 𝓝 ℓ) : ∃ n, D.N n ℓ ⊆ O := by
  obtain ⟨n, -, hn⟩ := (hasBasis_nhds ℓ).mem_iff.1 h
  exact ⟨n, hn⟩

/-! ### `T₁` -/

/-- Distinct lists are separated by basic neighbourhoods. -/
theorem exists_not_mem_N {ℓ ℓ' : List P} (h : ℓ ≠ ℓ') : ∃ n, ℓ' ∉ D.N n ℓ := by
  cases ℓ' with
  | nil =>
    cases ℓ with
    | nil => exact absurd rfl h
    | cons s w =>
      refine ⟨0, ?_⟩
      rintro ⟨β, c, -, ⟨v, -, rfl⟩, he⟩
      simp at he
  | cons s' w' =>
    obtain ⟨n1, hn1, hn1'⟩ := D.eventually s'
    cases ℓ with
    | nil =>
      refine ⟨n1, fun hm => ?_⟩
      rcases mem_of_cons_mem_Tl hn1 hm with he | ⟨t, x, ht, he⟩
      · simp at he
      · simp only [List.cons.injEq] at he
        exact hn1' (he.1 ▸ ht)
    | cons s w =>
      obtain ⟨n2, hn2⟩ := exists_imp_of_imp (D.B_t1 s s')
      refine ⟨max n1 n2, fun hm => ?_⟩
      obtain ⟨v, hv, he⟩ := mem_of_cons_mem_Tl
        (fun h' => hn1 (Up_le (le_max_left _ _) h')) hm
      simp only [List.cons.injEq] at he
      have hv' : s' ∈ D.B (max n1 n2) s := he.1 ▸ hv
      by_cases hs : s' = s
      · exact h (by rw [hs, he.2])
      · exact hn2 hs (B_le (le_max_right _ _) s hv')

/-- The list space is `T₁`. -/
instance : T1Space D.Sp := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  obtain ⟨n, hn⟩ := exists_not_mem_N (D := D) hxy
  exact ⟨D.N n x, isOpen_N n x, mem_N_self n x, hn⟩

/-! ### Regularity -/

/-- The basic neighbourhoods of the empty list. -/
theorem N_nil_eq (n : ℕ) :
    D.N n [] = Tl (D.Up n) ({L | L = []} ∪ {L | ∃ t x, t ∈ D.Um n ∧ L = t :: x}) := rfl

/-- No point lies in both `Up n` and `Um m` for `n ≤ m`. -/
theorem not_Up_Um {n m : ℕ} (h : n ≤ m) {u : P} (hu : u ∈ D.Up n) : u ∉ D.Um m :=
  fun h' => disjoint_left.1 (D.disj n) hu (Um_le h h')

/-- Regularity at the empty list. -/
theorem reg_nil (n : ℕ) (L : List P) (hL : L ∉ D.N n []) :
    ∃ k, Disjoint (D.N k L) (D.N (n + 1) []) := by
  cases L with
  | nil => exact absurd (mem_N_self n []) hL
  | cons s r =>
    have hex : ∃ u ∈ s :: r, u ∉ D.Up n := by
      by_contra hc
      push Not at hc
      exact hL ⟨s :: r, [], hc, Or.inl rfl, by simp⟩
    obtain ⟨α, e, ρ, hsplit, hα, he⟩ := exists_first (D.Up n) (s :: r) hex
    have he' : e ∉ D.Um n := fun h' => hL ⟨α, e :: ρ, hα, Or.inr ⟨e, ρ, h', rfl⟩, hsplit⟩
    cases α with
    | nil =>
      simp only [List.nil_append, List.cons.injEq] at hsplit
      obtain ⟨rfl, rfl⟩ := hsplit
      obtain ⟨a, ha⟩ := D.Up_sep n s he
      obtain ⟨b, hb⟩ := D.Um_sep n s he'
      refine ⟨max (max a b) n, disjoint_left.2 fun L' h1 h2 => ?_⟩
      obtain ⟨β, c, hβ, ⟨v, hv, rfl⟩, rfl⟩ := h1
      have hva : v ∈ D.B a s := B_le (by omega) s hv
      have hvb : v ∈ D.B b s := B_le (by omega) s hv
      exact not_mem_Tl_nil rfl (fun u hu => not_Up_Um (by omega)
        (Up_le (by omega : n ≤ max (max a b) n) (hβ u hu)))
        (disjoint_left.1 ha hva) (disjoint_left.1 hb hvb) h2
    | cons a α =>
      simp only [List.cons_append, List.cons.injEq] at hsplit
      obtain ⟨rfl, rfl⟩ := hsplit
      have hs : s ∈ D.Up n := hα s (by simp)
      obtain ⟨k0, hk0⟩ := D.Up_open n s hs
      refine ⟨max k0 n, disjoint_left.2 fun L' h1 h2 => ?_⟩
      obtain ⟨β, c, hβ, ⟨v, hv, rfl⟩, rfl⟩ := h1
      have hvU : v ∈ D.Up n := hk0 (B_le (le_max_left _ _) s hv)
      refine not_mem_Tl_nil (γ := β ++ v :: α) (e := e) (ρ := ρ) (by simp)
        (fun u hu => ?_) (fun h' => he (Up_le (by omega) h'))
        (fun h' => he' (Um_le (by omega) h')) h2
      refine not_Up_Um (by omega) (n := n) ?_
      rcases List.mem_append.1 hu with h | h
      · exact Up_le (le_max_right _ _) (hβ u h)
      · rcases List.mem_cons.1 h with rfl | h
        exacts [hvU, hα u (by simp [h])]

/-- Regularity at a nonempty list. -/
theorem reg_cons (s : P) (w : List P) (n : ℕ) :
    ∃ m, ∀ L, L ∉ D.N n (s :: w) → ∃ k, Disjoint (D.N k L) (D.N m (s :: w)) := by
  obtain ⟨k0, hk0, hk0'⟩ := D.eventually s
  obtain ⟨a, ha⟩ := D.Up_sep k0 s hk0
  obtain ⟨b, hb⟩ := D.Um_sep k0 s hk0'
  obtain ⟨m1, hm1⟩ := D.B_reg s n
  refine ⟨max (max (n + 1) m1) (max a b), fun L hL => ?_⟩
  set m := max (max (n + 1) m1) (max a b)
  have hBa : ∀ v ∈ D.B m s, v ∉ D.Up (k0 + 1) := fun v hv =>
    disjoint_left.1 ha (B_le (by omega) s hv)
  have hBb : ∀ v ∈ D.B m s, v ∉ D.Um (k0 + 1) := fun v hv =>
    disjoint_left.1 hb (B_le (by omega) s hv)
  cases L with
  | nil =>
    refine ⟨max m (k0 + 1), disjoint_left.2 fun L' h1 h2 => ?_⟩
    obtain ⟨γ, c, hγ, ⟨v, hv, rfl⟩, rfl⟩ := h2
    exact not_mem_Tl_nil rfl (fun u hu => not_Up_Um (le_max_left _ _) (hγ u hu))
      (fun h' => hBa v hv (Up_le (le_max_right _ _) h'))
      (fun h' => hBb v hv (Um_le (le_max_right _ _) h')) h1
  | cons s'' w'' =>
    obtain ⟨k1, hk1⟩ := exists_imp_of_imp (hm1 s'')
    obtain ⟨k2, hk2⟩ := exists_imp_of_imp (D.Up_sep n s'')
    refine ⟨max (max k1 k2) (k0 + 1), disjoint_left.2 fun L' h1 h2 => ?_⟩
    set k := max (max k1 k2) (k0 + 1)
    obtain ⟨β, c, hβ, ⟨v'', hv'', rfl⟩, he⟩ := h1
    obtain ⟨γ, c', hγ, ⟨v, hv, rfl⟩, he'⟩ := h2
    rw [he'] at he
    -- the case where both decompositions match
    have hsame : v = v'' → w'' = w → False := by
      rintro rfl rfl
      have hs'' : s'' ∉ D.B n s := fun h' => hL (cons_mem_N h')
      exact disjoint_left.1 (hk1 hs'') (B_le (by omega) s'' hv'') (B_le (by omega) s hv)
    rcases List.append_eq_append_iff.1 he with ⟨as, h3, h4⟩ | ⟨bs, h3, h4⟩
    · cases as with
      | nil =>
        simp only [List.nil_append, List.cons.injEq] at h4
        exact hsame h4.1 h4.2.symm
      | cons a' as =>
        simp only [List.cons_append, List.cons.injEq] at h4
        exact hBa v hv (Up_le (by omega) (hβ v (by rw [h3, ← h4.1]; simp)))
    · cases bs with
      | nil =>
        simp only [List.nil_append, List.cons.injEq] at h4
        exact hsame h4.1.symm h4.2
      | cons b' bs =>
        simp only [List.cons_append, List.cons.injEq] at h4
        have hbsU : ∀ u ∈ b' :: bs, u ∈ D.Up m := fun u hu => hγ u (by rw [h3]; simp [hu])
        have hs'' : s'' ∉ D.Up n := by
          intro h'
          refine hL ⟨s'' :: bs, v :: w, fun u hu => ?_, ⟨v, B_le (by omega) s hv, rfl⟩,
            by rw [h4.2]; simp⟩
          rcases List.mem_cons.1 hu with rfl | h
          exacts [h', Up_le (by omega) (hbsU u (by simp [h]))]
        exact disjoint_left.1 (hk2 hs'') (B_le (by omega) s'' hv'')
          (Up_le (by omega) (hbsU v'' (by rw [h4.1]; simp)))

/-- Regularity at every list. -/
theorem reg (ℓ : List P) (n : ℕ) :
    ∃ m, ∀ L, L ∉ D.N n ℓ → ∃ k, Disjoint (D.N k L) (D.N m ℓ) := by
  cases ℓ with
  | nil => exact ⟨n + 1, reg_nil n⟩
  | cons s w => exact reg_cons s w n

/-- The closure of a smaller basic neighbourhood lies in a given one. -/
theorem closure_N_subset (ℓ : D.Sp) (n : ℕ) : ∃ m, closure (X := D.Sp) (D.N m ℓ) ⊆ D.N n ℓ := by
  obtain ⟨m, hm⟩ := reg ℓ n
  refine ⟨m, fun L hL => ?_⟩
  by_contra hn
  obtain ⟨k, hk⟩ := hm L hn
  obtain ⟨x, hx1, hx2⟩ := (mem_closure_iff_nhds_basis (hasBasis_nhds (D := D) L)).1 hL k trivial
  exact disjoint_left.1 hk hx2 hx1

/-- The list space is regular. -/
instance : RegularSpace D.Sp := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun ℓ O hO => ?_
  obtain ⟨n, hn⟩ := exists_N_subset hO
  obtain ⟨m, hm⟩ := closure_N_subset ℓ n
  have h1 : D.N m ℓ ∈ nhds (X := D.Sp) ℓ := (isOpen_N m ℓ).mem_nhds (mem_N_self m ℓ)
  exact ⟨closure (X := D.Sp) (D.N m ℓ), mem_of_superset h1 (subset_closure (X := D.Sp)),
    isClosed_closure (X := D.Sp), hm.trans hn⟩

/-! ### Development -/

/-- The basic neighbourhoods give a development (Heath's criterion). -/
theorem dev (ℓ : List P) (n : ℕ) : ∃ m, ∀ ℓ', ℓ ∈ D.N m ℓ' → D.N m ℓ' ⊆ D.N n ℓ := by
  cases ℓ with
  | nil =>
    refine ⟨n, fun ℓ' h => ?_⟩
    obtain ⟨β, c, -, hc, he⟩ := h
    obtain ⟨rfl, rfl⟩ := List.append_eq_nil_iff.1 he.symm
    cases ℓ' with
    | nil => exact subset_rfl
    | cons s w =>
      obtain ⟨v, -, he⟩ := hc
      simp at he
  | cons s w =>
    obtain ⟨k0, hk0, hk0'⟩ := D.eventually s
    obtain ⟨md, hmd⟩ := D.B_dev s n
    refine ⟨max (max k0 md) n, fun ℓ' h => ?_⟩
    have h' := mem_of_cons_mem_Tl (fun h' => hk0 (Up_le (by omega) h')) h
    cases ℓ' with
    | nil =>
      rcases h' with he | ⟨t, x, ht, he⟩
      · simp at he
      · simp only [List.cons.injEq] at he
        exact absurd (Um_le (by omega) (he.1 ▸ ht)) hk0'
    | cons s' w' =>
      obtain ⟨v, hv, he⟩ := h'
      simp only [List.cons.injEq] at he
      obtain ⟨rfl, rfl⟩ := he
      have hsub := hmd s' (B_le (by omega) s' hv)
      refine N_cons_subset (le_max_right _ _) ?_
      exact (B_le (by omega) s').trans hsub

/-- The list space is a Moore space. -/
theorem isMooreSpace : IsMooreSpace D.Sp := by
  refine ⟨inferInstance, inferInstance, fun m => range (D.N m), fun m => ⟨?_, ?_⟩, ?_⟩
  · rintro U ⟨ℓ, rfl⟩
    exact isOpen_N m ℓ
  · exact eq_univ_of_forall fun ℓ => ⟨D.N m ℓ, ⟨ℓ, rfl⟩, mem_N_self m ℓ⟩
  · intro x U hU hx
    obtain ⟨n, hn⟩ := exists_N_subset (hU.mem_nhds hx)
    obtain ⟨m, hm⟩ := dev x n
    refine ⟨m, ?_⟩
    rintro y ⟨S, ⟨⟨ℓ', rfl⟩, hxS⟩, hyS⟩
    exact hn (hm ℓ' hxS hyS)

/-- The list space has two distinct points. -/
theorem nontrivial [Nonempty P] : Nontrivial D.Sp :=
  ⟨⟨([] : List P), [Classical.arbitrary P], (List.cons_ne_nil _ _).symm⟩⟩

/-! ### The copies of `P` -/

variable {Y : Type} [TopologicalSpace Y] {F : D.Sp → Y}

/-- Near the empty list (the lower end of every copy). -/
theorem tendsto_nil (hF : Continuous F) (w : List P) {V : Set Y} (hV : V ∈ 𝓝 (F [])) :
    ∃ n, ∀ s ∈ D.Um n, F (s :: w) ∈ V := by
  obtain ⟨n, hn⟩ := exists_N_subset (hF.continuousAt.preimage_mem_nhds hV)
  exact ⟨n, fun s hs => hn (subset_Tl (Or.inr ⟨s, w, hs, rfl⟩))⟩

/-- Near a point `s :: w` of the copy attached at `w`. -/
theorem tendsto_cons (hF : Continuous F) (s : P) (w : List P) {V : Set Y}
    (hV : V ∈ 𝓝 (F (s :: w))) : ∃ n, ∀ t ∈ D.B n s, F (t :: w) ∈ V := by
  obtain ⟨n, hn⟩ := exists_N_subset (hF.continuousAt.preimage_mem_nhds hV)
  exact ⟨n, fun t ht => hn (cons_mem_N ht)⟩

/-- Near `w` itself (the upper end of the copy attached at `w`). -/
theorem tendsto_self (hF : Continuous F) (w : List P) {V : Set Y} (hV : V ∈ 𝓝 (F w)) :
    ∃ n, ∀ s ∈ D.Up n, F (s :: w) ∈ V := by
  obtain ⟨n, hn⟩ := exists_N_subset (hF.continuousAt.preimage_mem_nhds hV)
  exact ⟨n, fun s hs => hn (cons_mem_Tl hs (mem_N_self n w))⟩

end NbhdData

end TopologyByExample.BrandenburgMysior
