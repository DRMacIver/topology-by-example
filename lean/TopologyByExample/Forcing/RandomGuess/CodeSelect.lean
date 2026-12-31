/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeRead
import TopologyByExample.Forcing.Arithmetic.Submodel

/-!
# Conditions whose names avoid a point

Let `y` be a point which passes the light sets of a submodel, and let the set `S` catch the
relations of the submodel at `y`. Suppose that stronger and stronger conditions in the submodel
decide longer and longer parts of finitely many names, and that these parts avoid `y`. Then there is
a stronger condition with a node `u` such that most successors of `u` have the following property:
the values of the names along a walk above the successor avoid `y`. The other successors of `u`
belong to `S`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {θ N P q : ZFSet.{u}}
  {κ : Type*} {x : κ → ℕ → Bool} {Z : Set κ} {F E T : Set ℕ} {s u t : Seq} {v c : Str}
  {Dc : Set ℕ → ℕ → ℕ → ℕ → Prop} {e m a a' d i K : ℕ} {S : Set Str} {y : ℕ → Bool}
  {H : Str → Set Str}

/-- Code a constant sequence of sets of natural numbers by a single real. -/
theorem exists_repeated_rows {𝒩 : Set (Set ℕ)} (hA : ArithClosed 𝒩) {G : Set ℕ}
    (hG : G ∈ 𝒩) : ∃ F ∈ 𝒩, ∀ i, row F i = G := by
  have h1 : Ar 𝒩 fun n : ℕ ↦ n ∈ G := by simpa [Ar] using hG
  exact exists_row_eq hA (F := fun _ ↦ G) (h1.comp hA (f := fun p : ℕ × ℕ ↦ p.2) .snd)

/-! ### Values along walks -/

/-- The value of a name which is decided along the walk above the node `s`. -/
def WalkVal (Dc : Set ℕ → ℕ → ℕ → ℕ → Prop) (F E : Set ℕ) (s : Seq) (e m a : ℕ) : Prop :=
  s ∈ treeOf F ∧ ∃ w, IsWalk (treeOf F) (strings E) s w ∧ Dc (cut F w) e m a

/-- The list with the given code contains no initial segment of the point. -/
def FreeAt (y : ℕ → Bool) (a : ℕ) : Prop := ∀ z ∈ listSet a, z ≠ seg y z.length

/-- Values along walks are unique. -/
theorem WalkVal.unique (hP : IsCodes V W x Z P) (hD : Decided P Dc) (hF : natSet F ∈ P)
    (h : WalkVal Dc F E s e m a) (h' : WalkVal Dc F E s e m a') : a = a' := by
  obtain ⟨hs, w, h1, h2⟩ := h
  obtain ⟨-, w', h3, h4⟩ := h'
  rcases le_total w.length w'.length with hl | hl
  · exact hD.unique (hD.down (hP.cut_mem hF (h3.mem hs)) (cut_anti (h1.prefix h3 hl)) h2) h4
  · exact hD.unique h2 (hD.down (hP.cut_mem hF (h1.mem hs)) (cut_anti (h3.prefix h1 hl)) h4)

/-- The value of a name at a place is light. -/
theorem weight_walkVal (hP : IsCodes V W x Z P) (hD : Decided P Dc) (hF : natSet F ∈ P) :
    weight {z | ∃ a, WalkVal Dc F E s e m a ∧ z ∈ listSet a} ≤ 2⁻¹ ^ m := by
  by_cases h : ∃ a, WalkVal Dc F E s e m a
  · obtain ⟨a, ha⟩ := h
    obtain ⟨-, w, -, h1⟩ := id ha
    refine (weight_mono ?_).trans (hD.small h1)
    rintro z ⟨a', ha', hz⟩
    exact ha.unique hP hD hF ha' ▸ hz
  · have : {z | ∃ a, WalkVal Dc F E s e m a ∧ z ∈ listSet a} ⊆ ∅ := fun z ⟨a, ha, _⟩ ↦ h ⟨a, ha⟩
    exact (weight_mono this).trans (by simp [weight])

/-- The values decided by restrictions to nodes are arithmetical. -/
theorem ar_cut_decided (hm : ArithModel W θ N) (hP : IsCodes V W x Z P) (hPN : P ∈ N)
    (hD : TabledIn N Dc) (hF : F ∈ reals N) (hFP : ∀ i, natSet (row F i) ∈ P) :
    Ar (reals N) fun p : (ℕ × Seq) × ℕ × ℕ × ℕ ↦ p.1.2 ∈ treeOf (row F p.1.1) ∧
      Dc (cut (row F p.1.1) p.1.2) p.2.1 p.2.2.1 p.2.2.2 := by
  classical
  have hA := hm.arithClosed
  have h1 := ar_treeOf hA hF
  have h3 := ar_row hA hF
  have h4 := ar_cut hA (F := row F) h3
  obtain ⟨A, hAA, hAF⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals N) Q ∧ ∀ i s,
    s ∈ treeOf (row F i) ↔ Q (i, s) := ⟨_, h1, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨B, hB, hBF⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ i n,
    n ∈ row F i ↔ Q (i, n) := ⟨_, h3, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨C, hC, hCF⟩ : ∃ Q : (ℕ × Seq) × ℕ → Prop, Ar (reals N) Q ∧ ∀ i s n,
    n ∈ cut (row F i) s ↔ Q ((i, s), n) := ⟨_, h4, fun _ _ _ ↦ Iff.rfl⟩
  let R (n : ℕ) : Set ℕ := {m | ∃ (i : ℕ) (w : Seq), encode (i, w) = n ∧
    ((w ∈ treeOf (row F i) ∧ m ∈ cut (row F i) w) ∨ (w ∉ treeOf (row F i) ∧ m ∈ row F i))}
  have hR (i : ℕ) (w : Seq) : R (encode (i, w)) =
      if w ∈ treeOf (row F i) then cut (row F i) w else row F i := by
    ext m
    constructor
    · rintro ⟨i', w', he, h⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective he)
      rcases h with ⟨h, h'⟩ | ⟨h, h'⟩ <;> simpa only [h, ite_true, ite_false] using h'
    · intro h
      refine ⟨i, w, rfl, ?_⟩
      by_cases hw : w ∈ treeOf (row F i)
      · exact .inl ⟨hw, by simpa only [hw, ite_true] using h⟩
      · exact .inr ⟨hw, by simpa only [hw, ite_false] using h⟩
  obtain ⟨G, hG, hGR⟩ := exists_row_eq hA (F := fun n ↦ {m | (∃ (i : ℕ) (w : Seq),
    encode (i, w) = n ∧ m ∈ R n) ∨ ((¬ ∃ (i : ℕ) (w : Seq), encode (i, w) = n) ∧ m ∈ row F 0)}) (by
      have : Ar (reals N) fun p : ℕ × ℕ ↦ (∃ (i : ℕ) (w : Seq), encode (i, w) = p.1 ∧
          ∃ (i : ℕ) (w : Seq), encode (i, w) = p.1 ∧
            ((A (i, w) ∧ C ((i, w), p.2)) ∨ (¬ A (i, w) ∧ B (i, p.2)))) ∨
          ((¬ ∃ (i : ℕ) (w : Seq), encode (i, w) = p.1) ∧ B (0, p.2)) := by
        arith hA [hAA, hB, hC]
      refine this.of_iff fun p ↦ ?_
      simp only [← hAF, ← hBF, ← hCF]
      rfl)
  have hGe (i : ℕ) (w : Seq) : row G (encode (i, w)) = R (encode (i, w)) := by
    rw [hGR]
    ext m
    exact ⟨fun h ↦ h.elim (fun ⟨_, _, _, h⟩ ↦ h) fun h ↦ (h.1 ⟨_, _, rfl⟩).elim,
      fun h ↦ .inl ⟨_, _, rfl, h⟩⟩
  have hGP (n : ℕ) : natSet (row G n) ∈ P := by
    by_cases hn : ∃ (i : ℕ) (w : Seq), encode (i, w) = n
    · obtain ⟨i, w, rfl⟩ := hn
      rw [hGe, hR]
      split_ifs with hw
      · exact hP.cut_mem (hFP i) hw
      · exact hFP i
    · have : row G n = row F 0 := by
        rw [hGR]
        ext m
        exact ⟨fun h ↦ h.elim (fun ⟨_, _, he, _⟩ ↦ (hn ⟨_, _, he⟩).elim) And.right,
          fun h ↦ .inr ⟨hn, h⟩⟩
      exact this ▸ hFP 0
  have h6 := hD.ar hm hPN hP.omega hG hGP
  obtain ⟨D, hDA, hDc⟩ : ∃ Q : ℕ × ℕ × ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ n e m a,
    Dc (row G n) e m a ↔ Q (n, e, m, a) := ⟨_, h6, fun _ _ _ _ ↦ Iff.rfl⟩
  have : Ar (reals N) fun p : (ℕ × Seq) × ℕ × ℕ × ℕ ↦ A p.1 ∧
      D (encode (p.1.1, p.1.2), p.2) := by arith hA [hAA, hDA]
  refine this.of_iff fun ⟨⟨i, s⟩, e, m, a⟩ ↦ ?_
  simp only [← hAF, ← hDc]
  refine and_congr_right fun hs ↦ ?_
  rw [hGe, hR, ite_eq_left hs]

/-- Values along walks are arithmetical. -/
theorem ar_walkVal (hm : ArithModel W θ N) (hP : IsCodes V W x Z P) (hPN : P ∈ N)
    (hD : TabledIn N Dc) (hF : F ∈ reals N) (hE : E ∈ reals N) (hFP : ∀ i, natSet (row F i) ∈ P) :
    Ar (reals N) fun p : (ℕ × Seq) × ℕ × ℕ × ℕ ↦
      WalkVal Dc (row F p.1.1) (row E p.1.1) p.1.2 p.2.1 p.2.2.1 p.2.2.2 := by
  have hA := hm.arithClosed
  have h1 := ar_treeOf hA hF
  have h2 := ar_walk hA (T := fun i ↦ treeOf (row F i)) (E := fun i ↦ strings (row E i)) h1
    (ar_strings hA hE)
  have h3 := ar_cut_decided hm hP hPN hD hF hFP
  obtain ⟨A, hAA, hAF⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals N) Q ∧ ∀ i s,
    s ∈ treeOf (row F i) ↔ Q (i, s) := ⟨_, h1, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨O, hO, hOw⟩ : ∃ Q : ℕ × Seq × Seq → Prop, Ar (reals N) Q ∧ ∀ i s w,
    IsWalk (treeOf (row F i)) (strings (row E i)) s w ↔ Q (i, s, w) :=
      ⟨_, h2, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨D, hD, hDc⟩ : ∃ Q : (ℕ × Seq) × ℕ × ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ i w e m a,
    (w ∈ treeOf (row F i) ∧ Dc (cut (row F i) w) e m a) ↔ Q ((i, w), e, m, a) :=
      ⟨_, h3, fun _ _ _ _ _ ↦ Iff.rfl⟩
  have : Ar (reals N) fun p : (ℕ × Seq) × ℕ × ℕ × ℕ ↦ A p.1 ∧ ∃ w : Seq,
      O (p.1.1, p.1.2, w) ∧ D ((p.1.1, w), p.2) := by arith hA [hAA, hO, hD]
  refine this.of_iff fun ⟨⟨i, s⟩, e, m, a⟩ ↦ ?_
  simp only [← hAF, ← hOw, ← hDc]
  exact and_congr_right fun hs ↦ exists_congr fun w ↦ and_congr_right fun hw ↦
    and_iff_right (hw.mem hs)

/-! ### Late values -/

/-- The strings in the late values of the first `d` names above a successor of `u`. -/
def late (Dc : Set ℕ → ℕ → ℕ → ℕ → Prop) (F E : Set ℕ) (u : Seq) (d i : ℕ) (v : Str) : Set Str :=
  {z | ∃ e m a : ℕ, e < d ∧ 2 * i + e + 2 ≤ m ∧ WalkVal Dc F E (u ++ [v]) e m a ∧ z ∈ listSet a}

/-- Late values are light. -/
theorem weight_late (hP : IsCodes V W x Z P) (hD : Decided P Dc) (hF : natSet F ∈ P) :
    weight (late Dc F E u d i v) ≤ 2⁻¹ ^ (2 * i) := by
  have h : late Dc F E u d i v ⊆ ⋃ e, ⋃ n, {z | ∃ a, WalkVal Dc F E (u ++ [v]) e
      (n + (2 * i + e + 1 + 1)) a ∧ z ∈ listSet a} := by
    rintro z ⟨e, m, a, -, hm, ha, hz⟩
    refine Set.mem_iUnion.mpr ⟨e, Set.mem_iUnion.mpr ⟨m - (2 * i + e + 1 + 1), a, ?_, hz⟩⟩
    rwa [Nat.sub_add_cancel hm]
  refine (weight_mono h).trans ((weight_iUnion_le _).trans ?_)
  refine (tsum_le_tsum fun e ↦ (weight_iUnion_le _).trans ((tsum_le_tsum fun n ↦
    weight_walkVal hP hD hF).trans (tsum_pow_add (2 * i + e + 1)).le)).trans ?_
  refine le_of_eq ((tsum_congr fun e ↦ ?_).trans (tsum_pow_add (2 * i)))
  rw [show 2 * i + e + 1 = e + (2 * i + 1) by ring]

/-- The strings of the length used above `u` whose set `H` has a member of length less than `K`
which is an initial segment of `c`. -/
def hits (u : Seq) (H : Str → Set Str) (K : ℕ) (c : Str) : Set Str :=
  {v | v.length = len u.length ∧ ∃ z ∈ H v, z.length < K ∧ z <+: c}

/-- The relation which combines three requirements. -/
def comb (t u : Seq) (E : Set Str) (H : Str → Set Str) (K i : ℕ) (T : Set ℕ) : Set ℕ :=
  {q | ∃ c v : Str, q = encode (c, v) ∧ (v ∈ piece t u E ∨
    (c.length = K ∧ weight (hits u H K c) ≤ 2⁻¹ ^ i ∧ v ∈ hits u H K c) ∨ encode (c, v) ∈ T)}

/-- The pairs in the combined relation. -/
theorem mem_comb {E : Set Str} : encode (c, v) ∈ comb t u E H K i T ↔ v ∈ piece t u E ∨
    (c.length = K ∧ weight (hits u H K c) ≤ 2⁻¹ ^ i ∧ v ∈ hits u H K c) ∨
      encode (c, v) ∈ T := by
  refine ⟨?_, fun h ↦ ⟨c, v, rfl, h⟩⟩
  rintro ⟨c', v', he, h⟩
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective he)
  exact h

/-- The combined relation is light. -/
theorem weight_comb {E : Set Str} {a b : ℝ≥0∞} (h1 : weight (piece t u E) ≤ a)
    (h2 : ∀ c, weight (valueAt T c) ≤ b) (c : Str) :
    weight (valueAt (comb t u E H K i T) c) ≤ a + (2⁻¹ ^ i + b) := by
  have h : valueAt (comb t u E H K i T) c ⊆ piece t u E ∪ ({v | ∃ c' : Str, c' <+: c ∧
      c'.length = K ∧ weight (hits u H K c') ≤ 2⁻¹ ^ i ∧ v ∈ hits u H K c'} ∪ valueAt T c) := by
    rintro v ⟨c', hc, hv⟩
    rcases mem_comb.mp hv with hv | ⟨h3, h4, h5⟩ | hv
    · exact .inl hv
    · exact .inr (.inl ⟨c', hc, h3, h4, h5⟩)
    · exact .inr (.inr ⟨c', hc, hv⟩)
  refine (weight_mono h).trans ((weight_union_le _ _).trans (add_le_add h1
    ((weight_union_le _ _).trans (add_le_add ?_ (h2 c)))))
  by_cases hc : ∃ c' : Str, c' <+: c ∧ c'.length = K ∧ weight (hits u H K c') ≤ 2⁻¹ ^ i
  · obtain ⟨c', h3, h4, h5⟩ := hc
    refine (weight_mono ?_).trans h5
    rintro v ⟨c'', h6, h7, -, h8⟩
    rwa [(List.prefix_of_prefix_length_le h3 h6 (by omega)).eq_of_length (by omega)]
  · have : {v | ∃ c' : Str, c' <+: c ∧ c'.length = K ∧ weight (hits u H K c') ≤ 2⁻¹ ^ i ∧
        v ∈ hits u H K c'} ⊆ ∅ := fun v ⟨c', h3, h4, h5, _⟩ ↦ hc ⟨c', h3, h4, h5⟩
    exact (weight_mono this).trans (by simp [weight])

/-- Finite sets are arithmetical. -/
theorem ar_of_finite {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {α : Type*} [Primcodable α]
    {A : Set α} (hA : A.Finite) : Ar 𝒩 fun a ↦ a ∈ A := by
  induction A, hA using Set.Finite.induction_on with
  | empty =>
    have : Ar 𝒩 fun a : α ↦ encode a < 0 := by arith h𝒩
    exact this.of_iff fun a ↦ by simp
  | @insert b A _ _ ih =>
    have : Ar 𝒩 fun a : α ↦ a = b ∨ a ∈ A := by arith h𝒩 [ih]
    exact this

/-- The combined relation belongs to the ground model. -/
theorem comb_mem {E : Set Str} (hE : Ar (reals V) fun s ↦ s ∈ E) (hT : T ∈ reals V) :
    comb t u E H K i T ∈ reals V := by
  have hA := arithClosed_reals (V := V)
  have h1 : Ar (reals V) fun s : Str ↦ s ∈ plus E :=
    (ar_plus hA (E := fun _ : ℕ ↦ E) (hE.comp hA .snd)).comp hA (f := fun s ↦ (0, s))
      (Primrec.pair (.const 0) .id)
  have h2 : Ar (reals V) fun s : Str ↦ s ∈ piece t u E := by
    simp only [piece, tail, Set.mem_union, Set.mem_ofPred_eq]
    arith hA [h1]
  have h3 : Ar (reals V) fun n : ℕ ↦ n ∈ T := by simpa [Ar] using hT
  have h4 : {p : Str × Str | p.1.length = K ∧ weight (hits u H K p.1) ≤ 2⁻¹ ^ i ∧
      p.2 ∈ hits u H K p.1}.Finite := by
    refine ((finite_length_lt (K + 1)).prod (finite_length_lt (len u.length + 1))).subset ?_
    rintro ⟨c, v⟩ ⟨h5, -, h6, -⟩
    have h5 : c.length = K := h5
    have h6 : v.length = len u.length := h6
    exact ⟨show c.length < K + 1 by omega, show v.length < len u.length + 1 by omega⟩
  have h5 := ar_of_finite hA h4
  obtain ⟨Q, hQ, hQb⟩ : ∃ Q : Str × Str → Prop, Ar (reals V) Q ∧ ∀ c v, (c.length = K ∧
      weight (hits u H K c) ≤ 2⁻¹ ^ i ∧ v ∈ hits u H K c) ↔ Q (c, v) :=
    ⟨_, h5, fun _ _ ↦ Iff.rfl⟩
  refine mem_of_ar ?_
  simp only [comb, hQb, Set.mem_ofPred_eq]
  arith hA [h2, h3, hQ]

/-! ### The choice of a condition -/

/-- The point `y` passes the sequences of light sets of the submodel, and the set `S` catches its
relations at `y`. -/
structure Sees (V : Set ZFSet.{u}) (𝒩 : Set (Set ℕ)) (S : Set Str) (y : ℕ → Bool) : Prop where
  pass : ∀ A : ℕ → Set Str, (Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ A p.1) →
    (∀ i, weight (A i) ≤ 2⁻¹ ^ i) → ∃ k, ∀ i ≥ k, ∀ z ∈ A i, z ≠ seg y z.length
  catch_ : ∀ A : ℕ → Set ℕ, (Ar 𝒩 fun p : ℕ × ℕ ↦ p.2 ∈ A p.1) → (∀ i, A i ∈ reals V) →
    (∀ i c, weight (valueAt (A i) c) ≤ 2⁻¹ ^ i) → ∀ k, ∃ i ≥ k, value (A i) y ⊆ S

/-- The set `q` is a table of names for sequences of relations in the ground model which become
light. -/
structure RelNames (V : Set ZFSet.{u}) (P q : ZFSet.{u}) : Prop where
  down : ∀ {F G : Set ℕ} {z}, natSet F ∈ P → F ⊆ G → ZFSet.pair (natSet G) z ∈ q →
    ZFSet.pair (natSet F) z ∈ q
  unique : ∀ {p z a b}, ZFSet.pair p (ZFSet.pair z a) ∈ q → ZFSet.pair p (ZFSet.pair z b) ∈ q →
    a = b
  small : ∀ {p a} {i : ℕ}, ZFSet.pair p (ZFSet.pair (zfNat i) a) ∈ q →
    ∃ T ∈ reals V, a = natSet T ∧ ∀ c, weight (valueAt T c) ≤ 2⁻¹ ^ i
  dense : ∀ F, natSet F ∈ P → ∀ i : ℕ, ∃ F' ⊆ F, natSet F' ∈ P ∧
    ∃ a, ZFSet.pair (natSet F') (ZFSet.pair (zfNat i) a) ∈ q

/-- The relations decided by a sequence of conditions in the submodel. -/
theorem RelNames.exists_relations (hq : RelNames V P q) (hm : ArithModel W θ N)
    (hPN : P ∈ N) (hPω : ∀ p ∈ P, p ⊆ ZFSet.omega) (hVN : powersetIn V ZFSet.omega ∈ N)
    (hqN : q ∈ N) (hF : F ∈ reals N) (hFP : ∀ i, natSet (row F i) ∈ P)
    (h : ∀ i, ∃ a, ZFSet.pair (natSet (row F i)) (ZFSet.pair (zfNat i) a) ∈ q) :
    ∃ τ : ℕ → Set ℕ, (Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ τ p.1) ∧ ∀ i, τ i ∈ reals V ∧
      ZFSet.pair (natSet (row F i)) (ZFSet.pair (zfNat i) (natSet (τ i))) ∈ q ∧
        ∀ c, weight (valueAt (τ i) c) ≤ 2⁻¹ ^ i := by
  have hne := hm.nonempty
  have hω := hm.omega
  have hA := hm.arithClosed
  have h1 (i : ℕ) : ∃ T ∈ reals V, ZFSet.pair (natSet (row F i)) (ZFSet.pair (zfNat i)
      (natSet T)) ∈ q ∧ ∀ c, weight (valueAt T c) ≤ 2⁻¹ ^ i := by
    obtain ⟨a, ha⟩ := h i
    obtain ⟨T, hT, rfl, hw⟩ := hq.small ha
    exact ⟨T, hT, ha, hw⟩
  choose τ hτ hτq hτw using h1
  refine ⟨τ, ?_, fun i ↦ ⟨hτ i, hτq i, hτw i⟩⟩
  obtain ⟨K, hK, hKR⟩ := PAr.bdef hm (R := fun H U n ↦ ∀ m : ℕ, m ∈ U ↔ Nat.pair n m ∈ H)
    (by parith [Primrec₂.natPair]) hF
  have h1 : BDef N fun ρ ↦ ∃ p ∈ P, K (ρ 0) p ∧ ∃ a ∈ powersetIn V ZFSet.omega,
      ZFSet.pair p (ZFSet.pair (ρ 0) a) ∈ q ∧ ρ 1 ∈ a := by
    have e : BDef N fun ρ ↦ K (ρ 1) (ρ 0) := bdef_reindex hK fun | 0 => 1 | _ => 0
    bdef hne [e]
  have h2 := (ar_of_bdef hm (R := fun n m _ _ _ ↦ ∃ p ∈ P, K n p ∧
    ∃ a ∈ powersetIn V ZFSet.omega, ZFSet.pair p (ZFSet.pair n a) ∈ q ∧ m ∈ a) h1).comp hA
    (f := fun p : ℕ × ℕ ↦ (p.1, p.2, 0, 0, 0)) (by arith hA)
  refine h2.of_iff fun ⟨n, m⟩ ↦ ?_
  constructor
  · rintro ⟨p, hp, h1, a, -, h2, h3⟩
    obtain ⟨S, rfl⟩ := exists_natSet (hPω p hp)
    obtain rfl : S = row F n := Set.ext ((hKR _ _).mp h1)
    obtain rfl := hq.unique h2 (hτq n)
    exact zfNat_mem_natSet.mp h3
  · exact fun h ↦ ⟨_, hFP n, (hKR _ _).mpr fun m ↦ Iff.rfl, _, (mem_powersetIn omega_mem).mpr
      ⟨hτ n, natSet_subset _⟩, hτq n, zfNat_mem_natSet.mpr h⟩

/-- Late values are arithmetical. -/
theorem ar_late (hm : ArithModel W θ N) (hP : IsCodes V W x Z P) (hPN : P ∈ N)
    (hD : TabledIn N Dc) (hF : F ∈ reals N) (hE : E ∈ reals N) (hFP : ∀ i, natSet (row F i) ∈ P)
    {u : ℕ → Seq} (hu : Ar (reals N) fun p : ℕ × Seq ↦ u p.1 = p.2) (d : ℕ) :
    Ar (reals N) fun p : (ℕ × Str) × Str ↦
      p.2 ∈ late Dc (row F p.1.1) (row E p.1.1) (u p.1.1) d p.1.1 p.1.2 := by
  have hA := hm.arithClosed
  have h1 := ar_walkVal hm hP hPN hD hF hE hFP
  obtain ⟨Q, hQ, hQv⟩ : ∃ Q : (ℕ × Seq) × ℕ × ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ i s e m a,
    WalkVal Dc (row F i) (row E i) s e m a ↔ Q ((i, s), e, m, a) :=
      ⟨_, h1, fun _ _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨B, hB, hBu⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals N) Q ∧ ∀ i s, u i = s ↔ Q (i, s) :=
    ⟨_, hu, fun _ _ ↦ Iff.rfl⟩
  have : Ar (reals N) fun p : (ℕ × Str) × Str ↦ ∃ s : Seq, B (p.1.1, s) ∧ ∃ e m a : ℕ, e < d ∧
      2 * p.1.1 + e + 2 ≤ m ∧ Q ((p.1.1, s ++ [p.1.2]), e, m, a) ∧
        ∃ l : List Str, encode l = a ∧ p.2 ∈ l := by arith hA [hQ, hB, Primrec.nat_mul]
  refine this.of_iff fun ⟨⟨i, v⟩, z⟩ ↦ ?_
  simp only [← hBu, ← hQv, exists_eq_left']
  rfl

/-- The union of the late values is light. -/
theorem weight_all_late (hP : IsCodes V W x Z P) (hD : Decided P Dc) (hF : natSet F ∈ P) :
    weight {z | ∃ v, z ∈ late Dc F E u d i v} ≠ ∞ := by
  have hc := ((hP.mem F).mp hF).2.2
  have hfin : {v : Str | v.length = len u.length}.Finite :=
    (finite_length_lt (len u.length + 1)).subset fun v (hv : _ = _) ↦
      show v.length < _ by omega
  have := hfin.fintype
  have h : {z | ∃ v, z ∈ late Dc F E u d i v} ⊆
      ⋃ v : {v : Str | v.length = len u.length}, late Dc F E u d i v := by
    rintro z ⟨v, hz⟩
    obtain ⟨e, m, a, -, -, ⟨hs, -⟩, -⟩ := id hz
    exact Set.mem_iUnion.mpr ⟨⟨v, (hc.tree u v hs).2⟩, hz⟩
  refine ne_top_of_le_ne_top ?_ ((weight_mono h).trans (weight_iUnion_le _))
  rw [tsum_fintype]
  exact ENNReal.sum_ne_top.mpr fun v _ ↦ ne_top_of_le_ne_top (ENNReal.pow_ne_top (by simp))
    (weight_late hP hD hF)

/-- The number of terms which are used of late values. -/
theorem exists_bounds {𝒩 : Set (Set ℕ)} (hA : ArithClosed 𝒩) {A : ℕ → Str → Set Str}
    (h : Ar 𝒩 fun p : (ℕ × Str) × Str ↦ p.2 ∈ A p.1.1 p.1.2)
    (hw : ∀ i, weight {z | ∃ v, z ∈ A i v} ≠ ∞) : ∃ K : ℕ → ℕ,
      (Ar 𝒩 fun p : ℕ × ℕ ↦ K p.1 = p.2) ∧ ∀ i, i ≤ K i ∧
        weight (tail {z | ∃ v, z ∈ A i v} (K i)) ≤ 2⁻¹ ^ i := by
  obtain ⟨Q, hQ, hQA⟩ : ∃ Q : (ℕ × Str) × Str → Prop, Ar 𝒩 Q ∧ ∀ i v z,
    z ∈ A i v ↔ Q ((i, v), z) := ⟨_, h, fun _ _ _ ↦ Iff.rfl⟩
  have h1 : Ar 𝒩 fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ tail {z | ∃ v, z ∈ A p.1.1 v} p.1.2 := by
    simp only [tail, Set.mem_ofPred_eq, hQA]
    arith hA [hQ]
  have h2 := ar_le hA (F := fun p : ℕ × ℕ ↦ tail {z | ∃ v, z ∈ A p.1 v} p.2) h1
  obtain ⟨O, hO, hOl⟩ : ∃ Q : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 Q ∧ ∀ i k n,
    Le (tail {z | ∃ v, z ∈ A i v} k) n ↔ Q ((i, k), n) := ⟨_, h2, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨K, hK, hKi⟩ := exists_fun hA (R := fun i k ↦ i ≤ k ∧
    Le (tail {z | ∃ v, z ∈ A i v} k) i) (by
      simp only [hOl]
      arith hA [hO]) fun i ↦ by
    obtain ⟨n, hn⟩ := exists_tail_le (hw i) i
    refine ⟨max i n, le_max_left _ _, le_iff.mpr ((weight_mono ?_).trans hn)⟩
    exact fun z hz ↦ ⟨hz.1, (le_max_right _ _).trans hz.2⟩
  exact ⟨K, hK, fun i ↦ ⟨(hKi i).1, le_iff.mp (hKi i).2⟩⟩

/-- The strings hit by members of short length are arithmetical. -/
theorem ar_hits {𝒩 : Set (Set ℕ)} (hA : ArithClosed 𝒩) {A : ℕ → Str → Set Str}
    (h : Ar 𝒩 fun p : (ℕ × Str) × Str ↦ p.2 ∈ A p.1.1 p.1.2) {u : ℕ → Seq}
    (hu : Ar 𝒩 fun p : ℕ × Seq ↦ u p.1 = p.2) {K : ℕ → ℕ}
    (hK : Ar 𝒩 fun p : ℕ × ℕ ↦ K p.1 = p.2) :
    Ar 𝒩 fun p : (ℕ × Str) × Str ↦ p.2 ∈ hits (u p.1.1) (A p.1.1) (K p.1.1) p.1.2 := by
  obtain ⟨Q, hQ, hQA⟩ : ∃ Q : (ℕ × Str) × Str → Prop, Ar 𝒩 Q ∧ ∀ i v z,
    z ∈ A i v ↔ Q ((i, v), z) := ⟨_, h, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨B, hB, hBu⟩ : ∃ Q : ℕ × Seq → Prop, Ar 𝒩 Q ∧ ∀ i s, u i = s ↔ Q (i, s) :=
    ⟨_, hu, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨C, hC, hCK⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ i s, K i = s ↔ Q (i, s) :=
    ⟨_, hK, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒩 fun p : (ℕ × Str) × Str ↦ ∃ (s : Seq) (k : ℕ), B (p.1.1, s) ∧ C (p.1.1, k) ∧
      p.2.length = len s.length ∧ ∃ z : Str, Q ((p.1.1, p.2), z) ∧ z.length < k ∧
        z <+: p.1.2 := by arith hA [hQ, hB, hC, primrec_len]
  refine this.of_iff fun ⟨⟨i, c⟩, v⟩ ↦ ?_
  simp only [← hBu, ← hCK, ← hQA]
  exact ⟨fun ⟨_, _, h1, h2, h3⟩ ↦ h1 ▸ h2 ▸ h3, fun h ↦ ⟨_, _, rfl, rfl, h⟩⟩

/-- **A condition with many good successors.** The conditions `G i` decide more and more places of
the first `d` names, and these values avoid `y`. There are a stronger condition `F` and a node `u`
such that the values above the successors of `u` in a large set `B` avoid `y` from the same
thresholds on. -/
theorem exists_select (hm : ArithModel W θ N) (hP : IsCodes V W x Z P) (hPN : P ∈ N)
    (hVN : powersetIn V ZFSet.omega ∈ N) (hD : Decided P Dc) (hDN : TabledIn N Dc)
    (hS : Sees V (reals N) S y) (hqN : q ∈ N) (hq : RelNames V P q)
    {K : ZFSet.{u} → ZFSet.{u} → Prop} (hK : BDef N fun ρ ↦ K (ρ 0) (ρ 1))
    (hKq : ∀ i F, natSet F ∈ P → K (zfNat i) (natSet F) →
      ∃ a, ZFSet.pair (natSet F) (ZFSet.pair (zfNat i) a) ∈ q)
    {G : ℕ → Set ℕ} (hG : Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ G p.1) {t : ℕ → Seq}
    (ht : Ar (reals N) fun p : ℕ × Seq ↦ t p.1 = p.2) (hKd : ∀ i : ℕ,
      ∃ F, natSet F ∈ P ∧ treeOf F ⊆ restrict (treeOf (G i)) (t i) ∧ K (zfNat i) (natSet F))
    (htl : ∀ i, i ≤ (t i).length) {h : ℕ → ℕ} {g : ℕ → ℕ → ℕ}
    (hg : ∀ i, ∀ e < d, ∀ m < 2 * i + e + 2, Dc (G i) e m (g e m))
    (hgy : ∀ e < d, ∀ m ≥ h e, FreeAt y (g e m)) {L : Set κ} (hL : L.Finite)
    (hLN : ∀ l ∈ L, Ar (reals N) fun i ↦ x l i = true) (hLY : L ⊆ Z) (k : ℕ) :
    ∃ i ≥ k, ∃ F ∈ reals N, ∃ E ∈ reals N, ∃ (u : Seq) (B : Set Str), natSet F ∈ P ∧
      K (zfNat i) (natSet F) ∧ F ⊆ G i ∧ E ∈ reals V ∧ weight (strings E) ≠ ∞ ∧
      Within (treeOf F) (strings E) u.length ∧ t i <+: u ∧ piece (t i) u (strings E) ⊆ S ∧
      (∃ T, ZFSet.pair (natSet F) (ZFSet.pair (zfNat i) (natSet T)) ∈ q ∧ value T y ⊆ S) ∧
      (∀ v ∈ B, u ++ [v] ∈ treeOf F) ∧ (∃ v w : Str, ¬ v = w ∧ v ∈ B ∧ w ∈ B) ∧
      (∀ v : Str, v.length = len u.length → v ∉ B → v ∈ S) ∧
      (∀ l ∈ L, lab (x l) u.length ∈ B) ∧
      (∀ v ∈ B, ∀ e < d, ∀ m ≥ h e, ∀ a, WalkVal Dc F E (u ++ [v]) e m a → FreeAt y a) ∧
      ∀ v ∈ B, ∀ e, ∃ k', ∀ m ≥ k', ∀ a, WalkVal Dc F E (u ++ [v]) e m a → FreeAt y a := by
  have hA := hm.arithClosed
  have hAV := arithClosed_reals (V := V)
  obtain ⟨F, hF, E, hE, u, hu, hs⟩ := exists_steps hm hP hPN hVN hK hG ht hKd hL hLN hLY
  have hFP := hs.mem
  obtain ⟨τ, hτ, hτi⟩ := hq.exists_relations hm hPN hP.omega hVN hqN hF hFP
    fun i ↦ hKq i _ (hFP i) (hs.req i)
  have hl := ar_late hm hP hPN hDN hF hE hFP hu d
  obtain ⟨M, hM, hMi⟩ := exists_bounds hA (A := fun i ↦ late Dc (row F i) (row E i) (u i) d i) hl
    fun i ↦ weight_all_late hP hD (hFP i)
  have hh := ar_hits hA (A := fun i ↦ late Dc (row F i) (row E i) (u i) d i) hl hu hM
  let H (i : ℕ) : Str → Set Str := late Dc (row F i) (row E i) (u i) d i
  let A (i : ℕ) : Set ℕ := comb (t i) (u i) (strings (row E i)) (H i) (M i) i (τ i)
  have hEV (i : ℕ) : Ar (reals V) fun s ↦ s ∈ strings (row E i) :=
    (ar_mem (hs.light i)).comp hAV (f := fun s : Str ↦ encode s) Primrec.encode
  obtain ⟨R, hR, hRh⟩ : ∃ Q : (ℕ × Str) × Str → Prop, Ar (reals N) Q ∧ ∀ i c v,
    v ∈ hits (u i) (H i) (M i) c ↔ Q ((i, c), v) := ⟨_, hh, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨O, hO, hOw⟩ : ∃ Q : (ℕ × Str) × ℕ → Prop, Ar (reals N) Q ∧ ∀ i c n,
    weight (hits (u i) (H i) (M i) c) ≤ 2⁻¹ ^ n ↔ Q ((i, c), n) := by
    refine ⟨_, ar_le hA (F := fun p : ℕ × Str ↦ hits (u p.1) (H p.1) (M p.1) p.2) hh,
      fun i c n ↦ le_iff.symm⟩
  obtain ⟨C, hC, hCM⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ i n, M i = n ↔ Q (i, n) :=
    ⟨_, hM, fun _ _ ↦ Iff.rfl⟩
  have hAN : Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ A p.1 := by
    have h1 := ar_piece hA (E := fun i ↦ strings (row E i)) ht hu (ar_strings hA hE)
    obtain ⟨Q, hQ, hQp⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals N) Q ∧ ∀ i v,
      v ∈ piece (t i) (u i) (strings (row E i)) ↔ Q (i, v) := ⟨_, h1, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨B, hB, hBτ⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ i n, n ∈ τ i ↔ Q (i, n) :=
      ⟨_, hτ, fun _ _ ↦ Iff.rfl⟩
    simp only [A, comb, Set.mem_ofPred_eq, hQp, hOw, hRh, hBτ, eq_comm (b := M _), hCM]
    arith hA [hQ, hB, hO, hR, hC]
  have hHw (i : ℕ) (v : Str) : weight {z | z ∈ H i v ∧ z.length < M i} ≤ 2⁻¹ ^ (2 * i) := by
    have h1 : weight (H i v) ≤ 2⁻¹ ^ (2 * i) := weight_late hP hD (hFP i)
    exact (weight_mono (T := {z | z ∈ H i v ∧ z.length < M i}) fun z hz ↦ hz.1).trans h1
  -- almost all numbers are suitable
  obtain ⟨k₁, hk₁⟩ := hS.pass (fun i ↦ {c | c.length = M i ∧
      2⁻¹ ^ i < weight (hits (u i) (H i) (M i) c)}) (by
    simp only [Set.mem_ofPred_eq, ← not_le, hOw, eq_comm (b := M _), hCM]
    arith hA [hO, hC]) fun i ↦ by
    refine (weight_mono ?_).trans (weight_heavy_le (L := len (u i).length) (K := M i) (i := i)
      (fun v ↦ {z | z ∈ H i v ∧ z.length < M i}) (hHw i))
    rintro c ⟨h1, h2⟩
    refine ⟨h1, h2.trans_le (weight_mono ?_)⟩
    rintro v ⟨h3, z, h4, h5, h6⟩
    exact ⟨h3, z, ⟨h4, h5⟩, h6⟩
  obtain ⟨Q, hQ, hQH⟩ : ∃ Q : (ℕ × Str) × Str → Prop, Ar (reals N) Q ∧ ∀ i v z,
    z ∈ H i v ↔ Q ((i, v), z) := ⟨_, hl, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨k₂, hk₂⟩ := hS.pass (fun i ↦ tail {z | ∃ v, z ∈ H i v} (M i)) (by
    have : Ar (reals N) fun p : ℕ × Str ↦ (∃ v : Str, Q ((p.1, v), p.2)) ∧ ∃ n : ℕ, C (p.1, n) ∧
      n ≤ p.2.length := by arith hA [hQ, hC]
    refine this.of_iff fun p ↦ ?_
    simp only [← hQH, ← hCM, exists_eq_left']
    rfl) fun i ↦ (hMi i).2
  obtain ⟨k₃, hk₃⟩ : ∃ k₃, ∀ l ∈ L, ∀ i ≥ k₃, ∀ z ∈ H i (lab (x l) (u i).length),
      z ≠ seg y z.length := by
    have key (l) (hl : l ∈ L) : ∃ k₃, ∀ i ≥ k₃, ∀ z ∈ H i (lab (x l) (u i).length),
        z ≠ seg y z.length := by
      refine hS.pass (fun i ↦ H i (lab (x l) (u i).length)) ?_ fun i ↦
        (weight_late hP hD (hFP i)).trans (pow_le_pow_of_le_one zero_le (by simp) (by omega))
      have h1 : Ar (reals N) fun p : (ℕ × ℕ) × Str ↦ p.2 = lab (x l) p.1.2 :=
        ar_lab hA (z := fun _ : ℕ ↦ x l) ((hLN l hl).comp hA (f := fun p : ℕ × ℕ ↦ p.2) .snd)
      obtain ⟨B, hB, hBl⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar (reals N) Q ∧ ∀ j m v,
        v = lab (x l) m ↔ Q ((j, m), v) := ⟨_, h1, fun _ _ _ ↦ Iff.rfl⟩
      obtain ⟨D, hD', hDu⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals N) Q ∧ ∀ i s, u i = s ↔ Q (i, s) :=
        ⟨_, hu, fun _ _ ↦ Iff.rfl⟩
      have : Ar (reals N) fun p : ℕ × Str ↦ ∃ (s : Seq) (v : Str), D (p.1, s) ∧
        B ((0, s.length), v) ∧ Q ((p.1, v), p.2) := by arith hA [hQ, hB, hD']
      refine this.of_iff fun ⟨i, z⟩ ↦ ?_
      simp only [← hQH, ← hBl, ← hDu]
      exact ⟨fun ⟨_, _, h1, h2, h3⟩ ↦ h1 ▸ h2 ▸ h3, fun h ↦ ⟨_, _, rfl, rfl, h⟩⟩
    clear hs hLN hLY
    induction L, hL using Set.Finite.induction_on with
    | empty => exact ⟨0, fun l hl ↦ hl.elim⟩
    | @insert a L _ _ ih =>
      obtain ⟨n, hn⟩ := ih fun l hl ↦ key l (Set.mem_insert_of_mem _ hl)
      obtain ⟨n', hn'⟩ := key a (Set.mem_insert ..)
      refine ⟨max n n', fun l hl i hi ↦ ?_⟩
      rcases hl with rfl | hl
      · exact hn' i (le_trans (le_max_right ..) hi)
      · exact hn l hl i (le_trans (le_max_left ..) hi)
  -- the choice
  obtain ⟨j, hj, hjS⟩ := hS.catch_ (fun j ↦ A (j + 3)) (hAN.comp hA (f := fun p : ℕ × ℕ ↦
    (p.1 + 3, p.2)) (by arith hA)) (fun j ↦ comb_mem (hEV _) (hτi _).1) (fun j c ↦ by
      refine (weight_comb (hs.weight_piece hP (i := j + 2) (htl _)) (hτi (j + 3)).2.2 c).trans ?_
      rw [← two_mul, pow_succ (n := j + 2), mul_comm 2, mul_assoc, ENNReal.inv_mul_cancel (by simp)
        (by simp), mul_one, ← two_mul, pow_succ (n := j + 1), mul_comm 2, mul_assoc,
        ENNReal.inv_mul_cancel (by simp) (by simp), mul_one]
      exact pow_le_pow_of_le_one zero_le (by simp) (by omega)) (max k (max k₁ (max k₂ k₃)))
  obtain ⟨i, hij⟩ : ∃ i, i = j + 3 := ⟨_, rfl⟩
  rw [← hij] at hjS
  simp only [ge_iff_le, max_le_iff] at hj
  have hc := ((hP.mem _).mp (hFP i)).2.2
  have hσ : (seg y (M i)).length = M i := length_seg ..
  have hlight : weight (hits (u i) (H i) (M i) (seg y (M i))) ≤ 2⁻¹ ^ i := by
    by_contra hw
    exact hk₁ i (by omega) (seg y (M i)) ⟨hσ, not_le.mp hw⟩ (by rw [hσ])
  have hpS : piece (t i) (u i) (strings (row E i)) ⊆ S := fun v hv ↦
    hjS ⟨0, mem_comb.mpr (.inl hv)⟩
  have hin {v : Str} (hv : v.length = len (u i).length) (h1 : v ∉ strings (row E i)) :
      u i ++ [v] ∈ treeOf (row F i) := by
    by_contra h2
    exact h1 ((hs.within i _ (hs.node i) le_rfl v).2 (hs.big i) hv h2)
  have hseg {z : Str} (hz : z = seg y z.length) (hl : z.length < M i) : z <+: seg y (M i) := by
    rw [hz]
    exact seg_prefix y hl.le
  refine ⟨i, by omega, _, row_mem hA hF i, _, row_mem hA hE i, u i,
    {v | u i ++ [v] ∈ treeOf (row F i) ∧ v ∉ hits (u i) (H i) (M i) (seg y (M i))}, hFP i,
    hs.req i, hs.le i, hs.light i, hs.small i, hs.within i, hs.above i, hpS,
    ⟨τ i, (hτi i).2.1, fun v ⟨n, hv⟩ ↦ hjS ⟨n, mem_comb.mpr (.inr (.inr hv))⟩⟩, fun v hv ↦ hv.1,
    ?_, fun v hv hvB ↦ ?_, fun l hl ↦ ⟨hs.on i l hl _ (hs.node i) le_rfl (hs.big i), ?_⟩,
    fun v hv e he m hem a ha z hz hzy ↦ ?_, fun v hv e ↦ ?_⟩
  · have hlen : 3 ≤ (u i).length := by
      have := (hs.above i).length_le
      have := htl i
      omega
    have h1 : weight {v | v ∈ strings (row E i) ∪ hits (u i) (H i) (M i) (seg y (M i)) ∧
        v.length = len (u i).length} ≤ 2⁻¹ ^ 2 := by
      have h2 : {v | v ∈ strings (row E i) ∪ hits (u i) (H i) (M i) (seg y (M i)) ∧
          v.length = len (u i).length} ⊆ tail (plus (strings (row E i))) (u i).length ∪
            hits (u i) (H i) (M i) (seg y (M i)) := by
        rintro v ⟨h3 | h3, h4⟩
        · exact .inl ⟨subset_plus _ h3, h4 ▸ (le_len _).le⟩
        · exact .inr h3
      refine (weight_mono h2).trans ((weight_union_le _ _).trans ((add_le_add (hs.tail i)
        hlight).trans ?_))
      rw [hij, ← two_mul, pow_succ, mul_comm, mul_assoc, ENNReal.inv_mul_cancel (by simp)
        (by simp), mul_one]
      exact pow_le_pow_of_le_one zero_le (by simp) (by omega)
    obtain ⟨v, w, hvw, ⟨h2, h3, -⟩, h4, h5, -⟩ := exists_two (by
      have := le_len (u i).length
      omega) h1 []
    exact ⟨v, w, hvw, ⟨hin h2 fun h ↦ h3 (.inl h), fun h ↦ h3 (.inr h)⟩,
      hin h4 fun h ↦ h5 (.inl h), fun h ↦ h5 (.inr h)⟩
  · by_cases h1 : v ∈ hits (u i) (H i) (M i) (seg y (M i))
    · exact hjS ⟨M i, mem_comb.mpr (.inr (.inl ⟨hσ, hlight, h1⟩))⟩
    · by_cases h2 : v ∈ strings (row E i)
      · exact hpS (.inr ⟨subset_plus _ h2, hv ▸ (le_len _).le⟩)
      · exact (hvB ⟨hin hv h2, h1⟩).elim
  · rintro ⟨-, z, hz, -, hzy⟩
    exact hk₃ l hl i (by omega) z hz (eq_seg hzy)
  · by_cases hmi : m < 2 * i + e + 2
    · obtain ⟨hsF, w, hw, hwa⟩ := ha
      have h1 := hD.down (hP.cut_mem (hFP i) (hw.mem hsF)) ((cut_subset _ _).trans (hs.le i))
        (hg i e he m hmi)
      exact hgy e he m hem z (hD.unique hwa h1 ▸ hz) hzy
    · have h1 : z ∈ H i v := ⟨e, m, a, he, by omega, ha, hz⟩
      by_cases h2 : z.length < M i
      · exact hv.2 ⟨(hc.tree _ v hv.1).2, z, h1, h2, hseg hzy h2⟩
      · exact hk₂ i (by omega) z ⟨⟨v, h1⟩, by omega⟩ hzy
  · have h1 := ar_walkVal hm hP hPN hDN hF hE hFP
    obtain ⟨B, hB, hBv⟩ : ∃ Q : (ℕ × Seq) × ℕ × ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ i s e m a,
      WalkVal Dc (row F i) (row E i) s e m a ↔ Q ((i, s), e, m, a) :=
        ⟨_, h1, fun _ _ _ _ _ ↦ Iff.rfl⟩
    obtain ⟨k', hk'⟩ := hS.pass (fun m ↦ {z | ∃ a, WalkVal Dc (row F i) (row E i) (u i ++ [v]) e m
      a ∧ z ∈ listSet a}) (by
        obtain ⟨s, hs'⟩ : ∃ s, s = u i ++ [v] := ⟨_, rfl⟩
        simp only [listSet, Set.mem_ofPred_eq, hBv, ← hs']
        arith hA [hB]) fun m ↦ weight_walkVal hP hD (hFP i)
    exact ⟨k', fun m hm' a ha z hz ↦ hk' m hm' z ⟨a, ha, hz⟩⟩

end TopologyByExample.Forcing.RandomGuess
