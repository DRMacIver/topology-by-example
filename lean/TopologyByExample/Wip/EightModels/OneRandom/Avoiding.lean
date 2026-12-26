/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import TopologyByExample.Forcing.OneRandom.Family
import TopologyByExample.Forcing.RandomGuess.Nonmeagre

/-!
# Small families of functions which avoid all slaloms

Let `h` be a primitive recursive monotone function. A slalom assigns to each `n` a set of at most
`h n` numbers. If the covering number of the ideal of meagre sets is `ℵ₁` in a transitive model,
there is a small family of functions such that for each slalom in the model some function in the
family avoids the slalom at almost all places.

Otherwise each small family of functions is met infinitely often by one slalom. We take a small
family of nowhere dense trees which covers all points. A first slalom gives a partition into
intervals such that, for each of the trees, infinitely many intervals allow to leave the tree from
all short strings. A second slalom gives a partial function which guesses, for each tree, the
strings which leave the tree in one of these intervals. A point which follows the guesses leaves
all the trees. This is one half of Bartoszyński's characterisation of the covering number. The
argument follows its proof in this repository and the notes on models with one random real in pull
request 1717 of this repository, both by Codex (OpenAI's AI model) under the direction of
David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OneRandom

open TransitiveModel PartitionTight Encodable Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T U : Set ℕ}

/-- The set gives to each `n` at most `h n` numbers. -/
@[expose] def Slalom (h : ℕ → ℕ) (S : Set ℕ) : Prop := ∀ n : ℕ, {i | Nat.pair n i ∈ S}.encard ≤ h n

private theorem Slalom.finite {h : ℕ → ℕ} {S : Set ℕ} (hS : Slalom h S) (n : ℕ) :
    {i | Nat.pair n i ∈ S}.Finite := Set.finite_of_encard_le_coe (hS n)

/-! ### Leaving a tree -/

/-- Every string with code less than `m` has an extension with code less than `v` outside the
tree. -/
private def Leaves (T : Set ℕ) (m v : ℕ) : Prop :=
  ∀ s : Str, encode s < m → ∃ t : Str, encode t < v ∧ s <+: t ∧ ¬ encode t ∈ T

/-- The least bound for the extensions. -/
private def Least (T : Set ℕ) (m v : ℕ) : Prop := Leaves T m v ∧ ∀ v' : ℕ, v' < v → ¬ Leaves T m v'

private theorem Leaves.mono {m m' v v' : ℕ} (h : Leaves T m v) (hm : m' ≤ m) (hv : v ≤ v') :
    Leaves T m' v' := fun s hs ↦
  have ⟨t, h1, h2⟩ := h s (hs.trans_le hm)
  ⟨t, h1.trans_le hv, h2⟩

private theorem exists_leaves (hT : ∀ s : Str, ∃ t : Str, s <+: t ∧ encode t ∉ T) (m : ℕ) :
    ∃ v, Leaves T m v := by
  choose f hf hfT using hT
  have h : {s : Str | encode s < m}.Finite :=
    (Set.finite_Iio m).preimage encode_injective.injOn
  obtain ⟨v, hv⟩ := (h.image fun s ↦ encode (f s)).bddAbove
  exact ⟨v + 1, fun s hs ↦ ⟨f s, Nat.lt_succ_of_le (hv ⟨s, hs, rfl⟩), hf s, hfT s⟩⟩

private theorem exists_least (hT : ∀ s : Str, ∃ t : Str, s <+: t ∧ encode t ∉ T) :
    ∃ v : ℕ → ℕ, ∀ m, Least T m (v m) := by
  classical
  have h (m : ℕ) := exists_leaves hT m
  exact ⟨fun m ↦ Nat.find (h m), fun m ↦ ⟨Nat.find_spec (h m), fun v' hv' ↦ Nat.find_min _ hv'⟩⟩

private theorem Least.unique {m v v' : ℕ} (h : Least T m v) (h' : Least T m v') : v = v' :=
  le_antisymm (not_lt.mp fun hl ↦ h.2 _ hl h'.1) (not_lt.mp fun hl ↦ h'.2 _ hl h.1)

private theorem uar_least : UAr V fun T _ (p : ℕ × ℕ) ↦ Least T p.1 p.2 := by
  have h1 : UAr V fun T _ (p : ℕ × ℕ) ↦ Leaves T p.1 p.2 := by
    unfold Leaves
    uarith
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : Set ℕ → Set ℕ → ℕ × ℕ → Prop, UAr V Q ∧
      ∀ T U m v, Leaves T m v ↔ Q T U (m, v) := ⟨_, h1, fun _ _ _ _ ↦ Iff.rfl⟩
  have h2 : UAr V fun T U (p : ℕ × ℕ) ↦ Q T U (p.1, p.2) ∧ ∀ v' : ℕ, v' < p.2 →
      ¬ Q T U (p.1, v') := by uarith [hQ]
  exact h2.of_iff fun T U p ↦ by simp only [Least, hQ' T U]

/-- The graph of the function which iterates the least bound twice. -/
private def twice (T : Set ℕ) : Set ℕ :=
  {k | ∃ u : ℕ, Least T k.unpair.1 u ∧ Least T u k.unpair.2}

private theorem uar_twice : UAr V fun T _ (n : ℕ) ↦ n ∈ twice T := by
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : Set ℕ → Set ℕ → ℕ × ℕ → Prop, UAr V Q ∧
      ∀ T U m v, Least T m v ↔ Q T U (m, v) := ⟨_, uar_least, fun _ _ _ _ ↦ Iff.rfl⟩
  have h2 : UAr V fun T U (k : ℕ) ↦ ∃ u : ℕ, Q T U (k.unpair.1, u) ∧ Q T U (u, k.unpair.2) := by
    uarith [hQ, Primrec.unpair]
  exact h2.of_iff fun T U p ↦ by simp only [twice, Set.mem_ofPred_eq, hQ' T U]

/-! ### Guesses -/

/-- A table of extensions of the strings with small codes. -/
private abbrev Table := List Str

/-- The table gives extensions outside the tree for all strings with codes less than the `n`th
value of the function with graph `U`, and their codes are less than the next value. -/
private def Row (T U : Set ℕ) (n : ℕ) (L : Table) : Prop :=
  ∀ (s : Str) (a b : ℕ), Nat.pair n a ∈ U → Nat.pair (n + 1) b ∈ U → encode s < a →
    ∃ t : Str, L[encode s]? = some t ∧ encode t < b ∧ s <+: t ∧ ¬ encode t ∈ T

private theorem exists_row {g : ℕ → ℕ} {n : ℕ} (h : Leaves T (g n) (g (n + 1))) :
    ∃ L, Row T (gr g) n L := by
  classical
  choose! f hf using h
  refine ⟨(List.range (g n)).map fun e ↦ f ((decode e : Option Str).getD []), fun s a b ha hb hs ↦
    ⟨f s, ?_, ?_⟩⟩
  · rw [pair_mem_gr] at ha
    subst ha
    simp [hs]
  · rw [pair_mem_gr] at ha hb
    subst ha hb
    exact hf s hs

/-- Many tables for different places. -/
private def Many (h : ℕ → ℕ) (T U : Set ℕ) (n : ℕ) (K : List (ℕ × Table)) : Prop :=
  (K.map Prod.fst).Nodup ∧ K.length = (n + 1) * h n ∧ ∀ p : ℕ × Table, p ∈ K → Row T U p.1 p.2

/-- The graph of the function which gives the least code for many tables. -/
private def tables (h : ℕ → ℕ) (T U : Set ℕ) : Set ℕ :=
  {k | ∃ K : List (ℕ × Table), encode K = k.unpair.2 ∧ Many h T U k.unpair.1 K ∧
    ∀ K' : List (ℕ × Table), encode K' < k.unpair.2 → ¬ Many h T U k.unpair.1 K'}

private theorem uar_distinct : UAr V fun _ _ (K : List (ℕ × Table)) ↦ (K.map Prod.fst).Nodup := by
  have h1 : UAr V fun _ _ (l : List ℕ) ↦ l.Nodup := by
    simp only [List.nodup_iff_getElem?_ne_getElem?, ne_eq]
    uarith
  exact h1.comp (Primrec.list_map .id (Primrec.fst.comp .snd))

private theorem uar_tables {h : ℕ → ℕ} (hh : Primrec h) :
    UAr V fun T U (n : ℕ) ↦ n ∈ tables h T U := by
  have h1 : UAr V fun T U (p : ℕ × Table) ↦ Row T U p.1 p.2 := by
    unfold Row
    uarith [Primrec₂.natPair]
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : Set ℕ → Set ℕ → ℕ × Table → Prop, UAr V Q ∧
      ∀ T U m v, Row T U m v ↔ Q T U (m, v) := ⟨_, h1, fun _ _ _ _ ↦ Iff.rfl⟩
  have hd := uar_distinct (V := V)
  have h2 : UAr V fun T U (p : ℕ × List (ℕ × Table)) ↦ Many h T U p.1 p.2 := by
    simp only [Many, hQ']
    uarith [hd, hQ, Primrec.nat_mul, hh]
  obtain ⟨P, hP, hP'⟩ : ∃ Q : Set ℕ → Set ℕ → ℕ × List (ℕ × Table) → Prop, UAr V Q ∧
      ∀ T U m v, Many h T U m v ↔ Q T U (m, v) := ⟨_, h2, fun _ _ _ _ ↦ Iff.rfl⟩
  simp only [tables, hP', Set.mem_ofPred_eq]
  uarith [hP, Primrec.unpair]

private theorem exists_tables {h : ℕ → ℕ} (hT : ∀ m : ℕ, ∃ n ≥ m, ∃ L, Row T U n L) :
    ∃ K : ℕ → List (ℕ × Table), (∀ n, Many h T U n (K n)) ∧
      tables h T U = gr fun n ↦ encode (K n) := by
  classical
  have h1 (l : ℕ) : ∃ K : List (ℕ × Table), (K.map Prod.fst).Nodup ∧ K.length = l ∧
      ∀ p : ℕ × Table, p ∈ K → Row T U p.1 p.2 := by
    induction l with
    | zero => exact ⟨[], by simp⟩
    | succ l ih =>
      obtain ⟨K, hK, hl, hR⟩ := ih
      obtain ⟨m, hm⟩ := (K.map Prod.fst).toFinset.bddAbove
      obtain ⟨n, hn, L, hL⟩ := hT (m + 1)
      refine ⟨(n, L) :: K, ?_, by simp [hl], ?_⟩
      · rw [List.map_cons, List.nodup_cons]
        refine ⟨fun h ↦ ?_, hK⟩
        have := hm (show n ∈ ((K.map Prod.fst).toFinset : Set ℕ) by simpa using h)
        omega
      · simpa using ⟨hL, fun a b hab ↦ hR (a, b) hab⟩
  have h2 (n : ℕ) : ∃ e, ∃ K : List (ℕ × Table), encode K = e ∧ Many h T U n K :=
    have ⟨K, hK⟩ := h1 ((n + 1) * h n)
    ⟨_, K, rfl, hK⟩
  choose K hK hKm using fun n ↦ Nat.find_spec (h2 n)
  have hmin (n : ℕ) (K' : List (ℕ × Table)) (hl : encode K' < encode (K n)) : ¬ Many h T U n K' :=
    fun h' ↦ Nat.find_min (h2 n) (hK n ▸ hl) ⟨K', rfl, h'⟩
  refine ⟨K, hKm, Set.ext fun k ↦ ⟨?_, fun hk ↦ ?_⟩⟩
  · rintro ⟨K', he, hK', hm⟩
    change encode (K _) = _
    refine le_antisymm (not_lt.mp fun hl ↦ hmin _ K' (he ▸ hl) hK') (not_lt.mp fun hl ↦
      hm _ hl (hKm _))
  · have hk : encode (K k.unpair.1) = k.unpair.2 := hk
    exact ⟨_, hk, hKm _, hk ▸ hmin _⟩

/-- A list of tables for different places can be extended so that it meets some longer lists. -/
private theorem exists_extension (Q : List (List (ℕ × Table))) (E : List (ℕ × Table))
    (hE : (E.map Prod.fst).Nodup) (hQ : ∀ K ∈ Q, (K.map Prod.fst).Nodup ∧
      E.length + Q.length ≤ K.length) : ∃ E' : List (ℕ × Table), E ⊆ E' ∧
        (E'.map Prod.fst).Nodup ∧ E'.length ≤ E.length + Q.length ∧ ∀ K ∈ Q, ∃ p ∈ K, p ∈ E' := by
  classical
  induction Q generalizing E with
  | nil => exact ⟨E, by simp, hE, by simp, by simp⟩
  | cons K Q ih =>
    obtain ⟨hK, hKl⟩ := hQ K (by simp)
    obtain ⟨k, hk, hkE⟩ : ∃ k ∈ (K.map Prod.fst).toFinset, k ∉ (E.map Prod.fst).toFinset := by
      by_contra! h
      have := Finset.card_le_card
        (show (K.map Prod.fst).toFinset ⊆ (E.map Prod.fst).toFinset from h)
      rw [List.toFinset_card_of_nodup hK, List.toFinset_card_of_nodup hE] at this
      simp only [List.length_map, List.length_cons] at this hKl
      omega
    obtain ⟨p, hp, rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp hk)
    obtain ⟨E', h1, h2, h3, h4⟩ := ih (p :: E)
      (by rw [List.map_cons, List.nodup_cons]; exact ⟨by simpa using hkE, hE⟩) fun K' hK' ↦ by
        obtain ⟨h1, h2⟩ := hQ K' (by simp [hK'])
        simp only [List.length_cons] at h2 ⊢
        exact ⟨h1, by omega⟩
    refine ⟨E', fun q hq ↦ h1 (List.mem_cons_of_mem _ hq), h2, ?_, fun K' hK' ↦ ?_⟩
    · simp only [List.length_cons] at h3 ⊢
      omega
    · rcases List.mem_cons.mp hK' with rfl | hK'
      · exact ⟨p, hp, h1 (by simp)⟩
      · exact h4 K' hK'

/-- A slalom gives a partial function which guesses a member of each sequence of lists which is met
by the slalom. -/
private theorem exists_guess {h : ℕ → ℕ} (hh : Primrec h) (hm : Monotone h) {S : Set ℕ}
    (hSV : S ∈ reals V) (hS : Slalom h S) : ∃ G : ℕ → Table → Prop,
      (Ar (reals V) fun p : ℕ × Table ↦ G p.1 p.2) ∧ (∀ n L L', G n L → G n L' → L = L') ∧
        ∀ (n : ℕ) (K : List (ℕ × Table)), (K.map Prod.fst).Nodup → K.length = (n + 1) * h n →
          Nat.pair n (encode K) ∈ S → ∃ p ∈ K, G p.1 p.2 := by
  classical
  have h𝒱 := arithClosed_reals (V := V)
  have hSA : Ar (reals V) fun n : ℕ ↦ n ∈ S := by unfold Ar; simpa using hSV
  have hd : Ar (reals V) fun K : List (ℕ × Table) ↦ (K.map Prod.fst).Nodup :=
    uar_distinct.ar hSV hSV
  obtain ⟨E, hE0, hE, hEA⟩ := RandomGuess.exists_rec h𝒱 (β := List (ℕ × Table)) (b₀ := [])
    (R := fun n E E' ↦ (E.map Prod.fst).Nodup → E ⊆ E' ∧ (E'.map Prod.fst).Nodup ∧
      E'.length ≤ E.length + h n ∧ ∀ K : List (ℕ × Table), (K.map Prod.fst).Nodup →
        E.length + h n ≤ K.length → Nat.pair n (encode K) ∈ S →
          ∃ p : ℕ × Table, p ∈ K ∧ p ∈ E') (by arith h𝒱 [hd, hSA, hh, Primrec₂.natPair])
    fun n E ↦ by
      by_cases hE : (E.map Prod.fst).Nodup
      swap
      · exact ⟨E, fun h ↦ (hE h).elim⟩
      have hf : {K : List (ℕ × Table) | Nat.pair n (encode K) ∈ S}.Finite :=
        Set.Finite.preimage (f := fun K : List (ℕ × Table) ↦ encode K) (s := {i | Nat.pair n i ∈ S})
          encode_injective.injOn (hS.finite n)
      have hc : hf.toFinset.card ≤ h n := by
        have h1 := (Function.Injective.encard_image (encode_injective (α := List (ℕ × Table)))
          {K : List (ℕ × Table) | Nat.pair n (encode K) ∈ S}).symm.le.trans ((Set.encard_le_encard
            (show _ ⊆ {i | Nat.pair n i ∈ S} by rintro _ ⟨K, hK, rfl⟩; exact hK)).trans (hS n))
        rw [hf.encard_eq_coe_toFinset_card] at h1
        exact_mod_cast h1
      let Q := (hf.toFinset.filter fun K ↦ (K.map Prod.fst).Nodup ∧
        E.length + h n ≤ K.length).toList
      have hQ : Q.length ≤ h n := by
        rw [Finset.length_toList]
        exact (Finset.card_filter_le _ _).trans hc
      obtain ⟨E', h1, h2, h3, h4⟩ := exists_extension Q E hE fun K hK ↦ by
        have := (Finset.mem_filter.mp (Finset.mem_toList.mp hK)).2
        exact ⟨this.1, by omega⟩
      refine ⟨E', fun _ ↦ ⟨h1, h2, by omega, fun K hK hl hKS ↦ ?_⟩⟩
      exact h4 K (Finset.mem_toList.mpr (Finset.mem_filter.mpr ⟨by simpa using hKS, hK, hl⟩))
  have hEd (n : ℕ) : ((E n).map Prod.fst).Nodup := by
    induction n with
    | zero => simp [hE0]
    | succ n ih => exact (hE n ih).2.1
  have hEl (n : ℕ) : (E n).length ≤ n * h n := by
    induction n with
    | zero => simp [hE0]
    | succ n ih =>
      refine ((hE n (hEd n)).2.2.1).trans ?_
      have := hm (Nat.le_succ n)
      calc
        _ ≤ n * h n + h n := by omega
        _ = (n + 1) * h n := by ring
        _ ≤ _ := Nat.mul_le_mul_left _ this
  have hEm : ∀ m n, m ≤ n → E m ⊆ E n := fun m n hmn ↦ by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ (hE n (hEd n)).1 (ih h)
  refine ⟨fun k L ↦ ∃ n : ℕ, (k, L) ∈ E n, ?_, fun k L L' ⟨n, hn⟩ ⟨n', hn'⟩ ↦ ?_,
    fun n K hK hl hKS ↦ ?_⟩
  · obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × List (ℕ × Table) → Prop, Ar (reals V) Q ∧
      ∀ i v, E i = v ↔ Q (i, v) := ⟨_, hEA, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals V) fun p : ℕ × Table ↦ ∃ (n : ℕ) (K : List (ℕ × Table)), Q (n, K) ∧
      (p.1, p.2) ∈ K := by arith h𝒱 [hQ]
    exact this.of_iff fun p ↦ by simp [← hQ']
  · have h1 := hEm _ _ (le_max_left n n') hn
    have h2 := hEm _ _ (le_max_right n n') hn'
    exact (Prod.mk.inj (List.inj_on_of_nodup_map (hEd (max n n')) h1 h2 rfl)).2
  · obtain ⟨p, hp, hpE⟩ := (hE n (hEd n)).2.2.2 K hK (by
      rw [hl, add_mul, one_mul]
      exact Nat.add_le_add_right (hEl n) _) hKS
    exact ⟨p, hp, n + 1, hpE⟩

/-! ### The point which follows the guesses -/

private theorem exists_follow {g : ℕ → ℕ} (hg0 : g 0 = 1) (hg : ∀ n, g n < g (n + 1))
    (hgV : gr g ∈ reals V) {G : ℕ → Table → Prop}
    (hG : Ar (reals V) fun p : ℕ × Table ↦ G p.1 p.2) (hGu : ∀ n L L', G n L → G n L' → L = L') :
    ∃ x : ℕ → Bool, (Ar (reals V) fun i ↦ x i = true) ∧ ∀ (T : Set ℕ) (n : ℕ) (L : Table),
      G n L → Row T (gr g) n L → ∃ k, encode (seg x k) ∉ T := by
  classical
  have h𝒱 := arithClosed_reals (V := V)
  have hgA := (ar_gr h𝒱).mpr hgV
  obtain ⟨c, hc0, hc, hcA⟩ := RandomGuess.exists_rec h𝒱 (β := Str) (b₀ := [])
    (R := fun n s s' ↦ ∀ a b : ℕ, g n = a → g (n + 1) = b → encode s < a → encode s' < b ∧
      s <+: s' ∧ ∀ (L : Table) (t : Str), G n L → L[encode s]? = some t → s <+: t →
        encode t < b → s' = t) (by
      obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals V) Q ∧ ∀ i v, g i = v ↔ Q (i, v) :=
        ⟨_, hgA, fun _ _ ↦ Iff.rfl⟩
      obtain ⟨P, hP, hP'⟩ : ∃ Q : ℕ × Table → Prop, Ar (reals V) Q ∧ ∀ i v, G i v ↔ Q (i, v) :=
        ⟨_, hG, fun _ _ ↦ Iff.rfl⟩
      simp only [hQ', hP']
      arith h𝒱 [hQ, hP]) fun n s ↦ by
    by_cases h : ∃ (L : Table) (t : Str), G n L ∧ L[encode s]? = some t ∧ s <+: t ∧
        encode t < g (n + 1)
    · obtain ⟨L, t, h1, h2, h3, h4⟩ := h
      refine ⟨t, ?_⟩
      rintro _ _ rfl rfl -
      refine ⟨h4, h3, fun L' t' h1' h2' _ _ ↦ ?_⟩
      obtain rfl := hGu n L L' h1 h1'
      exact Option.some.inj (h2.symm.trans h2')
    · refine ⟨s, ?_⟩
      rintro _ _ rfl rfl hs
      exact ⟨hs.trans (hg n), List.prefix_rfl, fun L t h1 h2 h3 h4 ↦
        (h ⟨L, t, h1, h2, h3, h4⟩).elim⟩
  have hcg (n : ℕ) : encode (c n) < g n := by
    induction n with
    | zero => rw [hc0, hg0]; simp
    | succ n ih => exact (hc n _ _ rfl rfl ih).1
  have hcm : ∀ m n, m ≤ n → c m <+: c n := fun m n hmn ↦ by
    induction n, hmn using Nat.le_induction with
    | base => exact List.prefix_rfl
    | succ n _ ih => exact ih.trans (hc n _ _ rfl rfl (hcg n)).2.1
  let x (i : ℕ) : Bool := decide (∃ n : ℕ, (c n)[i]? = some true)
  have hx (n : ℕ) : seg x (c n).length = c n := by
    refine List.ext_getElem (by simp) fun i h1 h2 ↦ ?_
    have h3 : x i = true ↔ (c n)[i] = true := by
      simp only [x, decide_eq_true_eq]
      constructor
      · rintro ⟨m, hm⟩
        have h4 := (List.prefix_iff_getElem?.mp (hcm n _ (le_max_left n m))) i h2
        obtain ⟨h5, h6⟩ := List.getElem?_eq_some_iff.mp hm
        have h7 := (List.prefix_iff_getElem?.mp (hcm m _ (le_max_right n m))) i h5
        rw [h6] at h7
        exact Option.some.inj (h4.symm.trans h7)
      · exact fun h ↦ ⟨n, by rw [List.getElem?_eq_getElem h2, h]⟩
    simpa [seg] using Bool.eq_iff_iff.mpr h3
  refine ⟨x, ?_, fun T n L hL hR ↦ ⟨(c (n + 1)).length, ?_⟩⟩
  · obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals V) Q ∧ ∀ i v, c i = v ↔ Q (i, v) :=
      ⟨_, hcA, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals V) fun i : ℕ ↦ ∃ (n : ℕ) (s : Str), Q (n, s) ∧ s[i]? = some true := by
      arith h𝒱 [hQ]
    exact this.of_iff fun i ↦ by simp [← hQ', x]
  · obtain ⟨t, h1, h2, h3, h4⟩ := hR (c n) _ _ (pair_mem_gr.mpr rfl) (pair_mem_gr.mpr rfl) (hcg n)
    rw [hx, (hc n _ _ rfl rfl (hcg n)).2.2 L t hL h1 h3 h2]
    exact h4

/-! ### The theorem -/

/-- **Avoiding slaloms.** If the covering number is `ℵ₁`, there is a small family of functions such
that each slalom in the model is avoided at almost all places by a member of the family. -/
theorem exists_avoiding (hcov : MeagreCoveringEqAleph1In V) {h : ℕ → ℕ} (hh : Primrec h)
    (hm : Monotone h) : ∃ 𝒜, SmallIn V 𝒜 ∧ (∀ A ∈ 𝒜, ∃ f, A = gr f) ∧ ∀ S ∈ reals V, Slalom h S →
      ∃ f, gr f ∈ 𝒜 ∧ ∀ᶠ n in atTop, Nat.pair n (f n) ∉ S := by
  by_contra! hno
  have h𝒱 := arithClosed_reals (V := V)
  obtain ⟨𝒯, h𝒯, h𝒯n, h𝒯c⟩ := exists_trees hcov
  have h0 : (∅ : Set ℕ) ∈ reals V := by
    have : Ar (reals V) fun n : ℕ ↦ n < 0 := by arith h𝒱
    unfold Ar at this
    simpa using this
  -- the intervals
  obtain ⟨S₁, hS₁, hS₁h, hS₁c⟩ := hno _ (h𝒯.image (φ := fun T _ ↦ twice T) uar_twice h0) (by
    rintro _ ⟨T, hT, rfl⟩
    obtain ⟨v, hv⟩ := exists_least (h𝒯n T hT)
    refine ⟨fun n ↦ v (v n), Set.ext fun k ↦ ⟨?_, fun hk ↦ ⟨_, hv _, ?_⟩⟩⟩
    · rintro ⟨w, h1, h2⟩
      obtain rfl := h1.unique (hv _)
      exact (hv _).unique h2
    · have hk : v (v k.unpair.1) = k.unpair.2 := hk
      exact hk ▸ hv _)
  have hS₁A : Ar (reals V) fun n : ℕ ↦ n ∈ S₁ := by unfold Ar; simpa using hS₁
  obtain ⟨g, hg0, hg, hgA⟩ := RandomGuess.exists_rec h𝒱 (β := ℕ) (b₀ := 1)
    (R := fun _ a a' ↦ a < a' ∧ ∀ j i : ℕ, j ≤ a → Nat.pair j i ∈ S₁ → i < a')
    (by arith h𝒱 [hS₁A, Primrec₂.natPair]) fun _ a ↦ by
      obtain ⟨m, hm⟩ := ((Set.finite_Iic a).biUnion fun j _ ↦ hS₁h.finite j).bddAbove
      refine ⟨a + m + 1, by omega, fun j i hj hi ↦ ?_⟩
      have := hm (Set.mem_iUnion₂.mpr ⟨j, hj, hi⟩)
      omega
  have hgV := (ar_gr h𝒱).mp hgA
  have hgm : StrictMono g := strictMono_nat_of_lt_succ fun n ↦ (hg n).1
  have hleaves {T : Set ℕ} (hT : T ∈ 𝒯) (m : ℕ) : ∃ n ≥ m, Leaves T (g n) (g (n + 1)) := by
    by_contra! hl
    obtain ⟨v, hv⟩ := exists_least (h𝒯n T hT)
    have hvm : Monotone v := fun a b hab ↦ not_lt.mp fun h ↦
      (hv a).2 _ h ((hv b).1.mono hab le_rfl)
    have hgv (n) (hn : m ≤ n) : g (n + 1) < v (g n) := not_le.mp fun h ↦
      hl n hn ((hv (g n)).1.mono le_rfl h)
    have h2 : gr (fun n ↦ v (v n)) ∈ (fun T ↦ twice T) '' 𝒯 := by
      refine ⟨T, hT, Set.ext fun k ↦ ⟨?_, fun hk ↦ ⟨_, hv _, ?_⟩⟩⟩
      · rintro ⟨w, h1, h2⟩
        obtain rfl := h1.unique (hv _)
        exact (hv _).unique h2
      · have hk : v (v k.unpair.1) = k.unpair.2 := hk
        exact hk ▸ hv _
    obtain ⟨k, hk, hkS⟩ := (frequently_atTop.mp (hS₁c _ h2)) (g m)
    obtain ⟨n, hn, hn'⟩ : ∃ n, g n ≤ k ∧ k < g (n + 1) := by
      have hex : ∃ n, k < g n := ⟨k + 1, (Nat.lt_succ_self k).trans_le (hgm.id_le _)⟩
      classical
      have h3 := Nat.find_spec hex
      cases h4 : Nat.find hex with
      | zero =>
        rw [h4] at h3
        have := hgm.monotone (Nat.zero_le m)
        omega
      | succ n => exact ⟨n, not_lt.mp (Nat.find_min hex (h4 ▸ Nat.lt_succ_self n)), h4 ▸ h3⟩
    have hmn : m ≤ n := Nat.lt_succ_iff.mp (hgm.lt_iff_lt.mp (hk.trans_lt hn'))
    have h5 := (hg (n + 1)).2 k _ hn'.le hkS
    have h6 := hvm ((hgv n hmn).le.trans (hvm hn))
    have h7 := hgv (n + 1) (by omega)
    omega
  -- the guesses
  have hrow {T : Set ℕ} (hT : T ∈ 𝒯) (m : ℕ) : ∃ n ≥ m, ∃ L, Row T (gr g) n L :=
    have ⟨n, hn, h⟩ := hleaves hT m
    ⟨n, hn, exists_row h⟩
  obtain ⟨S₂, hS₂, hS₂h, hS₂c⟩ := hno _ (h𝒯.image (φ := tables h) (uar_tables hh) hgV) (by
    rintro _ ⟨T, hT, rfl⟩
    obtain ⟨K, -, hK⟩ := exists_tables (h := h) (hrow hT)
    exact ⟨_, hK⟩)
  obtain ⟨G, hG, hGu, hGK⟩ := exists_guess hh hm hS₂ hS₂h
  obtain ⟨x, hx, hxT⟩ := exists_follow hg0 (fun n ↦ (hg n).1) hgV hG hGu
  obtain ⟨T, hT, hTx⟩ := h𝒯c x hx
  obtain ⟨K, hKm, hK⟩ := exists_tables (h := h) (hrow hT)
  obtain ⟨n, hn⟩ := (hS₂c _ ⟨T, hT, hK⟩).exists
  obtain ⟨p, hp, hpG⟩ := hGK n (K n) (hKm n).1 (hKm n).2.1 hn
  obtain ⟨k, hk⟩ := hxT T p.1 p.2 hpG ((hKm n).2.2 p hp)
  exact hk (hTx k)

end TopologyByExample.Forcing.OneRandom
