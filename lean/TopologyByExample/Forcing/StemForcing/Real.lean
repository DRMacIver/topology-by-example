/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StemForcing.Rows
public import TopologyByExample.Forcing.StemForcing.Tab

/-!
# Good states at the successors of a node

Let a good state be given at a stem, and a sequence of conditions at successors of the stem which
belongs to a countable submodel, together with the limits of the relative measures. Then infinitely
many of the conditions have good states with one more row and with more prescribed values. The
construction of the first state is similar.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomKept

open PartitionTight CreatureQSet RandomGuess MeasuredQSet Encodable

variable {ν : List ℕ} {𝒩 : Set (Set ℕ)} {a : ℕ → Bool} {S : ℕ → Set ℕ} {c : ℕ}
  {g : ℕ → ℕ → Test} {n : ℕ → ℕ}

/-- The point `a` is random over the family of sets of natural numbers, and the sequence `S` catches
all double sequences of tests with admissible values in the family. -/
structure Caught (𝒩 : Set (Set ℕ)) (a : ℕ → Bool) (S : ℕ → Set ℕ) : Prop where
  arith : ArithClosed 𝒩
  random : RandomOver 𝒩 a
  catches : ∀ e, Catches 𝒩 a S (Adm e)

/-- A relation which is arithmetical in the point and gives admissible values is caught. -/
theorem Caught.cap (h : Caught 𝒩 a S) (ε : ℕ) (R : ℕ → ℕ → List ℕ → Prop)
    (hR : Ar (adjoin 𝒩 a) fun p : ℕ × ℕ × List ℕ ↦ R p.1 p.2.1 p.2.2)
    (hRok : ∀ r q l, R r q l → Adm ε q l) (hu : ∀ r q l l', R r q l → R r q l' → l = l') :
    ∃ N, ∀ r ≥ N, ∀ q ≥ r, ∀ l, R r q l → ∀ v ∈ l, v ∈ S q :=
  Catches.adjoin h.arith h.random ((ar_adm h.arith).comp h.arith
    (f := fun p : ℕ × List ℕ ↦ (ε, p)) (.pair (.const _) .id)) (finite_adm ε) (h.catches ε) hR
      hRok hu

/-- That densities stay below one along the point is arithmetical in the point. -/
theorem ar_index {α : Type*} [Primcodable α] {𝒜 : Set (Set ℕ)} (h𝒜 : ArithClosed 𝒜)
    (ha : Ar 𝒜 fun p : ℕ × Str ↦ seg a p.1 = p.2) {d : ℕ → ℕ → Str → ℝ}
    (h : Ar 𝒜 fun p : ℕ × ℕ ↦ p.2 ∈ tab (d p.1)) {k : α → ℕ} (hk : Primrec k) {ν : α → List ℕ}
    (hν : Primrec ν) {σ : α → Vseq} (hσ : Primrec σ) :
    Ar 𝒜 fun x ↦ Below (d (k x) (encode (ν x, σ x))) a :=
  (ar_below h𝒜 ha h).comp h𝒜 (f := fun x ↦ (k x, encode (ν x, σ x)))
    (.pair hk (Primrec.encode.comp (.pair hν hσ)))

/-- The interpreted tests in the first rows. -/
def Known (c : ℕ) (g : ℕ → ℕ → Test) (e m : ℕ) (t : Test) : Prop := e < c ∧ t = g e m

/-- There is one test in each place. -/
theorem known_unique : Unique (Known c g) := fun _ _ _ _ h h' ↦ h.2.trans h'.2.symm

/-- The thresholds of the first rows. -/
def firstRows (c : ℕ) (n : ℕ → ℕ) : List ℕ := (List.range c).map fun e ↦ n e + 1

/-- The entries of the first index. -/
theorem firstRows_get {e k : ℕ} : (firstRows c n)[e]? = some (k + 1) ↔ e < c ∧ n e = k := by
  rw [firstRows, List.getElem?_map]
  by_cases he : e < c
  · simp [he]
  · simp [he]

/-- The values at the point. -/
def True' (a : ℕ → Bool) (dec : ℕ → ℕ → Test → Prop) (ν : List ℕ) (q : ℕ) : Set ℕ :=
  {v | ∃ l, v ∈ Vals dec ν q (seg a l)}

/-- Longer strings have more values. -/
theorem vals_mono {dec : ℕ → ℕ → Test → Prop} {q : ℕ} {w w' : Str} (h : w <+: w') :
    Vals dec ν q w ⊆ Vals dec ν q w' := fun _ ⟨e, n, m, t, h1, h2, h3, h4, s, h5, h6⟩ ↦
  ⟨e, n, m, t, h1, h2, h3, h4, s, h5, h6.trans h⟩

/-- The small values at the point are values at an initial segment. -/
theorem exists_true {dec : ℕ → ℕ → Test → Prop} (q b : ℕ) :
    ∃ l, ∀ v < b, v ∈ True' a dec ν q → v ∈ Vals dec ν q (seg a l) := by
  induction b with
  | zero => exact ⟨0, fun v hv ↦ by omega⟩
  | succ b ih =>
    obtain ⟨l, hl⟩ := ih
    by_cases h : b ∈ True' a dec ν q
    · obtain ⟨l', hl'⟩ := h
      refine ⟨max l l', fun v hv hvt ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hv with h1 | rfl
      · exact vals_mono (seg_prefix a (le_max_left _ _)) (hl v h1 hvt)
      · exact vals_mono (seg_prefix a (le_max_right _ _)) hl'
    · refine ⟨l, fun v hv hvt ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hv with h1 | rfl
      · exact hl v h1 hvt
      · exact (h hvt).elim

/-- The initial segments of a segment of the point. -/
theorem prefix_iff {s : Str} {l : ℕ} :
    s <+: seg a l ↔ s.length ≤ l ∧ s = seg a s.length := by
  constructor
  · intro h
    have h1 : s.length ≤ l := by simpa using h.length_le
    exact ⟨h1, List.IsPrefix.eq_of_length
      (List.prefix_of_prefix_length_le h (seg_prefix a h1) (by simp)) (by simp)⟩
  · exact fun ⟨h1, h2⟩ ↦ h2 ▸ seg_prefix a h1

/-- That a list consists of the values at the point is arithmetical in the point. -/
theorem ar_true {𝒜 : Set (Set ℕ)} (h𝒜 : ArithClosed 𝒜)
    (ha : Ar 𝒜 fun p : ℕ × Str ↦ seg a p.1 = p.2)
    (hgA : Ar 𝒜 fun p : (ℕ × ℕ) × Test ↦ g p.1.1 p.1.2 = p.2) (ν : List ℕ) :
    Ar 𝒜 fun τ : Vseq ↦ ∀ q l, τ[q]? = some l → ∀ v, v ∈ l ↔ v ∈ True' a (Known c g) ν q := by
  obtain ⟨A, hA, hAi⟩ : ∃ A : ℕ × Str → Prop, Ar 𝒜 A ∧ ∀ l w, seg a l = w ↔ A (l, w) :=
    ⟨_, ha, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨P, hP, h⟩ : ∃ P : (ℕ × ℕ) × Test → Prop, Ar 𝒜 P ∧ ∀ i m t, g i m = t ↔ P ((i, m), t) :=
    ⟨_, hgA, fun _ _ _ ↦ Iff.rfl⟩
  have h1 : Ar 𝒜 fun p : ℕ × ℕ ↦ ∃ (l : ℕ) (w : Str), A (l, w) ∧ ∃ e n m : ℕ, ∃ t : Test,
      ν[e]? = some (n + 1) ∧ n ≤ m ∧ m ≤ p.1 ∧ (e < c ∧ P ((e, m), t)) ∧
        ∃ s : Str, (p.1, s, p.2) ∈ t.2 ∧ s <+: w := by arith h𝒜 [hA, hP]
  obtain ⟨Q, hQ, hQi⟩ : ∃ Q : ℕ × ℕ → Prop, Ar 𝒜 Q ∧ ∀ q v, v ∈ True' a (Known c g) ν q ↔
      Q (q, v) := by
    refine ⟨_, h1, fun q v ↦ ?_⟩
    simp only [← hAi, ← h, exists_eq_left']
    exact exists_congr fun l ↦ exists_congr fun e ↦ exists_congr fun n ↦ exists_congr fun m ↦
      exists_congr fun t ↦ by rw [Known, eq_comm (a := t)]; rfl
  simp only [hQi, iff_def]
  arith h𝒜 [hQ]

end TopologyByExample.Forcing.RandomKept

namespace TopologyByExample.Forcing.RandomKept.Stem

open TransitiveModel PartitionTight CreatureQSet RandomGuess MeasuredQSet Encodable Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {ℙ : ForcingPoset M}
  {St : ZFSet.{u} → ZFSet.{u} → Prop} {D C v : ZFSet.{u}} {X : ℕ → ZFSet.{u}}
  {d : ℕ → Str → ℝ} {d' : ℕ → ℕ → Str → ℝ} {ν : List ℕ} {σ : Vseq} {r : ℕ → ℕ}
  {𝒩 : Set (Set ℕ)} {a : ℕ → Bool} {S : ℕ → Set ℕ}

/-- **The step.** -/
theorem exists_goodState (hD : Rows ℙ r D) (hc : Caught 𝒩 a S)
    (hr : Reads ℙ St (nm ℙ D (ν.length + 1)) C v d) (hv : IsNode ℙ St C v) (hd : tab d ∈ 𝒩) {ε : ℕ}
    (hs : GoodState a S d (ε, ν, σ)) {g : ℕ → ℕ} (hg : ∀ i, i ≤ g i)
    (hX : ∀ i, ℙ.Le (X i) C)
    (hXs : ∀ i, St (X i) (snoc v (zfNat (g i))))
    (hd' : ∀ i, Reads ℙ St (nm ℙ D (ν.length + 2)) (X i) (snoc v (zfNat (g i))) (d' i))
    (hdA : Ar 𝒩 fun p : ℕ × ℕ ↦ p.2 ∈ tab (d' p.1)) (b : ℕ) :
    ∃ i ≥ b, ∃ ε' n σ', σ <+: σ' ∧ b ≤ σ'.length ∧ σ'.length ≤ n ∧
      GoodState a S (d' i) (ε', ν ++ [n + 1], σ') := by
  have h𝒩 := hc.arith
  have h𝒜 := arithClosed_adjoin h𝒩 a
  have hseg := ar_adjoin_seg h𝒩 a
  obtain ⟨ε', -, hε⟩ := exists_adm r (ν.length + 1) 0
  have hE := down_nm hD
  have hn (i : ℕ) := (⟨hv.stemmed, hXs i⟩ : IsNode ℙ St _ _)
  have hd0 (m : ℕ) (w : Str) : 0 ≤ d m w := (hr.isDensity hv (hE _) m).nonneg w
  have hd0' (i m : ℕ) (w : Str) : 0 ≤ d' i m w := ((hd' i).isDensity (hn i) (hE _) m).nonneg w
  have hdc : Ar 𝒩 fun p : ℕ × ℕ ↦ p.2 ∈ tab d := (show Ar 𝒩 fun n : ℕ ↦ n ∈ tab d by
    simp only [Ar, decode_nat, Option.some.injEq, exists_eq_left']
    exact hd).comp h𝒩 .snd
  have hdq (q : ℚ) : Ar 𝒩 fun p : ℕ × Str ↦ d p.1 p.2 ≤ q :=
    (ar_le_rat h𝒩 (d := fun _ : ℕ ↦ d) (fun _ ↦ hd0) hdc q).comp h𝒩
      (f := fun p : ℕ × Str ↦ (0, p)) (.pair (.const _) .id)
  have hdq' (q : ℚ) := ar_le_rat h𝒩 hd0' hdA q
  have hok (e : ℕ) : Ar (adjoin 𝒩 a) fun p : ℕ × List ℕ ↦ Adm e p.1 p.2 :=
    (ar_adm h𝒜).comp h𝒜 (f := fun p : ℕ × List ℕ ↦ (e, p)) (.pair (.const _) .id)
  have hext (n : ℕ) : Primrec fun _ : ℕ ↦ ν ++ [n + 1] := .const _
  obtain ⟨i, hi, n, σ', h1, h2, h3, h4⟩ := Good.step h𝒜 (ok := Adm ε) (ok' := Adm ε')
    (B := fun σ ↦ Below (d (encode (ν, σ))) a)
    (B' := fun n σ ↦ Below (d (encode (ν ++ [n + 1], σ))) a)
    (C := fun i n σ ↦ Below (d' i (encode (ν ++ [n + 1], σ))) a) (hok ε) (hok ε')
    (ar_index h𝒜 hseg (d := fun _ ↦ d) (ar_adjoin h𝒩 hdc) (.const 0) (.const ν) .id)
    (ar_index h𝒜 hseg (ar_adjoin h𝒩 hdA) (Primrec.fst.comp .fst) (Primrec.list_append.comp
      (.const _) (Primrec.list_cons.comp (Primrec.succ.comp (Primrec.snd.comp .fst)) (.const _)))
        .snd) hs.1
    (fun σ hσ ↦ below_new_row hD hr hv (Nat.lt_succ_self _) h𝒩 hc.random hdq hσ)
    (fun n σ hσ i ↦ by
      have hl : (ν ++ [n + 1]).length ≤ ν.length + 1 := by simp
      refine Below.of_tendsto h𝒩 hc.random (D := fun k ↦ d' k (encode (ν ++ [n + 1], σ)))
        (fun k ↦ (hd' k).isDensity (hn k) (hE _) _)
        (fun q ↦ (hdq' q).comp h𝒩 (f := fun p : ℕ × Str ↦ (p.1, encode (ν ++ [n + 1], σ), p.2))
          (.pair .fst (.pair (.const _) .snd)))
        (fun q ↦ (hdq q).comp h𝒩 (f := fun w : Str ↦ (encode (ν ++ [n + 1], σ), w))
          (.pair (.const _) .id))
        (fun w ↦ tendsto_succ (j := (ν ++ [n + 1], σ)) hr
        (Nat.le_succ _) hv.stemmed hg hX hXs hd' hl w) hσ i)
    (RandomKept.Caught.cap hc ε') hs.2 (max b ε')
  refine ⟨i, le_trans (le_max_left _ _) hi, ε', n, σ', h1, le_trans (le_max_left _ _) h2, h3,
    ?_, h4⟩
  refine extends_below hD (hd' i) (hn i) (by simp) (fun dec h5 h6 q hq w ↦ ?_)
    (le_trans (le_max_right _ _) h2) h𝒩 hc.random fun q ↦ (hdq' q).comp h𝒩
      (f := fun p : ℕ × Str ↦ (i, p)) (.pair (.const _) .id)
  exact hε dec h5 h6 _ (by simp) q hq w

/-! ### The first state -/

section Start

variable {c : ℕ} {g : ℕ → ℕ → Test} {n : ℕ → ℕ} {t : ℕ → ZFSet.{u}}

/-- **Comparison of the densities at the first states.** -/
private theorem start_compare {κ i : ℕ} {Y y : ZFSet.{u}} (hD : Rows ℙ r D)
    (hr : Reads ℙ St (nm ℙ D κ) Y y d) (hy : IsNode ℙ St Y y) (hκ : c ≤ κ)
    (hg : ∀ p, ℙ.Le p Y → ∀ e < c, ∀ m < i, Dec D p e m (g e m))
    (hb : ∀ e < c, ∀ m ≥ n e, ¬ Bad a S (g e m)) {τ : Vseq} (hτ : τ.length ≤ i)
    (hτv : ∀ q l, τ[q]? = some l → ∀ v, v ∈ l ↔ v ∈ True' a (Known c g) (firstRows c n) q) :
    ∃ l₀, ∀ l ≥ l₀, d (encode (firstRows c n, τ)) (seg a l) ≤
      d (encode ((List.replicate c (i + 1), []) : Index)) (seg a l) := by
  obtain ⟨l₀, hl₀⟩ : ∃ l₀, ∀ e < c, ∀ m < i, (∀ s ∈ (g e m).1, s.length ≤ l₀) ∧
      ∀ x ∈ (g e m).2, x.2.1.length ≤ l₀ := by
    let F := (Finset.range c ×ˢ Finset.range i)
    refine ⟨F.sup fun p ↦ ((g p.1 p.2).1.map List.length).sum +
      ((g p.1 p.2).2.map fun x ↦ x.2.1.length).sum, fun e he m hm ↦ ?_⟩
    have h1 := Finset.le_sup (f := fun p : ℕ × ℕ ↦ ((g p.1 p.2).1.map List.length).sum +
      ((g p.1 p.2).2.map fun x ↦ x.2.1.length).sum) (show (e, m) ∈ F from
        Finset.mem_product.mpr ⟨Finset.mem_range.mpr he, Finset.mem_range.mpr hm⟩)
    refine ⟨fun s hs ↦ le_trans ?_ ((Nat.le_add_right _ _).trans h1), fun x hx ↦
      le_trans ?_ ((Nat.le_add_left _ _).trans h1)⟩
    · exact List.single_le_sum (by simp) _ (List.mem_map_of_mem hs)
    · exact List.single_le_sum (by simp) _
        (List.mem_map_of_mem (f := fun x : ℕ × Str × ℕ ↦ x.2.1.length) hx)
  refine ⟨l₀, fun l hl ↦ hr.le_of_ext hy (fun p s w ↦ closed_nm hD _ p s w) fun p hp w hw hlw ↦ ?_⟩
  obtain ⟨h1, -, h2⟩ := mem_dc.mp hw
  refine mem_dc.mpr ⟨h1, by simpa, .inl ?_⟩
  have hdec {e m : ℕ} {t : Test} (he : e < c) (hm : m < i) (ht : Dec D p e m t) : t = g e m :=
    hD.unique p _ _ _ _ ht (hg p hp e he m hm)
  have hshort {s : Str} (hs : s.length ≤ l₀) (hsw : s <+: w) : s <+: seg a l :=
    List.prefix_of_prefix_length_le hsw hlw (by simpa using hs.trans hl)
  rcases h2 with ⟨e, k, m, t, s, h3, h4, h5, h6, h7⟩ | ⟨q, l', h3, -, h5⟩
  · obtain ⟨he, rfl⟩ := firstRows_get.mp h3
    rcases Nat.lt_or_ge m i with hm | hm
    · obtain rfl := hdec he hm h5
      have h8 := (prefix_iff.mp (hshort ((hl₀ e he m hm).1 s h6) h7)).2
      exact (hb e he m h4 (.inl ⟨s, h6, h8⟩)).elim
    · exact ⟨e, i, m, t, s, by simp [he], hm, h5, h6, h7⟩
  · refine (h5 fun v ↦ (hτv q l' h3 v).trans ?_).elim
    have hq : q < i := (List.getElem?_eq_some_iff.mp h3).1.trans_le hτ
    constructor
    · rintro ⟨l₁, e, k, m, t, h6, h7, h8, ⟨h9, rfl⟩, s, h10, h11⟩
      have hm : m < i := by omega
      exact ⟨e, k, m, _, h6, h7, h8, hg p hp e h9 m hm, s, h10,
        (prefix_iff.mpr ⟨((hl₀ e h9 m hm).2 _ h10).trans hl, (prefix_iff.mp h11).2⟩).trans hlw⟩
    · rintro ⟨e, k, m, t, h6, h7, h8, h9, s, h10, h11⟩
      have he := (firstRows_get.mp h6).1
      obtain rfl := hdec he (by omega) h9
      exact ⟨l, e, k, m, _, h6, h7, h8, ⟨he, rfl⟩, s, h10, hshort ((hl₀ e he m (by omega)).2 _ h10)
        h11⟩

/-- **The first state.** -/
theorem exists_first_goodState (hD : Rows ℙ r D) (hc : Caught 𝒩 a S)
    (hS : Stemmed ℙ St) (hXs : ∀ i, St (X i) (t i))
    (hd' : ∀ i, Reads ℙ St (nm ℙ D (c + 1)) (X i) (t i) (d' i))
    (hdA : Ar 𝒩 fun p : ℕ × ℕ ↦ p.2 ∈ tab (d' p.1))
    (hgA : Ar 𝒩 fun p : (ℕ × ℕ) × Test ↦ g p.1.1 p.1.2 = p.2)
    (hg : ∀ i p, ℙ.Le p (X i) → ∀ e < c, ∀ m < i, Dec D p e m (g e m))
    (hb : ∀ e < c, ∀ m ≥ n e, ¬ Bad a S (g e m)) :
    ∃ i ε σ, GoodState a S (d' i) (ε, firstRows c n, σ) := by
  classical
  have h𝒩 := hc.arith
  have h𝒜 := arithClosed_adjoin h𝒩 a
  have hseg := ar_adjoin_seg h𝒩 a
  obtain ⟨ε, -, hε⟩ := exists_adm r c 0
  have hE := down_nm hD
  have hn (i : ℕ) := (⟨hS, hXs i⟩ : IsNode ℙ St _ _)
  have hd0' (i m : ℕ) (w : Str) : 0 ≤ d' i m w := ((hd' i).isDensity (hn i) (hE _) m).nonneg w
  have hdq' (q : ℚ) := ar_le_rat h𝒩 hd0' hdA q
  have hlen : (firstRows c n).length = c := by simp [firstRows]
  have hok : Ar (adjoin 𝒩 a) fun p : ℕ × List ℕ ↦ Adm ε p.1 p.2 :=
    (ar_adm h𝒜).comp h𝒜 (f := fun p : ℕ × List ℕ ↦ (ε, p)) (.pair (.const _) .id)
  have hsm : SmallRows r (Known c g) := by
    rintro e m _ ⟨he, rfl⟩
    exact hD.small (X (m + 1)) e m _
      (hg (m + 1) _ (.refl (hS.mem (hXs _))) e he m (Nat.lt_succ_self m))
  let B (τ : Vseq) : Prop :=
    ∀ q l, τ[q]? = some l → ∀ v, v ∈ l ↔ v ∈ True' a (Known c g) (firstRows c n) q
  have hval {q v : ℕ} (hv : v ∈ True' a (Known c g) (firstRows c n) q) : v < Num.P q := by
    obtain ⟨l, e, k, m, t, -, -, -, h1, s, h2, -⟩ := hv
    exact ((hsm e m t h1).level q s v h2).2
  have hsnoc {τ : Vseq} {l : List ℕ} (h1 : B τ)
      (h2 : ∀ v, v ∈ l ↔ v ∈ True' a (Known c g) (firstRows c n) τ.length) : B (τ ++ [l]) := by
    intro q l' h3
    rcases Nat.lt_trichotomy q τ.length with h4 | rfl | h4
    · rw [List.getElem?_append_left h4] at h3
      exact h1 q l' h3
    · rw [List.getElem?_append_right le_rfl] at h3
      simp only [Nat.sub_self, List.getElem?_cons_zero, Option.some.injEq] at h3
      exact h3 ▸ h2
    · rw [List.getElem?_eq_none (by simp; omega)] at h3
      exact (Option.some_ne_none _ h3.symm).elim
  have htrue (q : ℕ) : ∃ w, ∀ v, v ∈ Vals (Known c g) (firstRows c n) q w ↔
      v ∈ True' a (Known c g) (firstRows c n) q := by
    obtain ⟨l, hl⟩ := exists_true (a := a) (dec := Known c g) (ν := firstRows c n) q (Num.P q)
    exact ⟨seg a l, fun v ↦ ⟨fun h ↦ ⟨l, h⟩, fun h ↦ hl v (hval h) h⟩⟩
  obtain ⟨σ₀, hσ₀, hBσ₀⟩ : ∃ σ₀ : Vseq, σ₀.length = ε ∧ B σ₀ := by
    clear hε hok
    induction ε with
    | zero => exact ⟨[], rfl, fun q l h ↦ by simp at h⟩
    | succ ε ih =>
      obtain ⟨τ, rfl, h2⟩ := ih
      refine ⟨τ ++ [(List.range (Num.P τ.length)).filter
        (· ∈ True' a (Known c g) (firstRows c n) τ.length)], by simp, hsnoc h2 fun v ↦ ?_⟩
      simp only [List.mem_filter, List.mem_range, decide_eq_true_eq, and_iff_right_iff_imp]
      exact hval
  have hcatch {q : ℕ} {v : ℕ} (hv : v ∈ True' a (Known c g) (firstRows c n) q) : v ∈ S q := by
    obtain ⟨l, e, k, m, t, h1, h2, -, ⟨h3, rfl⟩, s, h4, h5⟩ := hv
    obtain ⟨-, rfl⟩ := firstRows_get.mp h1
    by_contra h6
    exact hb e h3 m h2 (.inr ⟨q, s, v, h4, (prefix_iff.mp h5).2, h6⟩)
  have hj : Primrec fun k : ℕ ↦ encode ((List.replicate c (k + 1), []) : Index) := by
    refine Primrec.encode.comp (.pair ?_ (.const _))
    exact (Primrec.list_map (.const (List.range c))
      (Primrec.succ.comp₂ (Primrec.fst.to₂ (β := ℕ)))).of_eq fun k ↦ by simp [List.map_const']
  obtain ⟨N, hN⟩ := eventually_small h𝒩 hc.random
    (D := fun k ↦ d' k (encode ((List.replicate c (k + 1), []) : Index)))
    (fun k ↦ (hd' k).isDensity (hn k) (hE _) _) (fun q ↦ (hdq' q).comp h𝒩
      (f := fun p : ℕ × Str ↦ (p.1, encode ((List.replicate c (p.1 + 1), []) : Index), p.2))
        (.pair .fst (.pair (hj.comp .fst) .snd)))
    (C := 2 * c) (fun k ↦ (small_nil hD (hd' k) (hn k) (n := k) fun e k' h ↦ by
      have h1 := (List.getElem?_eq_some_iff.mp h).2
      simp only [List.getElem_replicate] at h1
      omega).trans_eq (by simp)) (q := 1 / 2) (by norm_num)
  have hgood : Good (Adm ε) S B σ₀ := by
    refine ⟨hBσ₀, fun τ hτ q l hl v hv ↦ hcatch ?_⟩
    rcases Nat.lt_or_ge q σ₀.length with h6 | h6
    · refine (hBσ₀ q l ?_ v).mp hv
      rw [List.getElem?_eq_getElem h6, ← List.prefix_iff_getElem?.mp hτ.1 q h6, hl]
    · have h7 := (hτ.2 q l h6 hl).2.1
      have h8 : q < τ.length := (List.getElem?_eq_some_iff.mp hl).1
      refine (h7 q l ?_ v).mp hv
      rw [List.getElem?_append_right (by simp)]
      simp [Nat.min_eq_left h8.le]
  obtain ⟨i, -, -, σ', -, h2, -, h4⟩ := Good.step h𝒜 (ok := Adm ε) (ok' := Adm ε) (B := B)
    (B' := fun _ ↦ B) (C := fun i _ σ ↦ Below (d' i (encode (firstRows c n, σ))) a) hok hok
    (ar_true h𝒜 hseg (ar_adjoin h𝒩 hgA) _)
    (ar_index h𝒜 hseg (ar_adjoin h𝒩 hdA) (Primrec.fst.comp .fst) (.const _) .snd)
    (σ := σ₀) (fun τ hτ h ↦ by
      obtain ⟨w, hw⟩ := htrue τ.length
      obtain ⟨l, hl, hlv⟩ := hε (Known c g) known_unique hsm (firstRows c n) hlen.le τ.length
        (hσ₀ ▸ hτ) w
      exact ⟨l, hl, hsnoc h fun v ↦ (hlv v).trans (hw v)⟩)
    (fun τ h ↦ ⟨0, fun _ _ ↦ h⟩)
    (fun _ τ h i ↦ by
      let k := max i (max N τ.length)
      obtain ⟨l₀, hl₀⟩ := start_compare hD (hd' k) (hn k) (Nat.le_succ c) (hg k) hb
        (show τ.length ≤ k by omega) h
      exact ⟨k, le_max_left _ _, 1 / 2, by norm_num, l₀, fun l hl ↦
        (hl₀ l hl).trans ((hN k (by omega) l).trans_eq (by norm_num))⟩)
    (RandomKept.Caught.cap hc ε) hgood ε
  refine ⟨i, ε, σ', ?_, h4⟩
  refine extends_below hD (hd' i) (hn i) (by rw [hlen]; exact Nat.le_succ c)
    (fun dec h5 h6 q hq w ↦ hε dec h5 h6 _ hlen.le q hq w) h2 h𝒩 hc.random fun q ↦
      (hdq' q).comp h𝒩 (f := fun p : ℕ × Str ↦ (i, p)) (.pair (.const _) .id)

end Start

end TopologyByExample.Forcing.RandomKept.Stem
