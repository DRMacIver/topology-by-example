/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeSelect
public import TopologyByExample.Forcing.RandomGuess.CodeGeneric

/-!
# A fusion which keeps names away from a point

Let `y` be a point which passes the light sets of a submodel, and let the set `S` catch the
relations of the submodel at `y`. By fusion we construct a condition for the forcing which codes a
set such that all names in the submodel for sequences of lists avoid `y` from some place on, and
such that all names for sequences of relations are caught by `S`. A state of the fusion consists of
a condition with a node and a light set, and of a list of thresholds for finitely many names.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {θ N P : ZFSet.{u}}
  {κ : Type*} {x : κ → ℕ → Bool} {Z : Set κ} {S : Set Str} {y : ℕ → Bool} {z z' : ℕ → ℕ → Bool}
  {e e' : ℕ → Prop} {b : Set ℕ} {Dc : Set ℕ → ℕ → ℕ → ℕ → Prop} {Rq : ℕ → Set ℕ → Prop} {c₀ : ℕ}

/-- The names and the requirements which are treated in the fusion. The names with numbers less than
`c₀ + k` are given by a table in the submodel. The requirement with number `k` is met by conditions
in a dense open set which is definable in the submodel if they decide that a term of a sequence of
relations is caught. -/
structure Agenda (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W] (N P : ZFSet.{u})
    (S : Set Str) (y : ℕ → Bool) (Dc : Set ℕ → ℕ → ℕ → ℕ → Prop) (Rq : ℕ → Set ℕ → Prop)
    (c₀ : ℕ) : Prop where
  names : Decided P Dc
  ar_names : ∀ b ∈ reals W, Ar (reals W) fun p : (ℕ × ℕ × ℕ) × ℕ ↦
    Dc (row b p.2) p.1.1 p.1.2.1 p.1.2.2
  ar_req : ∀ b ∈ reals W, Ar (reals W) fun p : ℕ × ℕ ↦ Rq p.1 (row b p.2)
  table : ∀ k, ∃ Dc', Decided P Dc' ∧ TabledIn N Dc' ∧
    ∀ F e m a, e < c₀ + k → (Dc' F e m a ↔ Dc F e m a)
  reads : ∀ Dc', Decided P Dc' → TabledIn N Dc' → ∀ F, natSet F ∈ P → ∀ d,
    ∃ F' ⊆ F, natSet F' ∈ P ∧ ReadsC Dc' F' d
  req : ∀ k, ∃ K : ZFSet.{u} → Prop, BDef N (fun ρ ↦ K (ρ 1)) ∧
    (∀ F F', natSet F' ∈ P → F' ⊆ F → K (natSet F) → K (natSet F')) ∧
    (∀ F, natSet F ∈ P → ∃ F' ⊆ F, natSet F' ∈ P ∧ K (natSet F')) ∧
    ∃ q ∈ N, RelNames V P q ∧ ∀ F, natSet F ∈ P → K (natSet F) → ∀ n ≥ k, ∀ T,
      ZFSet.pair (natSet F) (ZFSet.pair (zfNat n) (natSet T)) ∈ q → value T y ⊆ S → Rq k F

/-- A state at time `k` with a list `l` of thresholds for the first `c₀ + k` names. -/
structure StageAt (V : Set ZFSet.{u}) (P : ZFSet.{u}) (S : Set Str) (y : ℕ → Bool)
    (z z' : ℕ → ℕ → Bool) (e' : ℕ → Prop) (b : Set ℕ) (Dc : Set ℕ → ℕ → ℕ → ℕ → Prop)
    (Rq : ℕ → Set ℕ → Prop) (c₀ k : ℕ) (s : CodeState) (l : List ℕ) : Prop where
  carries : CodeCarries V P S z (fun _ ↦ False) b k s
  length : l.length = c₀ + k
  reads : ReadsC Dc (row b s.1) (c₀ + k)
  free : ∀ i h : ℕ, l[i]? = some h → ∀ m : ℕ, h ≤ m → ∀ a : ℕ,
    WalkVal Dc (row b s.1) (row b s.2.1) s.2.2 i m a → FreeAt y a
  off : ∀ j < k, e' j → ∃ m, treeOf (row b s.1) ⊆ avoid (treeOf (row b s.1)) (z' j) m
  req : ∀ j, k = j + 1 → Rq j (row b s.1)
  now : ∀ j, k = j + 1 → ∀ i m : ℕ, i < c₀ + j → m < j → ∃ a, Dc (row b s.1) i m a ∧
    ∀ h, l[i]? = some h → h ≤ m → FreeAt y a

/-- States are arithmetical. -/
theorem ar_stageAt (h : Lists V W N P x Z S z z' (fun _ ↦ False) e e' b)
    (hg : Agenda V W N P S y Dc Rq c₀) (hVW : V ⊆ W) (hy : Ar (reals W) fun i ↦ y i = true) :
    Ar (reals W) fun p : ℕ × CodeState × List ℕ ↦
      StageAt V P S y z z' e' b Dc Rq c₀ p.1 p.2.1 p.2.2 := by
  have hA := arithClosed_reals (V := W)
  have h1 := ar_carries h.mem h.conds h.light (ar_mono hVW h.small.1) h.far h.ar_f
  have h2 := ar_treeOf hA h.mem
  have h3 := ar_lab hA h.near
  have h4 := h.ar_e'
  have h5 := ar_walk hA (T := fun i ↦ treeOf (row b i)) (E := fun i ↦ strings (row b i)) h2
    (ar_strings hA h.mem)
  have h5 : Ar (reals W) fun p : (ℕ × ℕ) × Seq × Seq ↦
      IsWalk (treeOf (row b p.1.1)) (strings (row b p.1.2)) p.2.1 p.2.2 :=
    ar_walk hA (T := fun i : ℕ × ℕ ↦ treeOf (row b i.1)) (E := fun i : ℕ × ℕ ↦
      strings (row b i.2)) (h2.comp hA (f := fun p : (ℕ × ℕ) × Seq ↦ (p.1.1, p.2)) (by arith hA))
        ((ar_strings hA h.mem).comp hA (f := fun p : (ℕ × ℕ) × Str ↦ (p.1.2, p.2)) (by arith hA))
  obtain ⟨b', hb', hbr⟩ : ∃ b' ∈ reals W, ∀ (c : ℕ) (w : Seq),
      row b' (encode (c, w)) = cut (row b c) w := by
    have h6 := ar_cut hA (F := row b) (ar_row hA h.mem)
    obtain ⟨Q, hQ, hQb⟩ : ∃ Q : (ℕ × Seq) × ℕ → Prop, Ar (reals W) Q ∧ ∀ c w n,
      n ∈ cut (row b c) w ↔ Q ((c, w), n) := ⟨_, h6, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨b', hb', h7⟩ := exists_row_eq hA (F := fun n ↦ {m | ∃ (c : ℕ) (w : Seq),
      encode (c, w) = n ∧ Q ((c, w), m)}) (by
        have : Ar (reals W) fun p : ℕ × ℕ ↦ ∃ (c : ℕ) (w : Seq), encode (c, w) = p.1 ∧
          Q ((c, w), p.2) := by arith hA [hQ]
        exact this)
    refine ⟨b', hb', fun c w ↦ ?_⟩
    rw [h7]
    ext m
    rw [hQb]
    constructor
    · rintro ⟨c', w', he, h⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective he)
      exact h
    · exact fun h ↦ ⟨c, w, rfl, h⟩
  have h6 := hg.ar_names b' hb'
  have h7 := hg.ar_names b h.mem
  have h8 := hg.ar_req b h.mem
  have h9 : Ar (reals W) fun a : ℕ ↦ FreeAt y a := by
    have h1 := ar_seg hA (z := fun _ : ℕ ↦ y) (hy.comp hA (f := fun p : ℕ × ℕ ↦ p.2) .snd)
    obtain ⟨Q, hQ, hQb⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals W) Q ∧ ∀ i s,
      s = seg y s.length ↔ Q (i, s) := ⟨_, h1, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals W) fun a : ℕ ↦ ∀ s : Str, (∃ l : List Str, encode l = a ∧ s ∈ l) →
      ¬ Q (0, s) := by arith hA [hQ]
    refine this.of_iff fun a ↦ ?_
    simp only [← hQb]
    rfl
  obtain ⟨T, hT, hTt⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals W) Q ∧ ∀ i s,
    s ∈ treeOf (row b i) ↔ Q (i, s) := ⟨_, h2, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨B, hB, hBl⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar (reals W) Q ∧ ∀ j m v,
    v = lab (z' j) m ↔ Q ((j, m), v) := ⟨_, h3, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨C, hC, hCs⟩ : ∃ Q : ℕ × CodeState → Prop, Ar (reals W) Q ∧ ∀ k s,
    CodeCarries V P S z (fun _ ↦ False) b k s ↔ Q (k, s) := ⟨_, h1, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨O, hO, hOw⟩ : ∃ Q : (ℕ × ℕ) × Seq × Seq → Prop, Ar (reals W) Q ∧ ∀ c a s w,
    IsWalk (treeOf (row b c)) (strings (row b a)) s w ↔ Q ((c, a), s, w) :=
      ⟨_, h5, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨D, hD, hDc⟩ : ∃ Q : (ℕ × ℕ × ℕ) × ℕ → Prop, Ar (reals W) Q ∧ ∀ n i m a,
    Dc (row b' n) i m a ↔ Q ((i, m, a), n) := ⟨_, h6, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨D', hD', hDc'⟩ : ∃ Q : (ℕ × ℕ × ℕ) × ℕ → Prop, Ar (reals W) Q ∧ ∀ n i m a,
    Dc (row b n) i m a ↔ Q ((i, m, a), n) := ⟨_, h7, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨R, hR, hRq⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals W) Q ∧ ∀ k c,
    Rq k (row b c) ↔ Q (k, c) := ⟨_, h8, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨A, hA', hAy⟩ : ∃ Q : ℕ → Prop, Ar (reals W) Q ∧ ∀ a, FreeAt y a ↔ Q a :=
    ⟨_, h9, fun _ ↦ Iff.rfl⟩
  have r1 : Ar (reals W) fun p : ℕ × CodeState × List ℕ ↦ C (p.1, p.2.1) ∧
      p.2.2.length = c₀ + p.1 ∧
      (∀ i : ℕ, i < c₀ + p.1 → ∀ m : ℕ, ∃ n : ℕ, ∀ t : Seq, T (p.2.1.1, t) → n ≤ t.length →
        ∃ a : ℕ, D ((i, m, a), encode (p.2.1.1, t))) := by
    arith hA [hC, hT, hD]
  have r2 : Ar (reals W) fun p : ℕ × CodeState × List ℕ ↦
      (∀ i h : ℕ, p.2.2[i]? = some h → ∀ m : ℕ, h ≤ m → ∀ a : ℕ, (T (p.2.1.1, p.2.1.2.2) ∧
        ∃ w : Seq, O ((p.2.1.1, p.2.1.2.1), p.2.1.2.2, w) ∧ D ((i, m, a), encode (p.2.1.1, w))) →
          A a) ∧
      (∀ j : ℕ, j < p.1 → e' j → ∃ m : ℕ, ∀ t : Seq, T (p.2.1.1, t) → ∀ (i : ℕ) (v : Str),
        m ≤ i → t[i]? = some v → ¬ B ((j, i), v)) := by
    arith hA [hT, hB, hO, hD, hA', h4]
  have r3 : Ar (reals W) fun p : ℕ × CodeState × List ℕ ↦
      (∀ j : ℕ, p.1 = j + 1 → R (j, p.2.1.1)) ∧
      ∀ j : ℕ, p.1 = j + 1 → ∀ i m : ℕ, i < c₀ + j → m < j → ∃ a : ℕ,
        D' ((i, m, a), p.2.1.1) ∧ ∀ h : ℕ, p.2.2[i]? = some h → h ≤ m → A a := by
    arith hA [hD', hR, hA']
  refine (r1.and hA (r2.and hA r3)).of_iff fun ⟨k, ⟨c, a, s⟩, l⟩ ↦ ?_
  simp only [← hTt, ← hBl, ← hCs, ← hOw, ← hDc, ← hDc', ← hRq, ← hAy, hbr]
  constructor
  · rintro ⟨⟨h1, h2, h3⟩, ⟨h4, h5⟩, h6, h7⟩
    exact ⟨h1, h2, h3, h4, fun j hj hej ↦ (h5 j hj hej).imp fun m h t ht ↦
      ⟨ht, fun i hi h8 ↦ h t ht i _ hi h8 rfl⟩, h6, h7⟩
  · rintro ⟨h1, h2, h3, h4, h5, h6, h7⟩
    refine ⟨⟨h1, h2, h3⟩, ⟨h4, fun j hj hej ↦ (h5 j hj hej).imp fun m h t ht i v hi hv he ↦ ?_⟩,
      h6, h7⟩
    exact (h ht).2 i hi (he ▸ hv)

/-- Values along walks depend only on the decisions of the name. -/
theorem WalkVal.congr {Dc' : Set ℕ → ℕ → ℕ → ℕ → Prop} {F E : Set ℕ} {s : Seq} {i m a : ℕ}
    (h : ∀ F, Dc F i m a → Dc' F i m a) (hw : WalkVal Dc F E s i m a) :
    WalkVal Dc' F E s i m a :=
  ⟨hw.1, hw.2.imp fun _ hw ↦ ⟨hw.1, h _ hw.2⟩⟩

variable (hm : ArithModel W θ N) (hP : IsCodes V W x Z P) (hPN : P ∈ N)
  (hVN : powersetIn V ZFSet.omega ∈ N) (h : Lists V W N P x Z S z z' (fun _ ↦ False) e e' b)
  (hg : Agenda V W N P S y Dc Rq c₀) (hS : Sees V (reals N) S y)

include hm hP hPN hVN h hg hS

/-- **The next condition.** Suppose that conditions `G i` decide more and more places of the first
`d` names. There is a stronger condition which meets the requirement `j` and reads the first
`c₀ + k` names, with a node which has many good successors. -/
theorem Agenda.exists_next {d k : ℕ} (hd : d ≤ c₀ + k) {G : ℕ → Set ℕ}
    (hG : Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ G p.1) (hGP : ∀ i, natSet (G i) ∈ P) {t : ℕ → Seq}
    (ht : Ar (reals N) fun p : ℕ × Seq ↦ t p.1 = p.2) (htG : ∀ i, t i ∈ treeOf (G i))
    (htl : ∀ i, i ≤ (t i).length) {n : ℕ → ℕ} {g : ℕ → ℕ → ℕ}
    (hgi : ∀ i, ∀ e < d, ∀ m < 2 * i + e + 2, Dc (G i) e m (g e m))
    (hgy : ∀ e < d, ∀ m ≥ n e, FreeAt y (g e m)) {L : Set κ} (hL : L.Finite)
    (hLN : ∀ l ∈ L, Ar (reals N) fun i ↦ x l i = true) (hLY : L ⊆ Z) (j : ℕ) :
    ∃ i ≥ j, ∃ (c a : ℕ) (u : Seq) (B : Set Str), natSet (row b c) ∈ P ∧ row b c ⊆ G i ∧
      ReadsC Dc (row b c) (c₀ + k) ∧ Rq j (row b c) ∧ t i <+: u ∧
      piece (t i) u (strings (row b a)) ⊆ S ∧ (∀ v ∈ B, u ++ [v] ∈ treeOf (row b c)) ∧
      (∃ v w : Str, ¬ v = w ∧ v ∈ B ∧ w ∈ B) ∧
      (∀ v : Str, v.length = len u.length → v ∉ B → v ∈ S) ∧
      (∀ l ∈ L, lab (x l) u.length ∈ B) ∧
      (∀ v ∈ B, ∀ k', CodeCarries V P S z (fun _ ↦ False) b k' (c, a, u ++ [v])) ∧
      (∀ v ∈ B, ∀ e < d, ∀ m ≥ n e, ∀ a',
        WalkVal Dc (row b c) (row b a) (u ++ [v]) e m a' → FreeAt y a') ∧
      ∀ v ∈ B, ∀ e < c₀ + k, ∃ k', ∀ m ≥ k', ∀ a',
        WalkVal Dc (row b c) (row b a) (u ++ [v]) e m a' → FreeAt y a' := by
  have hne := hm.nonempty
  have hω := hm.omega
  obtain ⟨Dc', hD, hDN, hDc⟩ := hg.table k
  obtain ⟨K₀, hK₀, hKo, hKd, q, hqN, hq, hKR⟩ := hg.req j
  obtain ⟨K₁, hK₁, hKr⟩ := hDN.reads hm hP hPN (c₀ + k)
  let K (i F : ZFSet.{u}) : Prop := K₀ F ∧ K₁ F ∧ ∃ a ∈ powersetIn V ZFSet.omega,
    ZFSet.pair F (ZFSet.pair i a) ∈ q
  have hK : BDef N fun ρ ↦ K (ρ 0) (ρ 1) := by bdef hne [hK₀, hK₁]
  obtain ⟨i, hi, F, hF, E, hE, u, B, h1, h2, h3, h4, h5, h6, h7, h8, ⟨T, h9, h10⟩, h11, h12, h13,
    h14, h15, h16⟩ := exists_select hm hP hPN hVN hD hDN hS hqN hq hK
      (fun i F _ ⟨_, _, a, _, ha⟩ ↦ ⟨a, ha⟩) hG ht (fun i ↦ by
        have h1 := hP.cut_mem (hGP i) (htG i)
        obtain ⟨F₁, hF₁, hFP₁, hK₁'⟩ := hKd _ h1
        obtain ⟨F₂, hF₂, hFP₂, a, ha⟩ := hq.dense F₁ hFP₁ i
        obtain ⟨F₃, hF₃, hFP₃, hr⟩ := hg.reads Dc' hD hDN F₂ hFP₂ (c₀ + k)
        obtain ⟨T, hT, rfl, -⟩ := hq.small ha
        refine ⟨F₃, hFP₃, fun s hs ↦ treeOf_cut (G i) (t i) ▸ hF₁ (hF₂ (hF₃ hs)),
          hKo _ _ hFP₃ (hF₃.trans hF₂) hK₁', (hKr _ hFP₃).mpr hr, _,
          (mem_powersetIn omega_mem).mpr ⟨hT, natSet_subset _⟩, hq.down hFP₃ hF₃ ha⟩) htl
      (fun i e he m hm' ↦ (hDc _ e m _ (by omega)).mpr (hgi i e he m hm')) hgy hL hLN hLY j
  obtain ⟨c, rfl⟩ := (h.rows _).mp hF
  obtain ⟨a, rfl⟩ := (h.rows _).mp hE
  have hr := (hKr _ h1).mp h2.2.1
  have hw {s : Seq} {i m a' : ℕ} (hi : i < c₀ + k)
      (hv : WalkVal Dc (row b c) (row b a) s i m a') : WalkVal Dc' (row b c) (row b a) s i m a' :=
    hv.congr fun F ↦ (hDc F i m a' hi).mpr
  refine ⟨i, hi, c, a, u, B, h1, h3, fun e he m ↦ (hr e he m).imp fun n hn t ht hl ↦
    (hn t ht hl).imp fun a' ↦ (hDc _ e m a' he).mp, hKR _ h1 h2.1 i hi T h9 h10, h7, h8, h11, h12,
    h13, h14, fun v hv k' ↦ ⟨h1, h4, h5, fun r hr hl ↦ h6 r hr (le_trans (by simp) hl), h11 v hv,
      fun v' hv' hl ↦ h8 (.inr ⟨hv', le_trans (by simp) hl⟩), fun _ _ _ _ _ hf ↦ hf.elim⟩,
    fun v hv e he m hm' a' ha' ↦ h15 v hv e he m hm' a' (hw (by omega) ha'), fun v hv e he ↦
      (h16 v hv e).imp fun k' hk' m hm' a' ha' ↦ hk' m hm' a' (hw he ha')⟩

omit hVN hS in
/-- The conditions along the walk of a state which decide more and more places of the names. -/
theorem StageAt.exists_walk {k : ℕ} {s : CodeState} {l : List ℕ}
    (hs : StageAt V P S y z z' e' b Dc Rq c₀ k s l) : ∃ t : ℕ → Seq,
      (Ar (reals N) fun p : ℕ × Seq ↦ t p.1 = p.2) ∧ ∀ i,
        IsWalk (treeOf (row b s.1)) (strings (row b s.2.1)) s.2.2 (t i) ∧
          s.2.2.length + i ≤ (t i).length ∧ ∀ e < c₀ + k, ∀ m < 2 * i + e + 2,
            ∃ a, Dc (cut (row b s.1) (t i)) e m a := by
  have hA := hm.arithClosed
  have hcG := ((hP.mem _).mp hs.carries.mem).2.2
  have hG := (h.rows _).mpr ⟨s.1, rfl⟩
  have hE := (h.rows _).mpr ⟨s.2.1, rfl⟩
  obtain ⟨Dc', hD, hDN, hDc⟩ := hg.table k
  have hconst {G : Set ℕ} (hG : G ∈ reals N) : ∃ F ∈ reals N, ∀ i, row F i = G := by
    have h1 : Ar (reals N) fun n : ℕ ↦ n ∈ G := by simpa [Ar] using hG
    exact exists_row_eq hA (F := fun _ ↦ G) (h1.comp hA (f := fun p : ℕ × ℕ ↦ p.2) .snd)
  obtain ⟨F, hF, hFr⟩ := hconst hG
  obtain ⟨E, hE', hEr⟩ := hconst hE
  have hw := ar_walk hA (T := fun i : ℕ ↦ treeOf (row F i)) (E := fun i : ℕ ↦ strings (row E i))
    (ar_treeOf hA hF) (ar_strings hA hE')
  have hc := ar_cut_decided hm hP hPN hDN hF fun i ↦ hFr i ▸ hs.carries.mem
  simp only [hFr, hEr] at hw hc
  obtain ⟨Q, hQ, hQw⟩ : ∃ Q : ℕ × Seq × Seq → Prop, Ar (reals N) Q ∧ ∀ i r t,
    IsWalk (treeOf (row b s.1)) (strings (row b s.2.1)) r t ↔ Q (i, r, t) :=
      ⟨_, hw, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨C, hC, hCc⟩ : ∃ Q : (ℕ × Seq) × ℕ × ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ i w e m a,
    (w ∈ treeOf (row b s.1) ∧ Dc' (cut (row b s.1) w) e m a) ↔ Q ((i, w), e, m, a) :=
      ⟨_, hc, fun _ _ _ _ _ ↦ Iff.rfl⟩
  have hR : Ar (reals N) fun p : ℕ × Seq ↦ Q (0, s.2.2, p.2) ∧
      s.2.2.length + p.1 ≤ p.2.length ∧ ∀ e : ℕ, e < c₀ + k → ∀ m : ℕ, m < 2 * p.1 + e + 2 →
        ∃ a : ℕ, C ((0, p.2), e, m, a) := by arith hA [hQ, hC, Primrec.nat_mul]
  obtain ⟨t, ht, htR⟩ := exists_fun hA (R := fun i t ↦ IsWalk (treeOf (row b s.1))
    (strings (row b s.2.1)) s.2.2 t ∧ s.2.2.length + i ≤ t.length ∧ ∀ e : ℕ, e < c₀ + k →
      ∀ m : ℕ, m < 2 * i + e + 2 → ∃ a : ℕ, t ∈ treeOf (row b s.1) ∧
        Dc' (cut (row b s.1) t) e m a) (hR.of_iff fun p ↦ by simp only [← hQw, ← hCc]) fun i ↦ by
    choose! n hn using hs.reads
    let M := (Finset.range (c₀ + k)).sup fun e ↦ (Finset.range (2 * i + e + 2)).sup (n e)
    have hM {e m : ℕ} (he : e < c₀ + k) (hm' : m < 2 * i + e + 2) : n e m ≤ M :=
      (Finset.le_sup (f := n e) (Finset.mem_range.mpr hm')).trans (Finset.le_sup
        (f := fun e ↦ (Finset.range (2 * i + e + 2)).sup (n e)) (Finset.mem_range.mpr he))
    obtain ⟨t, h1, h2, h3⟩ := hcG.exists_walk hs.carries.within hs.carries.node le_rfl
      (show s.2.2.length ≤ s.2.2.length + (i + M) by omega)
    refine ⟨t, h2, by omega, fun e he m hm' ↦ ?_⟩
    obtain ⟨a, ha⟩ := hn e he m t h1 ((hM he hm').trans (by omega))
    exact ⟨a, h1, (hDc _ e m a he).mpr ha⟩
  exact ⟨t, ht, fun i ↦ ⟨(htR i).1, (htR i).2.1, fun e he m hm' ↦ ((htR i).2.2 e he m hm').imp
    fun a ha ↦ (hDc _ e m a he).mp ha.2⟩⟩

/-- **The step of the fusion.** -/
theorem StageAt.exists_step (hRe : ∀ j, e' j → ∀ F, natSet F ∈ P → Rq j F →
      ∃ m, treeOf F ⊆ avoid (treeOf F) (z' j) m) {k : ℕ} {s : CodeState} {l : List ℕ}
    (hs : StageAt V P S y z z' e' b Dc Rq c₀ k s l) :
    ∃ (c a : ℕ) (u : Seq) (B : Set Str) (g : Str → ℕ), s.2.2 <+: u ∧ row b c ⊆ row b s.1 ∧
      (∀ v ∈ B, StageAt V P S y z z' e' b Dc Rq c₀ (k + 1) (c, a, u ++ [v]) (l ++ [g v])) ∧
      (∃ v w : Str, ¬ v = w ∧ v ∈ B ∧ w ∈ B) ∧
      (∀ (n : ℕ) (v : Str), s.2.2.length ≤ n → u[n]? = some v → v ∈ S) ∧
      (∀ v : Str, v.length = len u.length → v ∉ B → v ∈ S) ∧
      ∀ j < k, e j → lab (z' j) u.length ∈ B := by
  classical
  have hA := hm.arithClosed
  have hcs := hs.carries
  obtain ⟨t, ht, htw⟩ := hs.exists_walk hm hP hPN h hg
  have htT (i : ℕ) : t i ∈ treeOf (row b s.1) := (htw i).1.mem hcs.node
  have htG (i : ℕ) : t i ∈ treeOf (cut (row b s.1) (t i)) := by
    rw [treeOf_cut]
    exact ⟨htT i, .inl List.prefix_rfl⟩
  have hG : Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ cut (row b s.1) (t p.1) := by
    have h1 : Ar (reals N) fun n : ℕ ↦ n ∈ row b s.1 := by
      simpa [Ar] using (h.rows _).mpr ⟨s.1, rfl⟩
    have h2 := ar_cut hA (F := fun _ : ℕ ↦ row b s.1)
      (h1.comp hA (f := fun p : ℕ × ℕ ↦ p.2) .snd)
    obtain ⟨Q, hQ, hQc⟩ : ∃ Q : (ℕ × Seq) × ℕ → Prop, Ar (reals N) Q ∧ ∀ i w n,
      n ∈ cut (row b s.1) w ↔ Q ((i, w), n) := ⟨_, h2, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨R, hR, hRt⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals N) Q ∧ ∀ i w, t i = w ↔ Q (i, w) :=
      ⟨_, ht, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals N) fun p : ℕ × ℕ ↦ ∃ w : Seq, R (p.1, w) ∧ Q ((0, w), p.2) := by
      arith hA [hQ, hR]
    refine this.of_iff fun p ↦ ?_
    simp only [← hRt, ← hQc, exists_eq_left']
  -- the values along the walk
  have hval (e m : ℕ) : ∃ a, e < c₀ + k → WalkVal Dc (row b s.1) (row b s.2.1) s.2.2 e m a := by
    by_cases he : e < c₀ + k
    · obtain ⟨a, ha⟩ := (htw m).2.2 e he m (by omega)
      exact ⟨a, fun _ ↦ ⟨hcs.node, _, (htw m).1, ha⟩⟩
    · exact ⟨0, fun h ↦ absurd h he⟩
  choose g hgv using hval
  obtain ⟨L, hL, hLY, hLN, hLe⟩ := h.exists_finite k
  have hgi (i e : ℕ) (he : e < c₀ + k) (m : ℕ) (hm' : m < 2 * i + e + 2) :
      Dc (cut (row b s.1) (t i)) e m (g e m) := by
    obtain ⟨a, ha⟩ := (htw i).2.2 e he m hm'
    have h1 : WalkVal Dc (row b s.1) (row b s.2.1) s.2.2 e m a := ⟨hcs.node, _, (htw i).1, ha⟩
    exact h1.unique hP hg.names hcs.mem (hgv e m he) ▸ ha
  have hget {i : ℕ} (hi : i < c₀ + k) : l[i]? = some (l.getD i 0) := by
    have := hs.length ▸ hi
    simp [List.getD, this]
  have hgy (i : ℕ) (hi : i < c₀ + k) (m : ℕ) (hm' : m ≥ l.getD i 0) : FreeAt y (g i m) :=
    hs.free i _ (hget hi) m hm' _ (hgv i m hi)
  obtain ⟨i, hi, c, a, u, B, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13⟩ :=
    hg.exists_next hm hP hPN hVN h hS (k := k + 1) (show c₀ + k ≤ c₀ + (k + 1) by omega) hG
      (fun i ↦ hP.cut_mem hcs.mem (htT i)) ht htG (fun i ↦ by have := (htw i).2.1; omega)
      (n := fun i ↦ l.getD i 0) hgi hgy hL hLN hLY k
  have h13' (v : Str) : ∃ k', v ∈ B → ∀ m ≥ k', ∀ a', WalkVal Dc (row b c) (row b a) (u ++ [v])
      (c₀ + k) m a' → FreeAt y a' := by
    by_cases hv : v ∈ B
    · exact (h13 v hv (c₀ + k) (by omega)).imp fun k' h _ ↦ h
    · exact ⟨0, fun h ↦ absurd h hv⟩
  choose r hr using h13'
  have hsub := h2.trans (cut_subset (row b s.1) (t i))
  have happ {r i h : ℕ} (hi : i < c₀ + k) (h1 : (l ++ [r])[i]? = some h) : h = l.getD i 0 := by
    rw [List.getElem?_append_left (hs.length ▸ hi), hget hi] at h1
    exact (Option.some.inj h1).symm
  have hcF := ((hP.mem _).mp h1).2.2
  refine ⟨c, a, u, B, r, (htw i).1.1.trans h5, hsub,
    fun v hv ↦ ⟨h11 v hv _, ?_, h3, ?_, ?_, ?_, ?_⟩, h8, fun n v hn hv ↦ ?_, h9, fun j hj hej ↦ ?_⟩
  · simp [hs.length, Nat.add_assoc]
  · intro i' h' hi' m hm' a' ha'
    have h14 : i' < c₀ + k + 1 := by
      have := (List.getElem?_eq_some_iff.mp hi').1
      simpa [hs.length] using this
    rcases Nat.lt_succ_iff_lt_or_eq.mp h14 with h15 | rfl
    · exact h12 v hv i' h15 m (happ h15 hi' ▸ hm') a' ha'
    · have h16 : h' = r v := by
        rw [← hs.length, List.getElem?_concat_length] at hi'
        exact (Option.some.inj hi').symm
      exact hr v hv m (h16 ▸ hm') a' ha'
  · intro j hj hej
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · obtain ⟨m, hm'⟩ := hs.off j hj hej
      exact ⟨m, fun s hs ↦ ⟨hs, (hm' (hsub hs)).2⟩⟩
    · exact hRe j hej _ h1 h4
  · intro j hj
    obtain rfl : k = j := by omega
    exact h4
  · intro j hj i' m hi' hm'
    obtain rfl : k = j := by omega
    exact ⟨g i' m, hg.names.down h1 h2 (hgi i i' hi' m (by omega)), fun h' hh hhm ↦
      hgy i' hi' m (happ hi' hh ▸ hhm)⟩
  · rcases Nat.lt_or_ge n (t i).length with h14 | h14
    · have h15 : (t i)[n]? = some v := by
        obtain ⟨r, rfl⟩ := h5
        rwa [List.getElem?_append_left h14] at hv
      obtain ⟨v', w', -, hv', -⟩ := h8
      have h16 := hcF.length_term (hcF.tree u v' (h7 v' hv')).1 hv
      refine hcs.sub v ((htw i).1.term hn h15) ?_
      rw [h16]
      exact hn.trans (le_len n).le
    · exact h6 (.inl ⟨n, h14, hv⟩)
  · obtain ⟨l', hl', hlz⟩ := hLe j hj hej
    exact hlz ▸ h10 l' hl'

/-- **The initial state.** The conditions `r i` decide more and more places of the first names. -/
theorem Agenda.exists_start {r : ℕ → Set ℕ} (hr : Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ r p.1)
    (hrP : ∀ i, natSet (r i) ∈ P) {n : ℕ → ℕ} {g : ℕ → ℕ → ℕ}
    (hgi : ∀ i, ∀ e < c₀, ∀ m < 2 * i + e + 2, Dc (r i) e m (g e m))
    (hgy : ∀ e < c₀, ∀ m ≥ n e, FreeAt y (g e m)) : ∃ (i : ℕ) (s : CodeState),
      StageAt V P S y z z' e' b Dc Rq c₀ 0 s ((List.range c₀).map n) ∧ row b s.1 ⊆ r i := by
  have hA := hm.arithClosed
  obtain ⟨Q, hQ, hQr⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ i n, n ∈ r i ↔ Q (i, n) :=
    ⟨_, hr, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨t, ht, htR⟩ := exists_fun hA (R := fun i t ↦ t ∈ treeOf (r i) ∧ i ≤ t.length) (by
    have : Ar (reals N) fun p : ℕ × Seq ↦ Q (p.1, encode p.2) ∧ p.1 ≤ p.2.length := by
      arith hA [hQ]
    refine this.of_iff fun p ↦ ?_
    simp only [← hQr]
    rfl) fun i ↦ by
    have hc := ((hP.mem _).mp (hrP i)).2.2
    obtain ⟨t, h1, -, h2, -⟩ := hc.exists_big hc.root i
    exact ⟨t, h1, h2⟩
  obtain ⟨i, -, c, a, u, B, h1, h2, h3, h4, h5, h6, h7, ⟨v, -, -, hv, -⟩, h9, h10, h11, h12, h13⟩ :=
    hg.exists_next hm hP hPN hVN h hS (k := 0) (show c₀ ≤ c₀ + 0 by omega) hr hrP ht
      (fun i ↦ (htR i).1) (fun i ↦ (htR i).2) hgi hgy Set.finite_empty (by simp)
      (Set.empty_subset _) 0
  refine ⟨i, (c, a, u ++ [v]), ⟨h11 v hv _, by simp, h3, fun i' h' hi' m hm' a' ha' ↦ ?_,
    fun j hj ↦ absurd hj (Nat.not_lt_zero j), fun j hj ↦ by omega, fun j hj ↦ by omega⟩, h2⟩
  have h14 : i' < c₀ := by simpa using (List.getElem?_eq_some_iff.mp hi').1
  have h15 : h' = n i' := by simpa [h14, eq_comm] using hi'
  exact h12 v hv i' h14 m (h15 ▸ hm') a' ha'

omit hm hP hPN hVN h hg hS

/-! ### The fusion -/

/-- The state and the list of thresholds with the given number. -/
def goodState (n : ℕ) : CodeState × List ℕ := (decode n).getD default

theorem goodState_encode (s : CodeState × List ℕ) : goodState (encode s) = s := by simp [goodState]

theorem primrec_goodState : Primrec goodState := Primrec.option_getD.comp .decode (.const _)

/-- Earlier states of a fusion along a transitive relation. -/
theorem Fused.ancestor {nd : ℕ → Seq} {cn : ℕ → Set Seq} {V' Pr R : ℕ → ℕ → Prop} {o : ℕ}
    {q : Set Seq} (h : Fused nd cn V' Pr o q R) (hrefl : ∀ n, Pr n n)
    (htr : ∀ {i j k}, Pr i j → Pr j k → Pr i k) {k k' j : ℕ} (hk : k ≤ k') (hj : R k' j) :
    ∃ n, R k n ∧ nd n <+: nd j ∧ Pr n j := by
  induction k', hk using Nat.le_induction generalizing j with
  | base => exact ⟨j, hj, List.prefix_rfl, hrefl j⟩
  | succ k' _ ih =>
    obtain ⟨m, h1, h2, h3⟩ := h.parent hj
    obtain ⟨n, h4, h5, h6⟩ := ih h1
    exact ⟨n, h4, h5.trans h2, htr h6 h3⟩

/-- The state with number `n` is a state at time `k`. -/
private def Good (V : Set ZFSet.{u}) (P : ZFSet.{u}) (S : Set Str) (y : ℕ → Bool)
    (z z' : ℕ → ℕ → Bool) (e' : ℕ → Prop) (b : Set ℕ) (Dc : Set ℕ → ℕ → ℕ → ℕ → Prop)
    (Rq : ℕ → Set ℕ → Prop) (c₀ k n : ℕ) : Prop :=
  StageAt V P S y z z' e' b Dc Rq c₀ k (goodState n).1 (goodState n).2

/-- The state with number `j` extends the state with number `n`. -/
private def Ext (b : Set ℕ) (n j : ℕ) : Prop :=
  row b (goodState j).1.1 ⊆ row b (goodState n).1.1 ∧ (goodState n).2 <+: (goodState j).2

private theorem ar_ext (hb : b ∈ reals W) : Ar (reals W) fun p : ℕ × ℕ ↦ Ext b p.1 p.2 := by
  have hA := arithClosed_reals (V := W)
  have h1 := ar_row hA hb
  have hst := primrec_goodState
  obtain ⟨T, hT, hTt⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals W) Q ∧ ∀ i s, s ∈ row b i ↔ Q (i, s) :=
    ⟨_, h1, fun _ _ ↦ Iff.rfl⟩
  have : Ar (reals W) fun p : ℕ × ℕ ↦ (∀ m : ℕ, T ((goodState p.2).1.1, m) →
      T ((goodState p.1).1.1, m)) ∧ (goodState p.1).2 <+: (goodState p.2).2 := by
    arith hA [hT, hst]
  refine this.of_iff fun p ↦ ?_
  simp only [← hTt]
  rfl

include hm hP hPN hVN h hg hS in
/-- Each state has an admissible plan. -/
private theorem exists_plan (hRe : ∀ j, e' j → ∀ F, natSet F ∈ P → Rq j F →
      ∃ m, treeOf F ⊆ avoid (treeOf F) (z' j) m) {k n : ℕ}
    (hn : Good V P S y z z' e' b Dc Rq c₀ k n) :
    ∃ B, Plans (fun n ↦ (goodState n).1.2.2) (Good V P S y z z' e' b Dc Rq c₀) (Ext b) S z
      (fun _ ↦ False) z' e k n B := by
  obtain ⟨c, a, u, B, g, h1, h2, h3, h4, h5, h6, h7⟩ :=
    hn.exists_step hm hP hPN hVN h hg hS hRe
  obtain ⟨v₀, w₀, hvw, hv₀, hw₀⟩ := h4
  have hcF := ((hP.mem _).mp (h3 v₀ hv₀).carries.mem).2.2
  have hfin : B.Finite := (finite_length_lt (len u.length + 1)).subset fun w hw ↦ by
    have := (hcF.tree u w (h3 w hw).carries.node).2
    change w.length < _
    omega
  let st (w : Str) : CodeState × List ℕ := ((c, a, u ++ [w]), (goodState n).2 ++ [g w])
  let l := hfin.toFinset.toList.map fun w ↦ (w, encode (st w))
  have hl {w : Str} {j : ℕ} : (w, j) ∈ l ↔ w ∈ B ∧ j = encode (st w) := by
    simp only [l, List.mem_map, Finset.mem_toList, Set.Finite.mem_toFinset, Prod.mk.injEq]
    constructor
    · rintro ⟨w', hw, rfl, rfl⟩
      exact ⟨hw, rfl⟩
    · rintro ⟨hw, rfl⟩
      exact ⟨w, hw, rfl, rfl⟩
  refine ⟨(u, l), h1, fun v j hv ↦ ?_, ⟨v₀, w₀, _, _, hvw, hl.mpr ⟨hv₀, rfl⟩, hl.mpr ⟨hw₀, rfl⟩⟩,
    fun v j m hj hm' ↦ (hl.mp hj).2.trans (hl.mp hm').2.symm,
    fun m v h8 h9 ↦ ⟨h5 m v h8 h9, fun _ _ hf ↦ hf.elim⟩,
    fun v h8 h9 ↦ ⟨h6 v h8 fun hv ↦ h9 _ (hl.mpr ⟨hv, rfl⟩), fun _ _ hf ↦ hf.elim⟩,
    fun j hj hej ↦ ⟨_, _, rfl, hl.mpr ⟨h7 j hj hej, rfl⟩⟩⟩
  obtain ⟨hw, rfl⟩ := hl.mp hv
  simp only [Good, Ext, goodState_encode]
  exact ⟨h3 v hw, rfl, h2, List.prefix_append ..⟩

include hm hP hPN hVN h hg hS in
/-- **A condition which keeps names away from a point.** The conditions `r i` decide more and more
places of the first `c₀` names. There is a stronger condition whose restrictions to long nodes are
stronger than conditions in the submodel which meet the requirements, and all names avoid `y` from
some threshold on. The thresholds of the first `c₀` names are preserved. -/
theorem Agenda.exists_condition (hy : Ar (reals W) fun i ↦ y i = true)
    (hRe : ∀ j, e' j → ∀ F, natSet F ∈ P → Rq j F →
      ∃ m, treeOf F ⊆ avoid (treeOf F) (z' j) m)
    {r : ℕ → Set ℕ} (hr : Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ r p.1)
    (hrP : ∀ i, natSet (r i) ∈ P) {n : ℕ → ℕ} {g : ℕ → ℕ → ℕ}
    (hgi : ∀ i, ∀ e < c₀, ∀ m < 2 * i + e + 2, Dc (r i) e m (g e m))
    (hgy : ∀ e < c₀, ∀ m ≥ n e, FreeAt y (g e m)) :
    ∃ G ∈ reals W, natSet G ∈ P ∧ (∃ i, G ⊆ r i) ∧
      (∀ k, ∃ m, ∀ t ∈ treeOf G, m ≤ t.length →
        ∃ F ∈ reals N, natSet F ∈ P ∧ Rq k F ∧ restrict (treeOf G) t ⊆ treeOf F) ∧
      ∀ i, ∃ m, ∀ t ∈ treeOf G, m ≤ t.length → ∃ q, (i < c₀ → q = n i) ∧ ∀ m' ≥ q, ∃ m₁,
        ∀ t' ∈ treeOf G, t <+: t' → m₁ ≤ t'.length → ∃ F ∈ reals N, natSet F ∈ P ∧
          restrict (treeOf G) t' ⊆ treeOf F ∧ ∃ a, Dc F i m' a ∧ FreeAt y a := by
  have hA := arithClosed_reals (V := W)
  have hst := primrec_goodState
  let nd (n : ℕ) : Seq := (goodState n).1.2.2
  let cn (n : ℕ) : Set Seq := treeOf (row b (goodState n).1.1)
  have hSW : Ar (reals W) fun s ↦ s ∈ S := ar_mono hP.sub h.small.1
  have hndA : Ar (reals W) fun p : ℕ × Seq ↦ nd p.1 = p.2 := by
    have : Ar (reals W) fun p : ℕ × Seq ↦ (goodState p.1).1.2.2 = p.2 := by arith hA [hst]
    exact this
  have hVA : Ar (reals W) fun p : ℕ × ℕ ↦ Good V P S y z z' e' b Dc Rq c₀ p.1 p.2 :=
    (ar_stageAt h hg hP.sub hy).comp hA (f := fun p : ℕ × ℕ ↦
      (p.1, (goodState p.2).1, (goodState p.2).2)) (Primrec.pair .fst (hst.comp .snd))
  have hcond {k n : ℕ} (hn : Good V P S y z z' e' b Dc Rq c₀ k n) :
      IsCond (reals V) x Z (cn n) := ((hP.mem _).mp hn.carries.mem).2.2
  obtain ⟨i₀, s₀, hs₀, hsr⟩ := hg.exists_start hm hP hPN hVN h hS hr hrP hgi hgy
  let o := encode (s₀, (List.range c₀).map n)
  have ho : Good V P S y z z' e' b Dc Rq c₀ 0 o := by
    simp only [Good, o, goodState_encode]
    exact hs₀
  obtain ⟨q, R, hq, hR, hqc⟩ := exists_fused (𝒱 := reals V) (nd := nd) (cn := cn)
    (V := Good V P S y z z' e' b Dc Rq c₀) (Pr := Ext b) (e' := e') hA hndA hVA (ar_ext h.mem)
    hSW h.far h.ar_f h.near h.ar_e (fun hn s v hv ↦ (hcond hn).tree s v hv)
    (fun hn ↦ hn.carries.node) (fun hij s hs ↦ hij.1 hs)
    (fun k n hn ↦ exists_plan hm hP hPN hVN h hg hS hRe hn) ho
  have hqC := hqc x Z h.small (fun k n hn j hj hej ↦ hn.off j hj hej) h.cover
  have hG : {n | ∃ s ∈ q, encode s = n} ∈ reals W := mem_of_ar (by
    have : Ar (reals W) fun n : ℕ ↦ ∃ s : Seq, s ∈ q ∧ encode s = n := by arith hA [hq]
    exact this)
  have hGt : treeOf {n | ∃ s ∈ q, encode s = n} = q := by
    ext s
    exact ⟨fun ⟨_, h, he⟩ ↦ encode_injective he ▸ h, fun h ↦ ⟨s, h, rfl⟩⟩
  have hcut {k n : ℕ} {t : Seq} (hn : R k n) (ht : t ∈ q) (hnt : nd n <+: t) :
      restrict q t ⊆ cn n := fun s hs ↦ by
    rcases hs.2 with h1 | h1
    · exact mem_of_isPrefix (fun r v hr ↦ ((hcond (hR.valid hn)).tree r v hr).1)
        (hR.mem_cn hn ht hnt) h1
    · exact hR.mem_cn hn hs.1 (hnt.trans h1)
  refine ⟨_, hG, (hP.mem _).mpr ⟨hG, fun n ⟨s, _, hs⟩ ↦ ⟨s, hs⟩, by rwa [hGt]⟩, ⟨i₀, ?_⟩,
    fun k ↦ ?_, fun i ↦ ?_⟩
  · rintro _ ⟨s, hs, rfl⟩
    have h1 : s ∈ cn o := hR.below hs
    simp only [cn, o, goodState_encode] at h1
    exact hsr h1
  · obtain ⟨m, hm'⟩ := hR.exists_at (k + 1)
    rw [hGt]
    refine ⟨m, fun t ht hl ↦ ?_⟩
    obtain ⟨n, hn, hnt⟩ := hm' t ht hl
    have hv := hR.valid hn
    exact ⟨_, (h.rows _).mpr ⟨_, rfl⟩, hv.carries.mem, hv.req k rfl, hcut hn ht hnt⟩
  · have hrefl (n : ℕ) : Ext b n n := ⟨subset_rfl, List.prefix_rfl⟩
    have htr {i j k : ℕ} (h1 : Ext b i j) (h2 : Ext b j k) : Ext b i k :=
      ⟨h2.1.trans h1.1, h1.2.trans h2.2⟩
    have hget {k n : ℕ} (hn : R k n) (hi : i < c₀ + k) : ∃ q, (goodState n).2[i]? = some q := by
      have h1 := (hR.valid hn).length
      exact ⟨_, List.getElem?_eq_getElem (h1 ▸ hi)⟩
    have hext {n j q : ℕ} (h1 : Ext b n j) (h2 : (goodState n).2[i]? = some q) :
        (goodState j).2[i]? = some q := by
      obtain ⟨l, hl⟩ := h1.2
      rw [← hl, List.getElem?_append_left (List.getElem?_eq_some_iff.mp h2).1]
      exact h2
    obtain ⟨m, hm'⟩ := hR.exists_at (i + 1)
    rw [hGt]
    refine ⟨m, fun t ht hl ↦ ?_⟩
    obtain ⟨n₁, hn₁, hnt⟩ := hm' t ht hl
    obtain ⟨q', hq'⟩ := hget hn₁ (by omega)
    refine ⟨q', fun hi ↦ ?_, fun m' hmq ↦ ?_⟩
    · obtain ⟨n₀, h1, -, h2⟩ := hR.ancestor hrefl htr (Nat.zero_le _) hn₁
      obtain rfl := (hR.root _).mp h1
      have h3 : (goodState o).2[i]? = some (n i) := by
        rw [show goodState o = _ from goodState_encode _]
        simp [hi]
      exact Option.some.inj (hq'.symm.trans (hext h2 h3))
    · obtain ⟨m₁, hm₁⟩ := hR.exists_at (i + m' + 1 + 1)
      refine ⟨m₁, fun t' ht' htt hl' ↦ ?_⟩
      obtain ⟨n₂, hn₂, hnt'⟩ := hm₁ t' ht' hl'
      obtain ⟨n₀, h1, h2, h3⟩ := hR.ancestor hrefl htr (show i + 1 ≤ _ by omega) hn₂
      obtain rfl := hR.unique h1 hn₁ (h2.trans hnt') (hnt.trans htt)
      have hv := hR.valid hn₂
      obtain ⟨a, ha, hay⟩ := hv.now (i + m' + 1) rfl i m' (by omega) (by omega)
      exact ⟨_, (h.rows _).mpr ⟨_, rfl⟩, hv.carries.mem, hcut hn₂ ht' hnt', a, ha,
        hay q' (hext h3 hq') hmq⟩

end TopologyByExample.Forcing.RandomGuess
