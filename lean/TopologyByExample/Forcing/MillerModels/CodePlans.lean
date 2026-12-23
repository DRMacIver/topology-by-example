/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeGeneric
public import TopologyByExample.Forcing.MillerModels.CodeStates

/-!
# The next states of a fusion which interprets a name

Consider the forcing which codes a set, a name which is read continuously, and a state of a fusion
which interprets the name. Far along the walk of the state a long part of the name is decided as in
the interpretation. Above this place there is a big node of a stronger condition, and above each of
its successors there is a new state. All strings which are used belong to the light set which
catches the sequences of the submodel. The point is that the finitely many paths above the
successors of one big node have a small weight together.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {θ N P D Q : ZFSet.{u}}
  {κ : Type*} {x : κ → ℕ → Bool} {Z : Set κ} {S : Set Str} {z z' : ℕ → ℕ → Bool}
  {f e e' : ℕ → Prop} {b G₀ : Set ℕ} {Dc : Set ℕ → ℕ → ℕ → ℕ → Prop} {c₀ : ℕ}

/-! ### Paths above the successors of a node -/

/-- The terms of finitely many paths above the successors of a node have a small weight. -/
theorem weight_paths_le {j : ℕ} {L : Set Str} (hL : ∀ w ∈ L, w.length = len j) {g : Str → Seq}
    (hg : ∀ w ∈ L, ∀ (m : ℕ) (v : Str), (g w)[m]? = some v → v.length = len m) :
    weight {v | ∃ w ∈ L, ∃ m : ℕ, j + 1 ≤ m ∧ (g w)[m]? = some v} ≤ 2⁻¹ ^ j := by
  have h1 : {v | ∃ w ∈ L, ∃ m : ℕ, j + 1 ≤ m ∧ (g w)[m]? = some v} ⊆
      ⋃ k, ⋃ w, {v | w ∈ L ∧ (g w)[k + (j + 1)]? = some v} := by
    rintro v ⟨w, hw, m, hm, hv⟩
    refine Set.mem_iUnion.mpr ⟨m - (j + 1), Set.mem_iUnion.mpr ⟨w, hw, ?_⟩⟩
    rwa [Nat.sub_add_cancel hm]
  refine (weight_mono h1).trans ((weight_iUnion_le _).trans ((tsum_le_tsum fun k ↦ ?_).trans
    (tsum_pow_add j).le))
  have h2 : len j + (k + (j + 1)) ≤ len (k + (j + 1)) := by
    unfold len
    nlinarith
  have h3 (w : Str) : weight {v | w ∈ L ∧ (g w)[k + (j + 1)]? = some v} ≤
      Set.indicator {s : Str | s.length = len j} (fun s ↦ (2⁻¹ : ℝ≥0∞) ^ s.length) w *
        2⁻¹ ^ (k + (j + 1)) := by
    by_cases hv : ∃ v, w ∈ L ∧ (g w)[k + (j + 1)]? = some v
    · obtain ⟨v, hw, hv⟩ := hv
      have h4 : {v | w ∈ L ∧ (g w)[k + (j + 1)]? = some v} ⊆ {v} := fun v' hv' ↦ by
        have h5 := hv'.2
        rw [hv] at h5
        exact (Option.some.inj h5).symm
      rw [Set.indicator_of_mem (show w ∈ {s : Str | s.length = len j} from hL w hw), hL w hw,
        ← pow_add]
      refine (weight_mono h4).trans ?_
      rw [weight_singleton, hg w hw _ v hv]
      exact pow_le_pow_of_le_one zero_le (by simp) h2
    · have h4 : {v | w ∈ L ∧ (g w)[k + (j + 1)]? = some v} ⊆ ∅ := fun v h ↦ hv ⟨v, h⟩
      refine (weight_mono h4).trans ?_
      simp [weight]
  refine (weight_iUnion_le _).trans ((tsum_le_tsum h3).trans (le_of_eq ?_))
  rw [ENNReal.tsum_mul_right]
  have h4 : ∑' w : Str, Set.indicator {s : Str | s.length = len j}
      (fun s ↦ (2⁻¹ : ℝ≥0∞) ^ s.length) w = 1 := weight_level (len j)
  rw [h4, one_mul]

/-- Finite unions of arithmetical sets are arithmetical. -/
theorem ar_exists_finite {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {α κ : Type*} [Primcodable α]
    {L : Set κ} (hL : L.Finite) {R : κ → α → Prop} (hR : ∀ l ∈ L, Ar 𝒩 (R l)) :
    Ar 𝒩 fun a ↦ ∃ l ∈ L, R l a := by
  have h1 := ar_forall_finite h𝒩 hL (P := fun l a ↦ ¬ R l a) fun l hl ↦ (hR l hl).not h𝒩
  exact (h1.not h𝒩).of_iff fun a ↦ by simp

/-- The members of finitely many light sets with a weight given by their number. -/
theorem weight_tails_le {i : ℕ} {L : Set Str} {B : ℕ → Set Str}
    (hB : ∀ n, weight (B n) ≤ 2⁻¹ ^ n) :
    weight {v | ∃ w ∈ L, v ∈ B (Nat.pair (i + 1) (encode w))} ≤ 2⁻¹ ^ i := by
  have h1 : {v | ∃ w ∈ L, v ∈ B (Nat.pair (i + 1) (encode w))} ⊆
      ⋃ k, B (Nat.pair (i + 1) k) := by
    rintro v ⟨w, -, hv⟩
    exact Set.mem_iUnion.mpr ⟨_, hv⟩
  refine (weight_mono h1).trans ((weight_iUnion_le _).trans ((tsum_le_tsum fun k ↦ ?_).trans
    (tsum_pow_add i).le))
  refine (hB _).trans (pow_le_pow_of_le_one zero_le (by simp) ?_)
  have := Nat.add_le_pair (i + 1) k
  omega

/-- The strings in a coded set, with the least missing strings, are arithmetical. -/
theorem ar_plus_strings {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {E : Set ℕ} (hE : E ∈ 𝒩) :
    Ar 𝒩 fun v : Str ↦ v ∈ plus (strings E) := by
  have h1 : Ar 𝒩 fun n : ℕ ↦ n ∈ E := by simpa [Ar] using hE
  have h2 : Ar 𝒩 fun v : Str ↦ v ∈ strings E :=
    h1.comp h𝒩 (f := fun v : Str ↦ encode v) Primrec.encode
  have h3 : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ plus (strings E) :=
    ar_plus h𝒩 (E := fun _ : ℕ ↦ strings E) (h2.comp h𝒩 .snd)
  exact h3.comp h𝒩 (f := fun v ↦ (0, v)) (Primrec.pair (.const 0) .id)

/-! ### The next states -/

/-- The terms of `s` from the length of `r` on belong to `S`, and they are not initial segments of
the first `k` points of the sequence `z`. -/
def TermsIn (S : Set Str) (z : ℕ → ℕ → Bool) (f : ℕ → Prop) (k n : ℕ) (s : Seq) : Prop :=
  ∀ (m : ℕ) (v : Str), n ≤ m → s[m]? = some v → v ∈ S ∧ ∀ j < k, f j → ¬ v = lab (z j) m

/-- The data for the fusion: a name in the submodel which is read continuously by the condition
`G₀`, and the set `Q` of the codes of states. -/
structure ReadSetting (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (N P D Q : ZFSet.{u}) (Dc : Set ℕ → ℕ → ℕ → ℕ → Prop) (c₀ : ℕ) (G₀ : Set ℕ)
    (z' : ℕ → ℕ → Bool) (e' : ℕ → Prop) : Prop where
  name : DecidesName P Dc
  table : TabledIn N Dc
  states_mem : Q ∈ N
  states_sub : ∀ q ∈ Q, q ⊆ ZFSet.omega
  states : ∀ X, natSet X ∈ Q ↔ X ∈ reals W ∧ ∃ s, CodesState V P Dc D c₀ X s
  reads : ReadsC Dc G₀ 1
  below : StatesBelow V P Dc D c₀ G₀
  avoid : ∀ k, e' k → ∃ K : ZFSet.{u} → ZFSet.{u} → Prop, BDef N (fun ρ ↦ K (ρ 0) (ρ 1)) ∧
    ∀ F, natSet F ∈ P → (∀ i : ℕ, K (zfNat i) (natSet F) ↔
      ∃ m, treeOf F ⊆ RandomGuess.avoid (treeOf F) (z' k) m) ∧
      ∃ F' ⊆ F, natSet F' ∈ P ∧ ∃ m, treeOf F' ⊆ RandomGuess.avoid (treeOf F') (z' k) m

/-- The state with the numbers `i`, `c`, `a` and the node `s` is coded by a member of `Q`. -/
structure CodedState (V : Set ZFSet.{u}) (P D Q : ZFSet.{u}) (Dc : Set ℕ → ℕ → ℕ → ℕ → Prop)
    (c₀ : ℕ) (b : Set ℕ) (i : ℕ) (s : CodeState) : Prop where
  mem : natSet (row b i) ∈ Q
  codes : CodesState V P Dc D c₀ (row b i) s.2.2
  cond : row b s.1 = row (row b i) 0
  light : row b s.2.1 = row (row b i) 1

variable (hm : ArithModel W θ N) (hP : IsCodes V W x Z P) (hPN : P ∈ N)
  (hVN : powersetIn V ZFSet.omega ∈ N) (h : Lists V W N P x Z S z z' f e e' b)
  (hs : ReadSetting V W N P D Q Dc c₀ G₀ z' e')

include hm hP hPN hVN h hs

omit hVN in
/-- Nodes along the walk of a state such that longer and longer parts of the name are decided. -/
theorem ReadSetting.exists_walk {k : ℕ} {s : CodeState} (hc : CodeCarries V P S z f b k s)
    (hG : row b s.1 ⊆ G₀) : ∃ t : ℕ → Seq, (Ar (reals N) fun p : ℕ × Seq ↦ t p.1 = p.2) ∧ ∀ i,
      IsWalk (treeOf (row b s.1)) (strings (row b s.2.1)) s.2.2 (t i) ∧ i ≤ (t i).length ∧
        ∀ m < i, ∃ a, Dc (cut (row b s.1) (t i)) 0 m a := by
  have hA := hm.arithClosed
  have hcG := ((hP.mem _).mp hc.mem).2.2
  have hG' := (h.rows _).mpr ⟨s.1, rfl⟩
  have hE := (h.rows _).mpr ⟨s.2.1, rfl⟩
  have hr := hs.reads.mono hP hs.name hc.mem hG
  have hconst {G : Set ℕ} (hG : G ∈ reals N) : ∃ F ∈ reals N, ∀ i, row F i = G := by
    have h1 : Ar (reals N) fun n : ℕ ↦ n ∈ G := by simpa [Ar] using hG
    exact exists_row_eq hA (F := fun _ ↦ G) (h1.comp hA (f := fun p : ℕ × ℕ ↦ p.2) .snd)
  obtain ⟨F, hF, hFr⟩ := hconst hG'
  obtain ⟨E, hE', hEr⟩ := hconst hE
  have hw := ar_walk hA (T := fun i : ℕ ↦ treeOf (row F i)) (E := fun i : ℕ ↦ strings (row E i))
    (ar_treeOf hA hF) (ar_strings hA hE')
  have hd := ar_cut_decided hm hP hPN hs.table hF fun i ↦ hFr i ▸ hc.mem
  simp only [hFr, hEr] at hw hd
  obtain ⟨O, hO, hOw⟩ : ∃ Q : ℕ × Seq × Seq → Prop, Ar (reals N) Q ∧ ∀ i r t,
    IsWalk (treeOf (row b s.1)) (strings (row b s.2.1)) r t ↔ Q (i, r, t) :=
      ⟨_, hw, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨C, hC, hCc⟩ : ∃ Q : (ℕ × Seq) × ℕ × ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ i w e m a,
    (w ∈ treeOf (row b s.1) ∧ Dc (cut (row b s.1) w) e m a) ↔ Q ((i, w), e, m, a) :=
      ⟨_, hd, fun _ _ _ _ _ ↦ Iff.rfl⟩
  have hR : Ar (reals N) fun p : ℕ × Seq ↦ O (0, s.2.2, p.2) ∧ p.1 ≤ p.2.length ∧
      ∀ m : ℕ, m < p.1 → ∃ a : ℕ, C ((0, p.2), 0, m, a) := by arith hA [hO, hC]
  obtain ⟨t, ht, htR⟩ := exists_fun hA (R := fun i t ↦ IsWalk (treeOf (row b s.1))
    (strings (row b s.2.1)) s.2.2 t ∧ i ≤ t.length ∧ ∀ m : ℕ, m < i → ∃ a : ℕ,
      t ∈ treeOf (row b s.1) ∧ Dc (cut (row b s.1) t) 0 m a) (hR.of_iff fun p ↦ by
      simp only [← hOw, ← hCc]) fun i ↦ by
    have h1 : ∃ n : ℕ, ∀ m < i, ∀ t ∈ treeOf (row b s.1), n ≤ t.length →
        ∃ a, Dc (cut (row b s.1) t) 0 m a := by
      clear hR
      induction i with
      | zero => exact ⟨0, fun m hm ↦ absurd hm (Nat.not_lt_zero m)⟩
      | succ i ih =>
        obtain ⟨n, hn⟩ := ih
        obtain ⟨n', hn'⟩ := hr 0 one_pos i
        refine ⟨max n n', fun m hm t ht hl ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hm with hm | rfl
        · exact hn m hm t ht (le_trans (le_max_left ..) hl)
        · exact hn' t ht (le_trans (le_max_right ..) hl)
    obtain ⟨n, hn⟩ := h1
    obtain ⟨t, ht, h1, h2⟩ := hcG.exists_walk hc.within hc.node le_rfl
      (m := s.2.2.length + i + n) (by omega)
    exact ⟨t, h1, by omega, fun m hm ↦ (hn m hm t ht (by omega)).imp fun _ ha ↦ ⟨ht, ha⟩⟩
  exact ⟨t, ht, fun i ↦ ⟨(htR i).1, (htR i).2.1, fun m hm ↦
    ((htR i).2.2 m hm).imp fun _ ha ↦ ha.2⟩⟩

omit hPN hVN h in
/-- The requirement at time `k`: the condition avoids the point with number `k`. -/
theorem ReadSetting.exists_requirement {k : ℕ} {G : Set ℕ} (hG : natSet G ∈ P) {t : ℕ → Seq}
    (htG : ∀ i, t i ∈ treeOf G) : ∃ K : ZFSet.{u} → ZFSet.{u} → Prop,
      BDef N (fun ρ ↦ K (ρ 0) (ρ 1)) ∧ (∀ i : ℕ, ∃ F, natSet F ∈ P ∧
        treeOf F ⊆ restrict (treeOf G) (t i) ∧ K (zfNat i) (natSet F)) ∧
      ∀ (i : ℕ) F, natSet F ∈ P → K (zfNat i) (natSet F) → e' k →
        ∃ m, treeOf F ⊆ RandomGuess.avoid (treeOf F) (z' k) m := by
  have hne := hm.nonempty
  by_cases hk : e' k
  · obtain ⟨K, hK, hKa⟩ := hs.avoid k hk
    refine ⟨K, hK, fun i ↦ ?_, fun i F hF h1 _ ↦ ((hKa F hF).1 i).mp h1⟩
    obtain ⟨F', hF, hF', h1⟩ := (hKa _ (hP.cut_mem hG (htG i))).2
    exact ⟨F', hF', fun r hr ↦ treeOf_cut G (t i) ▸ hF hr, ((hKa F' hF').1 i).mpr h1⟩
  · exact ⟨fun i _ ↦ i = i, by bdef hne, fun i ↦ hP.dense_restrict hG
      (K := fun _ ↦ _) (fun p hp ↦ ⟨p, hp, fun _ h ↦ h, rfl⟩) (htG i),
      fun _ _ _ _ h1 ↦ (hk h1).elim⟩

/-- **The next states.** Above the node of a state there is a big node `u` of a stronger condition
which decides a long part of the name as in the interpretation of the state, and above each
successor of `u` there is a state. -/
theorem ReadSetting.exists_next {k : ℕ} {s : CodeState} (hc : CodeCarries V P S z f b k s)
    (hG : row b s.1 ⊆ G₀) (q : ℕ) : ∃ l ≥ q, ∃ (c : ℕ) (u : Seq) (g : Str → ℕ × CodeState),
      natSet (row b c) ∈ P ∧ row b c ⊆ row b s.1 ∧ s.2.2 <+: u ∧ Big (treeOf (row b c)) u ∧
      TermsIn S z f k s.2.2.length u ∧
      (∀ v : Str, v.length = len u.length → u ++ [v] ∉ treeOf (row b c) →
        v ∈ S ∧ ∀ j < k, f j → ¬ v = lab (z j) u.length) ∧
      (∀ j < k, e j → u ++ [lab (z' j) u.length] ∈ treeOf (row b c)) ∧
      (e' k → ∃ m, treeOf (row b c) ⊆ RandomGuess.avoid (treeOf (row b c)) (z' k) m) ∧
      (∀ m < l, ∃ a, Dc (row b c) 0 m a ∧
        WalkVal Dc (row b s.1) (row b s.2.1) s.2.2 0 m a) ∧
      ∀ w, u ++ [w] ∈ treeOf (row b c) → CodedState V P D Q Dc c₀ b (g w).1 (g w).2 ∧
        CodeCarries V P S z f b (k + 1) (g w).2 ∧ row b (g w).2.1 ⊆ row b c ∧
        u ++ [w] <+: (g w).2.2.2 ∧ TermsIn S z f (k + 1) (u.length + 1) (g w).2.2.2 := by
  classical
  have hA := hm.arithClosed
  have hAV := arithClosed_reals (V := V)
  have hPW : P ∈ W := hm.model.trans hPN
  have hG' := (h.rows _).mpr ⟨s.1, rfl⟩
  obtain ⟨t, ht, htR⟩ := hs.exists_walk hm hP hPN h hc hG
  have htG (i : ℕ) : t i ∈ treeOf (row b s.1) := (htR i).1.mem hc.node
  obtain ⟨L, hL, hLY, hLN, hLe⟩ := h.exists_finite k
  obtain ⟨K, hK, hKd, hKa⟩ := hs.exists_requirement hm hP (k := k) hc.mem htG
  obtain ⟨F, hF, E, hE, u, hu, hst⟩ := exists_steps hm hP hPN hVN hK (G := fun _ ↦ row b s.1) (by
    have h0 : Ar (reals N) fun n : ℕ ↦ n ∈ row b s.1 := by simpa [Ar] using hG'
    exact h0.comp hA (f := fun p : ℕ × ℕ ↦ p.2) .snd) ht hKd hL hLN hLY
  have hFt := ar_treeOf hA hF
  have hFr := ar_row hA hF
  obtain ⟨T, hT, hTt⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals N) Q ∧ ∀ i s,
    s ∈ treeOf (row F i) ↔ Q (i, s) := ⟨_, hFt, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨O, hO, hOu⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals N) Q ∧ ∀ i s, u i = s ↔ Q (i, s) :=
    ⟨_, hu, fun _ _ ↦ Iff.rfl⟩
  -- the nodes above the successors of the big nodes
  obtain ⟨t', ht', htT⟩ := exists_fun hA (R := fun (n : ℕ) (r : Seq) ↦
      r ∈ treeOf (row F n.unpair.1) ∧
      ∀ w : Str, encode w = n.unpair.2 → u n.unpair.1 ++ [w] ∈ treeOf (row F n.unpair.1) →
        r = u n.unpair.1 ++ [w]) (by
      have : Ar (reals N) fun p : ℕ × Seq ↦ T (p.1.unpair.1, p.2) ∧ ∀ (w : Str) (r : Seq),
          O (p.1.unpair.1, r) → encode w = p.1.unpair.2 → T (p.1.unpair.1, r ++ [w]) →
            p.2 = r ++ [w] := by arith hA [hT, hO, Primrec.unpair]
      refine this.of_iff fun ⟨n, r⟩ ↦ ?_
      simp only [← hTt, ← hOu, forall_eq']) fun n ↦ by
    by_cases hn : ∃ w : Str, encode w = n.unpair.2 ∧
        u n.unpair.1 ++ [w] ∈ treeOf (row F n.unpair.1)
    · obtain ⟨w, h1, h2⟩ := hn
      exact ⟨_, h2, fun w' h3 _ ↦ by rw [encode_injective (h1.trans h3.symm)]⟩
    · exact ⟨_, hst.node _, fun w h1 h2 ↦ (hn ⟨w, h1, h2⟩).elim⟩
  obtain ⟨X, hX, s', hs', hXs⟩ := exists_states (R := fun n ↦ row F n.unpair.1) hm hP hs.name
    hs.states_mem hs.states_sub hs.states (hFr.comp hA (f := fun p : ℕ × ℕ ↦ (p.1.unpair.1, p.2))
      (by arith hA [Primrec.unpair])) (fun n ↦ hst.mem _) hPW
    (fun n F' hF' ↦ hs.below F' (hF'.trans ((hst.le _).trans hG))) ht' fun n ↦ (htT n).1
  have hnode {i : ℕ} {w : Str} (hw : u i ++ [w] ∈ treeOf (row F i)) :
      t' (Nat.pair i (encode w)) = u i ++ [w] := by
    have h1 := (htT (Nat.pair i (encode w))).2 w
    rw [Nat.unpair_pair] at h1
    exact h1 rfl hw
  have hXF (i m : ℕ) : row (row X (Nat.pair i m)) 0 ⊆ row F i := by
    have h1 := (hXs (Nat.pair i m)).2.2.1.trans (cut_subset _ _)
    simpa using h1
  have hcF (i : ℕ) := ((hP.mem _).mp (hst.mem i)).2.2
  let J (i : ℕ) : Set Str := {w | u i ++ [w] ∈ treeOf (row F i)}
  have hJl {i : ℕ} {w : Str} (hw : w ∈ J i) : w.length = len (u i).length :=
    ((hcF i).tree _ w hw).2
  have hJ (i : ℕ) : (J i).Finite := (finite_length_lt (len (u i).length + 1)).subset fun w hw ↦ by
    have := hJl hw
    change w.length < _
    omega
  let B (n : ℕ) : Set Str := tail (plus (strings (row (row X n) 1))) (s' n).length
  let A₁ (i : ℕ) : Set Str := {v | ∃ w ∈ J i, ∃ m : ℕ, (u i).length + 1 ≤ m ∧
    (s' (Nat.pair i (encode w)))[m]? = some v}
  let A₂ (i : ℕ) : Set Str := {v | ∃ w ∈ J i, v ∈ B (Nat.pair i (encode w))}
  let A (i : ℕ) : Set Str := piece (t i) (u i) (strings (row E i)) ∪ (A₁ i ∪ A₂ i)
  have hsl {n : ℕ} {m : ℕ} {v : Str} (hv : (s' n)[m]? = some v) : v.length = len m := by
    have h1 := (hXs n).2.1.2
    exact ((hP.mem _).mp h1.mem).2.2.length_term h1.node hv
  have hul (i : ℕ) : i ≤ (u i).length := (htR i).2.1.trans (hst.above i).length_le
  have hwt (i : ℕ) : weight (A (i + 3)) ≤ 2⁻¹ ^ i := by
    have h1 : weight (piece (t (i + 3)) (u (i + 3)) (strings (row E (i + 3)))) ≤
      2⁻¹ ^ (i + 2) := hst.weight_piece hP (i := i + 2) (htR _).2.1
    have h2 : weight (A₁ (i + 3)) ≤ 2⁻¹ ^ (i + 3) :=
      (weight_paths_le (fun w hw ↦ hJl hw) fun w _ m v hv ↦ hsl hv).trans
        (pow_le_pow_of_le_one zero_le (by simp) (hul _))
    have h3 : weight (A₂ (i + 3)) ≤ 2⁻¹ ^ (i + 2) :=
      weight_tails_le (i := i + 2) fun n ↦ (hXs n).2.2.2.2
    refine (weight_union_le _ _).trans ((add_le_add h1 ((weight_union_le _ _).trans
      (add_le_add h2 h3))).trans ?_)
    have h4 : (2⁻¹ : ℝ≥0∞) ^ (i + 3) ≤ 2⁻¹ ^ (i + 2) :=
      pow_le_pow_of_le_one zero_le (by simp) (by omega)
    have h5 (n : ℕ) : (2⁻¹ : ℝ≥0∞) ^ (n + 1) + 2⁻¹ ^ (n + 1) = 2⁻¹ ^ n := by
      rw [← two_mul, pow_succ, mul_comm, mul_assoc, ENNReal.inv_mul_cancel (by simp) (by simp),
        mul_one]
    calc (2⁻¹ : ℝ≥0∞) ^ (i + 2) + (2⁻¹ ^ (i + 3) + 2⁻¹ ^ (i + 2))
        ≤ (2⁻¹ ^ (i + 2) + 2⁻¹ ^ (i + 2)) + (2⁻¹ ^ (i + 2) + 2⁻¹ ^ (i + 2)) :=
          add_le_add le_self_add (add_le_add_left h4 _)
      _ = 2⁻¹ ^ i := by rw [h5 (i + 1), h5 i]
  -- the sets are arithmetical
  have hAN : Ar (reals N) fun p : ℕ × Str ↦ p.2 ∈ A p.1 := by
    have h1 := ar_piece hA (E := fun i ↦ strings (row E i)) ht hu (ar_strings hA hE)
    have h2 := ar_row hA hX
    obtain ⟨R, hR, hRr⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ i m, m ∈ row X i ↔ Q (i, m) :=
      ⟨_, h2, fun _ _ ↦ Iff.rfl⟩
    have h3 := ar_plus hA (E := fun n ↦ strings (row (row X n) 1)) (by
      have : Ar (reals N) fun p : ℕ × Str ↦ R (p.1, Nat.pair 1 (encode p.2)) := by
        arith hA [hR, Primrec₂.natPair]
      refine this.of_iff fun p ↦ ?_
      rw [← hRr]
      rfl)
    obtain ⟨C, hC, hCp⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals N) Q ∧ ∀ n v,
      v ∈ plus (strings (row (row X n) 1)) ↔ Q (n, v) := ⟨_, h3, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨M, hM, hMs⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals N) Q ∧ ∀ i s, s' i = s ↔ Q (i, s) :=
      ⟨_, hs', fun _ _ ↦ Iff.rfl⟩
    obtain ⟨I, hI, hIp⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals N) Q ∧ ∀ i v,
      v ∈ piece (t i) (u i) (strings (row E i)) ↔ Q (i, v) := ⟨_, h1, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals N) fun p : ℕ × Str ↦ I p ∨
        (∃ r : Seq, O (p.1, r) ∧ ∃ w : Str, T (p.1, r ++ [w]) ∧ ∃ m : ℕ, r.length + 1 ≤ m ∧
          ∃ r' : Seq, M (Nat.pair p.1 (encode w), r') ∧ r'[m]? = some p.2) ∨
        (∃ r : Seq, O (p.1, r) ∧ ∃ w : Str, T (p.1, r ++ [w]) ∧ C (Nat.pair p.1 (encode w), p.2) ∧
          ∃ r' : Seq, M (Nat.pair p.1 (encode w), r') ∧ r'.length ≤ p.2.length) := by
      arith hA [hI, hO, hT, hM, hC, Primrec₂.natPair]
    refine this.of_iff fun ⟨i, v⟩ ↦ ?_
    simp only [← hIp, ← hOu, ← hTt, ← hCp, ← hMs, exists_eq_left']
    rfl
  have hAV' (i : ℕ) : Ar (reals V) fun v ↦ v ∈ A i := by
    have h1 : Ar (reals V) fun v : Str ↦ v ∈ piece (t i) (u i) (strings (row E i)) := by
      have h7 := ar_plus_strings hAV (hst.light i)
      simp only [piece, tail, Set.mem_union, Set.mem_ofPred_eq]
      arith hAV [h7]
    have h2 : Ar (reals V) fun v ↦ v ∈ A₁ i := ar_exists_finite hAV (hJ i) fun w _ ↦ by
      arith hAV
    have h3 : Ar (reals V) fun v ↦ v ∈ A₂ i := ar_exists_finite hAV (hJ i)
      (R := fun w v ↦ v ∈ plus (strings (row (row X (Nat.pair i (encode w))) 1)) ∧
        (s' (Nat.pair i (encode w))).length ≤ v.length) fun w _ ↦ by
      have h7 := ar_plus_strings hAV (hXs (Nat.pair i (encode w))).2.1.2.light
      arith hAV [h7]
    exact h1.or hAV (h2.or hAV h3)
  obtain ⟨i, hi, hAS, hAz⟩ := h.catches (fun i ↦ A (i + 3))
    (hAN.comp hA (f := fun p : ℕ × Str ↦ (p.1 + 3, p.2)) (by arith hA)) (fun i ↦ hAV' _) hwt q
    (k + 1)
  set l := i + 3 with hl
  clear_value l
  obtain ⟨c, hcb⟩ := (h.rows _).mp (row_mem hA hF l)
  have hXN (n m : ℕ) : row (row X n) m ∈ reals N := row_mem hA (row_mem hA hX n) m
  have hg (w : Str) : ∃ g : ℕ × CodeState, row b g.1 = row X (Nat.pair l (encode w)) ∧
      row b g.2.1 = row (row X (Nat.pair l (encode w))) 0 ∧
      row b g.2.2.1 = row (row X (Nat.pair l (encode w))) 1 ∧
      g.2.2.2 = s' (Nat.pair l (encode w)) := by
    obtain ⟨n₁, h1⟩ := (h.rows _).mp (row_mem hA hX (Nat.pair l (encode w)))
    obtain ⟨n₂, h2⟩ := (h.rows _).mp (hXN (Nat.pair l (encode w)) 0)
    obtain ⟨n₃, h3⟩ := (h.rows _).mp (hXN (Nat.pair l (encode w)) 1)
    exact ⟨(n₁, n₂, n₃, _), h1, h2, h3, rfl⟩
  choose g hg1 hg2 hg3 hg4 using hg
  have hcut : row F l ⊆ cut (row b s.1) (t l) := hP.subset (hst.mem l) fun r hr ↦ by
    rw [treeOf_cut]
    exact ⟨hst.le l hr, hst.stem l r hr⟩
  have hsu : s.2.2 <+: u l := (htR l).1.1.trans (hst.above l)
  have hpS {v : Str} (hv : v ∈ piece (t l) (u l) (strings (row E l))) (m : ℕ) :
      v ∈ S ∧ ∀ j < k, f j → ¬ v = lab (z j) m :=
    ⟨hAS (.inl hv), fun j hj hfj ↦ hAz j (by omega) hfj v (.inl hv) _⟩
  refine ⟨l, by omega, c, u l, g, hcb ▸ hst.mem l, hcb ▸ hst.le l, hsu, hcb ▸ hst.big l,
    fun n v hn hv ↦ ?_, fun v hv hn ↦ ?_, fun j hj hej ↦ ?_, fun hk ↦ hcb ▸ hKa l _ (hst.mem l)
      (hst.req l) hk, fun m hm ↦ ?_, fun w hw ↦ ?_⟩
  · have hvl := (hcF l).length_term (hst.node l) hv
    rcases Nat.lt_or_ge n (t l).length with h13 | h13
    · have h14 : (t l)[n]? = some v := by
        obtain ⟨r, hr⟩ := hst.above l
        rwa [← hr, List.getElem?_append_left h13] at hv
      have h15 := (htR l).1.term hn h14
      have h16 : s.2.2.length ≤ v.length := by
        rw [hvl]
        exact hn.trans (le_len n).le
      refine ⟨hc.sub v h15 h16, fun j hj hfj he ↦ hc.free v h15 h16 j hj hfj ?_⟩
      rw [hvl]
      exact he
    · exact hpS (.inl ⟨n, h13, hv⟩) n
  · rw [hcb] at hn
    exact hpS (.inr ⟨subset_plus _ ((hst.within l (u l) (hst.node l) le_rfl v).2 (hst.big l) hv
      hn), by
        rw [hv]
        exact (le_len _).le⟩) _
  · obtain ⟨r, hr, hrz⟩ := hLe j hj hej
    rw [hcb, ← hrz]
    exact hst.on l r hr _ (hst.node l) le_rfl (hst.big l)
  · obtain ⟨a, ha⟩ := (htR l).2.2 m hm
    exact ⟨a, hcb ▸ hs.name.down (hst.mem l) hcut ha, hc.node, _, (htR l).1, ha⟩
  · rw [hcb] at hw ⊢
    have hw' : w ∈ J l := hw
    obtain ⟨h1, h2, -, h4, -⟩ := hXs (Nat.pair l (encode w))
    rw [hnode hw] at h4
    have h5 := h2.2
    have hB {v : Str} (hv : v ∈ plus (strings (row b (g w).2.2.1)))
        (hvl : (g w).2.2.2.length ≤ v.length) : v ∈ A l := by
      rw [hg3] at hv
      rw [hg4] at hvl
      exact .inr (.inr ⟨w, hw', hv, hvl⟩)
    refine ⟨⟨hg1 w ▸ h1, by rw [hg1, hg4]; exact h2, by rw [hg1, hg2], by rw [hg1, hg3]⟩,
      ⟨hg2 w ▸ h5.mem, hg3 w ▸ h5.light, hg3 w ▸ h5.small, by rw [hg2, hg3, hg4]; exact h5.within,
        by rw [hg2, hg4]; exact h5.node, fun v hv hvl ↦ hAS (hB hv hvl),
        fun v hv hvl j hj hfj ↦ hAz j hj hfj v (hB hv hvl) _⟩, hg2 w ▸ hXF l _, hg4 w ▸ h4,
      fun m v hm hv ↦ ?_⟩
    rw [hg4] at hv
    have h6 : v ∈ A l := .inr (.inl ⟨w, hw', m, hm, hv⟩)
    exact ⟨hAS h6, fun j hj hfj ↦ hAz j hj hfj v h6 _⟩

/-- Below the condition `G₀` there is a state, if `G₀` belongs to the submodel. -/
theorem ReadSetting.exists_first (hG₀ : G₀ ∈ reals N) (hGP : natSet G₀ ∈ P) :
    ∃ g : ℕ × CodeState, CodedState V P D Q Dc c₀ b g.1 g.2 ∧ CodeCarries V P S z f b 0 g.2 ∧
      row b g.2.1 ⊆ G₀ := by
  have hA := hm.arithClosed
  have hPW : P ∈ W := hm.model.trans hPN
  obtain ⟨s, hs1, hs2⟩ := h.exists_state hm hP hPN hVN hG₀ hGP
  obtain ⟨-, -, c, u, g, -, h1, -, ⟨v, -, -, hv, -⟩, -, -, -, -, -, h2⟩ :=
    hs.exists_next hm hP hPN hVN h hs1 hs2 0
  obtain ⟨h3, h4, h5, -⟩ := h2 v hv
  exact ⟨g v, h3, ⟨h4.mem, h4.light, h4.small, h4.within, h4.node, h4.sub,
    fun _ _ _ j hj ↦ absurd hj (Nat.not_lt_zero j)⟩, h5.trans (h1.trans hs2)⟩

end TopologyByExample.Forcing.RandomGuess
