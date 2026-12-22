/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.RealChoice
public import TopologyByExample.Forcing.RandomGuess.Walk

/-!
# Sequences of stronger conditions in a submodel

Let `G` be a condition of the coding forcing in a countable elementary submodel `N`, and let `t i`
be a sequence of its nodes in `N`. We choose in `N` for all `i` simultaneously a stronger condition
which contains `t i` as a stem and meets a given requirement, a light set which contains its
exceptions, and a big node above `t i`, so high that the light set has weight at most `2⁻ⁱ` from
this level on.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {θ N P : ZFSet.{u}}
  {κ : Type*} {x : κ → ℕ → Bool} {Y : Set κ} {𝒩 : Set (Set ℕ)}

/-- The set of finite sequences with codes in the given set. -/
def treeOf (G : Set ℕ) : Set Seq := {s | encode s ∈ G}

/-- The set `P` consists of the codes in `W` of the conditions of the coding forcing. -/
structure IsCodes (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W] (x : κ → ℕ → Bool)
    (Y : Set κ) (P : ZFSet.{u}) : Prop where
  sub : V ⊆ W
  mem : ∀ G : Set ℕ, natSet G ∈ P ↔ G ∈ reals W ∧ (∀ n ∈ G, ∃ s : Seq, encode s = n) ∧
    IsCond (reals V) x Y (treeOf G)
  omega : ∀ p ∈ P, p ⊆ ZFSet.omega
  point : ∀ l, Ar (reals V) fun i ↦ x l i = true

omit [TransitiveModel V] [TransitiveModel W] in
/-- Relations which are arithmetical in a model are arithmetical in larger models. -/
theorem ar_mono {α : Type*} [Primcodable α] (h : V ⊆ W) {R : α → Prop} (hR : Ar (reals V) R) :
    Ar (reals W) R := h hR

/-- Trees given by the rows of a set are arithmetical. -/
theorem ar_treeOf (h𝒩 : ArithClosed 𝒩) {G : Set ℕ} (hG : G ∈ 𝒩) :
    Ar 𝒩 fun p : ℕ × Seq ↦ p.2 ∈ treeOf (row G p.1) :=
  (ar_row h𝒩 hG).comp h𝒩 (f := fun p : ℕ × Seq ↦ (p.1, encode p.2))
    (Primrec.pair .fst (Primrec.encode.comp .snd))

/-- Sets of strings given by the rows of a set are arithmetical. -/
theorem ar_strings (h𝒩 : ArithClosed 𝒩) {G : Set ℕ} (hG : G ∈ 𝒩) :
    Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ strings (row G p.1) :=
  (ar_row h𝒩 hG).comp h𝒩 (f := fun p : ℕ × Str ↦ (p.1, encode p.2))
    (Primrec.pair .fst (Primrec.encode.comp .snd))

/-- The levels of nodes are primitive recursive. -/
theorem primrec_len : Primrec len :=
  Primrec.nat_mul.comp (Primrec.succ.comp .id) (Primrec.succ.comp .id)

/-- Codes of light sets which contain the exceptions of the conditions. -/
private theorem par_light : PAr.{u} fun F U (n : ℕ) ↦ weight (strings U) ≠ ∞ ∧
    ∃ k, Within (treeOf (row F n)) (strings U) k := by
  have h1 : PAr.{u} fun _ U (p : ℕ × Str) ↦ p.2 ∈ strings U := by
    simp only [strings, Set.mem_ofPred_eq]
    parith
  refine (par_small (F := fun _ U _ ↦ strings U) h1).and ?_
  have h2 : PAr.{u} fun F _ (p : ℕ × Seq) ↦ Big (treeOf (row F p.1)) p.2 := by
    simp only [Big, treeOf, row, Set.mem_ofPred_eq]
    parith [Primrec₂.natPair]
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → ℕ × Seq → Prop, PAr.{u} Q ∧
    ∀ F U n s, Big (treeOf (row F n)) s ↔ Q F U (n, s) := ⟨_, h2, fun _ _ _ _ ↦ Iff.rfl⟩
  refine PAr.of_iff (R := fun F U (n : ℕ) ↦ ∃ k : ℕ, ∀ s : Seq, Nat.pair n (encode s) ∈ F →
    k ≤ s.length → ∀ v : Str, (¬ Q F U (n, s) → Nat.pair n (encode (s ++ [v])) ∈ F →
      encode v ∈ U) ∧ (Q F U (n, s) → v.length = len s.length →
        ¬ Nat.pair n (encode (s ++ [v])) ∈ F → encode v ∈ U)) ?_ fun F U n ↦ by
      simp only [← h]
      rfl
  parith [hQ, primrec_len, Primrec₂.natPair]

/-- Conditions contain the nodes below which all their long nodes lie. -/
theorem IsCond.stem_mem {𝒱 : Set (Set ℕ)} {T : Set Seq} (h : IsCond 𝒱 x Y T) {t : Seq}
    (ht : ∀ s ∈ T, s <+: t ∨ t <+: s) : t ∈ T := by
  have key (n : ℕ) : ∃ s ∈ T, n ≤ s.length := by
    obtain ⟨s, hs, -, hl, -⟩ := h.exists_big h.root n
    exact ⟨s, hs, hl⟩
  obtain ⟨s, hs, hl⟩ := key (t.length + 1)
  rcases ht s hs with h1 | h1
  · have := h1.length_le
    omega
  · obtain ⟨r, rfl⟩ := h1
    clear hl
    induction r using List.reverseRecOn with
    | nil => simpa using hs
    | append_singleton r v ih => exact ih (h.tree _ v (by simpa using hs)).1

/-- Restrictions of conditions to nodes have codes. -/
theorem IsCodes.exists_restrict (hP : IsCodes V W x Y P) {G : Set ℕ} (hG : natSet G ∈ P) {t : Seq}
    (ht : t ∈ treeOf G) : ∃ F, natSet F ∈ P ∧ treeOf F = restrict (treeOf G) t := by
  have hA := arithClosed_reals (V := W)
  obtain ⟨hGW, -, hcG⟩ := (hP.mem G).mp hG
  have h1 := ar_mem hGW
  have h2 : Ar (reals W) fun n : ℕ ↦ ∃ s : Seq, (encode s ∈ G ∧ (s <+: t ∨ t <+: s)) ∧
      encode s = n := by arith hA [h1]
  let F : Set ℕ := {n | ∃ s ∈ restrict (treeOf G) t, encode s = n}
  have h3 : treeOf F = restrict (treeOf G) t := by
    ext s
    exact ⟨fun ⟨_, h, he⟩ ↦ encode_injective he ▸ h, fun h ↦ ⟨s, h, rfl⟩⟩
  refine ⟨F, (hP.mem F).mpr ⟨mem_of_ar h2, fun n ⟨s, _, hs⟩ ↦ ⟨s, hs⟩, ?_⟩, h3⟩
  rw [h3]
  exact hcG.restrict ht

/-- Requirements which are met below all conditions are met below restrictions of conditions. -/
theorem IsCodes.dense_restrict (hP : IsCodes V W x Y P) {G : Set ℕ} (hG : natSet G ∈ P)
    {K : ZFSet.{u} → Prop} (hK : ∀ p ∈ P, ∃ p' ∈ P, p' ⊆ p ∧ K p') {t : Seq} (ht : t ∈ treeOf G) :
    ∃ F, natSet F ∈ P ∧ treeOf F ⊆ restrict (treeOf G) t ∧ K (natSet F) := by
  obtain ⟨F, hF, hFt⟩ := hP.exists_restrict hG ht
  obtain ⟨p, hp, hpF, hpK⟩ := hK _ hF
  obtain ⟨S, rfl⟩ := exists_natSet (hP.omega p hp)
  exact ⟨S, hp, fun s hs ↦ hFt ▸ zfNat_mem_natSet.mp (hpF (zfNat_mem_natSet.mpr hs)), hpK⟩

/-- A sequence of conditions `F` below the conditions `G`, light sets `E` and nodes `u` above the
nodes `t`. The conditions follow the points with index in `L` from the nodes `u` on. -/
structure Steps (V : Set ZFSet.{u}) [TransitiveModel V] (P : ZFSet.{u}) (x : κ → ℕ → Bool)
    (K : ZFSet.{u} → ZFSet.{u} → Prop) (G : ℕ → Set ℕ) (t : ℕ → Seq) (L : Set κ) (F E : Set ℕ)
    (u : ℕ → Seq) : Prop where
  mem : ∀ i, natSet (row F i) ∈ P
  req : ∀ i, K (zfNat i) (natSet (row F i))
  le : ∀ i, row F i ⊆ G i
  stem : ∀ i, ∀ s ∈ treeOf (row F i), s <+: t i ∨ t i <+: s
  light : ∀ i, row E i ∈ reals V
  small : ∀ i, weight (strings (row E i)) ≠ ∞
  within : ∀ i, Within (treeOf (row F i)) (strings (row E i)) (u i).length
  node : ∀ i, u i ∈ treeOf (row F i)
  big : ∀ i, Big (treeOf (row F i)) (u i)
  above : ∀ i, t i <+: u i
  tail : ∀ i, weight (tail (plus (strings (row E i))) (u i).length) ≤ 2⁻¹ ^ i
  on : ∀ i, ∀ l ∈ L, ∀ s ∈ treeOf (row F i), (u i).length ≤ s.length → Big (treeOf (row F i)) s →
    s ++ [lab (x l) s.length] ∈ treeOf (row F i)

/-- **Simultaneous choice of stronger conditions.** -/
theorem exists_steps (hm : ArithModel W θ N) (hP : IsCodes V W x Y P) (hPN : P ∈ N)
    (hVN : powersetIn V ZFSet.omega ∈ N) {K : ZFSet.{u} → ZFSet.{u} → Prop}
    (hK : BDef N fun ρ ↦ K (ρ 0) (ρ 1))
    {G : ℕ → Set ℕ} (hG : Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ G p.1) {t : ℕ → Seq}
    (ht : Ar (reals N) fun p : ℕ × Seq ↦ t p.1 = p.2) (hKd : ∀ i : ℕ,
      ∃ F, natSet F ∈ P ∧ treeOf F ⊆ restrict (treeOf (G i)) (t i) ∧ K (zfNat i) (natSet F))
    {L : Set κ} (hL : L.Finite)
    (hLN : ∀ l ∈ L, Ar (reals N) fun i ↦ x l i = true) (hLY : L ⊆ Y) :
    ∃ F ∈ reals N, ∃ E ∈ reals N, ∃ u : ℕ → Seq, (Ar (reals N) fun p : ℕ × Seq ↦ u p.1 = p.2) ∧
      Steps V P x K G t L F E u := by
  have hA := hm.arithClosed
  have hAV := arithClosed_reals (V := V)
  have hAW := arithClosed_reals (V := W)
  have hne := hm.nonempty
  -- the conditions
  obtain ⟨R, hR, hRt⟩ : ∃ R ∈ reals N, ∀ i, row R i =
      {n | ∃ s ∈ restrict (treeOf (G i)) (t i), encode s = n} := by
    refine exists_row_eq hA ?_
    obtain ⟨Q, hQ, hQt⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals N) Q ∧ ∀ i s, t i = s ↔ Q (i, s) :=
      ⟨_, ht, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨O, hO, hOG⟩ : ∃ O : ℕ × ℕ → Prop, Ar (reals N) O ∧ ∀ i n, n ∈ G i ↔ O (i, n) :=
      ⟨_, hG, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals N) fun p : ℕ × ℕ ↦ ∃ s r : Seq, Q (p.1, r) ∧ O (p.1, encode s) ∧
        (s <+: r ∨ r <+: s) ∧ encode s = p.2 := by arith hA [hQ, hO]
    refine this.of_iff fun ⟨i, n⟩ ↦ ?_
    simp only [← hQt, ← hOG]
    constructor
    · rintro ⟨s, r, rfl, h1, h2, h3⟩
      exact ⟨s, ⟨h1, h2⟩, h3⟩
    · rintro ⟨s, ⟨h1, h2⟩, h3⟩
      exact ⟨s, _, rfl, h1, h2, h3⟩
  have hRr (i : ℕ) : treeOf (row R i) = restrict (treeOf (G i)) (t i) := by
    ext s
    rw [hRt]
    exact ⟨fun ⟨_, h, he⟩ ↦ encode_injective he ▸ h, fun h ↦ ⟨s, h, rfl⟩⟩
  obtain ⟨K₁, hK₁, hK₁R⟩ := PAr.bdef hm (R := fun R U n ↦ ∀ m : ℕ, m ∈ U → Nat.pair n m ∈ R)
    (by parith [Primrec₂.natPair]) hR
  obtain ⟨F, hF, hFK⟩ := exists_real_choice hm hPN hP.omega
    (K := fun i p ↦ K i p ∧ K₁ i p) (hK.and hK₁) fun i ↦ by
    obtain ⟨S, hS, hSG, hSK⟩ := hKd i
    refine ⟨_, hS, hSK, (hK₁R i S).mpr fun m hm ↦ ?_⟩
    obtain ⟨s, rfl⟩ := ((hP.mem S).mp hS).2.1 m hm
    have h1 : s ∈ treeOf (row R i) := by
      rw [hRr]
      exact hSG hm
    exact h1
  have hFc (i : ℕ) := ((hP.mem _).mp (hFK i).1).2.2
  have hFR (i : ℕ) : row F i ⊆ row R i := (hK₁R i _).mp (hFK i).2.2
  have hstem (i : ℕ) : ∀ s ∈ treeOf (row F i), s <+: t i ∨ t i <+: s := fun s hs ↦ by
    have : s ∈ treeOf (row R i) := hFR i hs
    rw [hRr] at this
    exact this.2
  -- the light sets
  obtain ⟨K₂, hK₂, hK₂R⟩ := PAr.bdef hm par_light.{u} hF
  have hVω : ∀ p ∈ powersetIn V ZFSet.omega, p ⊆ ZFSet.omega := fun p hp ↦
    ((mem_powersetIn omega_mem).mp hp).2
  obtain ⟨E, hE, hEK⟩ := exists_real_choice hm hVN hVω hK₂ fun i ↦ by
    obtain ⟨S, ⟨hS, hw⟩, hn⟩ := (hFc i).small
    have he : strings {n | ∃ s : Str, encode s = n ∧ s ∈ S} = S := by
      ext s
      exact ⟨fun ⟨_, he, h⟩ ↦ encode_injective he ▸ h, fun h ↦ ⟨s, rfl, h⟩⟩
    refine ⟨_, (mem_powersetIn omega_mem).mpr ⟨image_mem hS, natSet_subset _⟩,
      (hK₂R i _).mpr ?_⟩
    rw [he]
    exact ⟨hw, hn⟩
  have hE' (i : ℕ) := (hK₂R i _).mp (hEK i).2
  -- the nodes
  have hFA := ar_treeOf hA hF
  have hEA := ar_strings hA hE
  obtain ⟨A, hAA, hAF⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals N) Q ∧ ∀ i s,
    s ∈ treeOf (row F i) ↔ Q (i, s) := ⟨_, hFA, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨B, hB, hBE⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals N) Q ∧ ∀ i s,
    s ∈ strings (row E i) ↔ Q (i, s) := ⟨_, hEA, fun _ _ ↦ Iff.rfl⟩
  have hbig : Ar (reals N) fun p : ℕ × Seq ↦ Big (treeOf (row F p.1)) p.2 := by
    simp only [Big, hAF]
    arith hA [hAA]
  obtain ⟨C, hC, hCF⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals N) Q ∧ ∀ i s,
    Big (treeOf (row F i)) s ↔ Q (i, s) := ⟨_, hbig, fun _ _ ↦ Iff.rfl⟩
  have hon : Ar (reals N) fun p : ℕ × Seq ↦ ∀ l ∈ L, ∀ s ∈ treeOf (row F p.1),
      p.2.length ≤ s.length → Big (treeOf (row F p.1)) s →
        s ++ [lab (x l) s.length] ∈ treeOf (row F p.1) := by
    refine ar_forall_finite hA hL fun l hl ↦ ?_
    have h1 := hLN l hl
    have h2 : Ar (reals N) fun p : ℕ × Str ↦ p.2 = lab (x l) p.1 := by
      have : Ar (reals N) fun p : ℕ × Str ↦ p.2.length = len p.1 ∧ ∀ i : ℕ, i < p.2.length →
          (p.2[i]? = some true ∧ x l i = true) ∨ (p.2[i]? = some false ∧ ¬ x l i = true) := by
        arith hA [h1, primrec_len]
      refine this.of_iff fun ⟨m, s⟩ ↦ ?_
      constructor
      · rintro ⟨h1, h2⟩
        have h1 : s.length = len m := h1
        change s = lab (x l) m
        refine List.ext_getElem? fun i ↦ ?_
        by_cases hi : i < s.length
        · have h3 := h2 i hi
          have hi' : i < len m := h1 ▸ hi
          simp only [lab, seg, List.getElem?_map, List.getElem?_range hi', Option.map_some]
          cases hy : x l i <;> simp_all
        · rw [List.getElem?_eq_none (by omega), List.getElem?_eq_none (by
            rw [length_lab]
            exact h1 ▸ not_lt.mp hi)]
      · intro (hs : s = lab (x l) m)
        refine ⟨hs ▸ length_lab .., fun i hi ↦ ?_⟩
        have hi' : i < len m := by rwa [hs, length_lab] at hi
        simp only [hs, lab, seg, List.getElem?_map, List.getElem?_range hi', Option.map_some]
        cases hy : x l i <;> simp
    obtain ⟨D, hD, hDl⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals N) Q ∧ ∀ m v,
      v = lab (x l) m ↔ Q (m, v) := ⟨_, h2, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals N) fun p : ℕ × Seq ↦ ∀ s : Seq, A (p.1, s) → p.2.length ≤ s.length →
        C (p.1, s) → ∃ v : Str, D (s.length, v) ∧ A (p.1, s ++ [v]) := by arith hA [hAA, hC, hD]
    refine this.of_iff fun p ↦ ?_
    simp only [← hAF, ← hCF, ← hDl, exists_eq_left]
  have htail := ar_le hA (F := fun p : ℕ × Seq ↦ tail (plus (strings (row E p.1))) p.2.length) (by
    obtain ⟨D, hD, hDE⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals N) Q ∧ ∀ i v,
      v ∈ plus (strings (row E i)) ↔ Q (i, v) := ⟨_, ar_plus hA
        (E := fun i ↦ strings (row E i)) hEA, fun _ _ ↦ Iff.rfl⟩
    simp only [tail, Set.mem_ofPred_eq, hDE]
    arith hA [hD])
  obtain ⟨O, hO, hOl⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals N) Q ∧ ∀ i u, (∀ l ∈ L,
      ∀ s ∈ treeOf (row F i), u.length ≤ s.length → Big (treeOf (row F i)) s →
        s ++ [lab (x l) s.length] ∈ treeOf (row F i)) ↔ Q (i, u) := ⟨_, hon, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨D, hD, hDE⟩ : ∃ Q : (ℕ × Seq) × ℕ → Prop, Ar (reals N) Q ∧ ∀ i u n,
      Le (tail (plus (strings (row E i))) u.length) n ↔ Q ((i, u), n) :=
    ⟨_, htail, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Z, hZ, hZt⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals N) Q ∧ ∀ i s, t i = s ↔ Q (i, s) :=
    ⟨_, ht, fun _ _ ↦ Iff.rfl⟩
  have hU : Ar (reals N) fun p : ℕ × Seq ↦ (∀ s : Seq, A (p.1, s) → p.2.length ≤ s.length →
      ∀ v : Str, (¬ C (p.1, s) → A (p.1, s ++ [v]) → B (p.1, v)) ∧
        (C (p.1, s) → v.length = len s.length → ¬ A (p.1, s ++ [v]) → B (p.1, v))) ∧ A p ∧ C p ∧
      (∃ r : Seq, Z (p.1, r) ∧ r <+: p.2) ∧ D (p, p.1) ∧ O p := by
    arith hA [hAA, hB, hC, hZ, hD, hO, primrec_len]
  obtain ⟨u, hu, huU⟩ := exists_fun hA (R := fun i u ↦ Within (treeOf (row F i))
      (strings (row E i)) u.length ∧ u ∈ treeOf (row F i) ∧ Big (treeOf (row F i)) u ∧
      t i <+: u ∧ Le (tail (plus (strings (row E i))) u.length) i ∧ ∀ l ∈ L,
      ∀ s ∈ treeOf (row F i), u.length ≤ s.length → Big (treeOf (row F i)) s →
        s ++ [lab (x l) s.length] ∈ treeOf (row F i)) (hU.of_iff fun ⟨i, u⟩ ↦ by
      simp only [← hAF, ← hBE, ← hCF, ← hDE, ← hOl, ← hZt, exists_eq_left']
      rfl) fun i ↦ by
    obtain ⟨hw, k, hk⟩ := hE' i
    obtain ⟨m, hm⟩ := exists_tail_le (weight_plus hw) i
    have h1 : ∃ n, ∀ l ∈ L, ∀ s ∈ treeOf (row F i), n ≤ s.length → Big (treeOf (row F i)) s →
        s ++ [lab (x l) s.length] ∈ treeOf (row F i) := by
      clear hLN hon hO hOl hU
      induction L, hL using Set.Finite.induction_on with
      | empty => exact ⟨0, fun l hl ↦ hl.elim⟩
      | @insert a L _ _ ih =>
        obtain ⟨n, hn⟩ := ih fun l hl ↦ hLY (Set.mem_insert_of_mem _ hl)
        obtain ⟨n', hn'⟩ := (hFc i).on a (hLY (Set.mem_insert ..))
        refine ⟨max n n', fun l hl s hs hsn ↦ ?_⟩
        rcases hl with rfl | hl
        · exact hn' s hs (le_trans (le_max_right ..) hsn)
        · exact hn l hl s hs (le_trans (le_max_left ..) hsn)
    obtain ⟨n, hn⟩ := h1
    obtain ⟨u, hu, htu, hul, hb⟩ := (hFc i).exists_big ((hFc i).stem_mem (hstem i)) (k + m + n)
    refine ⟨u, fun s hs hl ↦ hk s hs (by omega), hu, hb, htu, le_iff.mpr ((weight_mono
      fun s hs ↦ ?_).trans hm), fun l hl s hs hsl ↦ hn l hl s hs (by omega)⟩
    have := hs.2
    exact ⟨hs.1, by omega⟩
  refine ⟨F, hF, E, hE, u, hu, fun i ↦ (hFK i).1, fun i ↦ (hFK i).2.1, fun i m hm' ↦ ?_, hstem,
    fun i ↦ ((mem_powersetIn omega_mem).mp (hEK i).1).1, fun i ↦ (hE' i).1, fun i ↦ (huU i).1,
    fun i ↦ (huU i).2.1, fun i ↦ (huU i).2.2.1, fun i ↦ (huU i).2.2.2.1,
    fun i ↦ le_iff.mp (huU i).2.2.2.2.1, fun i ↦ (huU i).2.2.2.2.2⟩
  have h1 := hFR i hm'
  rw [hRt] at h1
  obtain ⟨s, hs, rfl⟩ := h1
  exact hs.1

/-! ### Choosing one of the conditions -/

/-- The terms of `u` above the node `t`, and the long strings in the light set with its least
missing strings. -/
def piece (t u : Seq) (E : Set Str) : Set Str :=
  {v | ∃ m : ℕ, t.length ≤ m ∧ u[m]? = some v} ∪ tail (plus E) u.length

/-- Terms of nodes of a condition have the required length. -/
theorem IsCond.length_term {𝒱 : Set (Set ℕ)} {T : Set Seq} (h : IsCond 𝒱 x Y T) {u : Seq}
    (hu : u ∈ T) {m : ℕ} {v : Str} (hv : u[m]? = some v) : v.length = len m := by
  induction u using List.reverseRecOn with
  | nil => simp at hv
  | append_singleton r w ih =>
    obtain ⟨h1, h2⟩ := h.tree r w hu
    rcases lt_trichotomy m r.length with hm | rfl | hm
    · exact ih h1 (by rwa [List.getElem?_append_left hm] at hv)
    · obtain rfl : w = v := by simpa using hv
      exact h2
    · rw [List.getElem?_eq_none (by simp; omega)] at hv
      cases hv

/-- The terms above a long node have a small weight. -/
theorem weight_path_le {𝒱 : Set (Set ℕ)} {T : Set Seq} (h : IsCond 𝒱 x Y T) {t u : Seq}
    (hu : u ∈ T) {i : ℕ} (hi : i ≤ t.length) :
    weight {v | ∃ m : ℕ, t.length ≤ m ∧ u[m]? = some v} ≤ 2⁻¹ ^ i := by
  have h1 : {v | ∃ m : ℕ, t.length ≤ m ∧ u[m]? = some v} ⊆ ⋃ k, {v | u[k + i]? = some v} := by
    rintro v ⟨m, hm, hv⟩
    exact Set.mem_iUnion.mpr ⟨m - i, by rwa [Set.mem_ofPred_eq, Nat.sub_add_cancel (hi.trans hm)]⟩
  refine (weight_mono h1).trans ((weight_iUnion_le _).trans ((tsum_le_tsum fun k ↦ ?_).trans
    (tsum_pow_add i).le))
  by_cases hv : ∃ v, u[k + i]? = some v
  · obtain ⟨v, hv⟩ := hv
    have h2 : {w | u[k + i]? = some w} ⊆ {v} := fun w hw ↦ by
      rw [Set.mem_ofPred_eq, hv] at hw
      exact (Option.some.inj hw).symm
    refine (weight_mono h2).trans ?_
    rw [weight_singleton, h.length_term hu hv]
    exact pow_le_pow_of_le_one (zero_le) (by simp) (le_len (k + i))
  · have h2 : {w | u[k + i]? = some w} ⊆ ∅ := fun w hw ↦ hv ⟨w, hw⟩
    exact (weight_mono h2).trans (by simp [weight])

/-- The set `S` contains infinitely many terms of each sequence of light sets in `N` whose weights
decrease, and these terms contain no initial segments of the first points of the sequence `z`. -/
def Catches (V : Set ZFSet.{u}) (𝒩 : Set (Set ℕ)) (S : Set Str) (z : ℕ → ℕ → Bool) (f : ℕ → Prop) :
    Prop :=
  ∀ A : ℕ → Set Str, (Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ A p.1) → (∀ i, Ar (reals V) fun s ↦ s ∈ A i) →
    (∀ i, weight (A i) ≤ 2⁻¹ ^ i) → ∀ k j : ℕ, ∃ i ≥ k, A i ⊆ S ∧
      ∀ j' < j, f j' → ∀ v ∈ A i, ∀ n, v ≠ seg (z j') n

/-- The pieces are arithmetical. -/
theorem ar_piece {α : Type*} [Primcodable α] (h𝒩 : ArithClosed 𝒩) {t u : α → Seq} {E : α → Set Str}
    (ht : Ar 𝒩 fun p : α × Seq ↦ t p.1 = p.2) (hu : Ar 𝒩 fun p : α × Seq ↦ u p.1 = p.2)
    (hE : Ar 𝒩 fun p : α × Str ↦ p.2 ∈ E p.1) :
    Ar 𝒩 fun p : α × Str ↦ p.2 ∈ piece (t p.1) (u p.1) (E p.1) := by
  obtain ⟨A, hA, hAt⟩ : ∃ Q : α × Seq → Prop, Ar 𝒩 Q ∧ ∀ i s, t i = s ↔ Q (i, s) :=
    ⟨_, ht, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨B, hB, hBu⟩ : ∃ Q : α × Seq → Prop, Ar 𝒩 Q ∧ ∀ i s, u i = s ↔ Q (i, s) :=
    ⟨_, hu, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨C, hC, hCE⟩ : ∃ Q : α × Str → Prop, Ar 𝒩 Q ∧ ∀ i s, s ∈ plus (E i) ↔ Q (i, s) :=
    ⟨_, ar_plus h𝒩 hE, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun p : α × Str ↦ ∃ r s : Seq, A (p.1, r) ∧ B (p.1, s) ∧
      ((∃ m : ℕ, r.length ≤ m ∧ s[m]? = some p.2) ∨ (C p ∧ s.length ≤ p.2.length)) := by
    arith h𝒩 [hA, hB, hC]
  refine this.of_iff fun ⟨a, v⟩ ↦ ?_
  simp only [← hAt, ← hBu, ← hCE]
  exact ⟨fun ⟨_, _, h1, h2, h3⟩ ↦ h1 ▸ h2 ▸ h3, fun h ↦ ⟨_, _, rfl, rfl, h⟩⟩

/-- The weight of a piece. -/
theorem Steps.weight_piece {K : ZFSet.{u} → ZFSet.{u} → Prop} {G : ℕ → Set ℕ} {F E : Set ℕ}
    {t u : ℕ → Seq} {L : Set κ} (h : Steps V P x K G t L F E u) (hP : IsCodes V W x Y P) {i : ℕ}
    (hi : i + 1 ≤ (t (i + 1)).length) :
    weight (piece (t (i + 1)) (u (i + 1)) (strings (row E (i + 1)))) ≤ 2⁻¹ ^ i := by
  have h1 := weight_path_le ((hP.mem _).mp (h.mem (i + 1))).2.2 (h.node (i + 1)) hi
  refine (weight_union_le _ _).trans ((add_le_add h1 (h.tail (i + 1))).trans (le_of_eq ?_))
  rw [← two_mul, pow_succ, mul_comm, mul_assoc, ENNReal.inv_mul_cancel (by simp) (by simp), mul_one]

/-- **One stronger condition with its piece in `S`.** -/
theorem exists_advance (hm : ArithModel W θ N) (hP : IsCodes V W x Y P) (hPN : P ∈ N)
    (hVN : powersetIn V ZFSet.omega ∈ N) {S : Set Str} {z : ℕ → ℕ → Bool} {f : ℕ → Prop}
    (hS : Catches V (reals N) S z f) {K : ZFSet.{u} → ZFSet.{u} → Prop}
    (hK : BDef N fun ρ ↦ K (ρ 0) (ρ 1))
    {G : Set ℕ} (hG : G ∈ reals N) (_ : natSet G ∈ P) (hKd : ∀ i : ℕ, ∀ t ∈ treeOf G,
      ∃ F, natSet F ∈ P ∧ treeOf F ⊆ restrict (treeOf G) t ∧ K (zfNat i) (natSet F))
    {t : ℕ → Seq} (ht : Ar (reals N) fun p : ℕ × Seq ↦ t p.1 = p.2)
    (htG : ∀ i, t i ∈ treeOf G) (htl : ∀ i, i ≤ (t i).length) {L : Set κ} (hL : L.Finite)
    (hLN : ∀ l ∈ L, Ar (reals N) fun i ↦ x l i = true) (hLY : L ⊆ Y) (k j : ℕ) :
    ∃ i ≥ k, ∃ F ∈ reals N, ∃ E ∈ reals N, ∃ u : Seq, natSet F ∈ P ∧ K (zfNat i) (natSet F) ∧
      F ⊆ G ∧ E ∈ reals V ∧ weight (strings E) ≠ ∞ ∧ Within (treeOf F) (strings E) u.length ∧
      u ∈ treeOf F ∧ Big (treeOf F) u ∧ t i <+: u ∧
      (∀ l ∈ L, u ++ [lab (x l) u.length] ∈ treeOf F) ∧
      piece (t i) u (strings E) ⊆ S ∧ ∀ j' < j, f j' → ∀ v ∈ piece (t i) u (strings E), ∀ n,
        v ≠ seg (z j') n := by
  have hA := hm.arithClosed
  have hAV := arithClosed_reals (V := V)
  obtain ⟨F, hF, E, hE, u, hu, h⟩ := exists_steps hm hP hPN hVN hK (G := fun _ ↦ G) (by
    have h0 : Ar (reals N) fun n : ℕ ↦ n ∈ G := by simpa [Ar] using hG
    exact h0.comp hA (f := fun p : ℕ × ℕ ↦ p.2) .snd) ht (fun i ↦ hKd i _ (htG i)) hL hLN hLY
  have h1 := ar_piece hA (E := fun i ↦ strings (row E i)) ht hu (ar_strings hA hE)
  obtain ⟨i, hi, h2, h3⟩ := hS (fun i ↦ piece (t (i + 1)) (u (i + 1)) (strings (row E (i + 1))))
    (h1.comp hA (f := fun p : ℕ × Str ↦ (p.1 + 1, p.2))
      (Primrec.pair (Primrec.succ.comp .fst) .snd))
    (fun i ↦ by
      have h4 := ar_mem (h.light (i + 1))
      have h5 : Ar (reals V) fun s : Str ↦ s ∈ strings (row E (i + 1)) :=
        h4.comp hAV (f := fun s : Str ↦ encode s) Primrec.encode
      have h6 : Ar (reals V) fun p : ℕ × Str ↦ p.2 ∈ plus (strings (row E (i + 1))) :=
        ar_plus hAV (E := fun _ : ℕ ↦ strings (row E (i + 1))) (h5.comp hAV .snd)
      have h7 : Ar (reals V) fun s : Str ↦ s ∈ plus (strings (row E (i + 1))) :=
        h6.comp hAV (f := fun s ↦ (0, s)) (Primrec.pair (.const 0) .id)
      simp only [piece, tail, Set.mem_union, Set.mem_ofPred_eq]
      arith hAV [h7])
    (fun i ↦ h.weight_piece hP (htl _)) k j
  exact ⟨i + 1, by omega, _, row_mem hA hF _, _, row_mem hA hE _, u (i + 1), h.mem _, h.req _,
    h.le _, h.light _, h.small _, h.within _, h.node _, h.big _, h.above _,
    fun l hl ↦ h.on _ l hl _ (h.node _) le_rfl (h.big _), h2, h3⟩

end TopologyByExample.Forcing.RandomGuess
