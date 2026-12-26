/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MillerModels.CodePlans
public import TopologyByExample.Forcing.MillerModels.FusedIntervals
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Reading a name through countably many interpretations

Consider the forcing which codes a set, and a name of a sequence of natural numbers. There are
countably many interpretations of the name, that is, sequences in the model, with the following
property. For each function `φ` there is a partition of the natural numbers into intervals such that
for each of the two classes of alternate intervals some condition forces: at each number `m` in
these intervals the name agrees with one of the interpretations whose index `n` satisfies
`φ n ≤ m`.

The condition is constructed by fusion. Each state gives an interpretation. The levels at which the
interpretation is changed are chosen in the intervals of the other class, such that the new
interpretations satisfy `φ n ≤ m` for all later `m` outside the interval.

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

/-! ### The states of the fusion -/

/-- A state of the fusion: a coded state, a node which begins its path, and the length of the part
of the name which is known. -/
abbrev ReadState := (ℕ × CodeState) × Seq × ℕ

/-- The state with the given number. -/
def readState (n : ℕ) : ReadState := (decode n).getD default

theorem readState_encode (s : ReadState) : readState (encode s) = s := by simp [readState]

theorem primrec_readState : Primrec readState := Primrec.option_getD.comp .decode (.const _)

/-- The state is admissible at time `k`. -/
structure ReadOk (V : Set ZFSet.{u}) (P D Q : ZFSet.{u}) (S : Set Str) (z z' : ℕ → ℕ → Bool)
    (f e' : ℕ → Prop) (b G₀ : Set ℕ) (Dc : Set ℕ → ℕ → ℕ → ℕ → Prop) (c₀ k : ℕ)
    (s : ReadState) : Prop where
  coded : CodedState V P D Q Dc c₀ b s.1.1 s.1.2
  carries : CodeCarries V P S z f b k s.1.2
  below : row b s.1.2.1 ⊆ G₀
  above : s.2.1 <+: s.1.2.2.2
  terms : TermsIn S z f k s.2.1.length s.1.2.2.2
  avoid : ∀ j < k, e' j → ∃ m, treeOf (row b s.1.2.1) ⊆ RandomGuess.avoid
    (treeOf (row b s.1.2.1)) (z' j) m

/-- The second state is stronger than the first one, and it decides the name below its length as in
the interpretation given by the first one. -/
def ReadStep (Dc : Set ℕ → ℕ → ℕ → ℕ → Prop) (b : Set ℕ) (s s' : ReadState) : Prop :=
  row b s'.1.2.1 ⊆ row b s.1.2.1 ∧ ∀ m < s'.2.2, ∃ a, Dc (row b s'.1.2.1) 0 m a ∧
    WalkVal Dc (row b s.1.2.1) (row b s.1.2.2.1) s.1.2.2.2 0 m a

section Definable

variable {A : ZFSet.{u}}

/-- Values along the walks of states are arithmetical in the model. -/
theorem ar_stateVal (hAW : A ∈ W) (hA : ∀ F e m a, Dc F e m a ↔ ZFSet.pair (natSet F)
    (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A) (hb : b ∈ reals W) :
    Ar (reals W) fun p : (CodeState × ℕ) × ℕ ↦
      WalkVal Dc (row b p.1.1.1) (row b p.1.1.2.1) p.1.1.2.2 0 p.1.2 p.2 := by
  have hAr := arithClosed_reals (V := W)
  have h1 := ar_treeOf hAr hb
  have h2 := ar_walk hAr (T := fun p : ℕ × ℕ ↦ treeOf (row b p.1))
    (E := fun p : ℕ × ℕ ↦ strings (row b p.2))
    (h1.comp hAr (f := fun p : (ℕ × ℕ) × Seq ↦ (p.1.1, p.2)) (by arith hAr))
    ((ar_strings hAr hb).comp hAr (f := fun p : (ℕ × ℕ) × Str ↦ (p.1.2, p.2)) (by arith hAr))
  have h3 := ar_cut hAr (F := row b) (ar_row hAr hb)
  obtain ⟨C, hC, hCc⟩ : ∃ Q : (ℕ × Seq) × ℕ → Prop, Ar (reals W) Q ∧ ∀ i s n,
    n ∈ cut (row b i) s ↔ Q ((i, s), n) := ⟨_, h3, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨b', hb', hbr⟩ := exists_row_eq hAr (F := fun n ↦ {m | ∃ (i : ℕ) (w : Seq),
    encode (i, w) = n ∧ m ∈ cut (row b i) w}) (by
      have : Ar (reals W) fun p : ℕ × ℕ ↦ ∃ (i : ℕ) (w : Seq), encode (i, w) = p.1 ∧
          C ((i, w), p.2) := by arith hAr [hC]
      refine this.of_iff fun p ↦ ?_
      simp only [← hCc]
      rfl)
  have hbc (i : ℕ) (w : Seq) : row b' (encode (i, w)) = cut (row b i) w := by
    rw [hbr]
    ext m
    constructor
    · rintro ⟨i', w', he, h⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective he)
      exact h
    · exact fun h ↦ ⟨i, w, rfl, h⟩
  have h4 := ar_decided hAW hA hb'
  obtain ⟨T, hT, hTt⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals W) Q ∧ ∀ i s,
    s ∈ treeOf (row b i) ↔ Q (i, s) := ⟨_, h1, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨O, hO, hOw⟩ : ∃ Q : (ℕ × ℕ) × Seq × Seq → Prop, Ar (reals W) Q ∧ ∀ c a s w,
    IsWalk (treeOf (row b c)) (strings (row b a)) s w ↔ Q ((c, a), s, w) :=
      ⟨_, h2, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨E, hE, hEd⟩ : ∃ Q : (ℕ × ℕ × ℕ) × ℕ → Prop, Ar (reals W) Q ∧ ∀ n i m a,
    Dc (row b' n) i m a ↔ Q ((i, m, a), n) := ⟨_, h4, fun _ _ _ _ ↦ Iff.rfl⟩
  have : Ar (reals W) fun p : (CodeState × ℕ) × ℕ ↦ T (p.1.1.1, p.1.1.2.2) ∧ ∃ w : Seq,
      O ((p.1.1.1, p.1.1.2.1), p.1.1.2.2, w) ∧ E ((0, p.1.2, p.2), encode (p.1.1.1, w)) := by
    arith hAr [hT, hO, hE]
  refine this.of_iff fun ⟨⟨⟨c, a, s⟩, m⟩, v⟩ ↦ ?_
  simp only [← hTt, ← hOw, ← hEd, hbc]
  rfl

/-- The interpretations of the name given by the states. -/
theorem exists_stateVal (hP : IsCodes V W x Z P) (hD : DecidesName P Dc) (hAW : A ∈ W)
    (hA : ∀ F e m a, Dc F e m a ↔ ZFSet.pair (natSet F)
      (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A) (hb : b ∈ reals W) :
    ∃ val : ℕ → ℕ → ℕ, (Ar (reals W) fun p : (ℕ × ℕ) × ℕ ↦ val p.1.1 p.1.2 = p.2) ∧
      ∀ n, natSet (row b (readState n).1.2.1) ∈ P → ∀ m a,
        WalkVal Dc (row b (readState n).1.2.1) (row b (readState n).1.2.2.1)
          (readState n).1.2.2.2 0 m a → val n m = a := by
  have hAr := arithClosed_reals (V := W)
  have hst := primrec_readState
  obtain ⟨M, hM, hMv⟩ : ∃ Q : (CodeState × ℕ) × ℕ → Prop, Ar (reals W) Q ∧ ∀ s m a,
    WalkVal Dc (row b s.1) (row b s.2.1) s.2.2 0 m a ↔ Q ((s, m), a) :=
      ⟨_, ar_stateVal hAW hA hb, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨val, hval, hvalV⟩ := exists_fun hAr (R := fun (p : ℕ × ℕ) (a : ℕ) ↦
      M (((readState p.1).1.2, p.2), a) ∨
        ((∀ a' : ℕ, ¬ M (((readState p.1).1.2, p.2), a')) ∧ a = 0))
    (by arith hAr [hM, hst]) fun p ↦ by
      by_cases hp : ∃ a, M (((readState p.1).1.2, p.2), a)
      · exact hp.imp fun _ ↦ .inl
      · exact ⟨0, .inr ⟨not_exists.mp hp, rfl⟩⟩
  refine ⟨fun n m ↦ val (n, m), hval, fun n hn m a ha ↦ ?_⟩
  rcases hvalV (n, m) with h1 | ⟨h1, -⟩
  · exact ((hMv _ _ _).mpr h1).eq_of_decides hP hD hn ha
  · exact (h1 a ((hMv _ _ _).mp ha)).elim

/-- The relation between a state and the next one is arithmetical in the model. -/
theorem ar_readStep (hAW : A ∈ W) (hA : ∀ F e m a, Dc F e m a ↔ ZFSet.pair (natSet F)
    (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A) (hb : b ∈ reals W) :
    Ar (reals W) fun p : ReadState × ReadState ↦ ReadStep Dc b p.1 p.2 := by
  have hAr := arithClosed_reals (V := W)
  obtain ⟨T, hT, hTt⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals W) Q ∧ ∀ i n, n ∈ row b i ↔ Q (i, n) :=
    ⟨_, ar_row hAr hb, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨E, hE, hEd⟩ : ∃ Q : (ℕ × ℕ × ℕ) × ℕ → Prop, Ar (reals W) Q ∧ ∀ n i m a,
    Dc (row b n) i m a ↔ Q ((i, m, a), n) := ⟨_, ar_decided hAW hA hb, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨O, hO, hOw⟩ : ∃ Q : (CodeState × ℕ) × ℕ → Prop, Ar (reals W) Q ∧ ∀ s m a,
    WalkVal Dc (row b s.1) (row b s.2.1) s.2.2 0 m a ↔ Q ((s, m), a) :=
      ⟨_, ar_stateVal hAW hA hb, fun _ _ _ ↦ Iff.rfl⟩
  have : Ar (reals W) fun p : ReadState × ReadState ↦
      (∀ m : ℕ, T (p.2.1.2.1, m) → T (p.1.1.2.1, m)) ∧ ∀ m : ℕ, m < p.2.2.2 → ∃ a : ℕ,
        E ((0, m, a), p.2.1.2.1) ∧ O ((p.1.1.2, m), a) := by arith hAr [hT, hE, hO]
  refine this.of_iff fun p ↦ ?_
  simp only [← hTt, ← hEd, ← hOw]
  rfl

/-- Admissible states are arithmetical in the model. -/
theorem ar_readOk (hQW : Q ∈ W) (hG₀ : G₀ ∈ reals W) (h : Lists V W N P x Z S z z' f e e' b)
    (hQ : ∀ X, natSet X ∈ Q ↔ X ∈ reals W ∧ ∃ s, CodesState V P Dc D c₀ X s) (hVW : V ⊆ W) :
    Ar (reals W) fun p : ℕ × ReadState ↦
      ReadOk V P D Q S z z' f e' b G₀ Dc c₀ p.1 p.2 := by
  have hAr := arithClosed_reals (V := W)
  have hSW : Ar (reals W) fun s ↦ s ∈ S := ar_mono hVW h.small.1
  have h0 := ar_mem hG₀
  have h1 := ar_carries h.mem h.conds h.light hSW h.far h.ar_f
  have h4 := h.ar_e'
  have h5 := h.ar_f
  have h6 : Ar (reals W) fun c : ℕ ↦ natSet (row b c) ∈ Q :=
    (ar_definable (R := fun _ w ↦ w ∈ Q) (by zfdef) h.mem).comp hAr
      (f := fun j : ℕ ↦ (0, j)) (Primrec.pair (.const 0) .id)
  obtain ⟨T, hT, hTt⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals W) Q ∧ ∀ i s, s ∈ row b i ↔ Q (i, s) :=
    ⟨_, ar_row hAr h.mem, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨B, hB, hBl⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar (reals W) Q ∧ ∀ j m v,
    v = lab (z' j) m ↔ Q ((j, m), v) := ⟨_, ar_lab hAr h.near, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨B', hB', hBl'⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar (reals W) Q ∧ ∀ j m v,
    v = lab (z j) m ↔ Q ((j, m), v) := ⟨_, ar_lab hAr h.far, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨C, hC, hCs⟩ : ∃ Q : ℕ × CodeState → Prop, Ar (reals W) Q ∧ ∀ k s,
    CodeCarries V P S z f b k s ↔ Q (k, s) := ⟨_, h1, fun _ _ ↦ Iff.rfl⟩
  have r1 : Ar (reals W) fun p : ℕ × ReadState ↦ (natSet (row b p.2.1.1) ∈ Q ∧
      (∀ m : ℕ, (T (p.2.1.1, Nat.pair 2 m) → m = encode p.2.1.2.2.2) ∧
        (m = encode p.2.1.2.2.2 → T (p.2.1.1, Nat.pair 2 m))) ∧
      (∀ m : ℕ, (T (p.2.1.2.1, m) → T (p.2.1.1, Nat.pair 0 m)) ∧
        (T (p.2.1.1, Nat.pair 0 m) → T (p.2.1.2.1, m))) ∧
      ∀ m : ℕ, (T (p.2.1.2.2.1, m) → T (p.2.1.1, Nat.pair 1 m)) ∧
        (T (p.2.1.1, Nat.pair 1 m) → T (p.2.1.2.2.1, m))) ∧ C (p.1, p.2.1.2) ∧
      ∀ m : ℕ, T (p.2.1.2.1, m) → m ∈ G₀ := by
    arith hAr [hT, hC, h6, h0, Primrec₂.natPair]
  have r2 : Ar (reals W) fun p : ℕ × ReadState ↦ p.2.2.1 <+: p.2.1.2.2.2 ∧
      (∀ (m : ℕ) (v : Str), p.2.2.1.length ≤ m → p.2.1.2.2.2[m]? = some v → v ∈ S ∧
        ∀ j : ℕ, j < p.1 → f j → ¬ B' ((j, m), v)) ∧
      ∀ j : ℕ, j < p.1 → e' j → ∃ m : ℕ, ∀ t : Seq, T (p.2.1.2.1, encode t) →
        ∀ (i : ℕ) (v : Str), m ≤ i → t[i]? = some v → ¬ B ((j, i), v) := by
    arith hAr [hT, hB, hB', hSW, h4, h5]
  refine (r1.and hAr r2).of_iff fun ⟨k, ⟨i, c, a, s⟩, r, l⟩ ↦ ?_
  simp only [← hTt, ← hBl, ← hBl', ← hCs, ← iff_iff_implies_and_implies]
  constructor
  · rintro ⟨⟨⟨h1, h2, h3, h4⟩, h5, h6⟩, h7, h8, h9⟩
    have h2 : row (row b i) 2 = {encode s} := Set.ext h2
    refine ⟨⟨h1, ?_, Set.ext h3, Set.ext h4⟩, h5, h6, h7, h8, fun j hj hej ↦
      (h9 j hj hej).imp fun m h t ht ↦ ⟨ht, fun i hi h8 ↦ h t ht i _ hi h8 rfl⟩⟩
    obtain ⟨-, s', h10, h11⟩ := (hQ _).mp h1
    obtain rfl := encode_injective (Set.singleton_injective (h2.symm.trans h10))
    exact ⟨h10, h11⟩
  · rintro ⟨⟨h1, ⟨h2, -⟩, h3, h4⟩, h5, h6, h7, h8, h9⟩
    refine ⟨⟨⟨h1, Set.ext_iff.mp h2, Set.ext_iff.mp h3, Set.ext_iff.mp h4⟩, h5, h6⟩, h7, h8,
      fun j hj hej ↦ (h9 j hj hej).imp fun m h t ht i v hi hv he ↦ ?_⟩
    exact (h ht).2 i hi (he ▸ hv)

/-- The relation between the numbers of a state and the next one is arithmetical. -/
theorem ar_readStep_state (hAW : A ∈ W) (hA : ∀ F e m a, Dc F e m a ↔ ZFSet.pair (natSet F)
    (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A) (hb : b ∈ reals W) :
    Ar (reals W) fun p : ℕ × ℕ ↦ ReadStep Dc b (readState p.1) (readState p.2) :=
  (ar_readStep hAW hA hb).comp arithClosed_reals
    (f := fun p : ℕ × ℕ ↦ (readState p.1, readState p.2))
    ((primrec_readState.comp .fst).pair (primrec_readState.comp .snd))

/-- The numbers of admissible states are arithmetical. -/
theorem ar_readOk_state (hQW : Q ∈ W) (hG₀ : G₀ ∈ reals W)
    (h : Lists V W N P x Z S z z' f e e' b)
    (hQ : ∀ X, natSet X ∈ Q ↔ X ∈ reals W ∧ ∃ s, CodesState V P Dc D c₀ X s) (hVW : V ⊆ W) :
    Ar (reals W) fun p : ℕ × ℕ ↦ ReadOk V P D Q S z z' f e' b G₀ Dc c₀ p.1 (readState p.2) :=
  (ar_readOk hQW hG₀ h hQ hVW).comp arithClosed_reals
    (f := fun p : ℕ × ℕ ↦ (p.1, readState p.2))
    (Primrec.fst.pair (primrec_readState.comp .snd))

end Definable

/-! ### Plans -/

section Plan

variable (hm : ArithModel W θ N) (hP : IsCodes V W x Z P) (hPN : P ∈ N)
  (hVN : powersetIn V ZFSet.omega ∈ N) (h : Lists V W N P x Z S z z' f e e' b)
  (hs : ReadSetting V W N P D Q Dc c₀ G₀ z' e')

include hm hP hPN hVN h hs

/-- **Plans for the fusion** with new states which know an arbitrarily long part of the name. -/
theorem ReadSetting.exists_plan {k n : ℕ}
    (hn : ReadOk V P D Q S z z' f e' b G₀ Dc c₀ k (readState n)) (q : ℕ) :
    ∃ B, Plans (fun n ↦ (readState n).2.1)
      (fun k n ↦ ReadOk V P D Q S z z' f e' b G₀ Dc c₀ k (readState n))
      (fun n j ↦ ReadStep Dc b (readState n) (readState j)) S z f z' e k n B ∧
      ∃ l ≥ q, ∀ v j, (v, j) ∈ B.2 → (readState j).2.2 = l := by
  classical
  obtain ⟨l, hl, c, u, g, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩ :=
    hs.exists_next hm hP hPN hVN h hn.carries hn.below q
  have hcF := ((hP.mem _).mp h1).2.2
  have hfin : {w : Str | u ++ [w] ∈ treeOf (row b c)}.Finite :=
    (finite_length_lt (len u.length + 1)).subset fun w hw ↦ by
      have := (hcF.tree u w hw).2
      change w.length < _
      omega
  let L := hfin.toFinset.toList.map fun w ↦ (w, encode ((g w, u ++ [w], l) : ReadState))
  have hL {w : Str} {j : ℕ} : (w, j) ∈ L ↔ u ++ [w] ∈ treeOf (row b c) ∧
      j = encode ((g w, u ++ [w], l) : ReadState) := by
    simp only [L, List.mem_map, Finset.mem_toList, Set.Finite.mem_toFinset, Prod.mk.injEq,
      Set.mem_ofPred_eq]
    constructor
    · rintro ⟨w', hw, rfl, rfl⟩
      exact ⟨hw, rfl⟩
    · rintro ⟨hw, rfl⟩
      exact ⟨w, hw, rfl, rfl⟩
  refine ⟨(u, L), ⟨hn.above.trans h3, fun v j hv ↦ ?_, ?_, fun v j m hj hm' ↦ ?_,
    fun m v h11 h12 ↦ ?_, fun v h11 h12 ↦ h6 v h11 fun hv ↦ h12 _ (hL.mpr ⟨hv, rfl⟩),
    fun j hj hej ↦ ⟨_, _, rfl, hL.mpr ⟨h7 j hj hej, rfl⟩⟩⟩, l, hl, fun v j hv ↦ ?_⟩
  · obtain ⟨hw, rfl⟩ := hL.mp hv
    obtain ⟨h11, h12, h13, h14, h15⟩ := h10 v hw
    simp only [readState_encode]
    refine ⟨⟨h11, h12, (h13.trans h2).trans hn.below, h14, by simpa using h15,
      fun j hj hej ↦ ?_⟩, trivial, h13.trans h2, fun m hm' ↦ ?_⟩
    · obtain ⟨m, hm'⟩ : ∃ m, treeOf (row b c) ⊆ RandomGuess.avoid (treeOf (row b c)) (z' j) m := by
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
        · obtain ⟨m, hm'⟩ := hn.avoid j hj hej
          exact ⟨m, fun s hs ↦ ⟨hs, (hm' (h2 hs)).2⟩⟩
        · exact h8 hej
      exact ⟨m, fun s hs ↦ ⟨hs, (hm' (h13 hs)).2⟩⟩
    · obtain ⟨a, ha, ha'⟩ := h9 m hm'
      exact ⟨a, hs.name.down h12.mem h13 ha, ha'⟩
  · obtain ⟨v, w, hvw, hv, hw⟩ := h4
    exact ⟨v, w, _, _, hvw, hL.mpr ⟨hv, rfl⟩, hL.mpr ⟨hw, rfl⟩⟩
  · exact (hL.mp hj).2.trans (hL.mp hm').2.symm
  · rcases Nat.lt_or_ge m (readState n).1.2.2.2.length with h13 | h13
    · refine hn.terms m v h11 ?_
      obtain ⟨r, hr⟩ := h3
      change u[m]? = some v at h12
      rwa [← hr, List.getElem?_append_left h13] at h12
    · exact h5 m v h13 h12
  · obtain ⟨-, rfl⟩ := hL.mp hv
    rw [readState_encode]

omit hVN in
/-- Admissible states give values of the name at all places. -/
theorem ReadSetting.exists_value {k : ℕ} {s : ReadState}
    (hn : ReadOk V P D Q S z z' f e' b G₀ Dc c₀ k s) (m : ℕ) :
    ∃ a, WalkVal Dc (row b s.1.2.1) (row b s.1.2.2.1) s.1.2.2.2 0 m a := by
  obtain ⟨t, -, ht⟩ := hs.exists_walk hm hP hPN h hn.carries hn.below
  obtain ⟨a, ha⟩ := (ht (m + 1)).2.2 m (Nat.lt_succ_self m)
  exact ⟨a, hn.carries.node, _, (ht (m + 1)).1, ha⟩

/-- **Fusion of interpretations.** -/
theorem ReadSetting.exists_reading {A : ZFSet.{u}} (hAW : A ∈ W)
    (hA : ∀ F e m a, Dc F e m a ↔ ZFSet.pair (natSet F)
      (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A)
    (hG₀ : G₀ ∈ reals N) (hGP : natSet G₀ ∈ P) :
    ∃ (val : ℕ → ℕ → ℕ) (Ok : ℕ → Prop),
      (Ar (reals W) fun p : (ℕ × ℕ) × ℕ ↦ val p.1.1 p.1.2 = p.2) ∧ Ar (reals W) Ok ∧
      (∀ n, Ok n → ∃ B, natSet B ∈ D ∧ ∀ m ∈ B, val n m = c₀) ∧
      ∀ φ : ℕ → ℕ, (Ar (reals W) fun p : ℕ × ℕ ↦ φ p.1 = p.2) → ∃ d : ℕ → ℕ,
        (Ar (reals W) fun p : ℕ × ℕ ↦ d p.1 = p.2) ∧ StrictMono d ∧ ∀ ε < 2, ∃ G ⊆ G₀,
          natSet G ∈ P ∧ ∀ m j, d j ≤ m → m < d (j + 1) → j % 2 ≠ ε → ∃ n₀, ∀ t ∈ treeOf G,
            n₀ ≤ t.length → ∃ n, Ok n ∧ φ n ≤ m ∧ Dc (cut G t) 0 m (val n m) := by
  classical
  have hAr := arithClosed_reals (V := W)
  have hNW {y : ZFSet.{u}} (hy : y ∈ N) : y ∈ W := hm.model.trans hy
  have hst := primrec_readState
  obtain ⟨O, hOA, hO⟩ : ∃ O : ℕ → ℕ → Prop, (Ar (reals W) fun p : ℕ × ℕ ↦ O p.1 p.2) ∧
      ∀ k n, O k n ↔ ReadOk V P D Q S z z' f e' b G₀ Dc c₀ k (readState n) :=
    ⟨fun k n ↦ ReadOk V P D Q S z z' f e' b G₀ Dc c₀ k (readState n),
      ar_readOk_state (hNW hs.states_mem) (hNW hG₀) h hs.states hP.sub, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨St, hStA, hSt⟩ : ∃ St : ℕ → ℕ → Prop, (Ar (reals W) fun p : ℕ × ℕ ↦ St p.1 p.2) ∧
      ∀ n j, St n j ↔ ReadStep Dc b (readState n) (readState j) :=
    ⟨fun n j ↦ ReadStep Dc b (readState n) (readState j), ar_readStep_state hAW hA h.mem,
      fun _ _ ↦ Iff.rfl⟩
  have hndA : Ar (reals W) fun p : ℕ × Seq ↦ (readState p.1).2.1 = p.2 := by arith hAr [hst]
  have hlA : Ar (reals W) fun p : ℕ × ℕ ↦ (readState p.1).2.2 = p.2 := by arith hAr [hst]
  have hSW : Ar (reals W) fun s ↦ s ∈ S := ar_mono hP.sub h.small.1
  obtain ⟨val, hval, hvalE⟩ := exists_stateVal hP hs.name hAW hA h.mem
  have hOkA : Ar (reals W) fun n : ℕ ↦ ∃ k : ℕ, O k n := by
    obtain ⟨O', hO', hOO⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals W) Q ∧ ∀ k n, O k n ↔ Q (k, n) :=
      ⟨_, hOA, fun _ _ ↦ Iff.rfl⟩
    simp only [hOO]
    arith hAr [hO']
  refine ⟨val, fun n ↦ ∃ k, O k n, hval, hOkA, fun n ⟨k, hk⟩ ↦ ?_, fun φ hφ ↦ ?_⟩
  · have hk := (hO k n).mp hk
    obtain ⟨B, hB, hBv⟩ := hk.coded.codes.2.good
    refine ⟨B, hB, fun m hm' ↦ hvalE n hk.carries.mem m _ ?_⟩
    have h1 := hBv m hm'
    rwa [← hk.coded.cond, ← hk.coded.light] at h1
  -- the first state
  obtain ⟨s₀, h01, h02, h03⟩ := hs.exists_first hm hP hPN hVN h hG₀ hGP
  have ho : O 0 (encode ((s₀, s₀.2.2.2, 0) : ReadState)) := by
    rw [hO, readState_encode]
    refine ⟨h01, h02, h03, List.prefix_rfl, fun m v h1 h2 ↦ ?_,
      fun j hj ↦ absurd hj (Nat.not_lt_zero j)⟩
    rw [List.getElem?_eq_none h1] at h2
    cases h2
  generalize encode ((s₀, s₀.2.2.2, 0) : ReadState) = o at ho
  have hOG {k n : ℕ} (hk : O k n) : IsCond (reals V) x Z (treeOf (row b (readState n).1.2.1)) :=
    ((hP.mem _).mp ((hO k n).mp hk).carries.mem).2.2
  have hO' : (fun k n ↦ ReadOk V P D Q S z z' f e' b G₀ Dc c₀ k (readState n)) = O := by
    ext k n
    exact (hO k n).symm
  have hSt' : (fun n j ↦ ReadStep Dc b (readState n) (readState j)) = St := by
    ext k n
    exact (hSt k n).symm
  obtain ⟨d, hdA, hdm, hd⟩ := exists_fused_intervals (𝒱 := reals V)
    (nd := fun n ↦ (readState n).2.1) (lev := fun n ↦ (readState n).2.2) (φ := φ)
    (cn := fun n ↦ treeOf (row b (readState n).1.2.1)) (O := O) (St := St) (e' := e') hAr hndA hOA
    hStA hlA hφ hSW h.far h.ar_f h.near h.ar_e (fun hn s v hv ↦ (hOG hn).tree s v hv)
    (fun {k i} hn ↦ (hOG hn).mem_of_prefix ((hO k i).mp hn).carries.node ((hO k i).mp hn).above)
    (fun {i j} hij s hs ↦ ((hSt i j).mp hij).1 hs)
    (fun k n hn q ↦ hO' ▸ hSt' ▸ hs.exists_plan hm hP hPN hVN h ((hO k n).mp hn) q) ho
  refine ⟨d, hdA, hdm, fun ε hε ↦ ?_⟩
  obtain ⟨q, hq, hqo, hqm, hqc⟩ := hd ε hε
  have hqC := hqc x Z h.small (fun k n hn j hj hej ↦ ((hO k n).mp hn).avoid j hj hej) h.cover
  let G : Set ℕ := {n | ∃ s ∈ q, encode s = n}
  have hGW : G ∈ reals W := mem_of_ar (by
    have : Ar (reals W) fun n : ℕ ↦ ∃ s : Seq, s ∈ q ∧ encode s = n := by arith hAr [hq]
    exact this)
  have hGt : treeOf G = q := by
    ext s
    exact ⟨fun ⟨_, h, he⟩ ↦ encode_injective he ▸ h, fun h ↦ ⟨s, h, rfl⟩⟩
  have hGP' : natSet G ∈ P := (hP.mem _).mpr ⟨hGW, fun n ⟨s, _, hs⟩ ↦ ⟨s, hs⟩, by rwa [hGt]⟩
  refine ⟨G, (hP.subset hGP' fun s hs ↦ hqo (hGt ▸ hs)).trans ((hO 0 o).mp ho).below, hGP',
    fun m j hj hj' hjε ↦ ?_⟩
  obtain ⟨n₀, hn₀⟩ := hqm m j hj hj' hjε
  refine ⟨n₀, fun t ht hl ↦ ?_⟩
  obtain ⟨k, n, n', h1, h2, h3, h4, h5, h6, h7⟩ := hn₀ t (hGt ▸ ht) hl
  obtain ⟨a, ha, ha'⟩ := ((hSt n n').mp h4).2 m h5
  have h8 := hP.cut_mem hGP' ht
  refine ⟨n, ⟨k, h1⟩, h6, ?_⟩
  rw [hvalE n ((hO k n).mp h1).carries.mem m a ha']
  refine hs.name.down h8 (hP.subset h8 fun s hs ↦ ?_) ha
  rw [treeOf_cut] at hs
  obtain ⟨hs1, hs2⟩ := hs
  rcases hs2 with hs2 | hs2
  · exact (hOG h2).mem_of_prefix (h7 t (hGt ▸ ht) h3) hs2
  · exact h7 s (hGt ▸ hs1) (h3.trans hs2)

end Plan

end TopologyByExample.Forcing.RandomGuess
