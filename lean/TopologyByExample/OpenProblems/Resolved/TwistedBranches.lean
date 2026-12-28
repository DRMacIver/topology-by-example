/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TwistedNodes
import Mathlib.Order.Filter.Cofinite

/-!
# Branches of twisted chains

Starting from a finite chain without bad extensions one builds a binary tree of chains whose
branches converge to distinct points of the Cantor set, such that neither of two given functions
follows the potential along any branch. A diagonal choice of branches gives one family that works
for all pairs of functions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TwistedCovering

namespace NodeSystem

variable {N : NodeSystem}

/-- An infinite chain of nodes converging to a point of the Cantor set, with its potential. -/
structure Branch (S : Set N.I) (h : N.I → ZMod 3) (x : ℕ → Bool) : Prop where
  /-- Any two nodes are related, with label the difference of the potentials. -/
  related : ∀ i ∈ S, ∀ j ∈ S, i ≠ j →
    (i ∈ N.pred j ∧ N.lab i j = h j - h i) ∨ (j ∈ N.pred i ∧ N.lab j i = h i - h j)
  /-- The words of the nodes are initial segments of the point. -/
  word_eq : ∀ j ∈ S, ∀ k (hk : k < (N.word j).length), (N.word j)[k] = x k
  /-- A node outside the chain precedes only finitely many of its members. -/
  finite_pred : ∀ i ∉ S, {j ∈ S | i ∈ N.pred j}.Finite

/-- Only finitely many nodes of a branch have words of bounded length. -/
theorem Branch.finite_short {S : Set N.I} {h : N.I → ZMod 3} {x : ℕ → Bool}
    (hS : Branch S h x) (n : ℕ) : {j ∈ S | (N.word j).length ≤ n}.Finite := by
  refine Set.Finite.of_finite_image ((finite_Iic n).subset ?_)
    (f := fun j ↦ (N.word j).length) ?_
  · rintro _ ⟨j, hj, rfl⟩
    exact hj.2
  · intro i hi j hj hij
    by_contra hne
    rcases hS.related i hi.1 j hj.1 hne with h | h
    · exact absurd hij (N.word_lt j i h.1).2.ne
    · exact absurd hij (N.word_lt i j h.1).2.ne'

/-- A finite chain above `Q₀` with a node whose word contains all other words. -/
structure State (Q₀ : N.Chain) where
  /-- The chain. -/
  Q : N.Chain
  /-- Its last node. -/
  top : N.I
  /-- The last node belongs to the chain. -/
  top_mem : top ∈ Q.carrier
  /-- The chain extends the initial one. -/
  below : Below Q₀ Q
  /-- All words are initial segments of the word of the last node. -/
  pref : ∀ i ∈ Q.carrier, N.word i <+: N.word top

/-- The relation between consecutive stages of the construction. -/
structure Step (g : Bool → N.I → ZMod 3) {Q₀ : N.Chain} (s s' : State Q₀) (ν ε : Bool) :
    Prop where
  /-- The chain grows. -/
  below : Below s.Q s'.Q
  /-- The word of the new node starts with the old last word followed by `ε`. -/
  word : N.word s.top ++ [ε] <+: N.word s'.top
  /-- Old nodes precede the new one. -/
  carrier : ∀ i ∈ s'.Q.carrier, i ∈ s.Q.carrier ∨ i = s'.top
  /-- New predecessors do not precede old nodes. -/
  avoid : ∀ i ∈ N.pred s'.top, i ∉ s.Q.carrier → ∀ k ∈ s.Q.carrier, i ∉ N.pred k
  /-- The offset of the function changes. -/
  change : g ν s'.top - s'.Q.pot s'.top ≠ g ν s.top - s.Q.pot s.top

theorem exists_step (g : Bool → N.I → ZMod 3) {Q₀ : N.Chain}
    (hQ₀ : ∀ Q', Below Q₀ Q' → ∀ ν t e F, ¬Bad g Q' ν t e F) (s : State Q₀) (ν ε : Bool) :
    ∃ s' : State Q₀, Step g s s' ν ε := by
  classical
  have hb := hQ₀ s.Q s.below ν (N.word s.top ++ [ε]) (g ν s.top - s.Q.pot s.top)
    (s.Q.carrier.biUnion N.pred)
  have hp (i) (hi : i ∈ s.Q.carrier) : N.word i <+: N.word s.top ++ [ε] :=
    (s.pref i hi).trans (List.prefix_append _ _)
  simp only [Bad, not_and, not_forall] at hb
  obtain ⟨j, u, hj, hjw, hjF, hju⟩ := hb hp
  have hjn : j ∉ s.Q.carrier := fun h ↦ (N.word_lt j j (hj j h).1).2.ne rfl
  have hne {i} (hi : i ∈ s.Q.carrier) : i ≠ j := fun h ↦ hjn (h ▸ hi)
  let Q : N.Chain :=
    { carrier := insert j s.Q.carrier
      pot := update s.Q.pot j u
      related := by
        intro i hi k hk hik
        rcases Finset.mem_insert.mp hi with hi' | hi'
        · rcases Finset.mem_insert.mp hk with hk' | hk'
          · exact (hik (hi'.trans hk'.symm)).elim
          · right
            rw [hi', update_self, update_of_ne (hne hk')]
            exact hj k hk'
        · rcases Finset.mem_insert.mp hk with hk' | hk'
          · left
            rw [hk', update_self, update_of_ne (hne hi')]
            exact hj i hi'
          · rw [update_of_ne (hne hi'), update_of_ne (hne hk')]
            exact s.Q.related i hi' k hk' hik }
  have hbel : Below s.Q Q := ⟨Finset.subset_insert _ _, fun i hi ↦ update_of_ne (hne hi) _ _⟩
  refine ⟨⟨Q, j, Finset.mem_insert_self _ _, s.below.trans hbel, fun i hi ↦ ?_⟩, hbel, hjw,
    fun i hi ↦ ((Finset.mem_insert.mp hi).symm), fun i hi hin k hk hik ↦
      hjF i hi hin (Finset.mem_biUnion.mpr ⟨k, hk, hik⟩), ?_⟩
  · rcases Finset.mem_insert.mp hi with rfl | hi
    · exact List.prefix_refl _
    · exact (hp i hi).trans hjw
  · simpa only [Q, update_self] using hju

/-- The first `n` values of a point of the Cantor set, latest first. -/
def pre (z : ℕ → Bool) : ℕ → List Bool
  | 0 => []
  | n + 1 => z n :: pre z n

theorem pre_congr {z z' : ℕ → Bool} {n : ℕ} (h : ∀ k < n, z k = z' k) : pre z n = pre z' n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pre, pre, h n (Nat.lt_succ_self n), ih fun k hk ↦ h k (hk.trans (Nat.lt_succ_self n))]

/-- For two functions there are continuum many branches inside one countable set of nodes, along
none of which either function follows the potential. -/
theorem exists_branches (g : Bool → N.I → ZMod 3) :
    ∃ C : Set N.I, C.Countable ∧ ∃ x : (ℕ → Bool) → ℕ → Bool, Injective x ∧
      ∀ z, ∃ S ⊆ C, ∃ h, Branch S h (x z) ∧ ∀ ν p, {j ∈ S | g ν j - h j ≠ p}.Infinite := by
  classical
  obtain ⟨Q₀, hne, hQ₀⟩ := exists_good g
  choose f hf using exists_step g hQ₀
  -- the initial state
  obtain ⟨j₀, hj₀, hmax⟩ := Q₀.carrier.exists_max_image (fun i ↦ (N.word i).length) hne
  let s₀ : State Q₀ := ⟨Q₀, j₀, hj₀, Below.refl _, fun i hi ↦ by
    by_cases hij : i = j₀
    · rw [hij]
    · rcases Q₀.related i hi j₀ hj₀ hij with h | h
      · exact (N.word_lt _ _ h.1).1
      · exact absurd (hmax i hi) (N.word_lt _ _ h.1).2.not_ge⟩
  let st : List Bool → State Q₀ := fun l ↦
    List.rec s₀ (fun ε l s ↦ f s (l.length % 2 == 0) ε) l
  let σ (z : ℕ → Bool) (n : ℕ) : State Q₀ := st (pre z n)
  have hlen (z : ℕ → Bool) (n) : (pre z n).length = n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [pre, List.length_cons, ih]
  have hσ (z n) : Step g (σ z n) (σ z (n + 1)) (n % 2 == 0) (z n) := by
    have := hf (σ z n) (n % 2 == 0) (z n)
    have he : σ z (n + 1) = f (σ z n) ((pre z n).length % 2 == 0) (z n) := rfl
    rwa [he, hlen]
  have hbel (z) {m n : ℕ} (hmn : m ≤ n) : Below (σ z m).Q (σ z n).Q := by
    induction n, hmn using Nat.le_induction with
    | base => exact Below.refl _
    | succ n _ ih => exact ih.trans (hσ z n).below
  have hword (z) {m n : ℕ} (hmn : m ≤ n) :
      N.word (σ z m).top <+: N.word (σ z n).top := by
    induction n, hmn using Nat.le_induction with
    | base => exact List.prefix_refl _
    | succ n _ ih => exact ih.trans ((List.prefix_append _ _).trans (hσ z n).word)
  have hwlt (z) (n) : (N.word (σ z n).top).length < (N.word (σ z (n + 1)).top).length := by
    have := (hσ z n).word.length_le
    simp only [List.length_append, List.length_singleton] at this
    omega
  have hwmono (z) : StrictMono fun n ↦ (N.word (σ z n).top).length :=
    strictMono_nat_of_lt_succ (hwlt z)
  have hwid (z) (n) : n ≤ (N.word (σ z n).top).length := (hwmono z).id_le n
  -- the point of the Cantor set determined by a branch
  let x (z : ℕ → Bool) (k : ℕ) : Bool := (N.word (σ z (k + 1)).top)[k]'(hwid z (k + 1))
  have hx (z) (n k) (hk : k < (N.word (σ z n).top).length) :
      (N.word (σ z n).top)[k] = x z k := by
    rcases le_total n (k + 1) with h | h
    · exact (hword z h).getElem hk
    · exact ((hword z h).getElem (hwid z (k + 1))).symm
  have hxz (z) (n) : x z (N.word (σ z n).top).length = z n := by
    have h1 := (hσ z n).word
    have hlt : (N.word (σ z n).top).length < (N.word (σ z n).top ++ [z n]).length := by simp
    rw [← hx z (n + 1) _ (hwlt z n), ← h1.getElem hlt]
    simp
  refine ⟨⋃ l, ((st l).Q.carrier : Set N.I), countable_iUnion fun l ↦ Finset.countable_toSet _,
    x, fun z z' hzz ↦ ?_, fun z ↦ ?_⟩
  · by_contra hne
    have hex : ∃ n, z n ≠ z' n := by
      by_contra! h
      exact hne (funext h)
    have hmin : pre z (Nat.find hex) = pre z' (Nat.find hex) :=
      pre_congr fun k hk ↦ not_not.mp (Nat.find_min hex hk)
    have hs : σ z (Nat.find hex) = σ z' (Nat.find hex) := congrArg st hmin
    refine Nat.find_spec hex ?_
    rw [← hxz z, ← hxz z', hzz, hs]
  -- the branch over `z`
  let S : Set N.I := ⋃ n, ((σ z n).Q.carrier : Set N.I)
  let h (i : N.I) : ZMod 3 := if hi : ∃ n, i ∈ (σ z n).Q.carrier then
    (σ z hi.choose).Q.pot i else 0
  have hh {n i} (hi : i ∈ (σ z n).Q.carrier) : h i = (σ z n).Q.pot i := by
    have hex : ∃ n, i ∈ (σ z n).Q.carrier := ⟨n, hi⟩
    rw [show h i = (σ z hex.choose).Q.pot i from dite_eq_left hex]
    rcases le_total hex.choose n with hl | hl
    · exact ((hbel z hl).2 i hex.choose_spec).symm
    · exact (hbel z hl).2 i hi
  have hcarr (n i) (hi : i ∈ S) : i ∈ (σ z n).Q.carrier ∨ ∃ m ≥ n, i = (σ z (m + 1)).top := by
    obtain ⟨k, hk⟩ := mem_iUnion.mp hi
    induction k with
    | zero => exact Or.inl ((hbel z (Nat.zero_le n)).1 hk)
    | succ k ih =>
      rcases (hσ z k).carrier i hk with h | h
      · exact ih h
      · rcases le_or_gt n k with hn | hn
        · exact Or.inr ⟨k, hn, h⟩
        · exact Or.inl ((hbel z hn).1 hk)
  refine ⟨S, iUnion_subset fun n ↦ subset_iUnion (fun l ↦ ((st l).Q.carrier : Set N.I)) (pre z n),
    h, ⟨?_, ?_, ?_⟩, fun ν p ↦ ?_⟩
  · intro i hi j hj hij
    obtain ⟨m, hm⟩ := mem_iUnion.mp hi
    obtain ⟨n, hn⟩ := mem_iUnion.mp hj
    have hm' := (hbel z (le_max_left m n)).1 hm
    have hn' := (hbel z (le_max_right m n)).1 hn
    rw [hh hm', hh hn']
    exact (σ z (max m n)).Q.related i hm' j hn' hij
  · intro j hj k hk
    obtain ⟨n, hn⟩ := mem_iUnion.mp hj
    have hp := (σ z n).pref j hn
    rw [hp.getElem hk]
    exact hx z n k _
  · intro i hi
    rcases {j ∈ S | i ∈ N.pred j}.eq_empty_or_nonempty with h0 | ⟨j, hj, hij⟩
    · exact h0 ▸ finite_empty
    obtain ⟨n, hn⟩ := mem_iUnion.mp hj
    refine ((σ z n).Q.carrier.finite_toSet).subset fun k hk ↦ ?_
    rcases hcarr n k hk.1 with h | ⟨m, hm, rfl⟩
    · exact h
    · exact ((hσ z m).avoid i hk.2 (fun hc ↦ hi (mem_iUnion.mpr ⟨m, hc⟩)) j
        ((hbel z hm).1 hn) hij).elim
  · have htop : Injective fun n ↦ (σ z n).top := fun m n hmn ↦
      (hwmono z).injective (congrArg (fun i ↦ (N.word i).length) hmn)
    have hinf : {n | g ν (σ z n).top - (σ z n).Q.pot (σ z n).top ≠ p}.Infinite := by
      rw [← Nat.frequently_atTop_iff_infinite, Filter.frequently_atTop]
      intro a
      obtain ⟨n, hna, hn⟩ : ∃ n ≥ a, (n % 2 == 0) = ν := by
        cases ν with
        | true => exact ⟨2 * a, by omega, by simp⟩
        | false => exact ⟨2 * a + 1, by omega, by simp [Nat.add_mod]⟩
      have hc := (hσ z n).change
      rw [hn] at hc
      by_cases hp : g ν (σ z n).top - (σ z n).Q.pot (σ z n).top = p
      · exact ⟨n + 1, by omega, hp ▸ hc⟩
      · exact ⟨n, hna, hp⟩
    refine (hinf.image htop.injOn).mono ?_
    rintro _ ⟨n, hn, rfl⟩
    refine ⟨mem_iUnion.mpr ⟨n, (σ z n).top_mem⟩, ?_⟩
    rw [hh (σ z n).top_mem]
    exact hn

/-- At most continuum many sets, each with at least continuum many points, have distinct
representatives. -/
theorem exists_distinct_representatives {J Z : Type} (hJ : #J ≤ 𝔠) (C : J → Set Z)
    (hC : ∀ i, 𝔠 ≤ #(C i)) : ∃ r : J → Z, Injective r ∧ ∀ i, r i ∈ C i := by
  rcases isEmpty_or_nonempty J with hJ0 | hJ0
  · exact ⟨isEmptyElim, fun a ↦ isEmptyElim a, fun a ↦ isEmptyElim a⟩
  let K : Type := (𝔠).ord.ToType
  have hK : #K = 𝔠 := mk_ord_toType _
  have hlt (a : K) : #(Iio a) < 𝔠 := by
    have h : Cardinal.ord #K = Ordinal.type (α := K) (· < ·) := by rw [hK, Ordinal.type_toType]
    simpa only [hK] using mk_Iio_lt a h
  obtain ⟨f⟩ := (Cardinal.le_def J K).mp (hJ.trans_eq hK.symm)
  obtain ⟨e, he⟩ := f.injective.hasLeftInverse
  have step (a : K) (old : ∀ b, b < a → Z) : ∃ y ∈ C (e a), ∀ b (hb : b < a), y ≠ old b hb := by
    by_contra! hn
    have hsub : C (e a) ⊆ range fun b : Iio a ↦ old b b.property := by
      intro y hy
      obtain ⟨b, hb, h⟩ := hn y hy
      exact ⟨⟨b, hb⟩, h.symm⟩
    exact ((hC (e a)).trans (mk_le_mk_of_subset hsub)).not_gt (mk_range_le.trans_lt (hlt a))
  let q : K → Z := wellFounded_lt.fix fun a old ↦ (step a old).choose
  have hq (a) : q a ∈ C (e a) ∧ ∀ b < a, q a ≠ q b := by
    have hfix : q a = (step a fun b _ ↦ q b).choose := by
      dsimp only [q]
      rw [WellFounded.fix_eq]
    rw [hfix]
    exact (step a fun b _ ↦ q b).choose_spec
  refine ⟨fun i ↦ q (f i), fun i j h ↦ f.injective ?_, fun i ↦ ?_⟩
  · rcases lt_trichotomy (f i) (f j) with hl | he' | hl
    · exact ((hq (f j)).2 _ hl h.symm).elim
    · exact he'
    · exact ((hq (f i)).2 _ hl h).elim
  · have := (hq (f i)).1
    rwa [he i] at this

variable (N) in
/-- One family of branches with distinct limits such that for every pair of functions some branch
is followed by neither. -/
theorem exists_family : ∃ (Y : Type) (S : Y → Set N.I) (h : Y → N.I → ZMod 3) (x : Y → ℕ → Bool),
    Injective x ∧ (∀ y, Branch (S y) (h y) (x y)) ∧
      ∀ g : Bool → N.I → ZMod 3, ∃ y, ∀ ν p, {j ∈ S y | g ν j - h y j ≠ p}.Infinite := by
  let A (T : ℕ → N.I × (Bool → ZMod 3)) : Set (ℕ → Bool) :=
    {x | ∃ S h, Branch S h x ∧
      ∀ ν p, {j ∈ S | ∃ n, (T n).1 = j ∧ (T n).2 ν - h j ≠ p}.Infinite}
  let Y := {T // 𝔠 ≤ #(A T)}
  have hY : #Y ≤ 𝔠 := by
    refine (mk_subtype_le _).trans ?_
    have h1 : #(N.I × (Bool → ZMod 3)) ≤ 𝔠 := by
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' N.card_le ((mk_le_aleph0 (α := Bool → ZMod 3)).trans
        aleph0_le_continuum)).trans (by simp)
    calc #(ℕ → N.I × (Bool → ZMod 3)) = #(N.I × (Bool → ZMod 3)) ^ ℵ₀ := by simp
      _ ≤ 𝔠 ^ ℵ₀ := power_le_power_right h1
      _ = 𝔠 := by simp
  obtain ⟨x, hx, hxA⟩ := exists_distinct_representatives hY (fun T ↦ A T.val) fun T ↦ T.property
  choose S h hS hSi using hxA
  refine ⟨Y, S, h, x, hx, hS, fun g ↦ ?_⟩
  obtain ⟨C, hC, x', hx', hbr⟩ := exists_branches g
  have hCne : C.Nonempty := by
    obtain ⟨S', hS', h', -, hi⟩ := hbr fun _ ↦ false
    exact (hi true 0).nonempty.mono ((sep_subset _ _).trans hS')
  obtain ⟨e, he⟩ := hC.exists_eq_range hCne
  let T : ℕ → N.I × (Bool → ZMod 3) := fun n ↦ (e n, fun ν ↦ g ν (e n))
  have hT : 𝔠 ≤ #(A T) := by
    have hsub : range x' ⊆ A T := by
      rintro _ ⟨z, rfl⟩
      obtain ⟨S', hS', h', hb, hi⟩ := hbr z
      refine ⟨S', h', hb, fun ν p ↦ (hi ν p).mono ?_⟩
      intro j hj
      refine ⟨hj.1, ?_⟩
      obtain ⟨n, rfl⟩ : j ∈ range e := he ▸ hS' hj.1
      exact ⟨n, rfl, hj.2⟩
    calc 𝔠 = #(range x') := by rw [mk_range_eq x' hx']; simp
      _ ≤ #(A T) := mk_le_mk_of_subset hsub
  refine ⟨⟨T, hT⟩, fun ν p ↦ (hSi ⟨T, hT⟩ ν p).mono ?_⟩
  rintro j ⟨hj, n, rfl, hn⟩
  exact ⟨hj, hn⟩

end NodeSystem

end TopologyByExample.OpenProblems.Resolved.TwistedCovering
