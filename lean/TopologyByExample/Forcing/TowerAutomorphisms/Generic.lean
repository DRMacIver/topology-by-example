/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Quotient
public import TopologyByExample.Forcing.PartitionTight.Arithmetic
public import TopologyByExample.Forcing.PartitionTight.Labels
public import TopologyByExample.Forcing.TowerAutomorphisms.Coding
public import TopologyByExample.Forcing.TowerAutomorphisms.Order
import TopologyByExample.Forcing.TowerAutomorphisms.Automorphism

/-!
# Two consecutive permutations of the tower and category

Let `f` and `h` be the permutations of the stages `β` and `β + 1` of the tower. Each set of natural
numbers of the stage `β + 1` agrees at `i` and at `f⁻¹ (h i)`, for all large `i`, and there are
infinitely many `i` with `f⁻¹ (h i) < i` (`exists_match`, `exists_match_lt`). So the sets of this
stage form a meagre set. The set of all `i` with `f⁻¹ (h i) < i` is generic enough to define a
Cohen real over the stage `β + 1`: we read the binary strings with these indices in a list in which
each string occurs infinitely often, and give each place the first value found (`exists_cohen`).

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel IndependentSplitting PartitionTight Encodable

/-! ### Strings on a set of indices -/

/-- A list of binary strings in which each string occurs infinitely often. -/
private def str (i : ℕ) : List Bool := (decode i.unpair.2).getD []

/-- The first string with index in `S` which has a value at `m` has the value `b` there. -/
private def First (S : ℕ → Prop) (m : ℕ) (b : Bool) : Prop :=
  ∃ i, S i ∧ (str i)[m]? = some b ∧ ∀ i' < i, S i' → (str i')[m]? = none

private theorem First.unique {S : ℕ → Prop} {m : ℕ} {b b' : Bool} (h : First S m b)
    (h' : First S m b') : b = b' := by
  obtain ⟨i, hi, hb, h1⟩ := h
  obtain ⟨i', hi', hb', h2⟩ := h'
  rcases lt_trichotomy i i' with hlt | rfl | hlt
  · rw [h2 i hlt hi] at hb
    cases hb
  · exact Option.some.inj (hb.symm.trans hb')
  · rw [h1 i' hlt hi'] at hb'
    cases hb'

private theorem infinite_str (ρ : List Bool) : {i | str i = ρ}.Infinite := by
  refine Set.infinite_of_injective_forall_mem (f := fun a ↦ Nat.pair a (encode ρ))
    (fun a b h ↦ (Nat.pair_eq_pair.mp h).1) fun a ↦ ?_
  simp [str]

/-- For a finite set of indices, some string has all values defined by it, and one further index
with an extension of this string suffices to define the extension. -/
private theorem exists_prefix (S : ℕ → Prop) (n : ℕ) : ∃ σ : List Bool, ∀ ρ, σ <+: ρ →
    ∀ (S' : ℕ → Prop) (i : ℕ), n ≤ i → str i = ρ → S' i → (∀ a < n, S' a ↔ S a) →
      (∀ a, n ≤ a → S' a → a = i) → ∀ m b, ρ[m]? = some b → First S' m b := by
  classical
  let k := ∑ a ∈ Finset.range n, (str a).length
  have hk (a : ℕ) (ha : a < n) : (str a).length ≤ k :=
    Finset.single_le_sum (f := fun a ↦ (str a).length) (fun _ _ ↦ Nat.zero_le _)
      (Finset.mem_range.mpr ha)
  refine ⟨List.ofFn fun m : Fin k ↦ decide (First (fun a ↦ a < n ∧ S a) m true),
    fun ρ hρ S' i hi hs hSi h1 h2 m b hb ↦ ?_⟩
  by_cases hex : ∃ a, a < n ∧ S a ∧ (str a)[m]? ≠ none
  · obtain ⟨ha, hS, hne⟩ := Nat.find_spec hex
    set a := Nat.find hex
    have hmin (a' : ℕ) (h : a' < a) (h' : S a') : (str a')[m]? = none := by
      by_contra hne'
      exact Nat.find_min hex h ⟨h.trans ha, h', hne'⟩
    obtain ⟨c, hc⟩ := Option.ne_none_iff_exists'.mp hne
    have hm : m < k := by
      have := (List.getElem?_eq_some_iff.mp hc).1
      exact this.trans_le (hk a ha)
    have hf : First (fun a ↦ a < n ∧ S a) m c :=
      ⟨a, ⟨ha, hS⟩, hc, fun a' h h' ↦ hmin a' h h'.2⟩
    have hbc : b = c := by
      have h3 := hρ.getElem (i := m) (by simpa using hm)
      have h4 := (List.getElem?_eq_some_iff.mp hb).2
      rw [h4] at h3
      rw [← h3, List.getElem_ofFn]
      cases c with
      | true => exact decide_eq_true hf
      | false => exact decide_eq_false fun h ↦ Bool.noConfusion (h.unique hf)
    exact ⟨a, (h1 a ha).mpr hS, hbc ▸ hc, fun a' h h' ↦ hmin a' h ((h1 a' (h.trans ha)).mp h')⟩
  · push Not at hex
    refine ⟨i, hSi, hs ▸ hb, fun a ha hSa ↦ ?_⟩
    by_cases han : a < n
    · exact hex a han ((h1 a han).mp hSa)
    · exact absurd (h2 a (not_lt.mp han) hSa) ha.ne

/-! ### Two consecutive permutations -/

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {G : Set ZFSet.{u}} {β : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- Each set of the stage `β + 1` takes equal values at almost all pairs of places at which the two
permutations agree. -/
theorem exists_match (ok : D.Ok N.carrier) (hD : D.Full N.carrier) (ht : IsTower D B)
    (hβ : β ∈ aleph2In N.carrier) {x : Set ℕ} (hx : x ∈ reals (St hG (B.index_succ hβ))) :
    ∃ k, ∀ i, k ≤ i → ∀ y j, tow D G (insert β β) i y → tow D G β j y → (i ∈ x ↔ j ∈ x) :=
  coherent hG ok hD ht hβ (succ_mem_aleph2In hβ) (ZFSet.mem_insert _ _) hx

include hG in
/-- There are infinitely many places at which the second permutation takes a value taken earlier by
the first one. -/
theorem exists_match_lt (ok : D.Ok N.carrier) (ht : IsTower D B) (hβ : β ∈ aleph2In N.carrier)
    (m : ℕ) : ∃ i, m ≤ i ∧ ∃ j, j < i ∧ ∃ y, tow D G (insert β β) i y ∧ tow D G β j y := by
  obtain ⟨f, hf⟩ := exists_perm ok ht hG hβ
  have hA := arithClosed_reals (V := St hG (B.index_succ hβ))
  obtain ⟨Q, hQ, hQf⟩ := exists_ar_pair hA
    (tow_mem_stage hG ok (B.index_succ hβ) (ZFSet.mem_insert β β))
  have h1 : Ar (reals (St hG (B.index_succ hβ))) fun n : ℕ ↦ Q (n.unpair.2, n.unpair.1) := by
    arith hA [hQ, Primrec.unpair]
  obtain ⟨i, hi, y, hy, hlt⟩ := exists_small hG ok ht hβ (g := f.symm) (by
    refine mem_of_ar (h1.of_iff fun n ↦ ?_)
    rw [hQf, hf]
    exact ⟨fun h ↦ h ▸ f.symm_apply_apply _, fun h ↦ h ▸ f.apply_symm_apply _⟩) m
  exact ⟨i, hi, _, hlt, y, hy, (hf _ _).mpr (f.apply_symm_apply y)⟩

/-- The second model has a real meeting all dense sets of binary strings
given by arithmetic predicates over the first. -/
@[expose] def HasCohen (V W : Set ZFSet.{u}) : Prop :=
  ∃ x ∈ reals W, ∀ T : List Bool → Prop,
    Ar (reals V) T → (∀ σ, ∃ ρ, σ <+: ρ ∧ ¬ T ρ) →
      ∃ ρ, ¬ T ρ ∧ ∀ m b, ρ[m]? = some b → (b = true ↔ m ∈ x)

/-- A second permutation with the generic exchange property gives a
Cohen real over the model containing the first. -/
theorem hasCohen_of_stems {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {f g : ℕ → ℕ → Prop}
    (hf : {n : ℕ | f n.unpair.1 n.unpair.2} ∈ reals V)
    (hf' : {n : ℕ | f n.unpair.1 n.unpair.2} ∈ reals W)
    (hg : {n : ℕ | g n.unpair.1 n.unpair.2} ∈ reals W)
    (hu : ∀ i j k, g i j → g i k → j = k)
    (hs : ∀ {R : List (ℕ × ℕ) → Prop}, Ar (reals V) R → ∀ m,
      (∀ n t, m ≤ n → IsStem n t → ∃ P : Set ℕ, P.Infinite ∧ ∃ v : ℕ → ℕ,
        ∀ (C : ℕ) (l : List (ℕ × ℕ)) (i j y : ℕ), IsStem C (fun a b ↦ (a, b) ∈ l) →
          (∀ a b, t a b → (a, b) ∈ l) → n ≤ j → j < i → i < C → v j < i → i ∈ P →
          (i, y) ∈ l → f j y →
          (∀ a, n ≤ a → ∀ b x, (a, x) ∈ l → f b x → b < a → a = i) → R l) →
      ∃ l, R l ∧ (∃ C, IsStem C fun a b ↦ (a, b) ∈ l) ∧
        ∀ i j, (i, j) ∈ l → g i j) : HasCohen V W := by
  let S (F : ℕ → ℕ → Prop) (i : ℕ) : Prop := ∃ y, F i y ∧ ∃ j, j < i ∧ f j y
  have hstr : Primrec str := by
    have := Primrec.unpair
    unfold str
    exact Primrec.option_getD.comp (Primrec.decode.comp (Primrec.snd.comp this)) (.const _)
  refine ⟨{m | First (S g) m true}, ?_, fun T hT hTd ↦ ?_⟩
  · have hA := arithClosed_reals (V := W)
    obtain ⟨Q, hQ, hQt⟩ := exists_ar_pair hA hf'
    obtain ⟨Q', hQ', hQt'⟩ := exists_ar_pair hA hg
    have h1 : Ar (reals W) fun m : ℕ ↦ ∃ i : ℕ,
        (∃ y : ℕ, Q' (i, y) ∧ ∃ j : ℕ, j < i ∧ Q (j, y)) ∧ (str i)[m]? = some true ∧
          ∀ i' : ℕ, i' < i → (∃ y : ℕ, Q' (i', y) ∧ ∃ j : ℕ, j < i' ∧ Q (j, y)) →
            (str i')[m]? = none := by
      arith hA [hQ, hQ', hstr]
    simp only [hQt, hQt'] at h1
    exact mem_of_ar h1
  have hA := arithClosed_reals (V := V)
  obtain ⟨Q, hQ, hQt⟩ := exists_ar_pair hA hf
  obtain ⟨l, ⟨ρ, hρT, hρ⟩, ⟨C, hC⟩, hl⟩ := hs
    (R := fun l ↦ ∃ ρ : List Bool, ¬ T ρ ∧ ∀ (m : ℕ) (b : Bool), ρ[m]? = some b →
      First (S fun i y ↦ (i, y) ∈ l) m b) (by
    have h1 : Ar (reals V) fun l : List (ℕ × ℕ) ↦ ∃ ρ : List Bool,
        ¬ T ρ ∧ ∀ (m : ℕ) (b : Bool), ρ[m]? = some b → ∃ i : ℕ,
          (∃ y : ℕ, (i, y) ∈ l ∧ ∃ j : ℕ, j < i ∧ Q (j, y)) ∧ (str i)[m]? = some b ∧
            ∀ i' : ℕ, i' < i → (∃ y : ℕ, (i', y) ∈ l ∧ ∃ j : ℕ, j < i' ∧ Q (j, y)) →
              (str i')[m]? = none := by
      arith hA [hQ, hT, hstr]
    simp only [hQt] at h1
    exact h1) 0 fun n t _ ht ↦ by
      obtain ⟨σ, hσ⟩ := exists_prefix (S t) n
      obtain ⟨ρ, hσρ, hρT⟩ := hTd σ
      refine ⟨_, infinite_str ρ, fun _ ↦ 0,
        fun C l i j y hC htl hnj hji _ _ hi hiy hjy hu ↦ ⟨ρ, hρT, ?_⟩⟩
      refine hσ ρ hσρ _ i (hnj.trans hji.le) hi ⟨y, hiy, j, hji, hjy⟩ (fun a ha ↦ ?_)
        fun a ha ⟨y', hy', j', hj', h'⟩ ↦ hu a ha j' y' hy' h' hj'
      refine exists_congr fun y' ↦ and_congr_left fun _ ↦ ⟨fun h ↦ ?_, htl a y'⟩
      obtain ⟨y'', -, h''⟩ := ht.cut a ha
      exact hC.func h (htl _ _ h'') ▸ h''
  have hSC (i : ℕ) (hi : i < C) : S g i ↔ S (fun i y ↦ (i, y) ∈ l) i := by
    refine exists_congr fun y ↦ and_congr_left fun _ ↦ ⟨fun h1 ↦ ?_, hl i y⟩
    obtain ⟨y', -, h'⟩ := hC.cut i hi
    exact hu _ _ _ h1 (hl _ _ h') ▸ h'
  refine ⟨ρ, hρT, fun m b hb ↦ ?_⟩
  obtain ⟨i, ⟨y, hiy, hj⟩, hib, hmin⟩ := hρ m b hb
  have hi := (hC.lt hiy).1
  have hf : First (S g) m b :=
    ⟨i, (hSC i hi).mpr ⟨y, hiy, hj⟩, hib, fun i' h' hS ↦ hmin i' h' ((hSC i' (h'.trans hi)).mp hS)⟩
  exact ⟨fun h ↦ h ▸ hf, fun h ↦ hf.unique h⟩

/-- **A Cohen real over the stage `β + 1`.** Some set `x` of natural numbers in the last model has
an initial segment outside each nowhere dense set of binary strings of the stage `β + 1`. -/
theorem exists_cohen (ok : D.Ok N.carrier) (ht : IsTower D B) (hβ : β ∈ aleph2In N.carrier) :
    ∃ x ∈ reals (N.extend _ hG).carrier, ∀ T : List Bool → Prop,
      Ar (reals (St hG (B.index_succ hβ))) T → (∀ σ, ∃ ρ, σ <+: ρ ∧ ¬ T ρ) →
        ∃ ρ, ¬ T ρ ∧ ∀ m b, ρ[m]? = some b → (b = true ↔ m ∈ x) := by
  have hζ := succ_mem_aleph2In hβ
  obtain ⟨_, hh⟩ := exists_perm ok ht hG hζ
  exact hasCohen_of_stems (tow_mem_stage hG ok (B.index_succ hβ) (ZFSet.mem_insert β β))
    (tow_mem_reals ok B.index_top hG (trans aleph2In_mem hβ))
    (tow_mem_reals ok B.index_top hG (trans aleph2In_mem hζ))
    (fun _ _ _ h₁ h₂ ↦ ((hh _ _).mp h₁).symm.trans ((hh _ _).mp h₂))
    (exists_stem hG ok ht hβ)

end TopologyByExample.Forcing.Tower
