/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.RandomGuess.CodeSelect
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# States which interpret a name

Consider the forcing which codes a set, and a name of a sequence of natural numbers. A condition
which reads the name continuously, a light set which contains its exceptions, and a long node give
an interpretation of the name: its values are decided along the walk above the node. We consider
the interpretations with a given value at all numbers in a member of a given family of sets. If
they exist below all conditions, then a submodel contains sequences of such states below each
sequence of conditions and nodes, with nodes as long as required.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r θ N P Y D : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ} {κ : Type*} {x : κ → ℕ → Bool} {Z : Set κ} {F G E X : Set ℕ}
  {s t t' w : Seq} {Dc : Set ℕ → ℕ → ℕ → ℕ → Prop} {e m a a' c : ℕ} {T : Set Seq} {B : Set Str}

/-- The relation `Dc` describes when conditions decide the values of names of sequences of natural
numbers. -/
structure DecidesName (P : ZFSet.{u}) (Dc : Set ℕ → ℕ → ℕ → ℕ → Prop) : Prop where
  down : ∀ {F G e m a}, natSet F ∈ P → F ⊆ G → Dc G e m a → Dc F e m a
  unique : ∀ {F e m a a'}, Dc F e m a → Dc F e m a' → a = a'
  dense : ∀ F, natSet F ∈ P → ∀ e m, ∃ F' ⊆ F, natSet F' ∈ P ∧ ∃ a, Dc F' e m a

/-! ### Walks -/

/-- A node is reached from itself. -/
theorem IsWalk.refl (T : Set Seq) (B : Set Str) (s : Seq) : IsWalk T B s s := by
  refine ⟨List.prefix_rfl, fun r v h1 h2 ↦ ?_⟩
  have h3 := h1.length_le
  have h4 := h2.length_le
  simp only [List.length_append, List.length_singleton] at h4
  omega

/-- Walks can be started later. -/
theorem IsWalk.later (h : IsWalk T B s w) (h1 : s <+: t) (h2 : t <+: w) : IsWalk T B t w :=
  ⟨h2, fun r v h3 h4 ↦ h.2 r v (h1.trans h3) h4⟩

/-- Values along walks are unique. -/
theorem WalkVal.eq_of_decides (hP : IsCodes V W x Z P) (hD : DecidesName P Dc) (hF : natSet F ∈ P)
    (h : WalkVal Dc F E s e m a) (h' : WalkVal Dc F E s e m a') : a = a' := by
  obtain ⟨hs, w, h1, h2⟩ := h
  obtain ⟨-, w', h3, h4⟩ := h'
  rcases le_total w.length w'.length with hl | hl
  · exact hD.unique (hD.down (hP.cut_mem hF (h3.mem hs)) (cut_anti (h1.prefix h3 hl)) h2) h4
  · exact hD.unique h2 (hD.down (hP.cut_mem hF (h1.mem hs)) (cut_anti (h3.prefix h1 hl)) h4)

/-- Values along walks do not change if the walk is started later. -/
theorem WalkVal.later (hP : IsCodes V W x Z P) (hD : DecidesName P Dc) (hF : natSet F ∈ P)
    (h : WalkVal Dc F E s e m a) (ht : IsWalk (treeOf F) (strings E) s t) :
    WalkVal Dc F E t e m a := by
  obtain ⟨hs, w, h1, h2⟩ := h
  refine ⟨ht.mem hs, ?_⟩
  rcases le_total w.length t.length with hl | hl
  · exact ⟨t, .refl _ _ _, hD.down (hP.cut_mem hF (ht.mem hs)) (cut_anti (h1.prefix ht hl)) h2⟩
  · exact ⟨w, h1.later ht.1 (ht.prefix h1 hl), h2⟩

/-! ### Continuous reading -/

/-- **Conditions which read names continuously.** The proof is the same as for the names of lists in
`Forcing/RandomGuess/CodeRead.lean`. -/
theorem DecidesName.exists_reads (h : IsGround V ι r U) (hc : Catching V W U) (hY : Y ∈ W)
    (hPW : P ∈ W) (hP : IsCodes V W (points V U) (indices V Y) P) (hD : DecidesName P Dc)
    {A : ZFSet.{u}} (hAW : A ∈ W) (hA : ∀ F e m a, Dc F e m a ↔ ZFSet.pair (natSet F)
      (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A)
    {F : Set ℕ} (hF : natSet F ∈ P) (d : ℕ) : ∃ F' ⊆ F, natSet F' ∈ P ∧ ReadsC Dc F' d := by
  obtain ⟨θ, N, hm, hN⟩ := TreePoset.exists_model_list (V := W) [primSet, r, aleph1In V,
    powersetIn V ZFSet.omega, P, A, natSet F] fun y hy ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      exacts [primSet_mem, hP.sub h.mem, hP.sub aleph1In_mem, hP.sub (powersetIn_mem omega_mem),
        hPW, hAW, trans hPW hF]
  have hm' : ArithModel W θ N := ⟨hm, hN _ (by simp)⟩
  have hne := hm'.nonempty
  have hω := hm'.omega
  have hAN : A ∈ N := hN _ (by simp)
  have hPN : P ∈ N := hN _ (by simp)
  have hFN : natSet F ∈ N := hN _ (by simp)
  have hg := Model.prod_mem hm hω hω
  have hAr := arithClosed_reals (V := W)
  obtain ⟨G, -, hG, hGG, hGk⟩ := exists_fusion h hc hm' (hN _ (by simp)) (hN _ (by simp))
    (hN _ (by simp)) hY hP hPN (R := fun k F ↦ ∃ a, Dc F k.unpair.1 k.unpair.2 a) (fun b hb ↦ by
      have h1 := ar_decided hAW hA hb
      obtain ⟨Q, hQ, hQD⟩ : ∃ Q : (ℕ × ℕ × ℕ) × ℕ → Prop, Ar (reals W) Q ∧ ∀ n e m a,
        Dc (row b n) e m a ↔ Q ((e, m, a), n) := ⟨_, h1, fun _ _ _ _ ↦ Iff.rfl⟩
      simp only [hQD]
      arith hAr [hQ, Primrec.unpair])
    (fun k G hG hGP ↦ by
      have h1 := hm'.nat k.unpair.1
      have h2 := hm'.nat k.unpair.2
      refine ⟨fun _ F ↦ ∃ g ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
        g = ZFSet.pair (zfNat k.unpair.1) (zfNat k.unpair.2) ∧ ∃ a ∈ ZFSet.omega,
          ZFSet.pair F (ZFSet.pair g a) ∈ A, by bdef hne, fun i t ht ↦ ?_, fun i _ F hF ↦ ?_⟩
      · obtain ⟨F', hF', hF'P, a, ha⟩ := hD.dense _ (hP.cut_mem hGP ht) k.unpair.1 k.unpair.2
        exact ⟨F', hF'P, fun s hs ↦ treeOf_cut G t ▸ hF' hs, _, ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, rfl, _, zfNat_mem_omega a, (hA _ _ _ _).mp ha⟩
      · rintro ⟨g, -, rfl, a, ha, h3⟩
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
        exact ⟨a, (hA _ _ _ _).mpr h3⟩) hFN hF
  refine ⟨G, hGG, hG, fun e _ m ↦ (hGk (Nat.pair e m)).imp fun n hn t ht hl ↦ ?_⟩
  obtain ⟨F', -, -, ⟨a, ha⟩, h1⟩ := hn t ht hl
  rw [Nat.unpair_pair] at ha
  have h2 := hP.cut_mem hG ht
  exact ⟨a, hD.down h2 (hP.subset h2 (treeOf_cut G t ▸ h1)) ha⟩

/-- Stronger conditions read the names as well. -/
theorem ReadsC.mono (hP : IsCodes V W x Z P) (hD : DecidesName P Dc) (hF : natSet F ∈ P)
    (hFG : F ⊆ G) {d : ℕ} (h : ReadsC Dc G d) : ReadsC Dc F d := fun e he m ↦
  (h e he m).imp fun _ hn t ht hl ↦ (hn t (hFG ht) hl).imp fun _ ha ↦
    hD.down (hP.cut_mem hF ht) (cut_mono hFG) ha

/-! ### States with a given value -/

/-- The condition `F`, the light set `E` and the node `s` form a state in which the value of the
name is `c` at all numbers in a member of `D`. -/
structure StateAt (V : Set ZFSet.{u}) (P : ZFSet.{u}) (Dc : Set ℕ → ℕ → ℕ → ℕ → Prop)
    (D : ZFSet.{u}) (c : ℕ) (F E : Set ℕ) (s : Seq) : Prop where
  mem : natSet F ∈ P
  light : E ∈ reals V
  small : weight (strings E) ≠ ∞
  within : Within (treeOf F) (strings E) s.length
  node : s ∈ treeOf F
  good : ∃ A, natSet A ∈ D ∧ ∀ m ∈ A, WalkVal Dc F E s 0 m c

/-- States can be continued along their walks. -/
theorem StateAt.later (hP : IsCodes V W x Z P) (hD : DecidesName P Dc)
    (h : StateAt V P Dc D c F E s) (ht : IsWalk (treeOf F) (strings E) s t) :
    StateAt V P Dc D c F E t :=
  ⟨h.mem, h.light, h.small, fun r hr hl ↦ h.within r hr (ht.1.length_le.trans hl), ht.mem h.node,
    h.good.imp fun _ hA ↦ ⟨hA.1, fun m hm ↦ (hA.2 m hm).later hP hD h.mem ht⟩⟩

/-- States exist below each condition in the given set of conditions. -/
def StatesBelow (V : Set ZFSet.{u}) (P : ZFSet.{u}) (Dc : Set ℕ → ℕ → ℕ → ℕ → Prop) (D : ZFSet.{u})
    (c : ℕ) (G : Set ℕ) : Prop :=
  ∀ F ⊆ G, natSet F ∈ P → ∃ F' ⊆ F, ∃ E s, StateAt V P Dc D c F' E s

/-- The set `X` codes a state. -/
def CodesState (V : Set ZFSet.{u}) (P : ZFSet.{u}) (Dc : Set ℕ → ℕ → ℕ → ℕ → Prop) (D : ZFSet.{u})
    (c : ℕ) (X : Set ℕ) (s : Seq) : Prop :=
  row X 2 = {encode s} ∧ StateAt V P Dc D c (row X 0) (row X 1) s

omit [TransitiveModel V] in
/-- The part of the definition of a state which concerns the condition and the light set. -/
private theorem uar_state : UAr W fun X _ (_ : ℕ) ↦ weight (strings (row X 1)) ≠ ∞ ∧ ∃ s : Seq,
    row X 2 = {encode s} ∧ Within (treeOf (row X 0)) (strings (row X 1)) s.length ∧
      s ∈ treeOf (row X 0) := by
  have h1 : UAr W fun X _ (p : ℕ × Str) ↦ p.2 ∈ strings (row X 1) := by
    simp only [strings, row, Set.mem_ofPred_eq]
    uarith [Primrec₂.natPair]
  refine (uar_small (F := fun X _ _ ↦ strings (row X 1)) h1).and ?_
  have h2 : UAr W fun X _ (s : Seq) ↦ Big (treeOf (row X 0)) s := by
    simp only [Big, treeOf, row, Set.mem_ofPred_eq]
    uarith [Primrec₂.natPair]
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Seq → Prop, UAr W Q ∧
    ∀ X U s, Big (treeOf (row X 0)) s ↔ Q X U s := ⟨_, h2, fun _ _ _ ↦ Iff.rfl⟩
  refine UAr.of_iff (R := fun X U (_ : ℕ) ↦ ∃ s : Seq,
    (∀ n : ℕ, Nat.pair 2 n ∈ X ↔ n = encode s) ∧ (∀ t : Seq, Nat.pair 0 (encode t) ∈ X →
      s.length ≤ t.length → ∀ v : Str, (¬ Q X U t → Nat.pair 0 (encode (t ++ [v])) ∈ X →
        Nat.pair 1 (encode v) ∈ X) ∧ (Q X U t → v.length = len t.length →
          ¬ Nat.pair 0 (encode (t ++ [v])) ∈ X → Nat.pair 1 (encode v) ∈ X)) ∧
      Nat.pair 0 (encode s) ∈ X) ?_ fun X U _ ↦ by
      simp only [← h X U]
      exact exists_congr fun s ↦ and_congr
        (Set.ext_iff (a := row X 2) (b := {encode s})).symm Iff.rfl
  uarith [hQ, primrec_len, Primrec₂.natPair]

omit [TransitiveModel V] in
/-- The restrictions of the condition of a state to the nodes of its walk. -/
private theorem uar_walk : UAr W fun X C (_ : ℕ) ↦ ∃ s w : Seq, encode s ∈ row X 2 ∧
    s ∈ treeOf (row X 0) ∧ IsWalk (treeOf (row X 0)) (strings (row X 1)) s w ∧
      C = cut (row X 0) w := by
  have h1 : UAr W fun X _ (v : Str) ↦ v ∈ plus (strings (row X 1)) := by
    simp only [plus, strings, row, Set.mem_ofPred_eq]
    uarith [Primrec₂.natPair]
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Str → Prop, UAr W Q ∧
    ∀ X U s, s ∈ plus (strings (row X 1)) ↔ Q X U s := ⟨_, h1, fun _ _ _ ↦ Iff.rfl⟩
  have h2 : UAr W fun X _ (p : Seq × Seq) ↦ IsWalk (treeOf (row X 0)) (strings (row X 1))
      p.1 p.2 := by
    refine UAr.of_iff (R := fun X U (p : Seq × Seq) ↦ p.1 <+: p.2 ∧ ∀ (r : Seq) (v : Str),
      p.1 <+: r → r ++ [v] <+: p.2 → Nat.pair 0 (encode (r ++ [v])) ∈ X ∧ Q X U v ∧
        ∀ w : Str, encode w < encode v → ¬ (Nat.pair 0 (encode (r ++ [w])) ∈ X ∧ Q X U w)) ?_
      fun X U p ↦ by
        simp only [← h X U]
        rfl
    uarith [hQ, Primrec₂.natPair]
  obtain ⟨O, hO, hOw⟩ : ∃ O : Set ℕ → Set ℕ → Seq × Seq → Prop, UAr W O ∧ ∀ X U s w,
    IsWalk (treeOf (row X 0)) (strings (row X 1)) s w ↔ O X U (s, w) :=
      ⟨_, h2, fun _ _ _ _ ↦ Iff.rfl⟩
  refine UAr.of_iff (R := fun X C (_ : ℕ) ↦ ∃ s w : Seq, Nat.pair 2 (encode s) ∈ X ∧
    Nat.pair 0 (encode s) ∈ X ∧ O X C (s, w) ∧ ∀ n : ℕ, n ∈ C ↔ ∃ t : Seq,
      (Nat.pair 0 (encode t) ∈ X ∧ (t <+: w ∨ w <+: t)) ∧ encode t = n) ?_ fun X C _ ↦ by
      simp only [← hOw X C]
      exact exists₂_congr fun s w ↦ and_congr Iff.rfl (and_congr Iff.rfl (and_congr Iff.rfl
        (Set.ext_iff (a := C) (b := cut (row X 0) w)).symm))
  uarith [hO, Primrec₂.natPair]

/-- **The codes of states form a set.** -/
theorem exists_stateSet (hP : IsCodes V W x Z P) (hPW : P ∈ W) (hDW : D ∈ W)
    {A : ZFSet.{u}} (hAW : A ∈ W) (hA : ∀ F e m a, Dc F e m a ↔ ZFSet.pair (natSet F)
      (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A) (hDω : ∀ B ∈ D, B ⊆ ZFSet.omega)
    (c : ℕ) : ∃ Q ∈ W, (∀ q ∈ Q, q ⊆ ZFSet.omega) ∧
      ∀ X, natSet X ∈ Q ↔ X ∈ reals W ∧ ∃ s, CodesState V P Dc D c X s := by
  have hAr := arithClosed_reals (V := W)
  have hω := omega_mem (M := W)
  have hPω := powersetIn_mem hω
  have hVω : powersetIn V ZFSet.omega ∈ W := hP.sub (powersetIn_mem omega_mem)
  have h0 := zfNat_mem (M := W) 0
  have h1 := zfNat_mem (M := W) 1
  have hc := zfNat_mem (M := W) c
  obtain ⟨K, hK, hKr⟩ := exists_row_rel W
  obtain ⟨S, hS, hSe⟩ := uar_state.{u}.definable (V := W)
  obtain ⟨C, hC, hCe⟩ := uar_walk.{u}.definable (V := W)
  have hrow (w : ZFSet.{u}) : w ∈ powersetIn W ZFSet.omega ↔ ∃ X ∈ reals W, w = natSet X := by
    rw [mem_powersetIn hω]
    constructor
    · rintro ⟨hw, h⟩
      obtain ⟨X, rfl⟩ := exists_natSet h
      exact ⟨X, hw, rfl⟩
    · rintro ⟨X, hX, rfl⟩
      exact ⟨hX, natSet_subset _⟩
  let R (w : ZFSet.{u}) : Prop := (∃ p ∈ P, K w p (zfNat 0)) ∧
    (∃ e ∈ powersetIn V ZFSet.omega, K w e (zfNat 1)) ∧ S w w ∧ ∃ B ∈ D, ∀ m ∈ ZFSet.omega, m ∈ B →
      ∃ q ∈ powersetIn W ZFSet.omega, C w q ∧
        ZFSet.pair q (ZFSet.pair (ZFSet.pair (zfNat 0) m) (zfNat c)) ∈ A
  refine ⟨ZFSet.sep R (powersetIn W ZFSet.omega), sep_mem_of_definable (by
    unfold R
    zfdef [hK, hS, hC]) hPω, fun q hq ↦ ((mem_powersetIn hω).mp (ZFSet.mem_sep.mp hq).1).2,
      fun X ↦ ?_⟩
  rw [ZFSet.mem_sep, mem_powersetIn hω, and_iff_left (natSet_subset _)]
  refine and_congr_right fun hX ↦ ?_
  have hX : X ∈ reals W := hX
  have hr (n : ℕ) := row_mem hAr hX n
  have e1 : (∃ p ∈ P, K (natSet X) p (zfNat 0)) ↔ natSet (row X 0) ∈ P := by
    constructor
    · rintro ⟨p, hp, h⟩
      obtain ⟨F, rfl⟩ := exists_natSet (hP.omega p hp)
      exact (hKr X hX F (trans hPW hp) 0).mp h ▸ hp
    · exact fun h ↦ ⟨_, h, (hKr X hX _ (hr 0) 0).mpr rfl⟩
  have e2 : (∃ p ∈ powersetIn V ZFSet.omega, K (natSet X) p (zfNat 1)) ↔ row X 1 ∈ reals V := by
    constructor
    · rintro ⟨p, hp, h⟩
      obtain ⟨hpV, hp⟩ := (mem_powersetIn omega_mem).mp hp
      obtain ⟨F, rfl⟩ := exists_natSet hp
      exact (hKr X hX F (hP.sub hpV) 1).mp h ▸ hpV
    · exact fun h ↦ ⟨_, (mem_powersetIn omega_mem).mpr ⟨h, natSet_subset _⟩,
        (hKr X hX _ (hr 1) 1).mpr rfl⟩
  simp only [R, e1, e2, hSe X X hX hX]
  constructor
  · rintro ⟨hP0, hV1, ⟨hw, s, hs, hsw, hst⟩, B, hB, h⟩
    obtain ⟨B, rfl⟩ := exists_natSet (hDω B hB)
    refine ⟨s, hs, hP0, hV1, hw, hsw, hst, B, hB, fun m hm ↦ ?_⟩
    obtain ⟨q, hq, h2, h3⟩ := h _ (zfNat_mem_omega m) (zfNat_mem_natSet.mpr hm)
    obtain ⟨q, hqW, rfl⟩ := (hrow q).mp hq
    obtain ⟨s', w, hs', -, hw', rfl⟩ := (hCe X q hX hqW).mp h2
    rw [hs, Set.mem_singleton_iff] at hs'
    obtain rfl := encode_injective hs'
    exact ⟨hst, w, hw', (hA _ _ _ _).mpr h3⟩
  · rintro ⟨s, hs, h⟩
    obtain ⟨B, hB, hBv⟩ := h.good
    refine ⟨h.mem, h.light, ⟨h.small, s, hs, h.within, h.node⟩, _, hB, fun m hm hmB ↦ ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨-, w, hw, h2⟩ := hBv m (zfNat_mem_natSet.mp hmB)
    have hcW : cut (row X 0) w ∈ reals W := trans hPW (hP.cut_mem h.mem (hw.mem h.node))
    exact ⟨_, (hrow _).mpr ⟨_, hcW, rfl⟩, (hCe X _ hX hcW).mpr
      ⟨s, w, by rw [hs]; rfl, h.node, hw, rfl⟩, (hA _ _ _ _).mp h2⟩

/-- The relation used for the choice of states. The rows of the parameter `H` give a condition and a
node. -/
private theorem par_choice : PAr.{u} fun H X (n : ℕ) ↦ ∃ s : Seq, encode s ∈ row X 2 ∧
    (∀ m : ℕ, m ∈ row X 0 → Nat.pair n (Nat.pair 0 m) ∈ H) ∧
    (∃ t : Seq, Nat.pair n (Nat.pair 1 (encode t)) ∈ H ∧ t <+: s) ∧
    Le (tail (plus (strings (row X 1))) s.length) n := by
  have h1 : PAr.{u} fun _ X (p : Seq × Str) ↦
      p.2 ∈ tail (plus (strings (row X 1))) p.1.length := by
    simp only [tail, plus, strings, row, Set.mem_ofPred_eq]
    parith [Primrec₂.natPair]
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Seq × ℕ → Prop, PAr.{u} Q ∧ ∀ H X s n,
    Le (tail (plus (strings (row X 1))) s.length) n ↔ Q H X (s, n) :=
      ⟨_, par_le (F := fun _ X (s : Seq) ↦ tail (plus (strings (row X 1))) s.length) h1,
        fun _ _ _ _ ↦ Iff.rfl⟩
  refine PAr.of_iff (R := fun H X (n : ℕ) ↦ ∃ s : Seq, Nat.pair 2 (encode s) ∈ X ∧
    (∀ m : ℕ, Nat.pair 0 m ∈ X → Nat.pair n (Nat.pair 0 m) ∈ H) ∧
    (∃ t : Seq, Nat.pair n (Nat.pair 1 (encode t)) ∈ H ∧ t <+: s) ∧ Q H X (s, n)) ?_
    fun H X n ↦ by
      simp only [← h H X]
      rfl
  parith [hQ, Primrec₂.natPair]

/-- **Sequences of states in a submodel** below a sequence of conditions and nodes. -/
theorem exists_states (hm : ArithModel W θ N) (hP : IsCodes V W x Z P) (hD : DecidesName P Dc)
    {Q : ZFSet.{u}} (hQN : Q ∈ N) (hQω : ∀ q ∈ Q, q ⊆ ZFSet.omega)
    (hQ : ∀ X, natSet X ∈ Q ↔ X ∈ reals W ∧ ∃ s, CodesState V P Dc D c X s) {R : ℕ → Set ℕ}
    (hR : Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ R p.1) (hRP : ∀ n, natSet (R n) ∈ P) (hPW : P ∈ W)
    (hRd : ∀ n, StatesBelow V P Dc D c (R n)) {t : ℕ → Seq}
    (ht : Ar (reals N) fun p : ℕ × Seq ↦ t p.1 = p.2) (htR : ∀ n, t n ∈ treeOf (R n)) :
    ∃ X ∈ reals N, ∃ s : ℕ → Seq, (Ar (reals N) fun p : ℕ × Seq ↦ s p.1 = p.2) ∧ ∀ n,
      natSet (row X n) ∈ Q ∧ CodesState V P Dc D c (row X n) (s n) ∧
      row (row X n) 0 ⊆ cut (R n) (t n) ∧ t n <+: s n ∧
      weight (tail (plus (strings (row (row X n) 1))) (s n).length) ≤ 2⁻¹ ^ n := by
  have hA := hm.arithClosed
  have hAW := arithClosed_reals (V := W)
  have h1 := ar_cut hA hR
  obtain ⟨T, hT, hTt⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals N) Q ∧ ∀ i s, t i = s ↔ Q (i, s) :=
    ⟨_, ht, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨C, hC, hCc⟩ : ∃ Q : (ℕ × Seq) × ℕ → Prop, Ar (reals N) Q ∧ ∀ i s m,
    m ∈ cut (R i) s ↔ Q ((i, s), m) := ⟨_, h1, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨H, hH, hHr⟩ := exists_row_eq hA (F := fun n ↦ {q | (∃ m ∈ cut (R n) (t n),
    Nat.pair 0 m = q) ∨ Nat.pair 1 (encode (t n)) = q}) (by
      have : Ar (reals N) fun p : ℕ × ℕ ↦ ∃ s : Seq, T (p.1, s) ∧
          ((∃ m : ℕ, C ((p.1, s), m) ∧ Nat.pair 0 m = p.2) ∨ Nat.pair 1 (encode s) = p.2) := by
        arith hA [hT, hC, Primrec₂.natPair]
      refine this.of_iff fun p ↦ ?_
      simp only [← hTt, ← hCc, exists_eq_left']
      rfl)
  have hH0 (n m : ℕ) : Nat.pair n (Nat.pair 0 m) ∈ H ↔ m ∈ cut (R n) (t n) := by
    have h2 : Nat.pair n (Nat.pair 0 m) ∈ H ↔ Nat.pair 0 m ∈ row H n := Iff.rfl
    rw [h2, hHr]
    simp [Nat.pair_eq_pair]
  have hH1 (n : ℕ) (r : Seq) : Nat.pair n (Nat.pair 1 (encode r)) ∈ H ↔ r = t n := by
    have h2 : Nat.pair n (Nat.pair 1 (encode r)) ∈ H ↔ Nat.pair 1 (encode r) ∈ row H n := Iff.rfl
    rw [h2, hHr]
    simp [Nat.pair_eq_pair, eq_comm]
  obtain ⟨K, hK, hKe⟩ := par_choice.{u}.bdef hm hH
  obtain ⟨X, hX, hXQ⟩ := exists_real_choice hm hQN hQω hK fun n ↦ by
    obtain ⟨F, hF, E, s, h⟩ := hRd n _ (fun _ hx ↦ cut_subset _ _ hx) (hP.cut_mem (hRP n) (htR n))
    have hc := ((hP.mem F).mp h.mem).2.2
    obtain ⟨l, hl⟩ := exists_tail_le (weight_plus h.small) n
    obtain ⟨w, hw, hsw, hwl⟩ := hc.exists_walk h.within h.node le_rfl
      (m := s.length + l + (t n).length) (by omega)
    have hg := h.later hP hD hsw
    have htw : t n <+: w := by
      have h2 : w ∈ restrict (treeOf (R n)) (t n) := treeOf_cut (R n) (t n) ▸ hF hw
      exact le_of_mem_restrict h2 (by omega)
    let X : Set ℕ := {q | (∃ m ∈ F, Nat.pair 0 m = q) ∨ (∃ m ∈ E, Nat.pair 1 m = q) ∨
      Nat.pair 2 (encode w) = q}
    have hX0 : row X 0 = F := by
      ext m
      simp [X, row, Nat.pair_eq_pair]
    have hX1 : row X 1 = E := by
      ext m
      simp [X, row, Nat.pair_eq_pair]
    have hX2 : row X 2 = {encode w} := by
      ext m
      simp [X, row, Nat.pair_eq_pair, eq_comm]
    have hXW : X ∈ reals W := by
      have h2 := ar_mem (𝒩 := reals W) (trans hPW h.mem)
      have h3 := ar_mem (𝒩 := reals W) (hP.sub h.light)
      refine mem_of_ar ?_
      simp only [X, Set.mem_ofPred_eq]
      arith hAW [h2, h3, Primrec₂.natPair]
    refine ⟨natSet X, (hQ X).mpr ⟨hXW, w, hX2, by rwa [hX0, hX1]⟩, (hKe n X).mpr
      ⟨w, by rw [hX2]; rfl, fun m hm ↦ (hH0 n m).mpr (hF (hX0 ▸ hm)), ⟨_, (hH1 n _).mpr rfl, htw⟩,
        le_iff.mpr ((weight_mono fun v hv ↦ ?_).trans hl)⟩⟩
    rw [hX1] at hv
    exact ⟨hv.1, le_trans (by omega) hv.2⟩
  have hs (n : ℕ) := ((hQ _).mp (hXQ n).1).2
  have hXr := ar_row hA hX
  obtain ⟨O, hO, hOr⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ i m, m ∈ row X i ↔ Q (i, m) :=
    ⟨_, hXr, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨s, hsA, hsX⟩ := exists_fun hA (R := fun n (s : Seq) ↦ Nat.pair 2 (encode s) ∈ row X n)
    (by
      simp only [hOr]
      arith hA [hO, Primrec₂.natPair]) fun n ↦ by
      obtain ⟨s, h2, -⟩ := hs n
      have h3 : encode s ∈ row (row X n) 2 := by rw [h2]; rfl
      exact ⟨s, h3⟩
  refine ⟨X, hX, s, hsA, fun n ↦ ?_⟩
  obtain ⟨s', h2, h3⟩ := hs n
  have h4 {r : Seq} (hr : encode r ∈ row (row X n) 2) : r = s' := by
    rw [h2] at hr
    exact encode_injective hr
  obtain rfl := h4 (hsX n)
  obtain ⟨r, h5, h6, ⟨t', h7, h8⟩, h9⟩ := (hKe n _).mp (hXQ n).2
  obtain rfl := h4 h5
  obtain rfl := (hH1 n t').mp h7
  exact ⟨(hXQ n).1, ⟨h2, h3⟩, fun m hm ↦ (hH0 n m).mp (h6 m hm), h8, le_iff.mp h9⟩

end TopologyByExample.Forcing.RandomGuess
