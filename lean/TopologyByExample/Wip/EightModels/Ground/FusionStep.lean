/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.GenericPoint
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Vector
import Mathlib.Data.Set.Finite.List

/-!
# One step of the fusion

We construct finitely many new perfect trees by fusion. At each step each new tree is given by a
finite antichain of nodes, together with a tree of the old family above each node. A step treats one
of the sequences for the Sacks property for all tuples of these nodes, treats one task for the
preservation of the predense sets, and then splits all nodes if the bounds permit this.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.EightModels

open PartitionTight Encodable

variable {J : ℕ → Set Str} {A : Family} {f : ℕ × Str → ℕ} {l e : ℕ}

/-! ### Refinements of finitely many trees -/

/-- **One task.** The coordinate `j` of a tuple is a tree `p j` or, if `σ j` is an address, the tree
at this address. We refine the trees at the addresses such that they are contained in a row. -/
theorem exists_refine (hA : Predense (Set.range J) A) {p : ℕ → Set Str}
    (hp : ∀ j, p j ∈ Set.range J) (hpf : Finitary p) {σ : ℕ → Option (ℕ × Str)}
    (hσ : ∀ j j' x, σ j = some x → σ j' = some x → j = j') (hpσ : ∀ j x, σ j = some x →
      p j = J (f x)) : ∃ f' : ℕ × Str → ℕ, (∀ x, J (f' x) ⊆ J (f x)) ∧ ∃ k,
        (∀ j, Compat (Set.range J) (p j) (A k j)) ∧ ∀ j x, σ j = some x → J (f' x) ⊆ A k j := by
  classical
  obtain ⟨k, hk⟩ := hA p hp hpf
  have h (x : ℕ × Str) : ∃ a, J a ⊆ J (f x) ∧ ∀ j, σ j = some x → J a ⊆ A k j := by
    by_cases hx : ∃ j, σ j = some x
    · obtain ⟨j, hj⟩ := hx
      obtain ⟨_, ⟨a, rfl⟩, h₁, h₂⟩ := hk j
      exact ⟨a, hpσ j x hj ▸ h₁, fun j' hj' ↦ hσ j j' x hj hj' ▸ h₂⟩
    · exact ⟨f x, subset_rfl, fun j hj ↦ (hx ⟨j, hj⟩).elim⟩
  choose f' h₁ h₂ using h
  exact ⟨f', h₁, k, hk, fun j x h ↦ h₂ x j h⟩

/-- Finitely many tuples of addresses are treated one after the other. -/
theorem exists_refine_list (hJ : IsAdmissible (Set.range J)) (hA : Predense (Set.range J) A)
    (l : ℕ) (L : List (ℕ → Str)) (f : ℕ × Str → ℕ) :
    ∃ f' : ℕ × Str → ℕ, (∀ x, J (f' x) ⊆ J (f x)) ∧ ∃ F : List ℕ, F.length ≤ L.length ∧
      ∀ c ∈ L, ∃ k ∈ F, ∀ i < l, J (f' (i, c i)) ⊆ A k i := by
  classical
  induction L with
  | nil => exact ⟨f, fun _ ↦ subset_rfl, [], le_rfl, by simp⟩
  | cons c L ih =>
    obtain ⟨f₁, h₁, F, hF, hL⟩ := ih
    obtain ⟨f₂, h₂, k, -, hk⟩ := exists_refine (f := f₁) hA
      (p := fun j ↦ if j < l then J (f₁ (j, c j)) else Set.univ)
      (fun j ↦ by split_ifs; exacts [⟨_, rfl⟩, hJ.full])
      ⟨l, fun j hj ↦ ite_eq_right (by omega)⟩
      (σ := fun j ↦ if j < l then some (j, c j) else none)
      (fun j j' x h h' ↦ by
        split_ifs at h h'
        exact congrArg Prod.fst (Option.some_injective _ (h.trans h'.symm)))
      (fun j x h ↦ by
        split_ifs at h ⊢
        exact Option.some_injective _ h ▸ rfl)
    refine ⟨f₂, fun x ↦ (h₂ x).trans (h₁ x), k :: F, Nat.succ_le_succ hF, fun d hd ↦ ?_⟩
    rcases List.mem_cons.mp hd with rfl | hd
    · exact ⟨k, List.mem_cons_self, fun i hi ↦ hk i _ (ite_eq_left hi)⟩
    · obtain ⟨k', hk', h⟩ := hL d hd
      exact ⟨k', List.mem_cons_of_mem _ hk', fun i hi ↦ (h₂ _).trans (h i hi)⟩

/-- All tuples of addresses of length `e` are treated. -/
theorem exists_refine_all (hJ : IsAdmissible (Set.range J)) (hA : Predense (Set.range J) A)
    (l e : ℕ) (f : ℕ × Str → ℕ) :
    ∃ f' : ℕ × Str → ℕ, (∀ x, J (f' x) ⊆ J (f x)) ∧ ∃ F : List ℕ, F.length ≤ 2 ^ (e * l) ∧
      ∀ c : ℕ → Str, (∀ i < l, (c i).length = e) → ∃ k ∈ F, ∀ i < l, J (f' (i, c i)) ⊆ A k i := by
  classical
  let L : List (ℕ → Str) := (Finset.univ : Finset (Fin l → List.Vector Bool e)).toList.map
    fun v i ↦ if h : i < l then (v ⟨i, h⟩).val else []
  obtain ⟨f', hf', F, hF, h⟩ := exists_refine_list hJ hA l L f
  refine ⟨f', hf', F, hF.trans_eq ?_, fun c hc ↦ ?_⟩
  · simp [L, pow_mul, card_vector]
  · obtain ⟨k, hk, h⟩ := h (fun i ↦ if h : i < l then c i else []) (List.mem_map.mpr
      ⟨fun i ↦ (⟨c i, hc i i.isLt⟩ : List.Vector Bool e),
        Finset.mem_toList.mpr (Finset.mem_univ _), rfl⟩)
    exact ⟨k, hk, fun i hi ↦ by simpa [hi] using h i hi⟩

/-- Each tree has two members of the family below nodes which are not comparable. -/
theorem exists_split (hJ : IsAdmissible (Set.range J)) (a : ℕ) : ∃ g : Bool → ℕ,
    (∀ b, J (g b) ⊆ J a) ∧ ∀ s s', IsStem (J (g false)) s → IsStem (J (g true)) s' →
      ¬ Comparable s s' := by
  have hp := hJ.perfect _ ⟨a, rfl⟩
  obtain ⟨v, -, h₀, h₁⟩ := hp.split [] hp.nil
  obtain ⟨a₀, h₀'⟩ := hJ.below _ ⟨a, rfl⟩ _ h₀
  obtain ⟨a₁, h₁'⟩ := hJ.below _ ⟨a, rfl⟩ _ h₁
  refine ⟨fun b ↦ cond b a₁ a₀, fun b ↦ ?_, fun s s' hs hs' ↦ ?_⟩
  · cases b
    · exact (h₀' ▸ below_subset : J a₀ ⊆ J a)
    · exact (h₁' ▸ below_subset : J a₁ ⊆ J a)
  · refine not_comparable_mono (s := v ++ [false]) (t := v ++ [true]) (fun h ↦ ?_)
      (IsStem.prefix_of_below (h₀' ▸ hs)) (IsStem.prefix_of_below (h₁' ▸ hs'))
    have := (h.prefix_of_length (by simp)).eq_of_length (by simp)
    simp at this

/-! ### The states of the fusion -/

/-- A state consists of the length of the addresses, the list of the pairs of an address and the
index of a tree, and the list of the rows which have been chosen in the last step. -/
abbrev State := ℕ × List ((ℕ × Str) × ℕ) × List ℕ

/-- The tree with index `a` is at the address `w` of the new tree `i`. -/
def Leaf (S : State) (i : ℕ) (w : Str) (a : ℕ) : Prop := ((i, w), a) ∈ S.2.1

/-- The conditions on the state before the step `n`. -/
structure IsGood (J : ℕ → Set Str) (h : ℕ → ℕ) (l n : ℕ) (S : State) : Prop where
  address : ∀ i w a, Leaf S i w a → i < l ∧ w.length = S.1
  total : ∀ i w, i < l → w.length = S.1 → ∃ a, Leaf S i w a
  unique : ∀ i w a a', Leaf S i w a → Leaf S i w a' → a = a'
  apart : ∀ i w w' a a' s s', Leaf S i w a → Leaf S i w' a' → w ≠ w' → IsStem (J a) s →
    IsStem (J a') s' → ¬ Comparable s s'
  bound : ∀ j, n ≤ j → 2 ^ (S.1 * l) ≤ h j

/-- A task: the coordinate `j` is an old tree `r`, given by `(none, r)`, or a part of the new tree
`i`, given by `(some w, i)`. -/
abbrev Task := List (Option Str × ℕ)

/-- The old trees of a task, with the full tree at all other coordinates. -/
def old (J : ℕ → Set Str) (q : Task) (j : ℕ) : Set Str :=
  {t | ∀ r, q[j]? = some (none, r) → t ∈ J r}

/-- The addresses in the task are present in the state, and no two coordinates use the same part. -/
def Fits (l : ℕ) (S : State) (q : Task) : Prop :=
  (∀ (j : ℕ) (w : Str) (i : ℕ), q[j]? = some (some w, i) → i < l ∧ w.length ≤ S.1) ∧
  ∀ (j j' : ℕ) (w w' : Str) (i : ℕ), q[j]? = some (some w, i) → q[j']? = some (some w', i) →
    j ≠ j' → ¬ Comparable w w'

/-- The step `n` of the fusion. -/
structure FusionStep (J : ℕ → Set Str) (𝒜 B : ℕ → Family) (h : ℕ → ℕ) (l n : ℕ) (S S' : State) :
    Prop where
  mono : ∀ i w' a', Leaf S' i w' a' → ∀ w a, Leaf S i w a → w <+: w' → J a' ⊆ J a
  depth : S.1 ≤ S'.1
  sacks : S'.2.2.length ≤ h n ∧ ∀ c : List Str, c.length = l → (∀ w ∈ c, w.length = S.1) →
    ∃ k ∈ S'.2.2, ∀ i w w' a', c[i]? = some w → w <+: w' → Leaf S' i w' a' → J a' ⊆ B n k i
  task : ∀ (m : ℕ) (q : Task) (N : ℕ), n = encode (m, q, N) → Fits l S q →
    ∃ k, (∀ j, Compat (Set.range J) (old J q j) (𝒜 m k j)) ∧
      ∀ j w i, q[j]? = some (some w, i) → ∃ v, w <+: v ∧ v.length = S.1 ∧
        ∀ w' a', v <+: w' → Leaf S' i w' a' → J a' ⊆ 𝒜 m k j
  split : (∀ j, n < j → 2 ^ ((S.1 + 1) * l) ≤ h j) → S.1 < S'.1

variable {𝒜 B : ℕ → Family} {h : ℕ → ℕ} {n : ℕ} {S : State}

/-- A function on the addresses gives a state. -/
theorem exists_state (l e : ℕ) (f : ℕ × Str → ℕ) (F : List ℕ) : ∃ S : State, S.1 = e ∧ S.2.2 = F ∧
    ∀ i w a, Leaf S i w a ↔ (i < l ∧ w.length = e) ∧ a = f (i, w) := by
  classical
  have hfin : ({i | i < l} ×ˢ {w : Str | w.length = e}).Finite :=
    (Set.finite_lt_nat l).prod (List.finite_length_eq Bool e)
  refine ⟨(e, hfin.toFinset.toList.map fun x ↦ (x, f x), F), rfl, rfl, fun i w a ↦ ?_⟩
  simp only [Leaf, List.mem_map, Finset.mem_toList, Set.Finite.mem_toFinset, Set.mem_prod,
    Set.mem_ofPred_eq, Prod.mk.injEq]
  constructor
  · rintro ⟨x, hx, rfl, rfl⟩
    exact ⟨hx, rfl⟩
  · rintro ⟨hx, rfl⟩
    exact ⟨_, hx, rfl, rfl⟩

private theorem old_mem (hJ : IsAdmissible (Set.range J)) (q : Task) (j : ℕ) :
    old J q j ∈ Set.range J ∧ (q[j]? = none → old J q j = Set.univ) ∧
      ∀ w i, q[j]? = some (some w, i) → old J q j = Set.univ := by
  rcases hq : q[j]? with _ | ⟨_ | w, r⟩
  · have : old J q j = Set.univ := by ext; simp [old, hq]
    exact ⟨this ▸ hJ.full, fun _ ↦ this, by simp⟩
  · have : old J q j = J r := by ext; simp [old, hq]
    exact ⟨this ▸ ⟨r, rfl⟩, by simp, by simp⟩
  · have : old J q j = Set.univ := by ext; simp [old, hq]
    exact ⟨this ▸ hJ.full, by simp, fun _ _ _ ↦ this⟩

/-- An address of length at most `e` is extended to length `e`. -/
def pad (e : ℕ) (w : Str) : Str := w ++ List.replicate (e - w.length) false

theorem prefix_pad (e : ℕ) (w : Str) : w <+: pad e w := List.prefix_append _ _

theorem length_pad {w : Str} (hw : w.length ≤ e) : (pad e w).length = e := by
  simp [pad]
  omega

/-- The treatment of a task. -/
private theorem exists_task (hJ : IsAdmissible (Set.range J)) (hA : Predense (Set.range J) A)
    {q : Task} (hq : Fits l S q) (f : ℕ × Str → ℕ) : ∃ f' : ℕ × Str → ℕ,
      (∀ x, J (f' x) ⊆ J (f x)) ∧ ∃ k, (∀ j, Compat (Set.range J) (old J q j) (A k j)) ∧
        ∀ j w i, q[j]? = some (some w, i) → J (f' (i, pad S.1 w)) ⊆ A k j := by
  classical
  let σ (j : ℕ) : Option (ℕ × Str) := match q[j]? with
    | some (some w, i) => some (i, pad S.1 w)
    | _ => none
  have hσ {j : ℕ} {x : ℕ × Str} (hx : σ j = some x) :
      ∃ w i, q[j]? = some (some w, i) ∧ x = (i, pad S.1 w) := by
    unfold σ at hx
    split at hx
    · next w i h => exact ⟨w, i, h, (Option.some_injective _ hx).symm⟩
    · cases hx
  have hσ' {j : ℕ} {w : Str} {i : ℕ} (hx : q[j]? = some (some w, i)) :
      σ j = some (i, pad S.1 w) := by simp [σ, hx]
  let p (j : ℕ) : Set Str := match σ j with
    | some x => J (f x)
    | none => old J q j
  have hpσ (j : ℕ) (x) (hx : σ j = some x) : p j = J (f x) := by simp [p, hx]
  have hpσ' (j : ℕ) (hx : σ j = none) : p j = old J q j := by simp [p, hx]
  obtain ⟨f', hf', k, hk, hk'⟩ := exists_refine (f := f) hA (p := p) (fun j ↦ by
      cases hx : σ j with
      | none => exact hpσ' j hx ▸ (old_mem hJ q j).1
      | some x => exact hpσ j x hx ▸ ⟨_, rfl⟩)
    ⟨q.length, fun j hj ↦ by
      have hn : q[j]? = none := List.getElem?_eq_none hj
      exact (hpσ' j (by simp [σ, hn])).trans ((old_mem hJ q j).2.1 hn)⟩
    (σ := σ) (fun j j' x hx hx' ↦ by
      by_contra hne
      obtain ⟨w, i, h₁, rfl⟩ := hσ hx
      obtain ⟨w', i', h₂, he⟩ := hσ hx'
      obtain ⟨rfl, hww⟩ := Prod.mk.inj he
      exact hq.2 j j' w w' i h₁ h₂ hne
        (comparable_of_prefix (prefix_pad _ _) (hww ▸ prefix_pad S.1 w'))) hpσ
  refine ⟨f', hf', k, fun j ↦ ?_, fun j w i h ↦ hk' j _ (hσ' h)⟩
  refine (hk j).mono subset_rfl ?_ subset_rfl
  cases hx : σ j with
  | none => exact (hpσ' j hx).subset
  | some x =>
    obtain ⟨w, i, h, -⟩ := hσ hx
    exact (old_mem hJ q j).2.2 w i h ▸ Set.subset_univ _

/-- **A step is possible.** -/
theorem exists_fusionStep (hJ : IsAdmissible (Set.range J))
    (h𝒜 : ∀ m, Predense (Set.range J) (𝒜 m)) (hB : Predense (Set.range J) (B n))
    (hS : IsGood J h l n S) : ∃ S', IsGood J h l (n + 1) S' ∧ FusionStep J 𝒜 B h l n S S' := by
  classical
  have hf₀ (x : ℕ × Str) : ∃ a, x.1 < l → x.2.length = S.1 → Leaf S x.1 x.2 a := by
    by_cases hx : x.1 < l ∧ x.2.length = S.1
    · obtain ⟨a, ha⟩ := hS.total _ _ hx.1 hx.2
      exact ⟨a, fun _ _ ↦ ha⟩
    · exact ⟨0, fun h₁ h₂ ↦ (hx ⟨h₁, h₂⟩).elim⟩
  choose f₀ hf₀ using hf₀
  have hf₀' {i w a} (h : Leaf S i w a) : f₀ (i, w) = a :=
    hS.unique _ _ _ _ (hf₀ (i, w) (hS.address _ _ _ h).1 (hS.address _ _ _ h).2) h
  obtain ⟨f₁, h₁, F, hF, hFc⟩ := exists_refine_all hJ hB l S.1 f₀
  obtain ⟨f₂, h₂, ht⟩ : ∃ f₂ : ℕ × Str → ℕ, (∀ x, J (f₂ x) ⊆ J (f₁ x)) ∧
      ∀ (m : ℕ) (q : Task) (N : ℕ), n = encode (m, q, N) → Fits l S q →
        ∃ k, (∀ j, Compat (Set.range J) (old J q j) (𝒜 m k j)) ∧
          ∀ j w i, q[j]? = some (some w, i) → J (f₂ (i, pad S.1 w)) ⊆ 𝒜 m k j := by
    by_cases hn : ∃ x : ℕ × Task × ℕ, n = encode x ∧ Fits l S x.2.1
    · obtain ⟨⟨m, q, N⟩, rfl, hq⟩ := hn
      obtain ⟨f₂, h₂, h⟩ := exists_task hJ (h𝒜 m) hq f₁
      refine ⟨f₂, h₂, fun m' q' N' he _ ↦ ?_⟩
      obtain ⟨rfl, rfl, rfl⟩ : m = m' ∧ q = q' ∧ N = N' := by simpa using encode_injective he
      exact h
    · exact ⟨f₁, fun _ ↦ subset_rfl, fun m q N he hq ↦ (hn ⟨_, he, hq⟩).elim⟩
  have h₂₀ (x) : J (f₂ x) ⊆ J (f₀ x) := (h₂ x).trans (h₁ x)
  have hstem {a b : ℕ} (hab : J a ⊆ J b) {s : Str} (hs : IsStem (J a) s) :
      ∃ t, IsStem (J b) t ∧ t <+: s := by
    obtain ⟨t, ht⟩ := (hJ.perfect _ ⟨b, rfl⟩).exists_isStem
    exact ⟨t, ht, ht.le hs hab⟩
  -- the last part of the step gives new trees below the trees which have been found
  obtain ⟨e, g, he, hg, hgs, hgb, hsp⟩ : ∃ (e : ℕ) (g : ℕ × Str → ℕ), S.1 ≤ e ∧
      (∀ i w w', w.length = S.1 → w'.length = e → w <+: w' → J (g (i, w')) ⊆ J (f₂ (i, w))) ∧
      (∀ i < l, ∀ w w' s s', w.length = e → w'.length = e → w ≠ w' → IsStem (J (g (i, w))) s →
        IsStem (J (g (i, w'))) s' → ¬ Comparable s s') ∧ (∀ j, n + 1 ≤ j → 2 ^ (e * l) ≤ h j) ∧
      ((∀ j, n < j → 2 ^ ((S.1 + 1) * l) ≤ h j) → S.1 < e) := by
    have hap {i : ℕ} (hi : i < l) {w w' s s' : Str} (hw : w.length = S.1) (hw' : w'.length = S.1)
        (hne : w ≠ w') (hs : IsStem (J (f₂ (i, w))) s) (hs' : IsStem (J (f₂ (i, w'))) s') :
        ¬ Comparable s s' := by
      obtain ⟨t, ht, hts⟩ := hstem (h₂₀ _) hs
      obtain ⟨t', ht', hts'⟩ := hstem (h₂₀ _) hs'
      exact not_comparable_mono (hS.apart i w w' _ _ t t' (hf₀ (i, w) hi hw) (hf₀ (i, w') hi hw')
        hne ht ht') hts hts'
    by_cases hb : ∀ j, n < j → 2 ^ ((S.1 + 1) * l) ≤ h j
    · choose c hc hcs using fun a ↦ exists_split hJ a
      have hlen {w : Str} (hw : w.length = S.1 + 1) :
          ∃ v b, w = v ++ [b] ∧ v.length = S.1 := by
        obtain ⟨v, b, rfl⟩ := List.eq_nil_or_concat' w |>.resolve_left (by rintro rfl; simp at hw)
        exact ⟨v, b, rfl, by simpa using hw⟩
      refine ⟨S.1 + 1, fun x ↦ c (f₂ (x.1, x.2.dropLast)) (x.2.getLastD false), by omega,
        fun i w w' hw hw' hww ↦ ?_, fun i hi w w' s s' hw hw' hne hs hs' ↦ ?_, hb,
        fun _ ↦ by omega⟩
      · obtain ⟨v, b, rfl, hv⟩ := hlen hw'
        obtain rfl : w = v := (List.prefix_of_prefix_length_le hww (List.prefix_append _ _)
          (by omega)).eq_of_length (by omega)
        simpa using hc (f₂ (i, w)) b
      · obtain ⟨v, b, rfl, hv⟩ := hlen hw
        obtain ⟨v', b', rfl, hv'⟩ := hlen hw'
        simp only [List.dropLast_concat, List.getLastD_concat] at hs hs'
        by_cases hvv : v = v'
        · subst hvv
          cases b <;> cases b' <;> simp only [ne_eq, not_true_eq_false] at hne
          · exact hcs _ _ _ hs hs'
          · exact fun h ↦ hcs _ _ _ hs' hs h.symm
        · obtain ⟨t, ht, hts⟩ := hstem (hc _ _) hs
          obtain ⟨t', ht', hts'⟩ := hstem (hc _ _) hs'
          exact not_comparable_mono (hap hi hv hv' hvv ht ht') hts hts'
    · refine ⟨S.1, f₂, le_rfl, fun i w w' hw hw' hww ↦ ?_,
        fun i hi w w' s s' hw hw' hne hs hs' ↦ hap hi hw hw' hne hs hs',
        fun j hj ↦ hS.bound j (by omega), fun h ↦ (hb h).elim⟩
      rw [hww.eq_of_length (hw.trans hw'.symm)]
  obtain ⟨S', rfl, rfl, hS'⟩ := exists_state l e g F
  refine ⟨S', ⟨fun i w a h ↦ ((hS' _ _ _).mp h).1,
    fun i w hi hw ↦ ⟨_, (hS' _ _ _).mpr ⟨⟨hi, hw⟩, rfl⟩⟩, fun i w a a' h h' ↦
      ((hS' _ _ _).mp h).2.trans ((hS' _ _ _).mp h').2.symm, ?_, hgb⟩, ⟨?_, he, ⟨?_, ?_⟩, ?_, hsp⟩⟩
  · intro i w w' a a' s s' h h' hne hs hs'
    obtain ⟨⟨hi, hw⟩, rfl⟩ := (hS' _ _ _).mp h
    obtain ⟨⟨-, hw'⟩, rfl⟩ := (hS' _ _ _).mp h'
    exact hgs i hi w w' s s' hw hw' hne hs hs'
  · intro i w' a' h' w a h hww
    obtain ⟨⟨hi, hw'⟩, rfl⟩ := (hS' _ _ _).mp h'
    rw [← hf₀' h]
    exact (hg i w w' (hS.address _ _ _ h).2 hw' hww).trans (h₂₀ _)
  · exact hF.trans (hS.bound n le_rfl)
  · intro c hcl hc
    obtain ⟨k, hk, hkc⟩ := hFc (fun i ↦ c.getD i []) fun i hi ↦ by
      rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (hcl ▸ hi), Option.getD_some]
      exact hc _ (List.getElem_mem _)
    refine ⟨k, hk, fun i w w' a' hi hww h' ↦ ?_⟩
    obtain ⟨⟨hil, hw'⟩, rfl⟩ := (hS' _ _ _).mp h'
    have := hkc i hil
    rw [List.getD_eq_getElem?_getD, hi, Option.getD_some] at this
    exact (hg i w w' (hc w (List.mem_of_getElem? hi)) hw' hww).trans ((h₂ _).trans this)
  · intro m q N hn hq
    obtain ⟨k, hk, hkq⟩ := ht m q N hn hq
    refine ⟨k, hk, fun j w i hj ↦ ⟨pad S.1 w, prefix_pad _ _, length_pad (hq.1 _ _ _ hj).2,
      fun w' a' hww h' ↦ ?_⟩⟩
    obtain ⟨⟨hil, hw'⟩, rfl⟩ := (hS' _ _ _).mp h'
    exact (hg i _ w' (length_pad (hq.1 _ _ _ hj).2) hw' hww).trans (hkq j w i hj)

end TopologyByExample.Forcing.EightModels
