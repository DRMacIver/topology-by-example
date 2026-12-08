/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Stream.Init
public import TopologyByExample.OpenProblems.Solutions.Kulesza.Defs

/-!
# Kulesza's space is not strongly zero-dimensional

The closed sets `A = {a : a 0 = 0, a 1 limit}` and `B = {a : a 0 = 0, a 1 non-limit, a 2 limit}`
of Kulesza's space are disjoint, and no clopen set separates them. The proof is a game-like
argument with regulators: a finite list `x` of non-limits is `P`-regular if some regulator
`f : List ω₁ → ω₁` forces every continuation `x ++ c` that obeys `f` (each move a non-limit above
the bound `f` assigns to the earlier moves) into `P`.

* An open set containing a point with no limit coordinate makes some prefix of it regular.
* A regular prefix of a closed set `P` forces a limit point `x ++ [α, α + n] ++ t` into `P`.
* For clopen `C`, if every one-step extension of `x` is regular for `C` or for `Cᶜ`, so is `x`; by
  a branch argument every nonempty prefix is regular for `C` or for `Cᶜ`.

Applied to `[0]`, the two cases put a point of `B` in `C` or a point of `A` in `Cᶜ`.

## Main results

* `not_clopenSeparated`: Kulesza's space is not `ClopenSeparated`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Order

namespace TopologyByExample.OpenProblems.Solutions.Kulesza

open TopologyByExample

/-! ### Finite prefixes and points -/

/-- The point `x ++ c` of `ω₁^ω`. -/
abbrev pt (x : List OmegaOne) (c : ℕ → OmegaOne) : ℕ → OmegaOne := Stream'.appendStream' x c

/-- The list of the first `n` terms of a sequence. -/
def pre (c : ℕ → OmegaOne) (n : ℕ) : List OmegaOne := List.ofFn fun j : Fin n => c j

/-- The first `|x|` coordinates of `x ++ c` are those of `x`. -/
theorem pt_lt {x : List OmegaOne} {c : ℕ → OmegaOne} {i : ℕ} (h : i < x.length) :
    pt x c i = x[i] := by
  induction x generalizing i with
  | nil => simp at h
  | cons a x ih =>
    cases i with
    | zero => rfl
    | succ i => exact ih (by simpa using h)

/-- The coordinates of `x ++ c` from `|x|` on are those of `c`. -/
theorem pt_add (x : List OmegaOne) (c : ℕ → OmegaOne) (i : ℕ) : pt x c (x.length + i) = c i := by
  induction x with
  | nil => simp only [List.length_nil, Nat.zero_add]; rfl
  | cons a x ih =>
    rw [List.length_cons, Nat.add_right_comm]
    exact ih

/-- Appending lists, then a sequence. -/
theorem pt_append (x y : List OmegaOne) (c : ℕ → OmegaOne) : pt (x ++ y) c = pt x (pt y c) :=
  Stream'.append_append_stream x y c

/-- A sequence is its first term followed by the rest. -/
theorem pt_head_tail (c : ℕ → OmegaOne) : pt [c 0] (fun i => c (i + 1)) = c :=
  funext fun i => by cases i <;> rfl

/-- A property of every entry of `x` and every term of `c` holds at every coordinate of
`x ++ c`. -/
theorem pt_forall (p : OmegaOne → Prop) {x : List OmegaOne} (hx : ∀ y ∈ x, p y)
    {c : ℕ → OmegaOne} (hc : ∀ j, p (c j)) (i : ℕ) : p (pt x c i) := by
  rcases lt_or_ge i x.length with h | h
  · rw [pt_lt h]
    exact hx _ (List.getElem_mem h)
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [pt_add]
    exact hc j

/-- The prefix `pre c n` has length `n`. -/
@[simp] theorem length_pre (c : ℕ → OmegaOne) (n : ℕ) : (pre c n).length = n :=
  List.length_ofFn

/-- The entries of `pre c n` are the terms of `c`. -/
@[simp] theorem getElem_pre (c : ℕ → OmegaOne) (n i : ℕ) (h : i < (pre c n).length) :
    (pre c n)[i] = c i := by
  simp [pre]

/-- The empty prefix. -/
@[simp] theorem pre_zero (c : ℕ → OmegaOne) : pre c 0 = [] := List.ofFn_zero

/-- The prefix of length `n + 1` extends that of length `n` by `c n`. -/
theorem pre_succ (c : ℕ → OmegaOne) (n : ℕ) : pre c (n + 1) = pre c n ++ [c n] := by
  simp only [pre]
  rw [List.ofFn_succ', List.concat_eq_append]
  rfl

/-- Prefixes of sequences that agree below `n`. -/
theorem pre_congr {c d : ℕ → OmegaOne} {n : ℕ} (h : ∀ i < n, c i = d i) : pre c n = pre d n :=
  congrArg List.ofFn (funext fun j => h j j.isLt)

/-- The prefix of length `|x| + j` of `x ++ c` is `x` followed by `pre c j`. -/
theorem pre_pt (x : List OmegaOne) (c : ℕ → OmegaOne) (j : ℕ) :
    pre (pt x c) (x.length + j) = x ++ pre c j := by
  induction j with
  | zero =>
    simp only [Nat.add_zero, pre_zero, List.append_nil]
    exact List.ext_getElem (by simp) fun i h1 h2 => by rw [getElem_pre, pt_lt h2]
  | succ j ih => rw [← Nat.add_assoc, pre_succ, ih, pt_add, pre_succ, List.append_assoc]

/-- The prefix of length `i + 1` of `a :: d`. -/
theorem pre_pt_cons (a : OmegaOne) (d : ℕ → OmegaOne) (i : ℕ) :
    pre (pt [a] d) (i + 1) = a :: pre d i := by
  rw [Nat.add_comm]
  exact pre_pt [a] d i

/-- Recursion on the finite history: a sequence each of whose terms is a given function of the
earlier ones. -/
theorem exists_seq_eq_next (G : List OmegaOne → OmegaOne) :
    ∃ c : ℕ → OmegaOne, ∀ j, c j = G (pre c j) := by
  let L : ℕ → List OmegaOne := fun n => Nat.rec [] (fun _ l => l ++ [G l]) n
  have h : ∀ j, pre (fun j => G (L j)) j = L j := by
    intro j
    induction j with
    | zero => exact pre_zero _
    | succ j ih => rw [pre_succ, ih]
  exact ⟨fun j => G (L j), fun j => by rw [h]⟩

/-! ### Membership in Kulesza's set -/

/-- A list of non-limits followed by a sequence of non-limits is a point of Kulesza's set. -/
theorem pt_mem_kSet {x : List OmegaOne} (hxs : ∀ y ∈ x, ¬ IsSuccLimit y)
    {c : ℕ → OmegaOne} (hc : ∀ i, ¬ IsSuccLimit (c i)) : pt x c ∈ kSet := by
  have h := pt_forall _ hxs hc
  exact ⟨h 0, fun k hk => absurd hk (h k)⟩

/-- The limit point `x ++ [α, α + n] ++ t`, `n = |x|`. -/
theorem limitPt_mem_kSet {x : List OmegaOne} (hx : x ≠ []) (hxs : ∀ y ∈ x, ¬ IsSuccLimit y)
    {α : OmegaOne} (hα : IsSuccLimit α) {t : ℕ → OmegaOne} (ht : ∀ j, LimPlus x.length (t j)) :
    pt (x ++ [α, succ^[x.length] α]) t ∈ kSet := by
  have hn : 0 < x.length := List.length_pos_iff.2 hx
  have hγ : ¬ IsSuccLimit (succ^[x.length] α) := not_isSuccLimit_of_limPlus hn ⟨α, hα, rfl⟩
  rw [pt_append]
  have hpn : pt x (pt [α, succ^[x.length] α] t) x.length = α := pt_add x _ 0
  have hpn1 : pt x (pt [α, succ^[x.length] α] t) (x.length + 1) = succ^[x.length] α :=
    pt_add x _ 1
  have htail : ∀ i, pt x (pt [α, succ^[x.length] α] t) (x.length + 2 + i) = t i := fun i => by
    rw [Nat.add_assoc, pt_add]
    exact pt_add [α, succ^[x.length] α] t i
  have hlt : ∀ i (h : i < x.length), pt x (pt [α, succ^[x.length] α] t) i = x[i] :=
    fun i h => pt_lt h
  have key : ∀ j, IsSuccLimit (pt x (pt [α, succ^[x.length] α] t) j) → j = x.length := by
    intro j hj
    rcases lt_trichotomy j x.length with h | h | h
    · rw [hlt j h] at hj
      exact absurd hj (hxs _ (List.getElem_mem h))
    · exact h
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt h
      rcases k with _ | k
      · rw [hpn1] at hj
        exact absurd hj hγ
      · rw [show x.length + (k + 1) + 1 = x.length + 2 + k by omega, htail] at hj
        exact absurd hj (not_isSuccLimit_of_limPlus hn (ht k))
  refine ⟨fun h0 => absurd (key 0 h0) hn.ne, fun k hk => ?_⟩
  obtain rfl := key k hk
  exact ⟨key, by rw [hpn1, hpn], fun i => by rw [htail]; exact ht i⟩

/-! ### Regulators -/

/-- Player II's moves obey the regulator `f`: each is a non-limit above the bound `f` assigns
to the moves so far. -/
def Obeys (f : List OmegaOne → OmegaOne) (c : ℕ → OmegaOne) : Prop :=
  ∀ i, ¬ IsSuccLimit (c i) ∧ f (pre c i) < c i

/-- The regulator `f` forces every obedient continuation of `x` into `P`. -/
def RegBy (P : Set KuleszaSpace) (x : List OmegaOne) (f : List OmegaOne → OmegaOne) : Prop :=
  ∀ c, Obeys f c → ∀ w : KuleszaSpace, w.val = pt x c → w ∈ P

/-- `x` is `P`-regular: some regulator forces every obedient continuation of `x` into `P`. -/
def Reg (P : Set KuleszaSpace) (x : List OmegaOne) : Prop :=
  ∃ f : List OmegaOne → OmegaOne, RegBy P x f

/-- `a :: d` obeys `f` iff `a` is an obedient first move and `d` obeys the shifted regulator. -/
theorem obeys_cons_iff {f : List OmegaOne → OmegaOne} {a : OmegaOne} {d : ℕ → OmegaOne} :
    Obeys f (pt [a] d) ↔ (¬ IsSuccLimit a ∧ f [] < a) ∧ Obeys (fun l => f (a :: l)) d := by
  constructor
  · intro h
    refine ⟨?_, fun i => ?_⟩
    · have := h 0
      rw [pre_zero] at this
      exact this
    · have := h (i + 1)
      rw [pre_pt_cons] at this
      exact this
  · rintro ⟨h0, h⟩ i
    cases i with
    | zero => rw [pre_zero]; exact h0
    | succ i => rw [pre_pt_cons]; exact h i

/-- (R0) An open set containing a point with no limit coordinate makes every long enough prefix
of the point regular. -/
theorem reg_of_isOpen {P : Set KuleszaSpace} (hP : IsOpen P) {b : KuleszaSpace}
    (hb : ∀ i, ¬ IsSuccLimit (b.val i)) (hbP : b ∈ P) :
    ∃ n₀, ∀ n ≥ n₀, Reg P (pre b.val n) := by
  obtain ⟨M, -, hM⟩ := (nhds_hasBasis_nbhd b).mem_iff.1 (hP.mem_nhds hbP)
  refine ⟨M, fun n hn => ⟨fun _ => ⊥, fun c _ w hw => hM fun i hi =>
    ⟨fun h => absurd h (hb i), fun _ => ?_⟩⟩⟩
  rw [hw, pt_lt (by rw [length_pre]; omega), getElem_pre]

/-- (R0') Shifting a regulator: one obedient move keeps a prefix regular. -/
theorem reg_cons {P : Set KuleszaSpace} {x : List OmegaOne} {f : List OmegaOne → OmegaOne}
    (hf : RegBy P x f) {β : OmegaOne} (hβ : ¬ IsSuccLimit β) (hβf : f [] < β) :
    Reg P (x ++ [β]) :=
  ⟨fun l => f (β :: l), fun c hc w hw =>
    hf (pt [β] c) (obeys_cons_iff.2 ⟨⟨hβ, hβf⟩, hc⟩) w (by rw [hw, pt_append])⟩

/-! ### Limit points -/

/-- A tail in `(L + n)^ω` growing past the bounds `B (t|j) β` for all `β < α`. -/
theorem exists_tail (n : ℕ) (α : OmegaOne) (B : List OmegaOne → OmegaOne → OmegaOne) :
    ∃ t : ℕ → OmegaOne, ∀ j, LimPlus n (t j) ∧ ∀ β < α, B (pre t j) β < t j := by
  have : ∀ l, ∃ a, LimPlus n a ∧ ∀ β < α, B l β < a := by
    intro l
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable ((OmegaOne.countable_Iio α).image (B l))
    obtain ⟨a, ha, hba⟩ := exists_limPlus_gt n b
    exact ⟨a, ha, fun β hβ => (hb (mem_image_of_mem _ hβ)).trans_lt hba⟩
  choose G hG using this
  obtain ⟨t, ht⟩ := exists_seq_eq_next G
  exact ⟨t, fun j => by rw [ht j]; exact hG _⟩

/-- The core of (R1) and Lemma B: replacing the limit `α` of the limit point by a non-limit
`β ∈ (ladder α M, α]`, and continuing along the tail below `M` and then obediently, gives a
point of the basic neighbourhood `N_M` of the limit point. -/
theorem exists_near {x : List OmegaOne} (hx : x ≠ []) (hxs : ∀ y ∈ x, ¬ IsSuccLimit y)
    {α : OmegaOne} (hα : IsSuccLimit α) {t : ℕ → OmegaOne} (ht : ∀ j, LimPlus x.length (t j))
    (M : ℕ) {β : OmegaOne} (hβ : ¬ IsSuccLimit β) (hβM : ladder α M < β) (hβα : β ≤ α)
    {g : List OmegaOne → OmegaOne} (hg : ∀ j, g (pre t j) < t j) :
    ∃ d, Obeys g d ∧ ∃ h : pt (x ++ [β, succ^[x.length] α]) d ∈ kSet,
      (⟨_, h⟩ : KuleszaSpace) ∈ nbhd M ⟨_, limitPt_mem_kSet hx hxs hα ht⟩ := by
  have hn : 0 < x.length := List.length_pos_iff.2 hx
  have hγ : ¬ IsSuccLimit (succ^[x.length] α) := not_isSuccLimit_of_limPlus hn ⟨α, hα, rfl⟩
  have htn : ∀ j, ¬ IsSuccLimit (t j) := fun j => not_isSuccLimit_of_limPlus hn (ht j)
  obtain ⟨d, hd⟩ := exists_seq_eq_next fun l => if l.length < M then t l.length else succ (g l)
  have hd' : ∀ j, d j = if j < M then t j else succ (g (pre d j)) := fun j => by
    rw [hd j, length_pre]
  have hagree : ∀ j < M, d j = t j := fun j hj => by simp [hd', hj]
  have hobeys : Obeys g d := fun j => by
    by_cases hj : j < M
    · rw [hagree j hj, pre_congr fun i hi => hagree i (hi.trans hj)]
      exact ⟨htn j, hg j⟩
    · simp only [hd' j, hj, ↓reduceIte]
      exact ⟨not_isSuccLimit_succ _, lt_succ _⟩
  have hxs' : ∀ y ∈ x ++ [β, succ^[x.length] α], ¬ IsSuccLimit y := by
    intro y hy
    simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hy
    rcases hy with hy | rfl | rfl
    exacts [hxs y hy, hβ, hγ]
  refine ⟨d, hobeys, pt_mem_kSet hxs' fun j => (hobeys j).1, ?_⟩
  have key : ∀ i < M, i ≠ x.length →
      pt (x ++ [β, succ^[x.length] α]) d i = pt (x ++ [α, succ^[x.length] α]) t i := by
    intro i hi hin
    rw [pt_append, pt_append]
    rcases lt_or_ge i x.length with h | h
    · rw [pt_lt h, pt_lt h]
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
      rw [pt_add, pt_add]
      rcases k with _ | _ | k
      · exact absurd rfl hin
      · rfl
      · exact hagree k (by omega)
  have hwn : pt (x ++ [β, succ^[x.length] α]) d x.length = β := by
    rw [pt_append]; exact pt_add x _ 0
  have hpn : pt (x ++ [α, succ^[x.length] α]) t x.length = α := by
    rw [pt_append]; exact pt_add x _ 0
  intro i hi
  dsimp only
  by_cases hin : i = x.length
  · rw [hin, hwn, hpn]
    exact ⟨fun _ => ⟨hβM, hβα⟩, fun h => absurd hα h⟩
  · rw [key i hi hin]
    exact ⟨fun h => ⟨ladder_lt h M, le_rfl⟩, fun _ => rfl⟩

/-- (R1) A regular prefix forces a limit point into a closed set. -/
theorem exists_limitPt_mem {P : Set KuleszaSpace} (hP : IsClosed P) {x : List OmegaOne}
    (hx : x ≠ []) (hxs : ∀ y ∈ x, ¬ IsSuccLimit y) (hreg : Reg P x) :
    ∃ (α : OmegaOne) (t : ℕ → OmegaOne) (hα : IsSuccLimit α)
      (ht : ∀ j, LimPlus x.length (t j)),
      (⟨_, limitPt_mem_kSet hx hxs hα ht⟩ : KuleszaSpace) ∈ P := by
  obtain ⟨f, hf⟩ := hreg
  have hn : 0 < x.length := List.length_pos_iff.2 hx
  obtain ⟨α, hfα, hα, hαF⟩ := exists_isSuccLimit_closed (fun β => f [β]) (f [])
  have hγ : ¬ IsSuccLimit (succ^[x.length] α) := not_isSuccLimit_of_limPlus hn ⟨α, hα, rfl⟩
  obtain ⟨t, ht⟩ := exists_tail x.length α fun l β => f (β :: succ^[x.length] α :: l)
  refine ⟨α, t, hα, fun j => (ht j).1, ?_⟩
  refine hP.closure_subset ((mem_closure_iff_nhds_basis (nhds_hasBasis_nbhd _)).2 fun M _ => ?_)
  have hβα : succ (max (ladder α M) (f [])) < α := hα.succ_lt (max_lt (ladder_lt hα M) hfα)
  obtain ⟨d, hd, hw, hwM⟩ := exists_near hx hxs hα (fun j => (ht j).1) M
    (not_isSuccLimit_succ _) ((le_max_left _ _).trans_lt (lt_succ _)) hβα.le
    (g := fun l => f (succ (max (ladder α M) (f [])) :: succ^[x.length] α :: l))
    (fun j => (ht j).2 _ hβα)
  have hob : Obeys f (pt [succ (max (ladder α M) (f []))] (pt [succ^[x.length] α] d)) :=
    obeys_cons_iff.2 ⟨⟨not_isSuccLimit_succ _, (le_max_right _ _).trans_lt (lt_succ _)⟩,
      obeys_cons_iff.2 ⟨⟨hγ, (hαF _ hβα).trans_le (le_succ_iterate _ _)⟩, hd⟩⟩
  exact ⟨_, hf _ hob _ (pt_append _ _ _), hwM⟩

/-! ### Lemma B and the branch argument -/

/-- (Lemma B) If every one-step extension is regular for `C` or for `Cᶜ`, so is `x`. -/
theorem reg_of_forall_reg_append {C : Set KuleszaSpace} (hC : IsClopen C) {x : List OmegaOne}
    (hx : x ≠ []) (hxs : ∀ y ∈ x, ¬ IsSuccLimit y)
    (h : ∀ β, ¬ IsSuccLimit β → Reg C (x ++ [β]) ∨ Reg Cᶜ (x ++ [β])) :
    Reg C x ∨ Reg Cᶜ x := by
  have hf : ∀ β, ∃ f, ¬ IsSuccLimit β → (Reg C (x ++ [β]) → RegBy C (x ++ [β]) f) ∧
      (¬ Reg C (x ++ [β]) → RegBy Cᶜ (x ++ [β]) f) := by
    intro β
    by_cases hR : Reg C (x ++ [β])
    · obtain ⟨f, hf⟩ := hR
      exact ⟨f, fun _ => ⟨fun _ => hf, fun h' => absurd ⟨f, hf⟩ h'⟩⟩
    · by_cases hβ : IsSuccLimit β
      · exact ⟨fun _ => ⊥, fun h' => absurd hβ h'⟩
      · obtain ⟨f, hf⟩ := (h β hβ).resolve_left hR
        exact ⟨f, fun _ => ⟨fun h' => absurd h' hR, fun _ => hf⟩⟩
  choose f hf using hf
  -- Gluing: if one side wins for every move above `γ`, that side wins at `x`.
  have glue : ∀ (Q : Set KuleszaSpace) (γ : OmegaOne),
      (∀ β, γ < β → ¬ IsSuccLimit β → RegBy Q (x ++ [β]) (f β)) → Reg Q x := by
    intro Q γ hQ
    refine ⟨fun l => l.casesOn γ fun β l => f β l, fun c hc w hw => ?_⟩
    rw [← pt_head_tail c] at hc hw
    obtain ⟨⟨h0, h0'⟩, htail⟩ := obeys_cons_iff.1 hc
    exact hQ (c 0) h0' h0 _ htail w (hw.trans (pt_append _ _ _).symm)
  by_cases hA : ∃ γ, ∀ β, γ < β → ¬ IsSuccLimit β → Reg C (x ++ [β])
  · obtain ⟨γ, hγ⟩ := hA
    exact Or.inl (glue C γ fun β hβ hβl => (hf β hβl).1 (hγ β hβ hβl))
  by_cases hB : ∃ γ, ∀ β, γ < β → ¬ IsSuccLimit β → ¬ Reg C (x ++ [β])
  · obtain ⟨γ, hγ⟩ := hB
    exact Or.inr (glue Cᶜ γ fun β hβ hβl => (hf β hβl).2 (hγ β hβ hβl))
  exfalso
  push Not at hA hB
  have hU₁ : ¬ BddAbove {β | ¬ IsSuccLimit β ∧ Reg C (x ++ [β])} := by
    rw [not_bddAbove_iff]
    intro γ
    obtain ⟨β, h1, h2, h3⟩ := hB γ
    exact ⟨β, ⟨h2, h3⟩, h1⟩
  have hU₂ : ¬ BddAbove {β | ¬ IsSuccLimit β ∧ ¬ Reg C (x ++ [β])} := by
    rw [not_bddAbove_iff]
    intro γ
    obtain ⟨β, h1, h2, h3⟩ := hA γ
    exact ⟨β, ⟨h2, h3⟩, h1⟩
  obtain ⟨α, hα, hαF, hαI⟩ := exists_isSuccLimit_closed_interleave (fun β => f β []) hU₁ hU₂
  have hn : 0 < x.length := List.length_pos_iff.2 hx
  have hγ : ¬ IsSuccLimit (succ^[x.length] α) := not_isSuccLimit_of_limPlus hn ⟨α, hα, rfl⟩
  obtain ⟨t, ht⟩ := exists_tail x.length α fun l β => f β (succ^[x.length] α :: l)
  let p : KuleszaSpace := ⟨_, limitPt_mem_kSet hx hxs hα fun j => (ht j).1⟩
  have near : ∀ M β, ¬ IsSuccLimit β → ladder α M < β → β < α →
      ∃ w ∈ nbhd M p, (Reg C (x ++ [β]) → w ∈ C) ∧ (¬ Reg C (x ++ [β]) → w ∈ Cᶜ) := by
    intro M β hβ hβM hβα
    obtain ⟨d, hd, hw, hwM⟩ := exists_near hx hxs hα (fun j => (ht j).1) M hβ hβM hβα.le
      (g := fun l => f β (succ^[x.length] α :: l)) (fun j => (ht j).2 β hβα)
    have hob : Obeys (f β) (pt [succ^[x.length] α] d) :=
      obeys_cons_iff.2 ⟨⟨hγ, (hαF β hβα).trans_le (le_succ_iterate _ _)⟩, hd⟩
    have hval : pt (x ++ [β, succ^[x.length] α]) d =
        pt (x ++ [β]) (pt [succ^[x.length] α] d) := by
      rw [pt_append, pt_append]
      rfl
    exact ⟨_, hwM, fun hR => (hf β hβ).1 hR _ hob _ hval,
      fun hR => (hf β hβ).2 hR _ hob _ hval⟩
  by_cases hpC : p ∈ C
  · obtain ⟨M, -, hM⟩ := (nhds_hasBasis_nbhd p).mem_iff.1 (hC.isOpen.mem_nhds hpC)
    obtain ⟨-, β, ⟨hβ, hR⟩, hβM, hβα⟩ := hαI (ladder α M) (ladder_lt hα M)
    obtain ⟨w, hwM, -, hw⟩ := near M β hβ hβM hβα
    exact hw hR (hM hwM)
  · obtain ⟨M, -, hM⟩ :=
      (nhds_hasBasis_nbhd p).mem_iff.1 (hC.isClosed.isOpen_compl.mem_nhds hpC)
    obtain ⟨⟨β, ⟨hβ, hR⟩, hβM, hβα⟩, -⟩ := hαI (ladder α M) (ladder_lt hα M)
    obtain ⟨w, hwM, hw, -⟩ := near M β hβ hβM hβα
    exact hM hwM (hw hR)

/-- Every nonempty non-limit prefix is regular for `C` or `Cᶜ` (branch argument). -/
theorem reg_or_reg_compl {C : Set KuleszaSpace} (hC : IsClopen C) {x : List OmegaOne}
    (hx : x ≠ []) (hxs : ∀ y ∈ x, ¬ IsSuccLimit y) : Reg C x ∨ Reg Cᶜ x := by
  by_contra hbad
  let Bad : List OmegaOne → Prop :=
    fun y => y ≠ [] ∧ (∀ z ∈ y, ¬ IsSuccLimit z) ∧ ¬ (Reg C y ∨ Reg Cᶜ y)
  have hnext : ∀ y, ∃ β, ¬ IsSuccLimit β ∧ (Bad y → Bad (y ++ [β])) := by
    intro y
    by_cases hy : Bad y
    · obtain ⟨hy1, hy2, hy3⟩ := hy
      have : ¬ ∀ β, ¬ IsSuccLimit β → Reg C (y ++ [β]) ∨ Reg Cᶜ (y ++ [β]) := fun h =>
        hy3 (reg_of_forall_reg_append hC hy1 hy2 h)
      push Not at this
      obtain ⟨β, hβ, h1, h2⟩ := this
      refine ⟨β, hβ, fun _ => ⟨by simp, fun z hz => ?_, ?_⟩⟩
      · rcases List.mem_append.1 hz with hz | hz
        · exact hy2 z hz
        · rw [List.mem_singleton.1 hz]
          exact hβ
      · rintro (h | h)
        exacts [h1 h, h2 h]
    · exact ⟨succ ⊥, not_isSuccLimit_succ _, fun h => absurd h hy⟩
  choose nx hnx using hnext
  obtain ⟨c, hc⟩ := exists_seq_eq_next fun l => nx (x ++ l)
  replace hc : ∀ j, c j = nx (x ++ pre c j) := hc
  have hcl : ∀ j, ¬ IsSuccLimit (c j) := fun j => by rw [hc j]; exact (hnx _).1
  have hbadj : ∀ j, Bad (x ++ pre c j) := by
    intro j
    induction j with
    | zero => rw [pre_zero, List.append_nil]; exact ⟨hx, hxs, hbad⟩
    | succ j ih =>
      rw [pre_succ, ← List.append_assoc, hc j]
      exact (hnx _).2 ih
  let b : KuleszaSpace := ⟨pt x c, pt_mem_kSet hxs hcl⟩
  have hb : ∀ i, ¬ IsSuccLimit (b.val i) := pt_forall _ hxs hcl
  by_cases hbC : b ∈ C
  · obtain ⟨n₀, hn₀⟩ := reg_of_isOpen hC.isOpen hb hbC
    have := hn₀ (x.length + n₀) (Nat.le_add_left _ _)
    change Reg C (pre (pt x c) (x.length + n₀)) at this
    rw [pre_pt] at this
    exact (hbadj n₀).2.2 (Or.inl this)
  · obtain ⟨n₀, hn₀⟩ := reg_of_isOpen hC.isClosed.isOpen_compl hb hbC
    have := hn₀ (x.length + n₀) (Nat.le_add_left _ _)
    change Reg Cᶜ (pre (pt x c) (x.length + n₀)) at this
    rw [pre_pt] at this
    exact (hbadj n₀).2.2 (Or.inr this)

/-- The closed set `A`: first coordinate `0`, second coordinate a limit. -/
def setA : Set KuleszaSpace := {a | a.val 0 = ⊥ ∧ IsSuccLimit (a.val 1)}

/-- The closed set `B`: first coordinate `0`, second a non-limit, third a limit. -/
def setB : Set KuleszaSpace :=
  {a | a.val 0 = ⊥ ∧ ¬ IsSuccLimit (a.val 1) ∧ IsSuccLimit (a.val 2)}

/-- `A` is closed. -/
theorem isClosed_setA : IsClosed setA := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro b hb
  rw [(nhds_hasBasis_nbhd b).mem_iff]
  refine ⟨2, trivial, fun w hw hwA => hb ?_⟩
  have e0 : w.val 0 = b.val 0 := (hw 0 (by norm_num)).2 b.property.1
  by_cases h1 : IsSuccLimit (b.val 1)
  · exact ⟨e0.symm.trans hwA.1, h1⟩
  · exact absurd (((hw 1 (by norm_num)).2 h1) ▸ hwA.2) h1

/-- `B` is closed. -/
theorem isClosed_setB : IsClosed setB := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro b hb
  rw [(nhds_hasBasis_nbhd b).mem_iff]
  refine ⟨3, trivial, fun w hw hwB => hb ?_⟩
  have e0 : w.val 0 = b.val 0 := (hw 0 (by norm_num)).2 b.property.1
  by_cases h2 : IsSuccLimit (b.val 2)
  · by_cases h1 : IsSuccLimit (b.val 1)
    · have h21 : b.val 2 = succ^[0 + 1] (b.val 1) := (b.property.2 1 h1).2.1
      rw [h21] at h2
      exact absurd h2 (not_isSuccLimit_succ_iterate 0 _)
    · exact ⟨e0.symm.trans hwB.1, h1, h2⟩
  · exact absurd (((hw 2 (by norm_num)).2 h2) ▸ hwB.2.2) h2

/-- `A` and `B` are disjoint. -/
theorem disjoint_setA_setB : Disjoint setA setB :=
  Set.disjoint_left.2 fun _ ha hb => hb.2.1 ha.2

/-- No clopen set separates `A` from `B`. -/
theorem not_exists_isClopen_separating :
    ¬ ∃ C : Set KuleszaSpace, IsClopen C ∧ setA ⊆ C ∧ Disjoint C setB := by
  rintro ⟨C, hC, hAC, hCB⟩
  have h0 : ∀ y ∈ [(⊥ : OmegaOne)], ¬ IsSuccLimit y := by simp [not_isSuccLimit_bot]
  rcases reg_or_reg_compl hC (List.cons_ne_nil _ _) h0 with ⟨f, hf⟩ | hreg
  · have hs : ¬ IsSuccLimit (succ (f [])) := not_isSuccLimit_succ _
    have hxs : ∀ y ∈ [⊥] ++ [succ (f [])], ¬ IsSuccLimit y := by
      simp [not_isSuccLimit_bot, hs]
    obtain ⟨α, t, hα, ht, hp⟩ :=
      exists_limitPt_mem hC.isClosed (by simp) hxs (reg_cons hf hs (lt_succ _))
    exact Set.disjoint_left.1 hCB hp ⟨rfl, hs, hα⟩
  · obtain ⟨α, t, hα, ht, hp⟩ :=
      exists_limitPt_mem hC.isOpen.isClosed_compl (List.cons_ne_nil _ _) h0 hreg
    exact hp (hAC ⟨rfl, hα⟩)

/-- Kulesza's space is not `ClopenSeparated`. -/
theorem not_clopenSeparated : ¬ ClopenSeparated KuleszaSpace := fun h =>
  not_exists_isClopen_separating (h _ _ isClosed_setA isClosed_setB disjoint_setA_setB)

end TopologyByExample.OpenProblems.Solutions.Kulesza
