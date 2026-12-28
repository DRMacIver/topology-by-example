/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Decide
public import TopologyByExample.Forcing.MergingFamilies.Submodel
public import TopologyByExample.Forcing.PartitionForcing.Table

/-!
# Numbered conditions of the forcing with trees of finite sets

Let `R 0, R 1, ...` be a definable sequence of properties of conditions. Below each condition
`p` there is a sequence of conditions of the model which contains `p` and in which, for each member
`d` and each `n`, every node which is the stem of a condition below `d` with the property `R n` is
also the stem of a member of the sequence below `d` with this property. So the near extensions can
be taken in the sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H : ZFSet.{u}} {p : Set (Finset ℕ)}
  {o t : Finset ℕ} {e : ℕ → Set (Finset ℕ)} {τ : ℕ → Finset ℕ} {k₀ : ℕ}

/-- The set representing a definable set of elements is definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.STerm.st {α : Type} [Coded α]
    {S : (ℕ → ZFSet.{u}) → Set α} (hS : STerm V S) : DefTerm V (fun ρ ↦ st (S ρ)) := by
  refine ⟨fun ρ hρ ↦ hS.real_of hρ, ?_⟩
  have h1 : DefinablePred V (fun ρ ↦ ∀ a : α, a ∈ rd α (ρ 0) ↔ a ∈ S (fun n ↦ ρ (n + 1))) := by
    rdef [hS, DefTerm.var]
  have h : DefinablePred V (fun ρ ↦ (∀ y ∈ ρ 0, y ∈ (ZFSet.omega : ZFSet.{u})) ∧
      ∀ a : α, a ∈ rd α (ρ 0) ↔ a ∈ S (fun n ↦ ρ (n + 1))) := by
    zfdef [h1]
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨hs, h⟩ ↦ ?_, fun h ↦ ?_⟩
  · have he : S (fun n ↦ ρ (n + 1)) = rd α (ρ 0) := Set.ext fun a ↦ (h a).symm
    exact (st_rd (α := α) hs).symm.trans (congrArg _ he.symm)
  · have h : ρ 0 = FilterMiller.st (S (fun n ↦ ρ (n + 1))) := h
    rw [h]
    exact ⟨fun _ hy ↦ st_subset _ hy, fun a ↦ by simp⟩

variable (V H p) in
/-- A sequence of conditions contained in `p`, with their stems, in which `p` has the number
`k₀`. -/
structure IsNumbering (e : ℕ → Set (Finset ℕ)) (τ : ℕ → Finset ℕ) (k₀ : ℕ) : Prop where
  /-- The sequence of conditions belongs to the model. -/
  def_e : STerm V (fun ρ ↦ e (de ℕ (ρ 0)))
  /-- The sequence of stems belongs to the model. -/
  def_τ : Fn V τ
  /-- The members are conditions. -/
  cond : ∀ k, IsCond H (e k) (τ k)
  /-- The members are contained in `p`. -/
  sub : ∀ k, e k ⊆ p
  /-- The condition with number `k₀` is `p`. -/
  start : e k₀ = p

namespace IsNumbering

variable (h : IsNumbering V H p e τ k₀)
include h

/-- The conditions with definable numbers are definable. -/
theorem app {f : (ℕ → ZFSet.{u}) → ℕ} (hf : Term V f) : STerm V (fun ρ ↦ e (f ρ)) :=
  rel2 (R := fun s i ↦ s ∈ e i) h.def_e (.ofDef (.var 0)) hf.shift

/-- The members belong to the model. -/
theorem real (k : ℕ) : Real V (e k) := STerm.real (T := e k) (h.app (.const k))

end IsNumbering

/-- **Numbered conditions.** Below each condition there is a sequence of conditions which is closed
under the choice of conditions with a given stem and a given property. -/
theorem exists_numbering (hH : Merging V H) (hp : Real V p) (hpo : IsCond H p o)
    {R : ZFSet.{u} → Set (Finset ℕ) → Prop}
    (hR : DefinablePred V (fun ρ ↦ R (ρ 0) (rd (Finset ℕ) (ρ 1)))) :
    ∃ e τ k₀, IsNumbering V H p e τ k₀ ∧ ∀ (n k : ℕ) t,
      (∃ d, Real V d ∧ IsCond H d t ∧ d ⊆ e k ∧ R (en n) d) →
        ∃ k', e k' ⊆ e k ∧ τ k' = t ∧ R (en n) (e k') := by
  classical
  obtain ⟨C, hC, hpick⟩ := ev_pick_cond hH.mem omega_mem hR
  obtain ⟨θ, N, hm, hN⟩ := PartitionForcing.exists_model (V := V) (xs := [C, st p]) (by
    have hp : st p ∈ V := hp
    simp [hC, hp])
  specialize hpick θ N hm (hN _ (by simp))
  have hpN : st p ∈ N := hN _ (by simp)
  have hNV := hm.elem.1
  have hpV : Real V p := hp
  -- the conditions contained in `p`
  let W := ZFSet.sep (fun y ↦ y ⊆ st p) (conds V H)
  have hpV' : st p ∈ V := hpV
  have hCV : W ∈ V := sep_mem_of_definable (by zfdef) (conds_mem hH.mem)
  obtain ⟨f, hf, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hNV omega_mem hpN hm.elem.2.1
  have hfun := isFunction_of_isFunc hfs.1
  have hpC {r : Set (Finset ℕ)} {t : Finset ℕ} (hr : Real V r) (hrt : IsCond H r t) (hrp : r ⊆ p) :
      st r ∈ W := ZFSet.mem_sep.mpr ⟨mem_conds.mpr ⟨r, t, hr, hrt, rfl⟩, st_subset_st.mpr hrp⟩
  let e (k : ℕ) : Set (Finset ℕ) := {s | ∃ y ∈ N, ZFSet.pair (en k) y ∈ f ∧
    (y ∈ W ∧ s ∈ rd (Finset ℕ) y ∨ y ∉ W ∧ s ∈ p)}
  have hval (k : ℕ) : ∃ y ∈ N, ZFSet.pair (en k) y ∈ f := by
    obtain ⟨y, hy, -⟩ := hfs.1.2 _ (en_mem_omega k)
    exact ⟨y, (ZFSet.pair_mem_prod.mp (hfs.1.1 hy)).2, hy⟩
  have hek {k : ℕ} {y : ZFSet.{u}} (hy : ZFSet.pair (en k) y ∈ f) (hyN : y ∈ N) :
      e k = if y ∈ W then rd (Finset ℕ) y else p := by
    ext s
    constructor
    · rintro ⟨z, hz, hzf, h⟩
      obtain rfl := hfun.2 _ _ _ hzf hy
      split_ifs with hc <;> tauto
    · intro h
      refine ⟨y, hyN, hy, ?_⟩
      split_ifs at h with hc
      exacts [.inl ⟨hc, h⟩, .inr ⟨hc, h⟩]
  have heN (k : ℕ) : st (e k) ∈ N ∧ e k ⊆ p ∧ ∃ t, IsCond H (e k) t := by
    obtain ⟨y, hyN, hy⟩ := hval k
    rw [hek hy hyN]
    split_ifs with hc
    · obtain ⟨hc, hyp⟩ := ZFSet.mem_sep.mp hc
      obtain ⟨r, t, -, hrt, rfl⟩ := mem_conds.mp hc
      rw [rd_st]
      exact ⟨hyN, st_subset_st.mp hyp, t, hrt⟩
    · exact ⟨hpN, subset_rfl, o, hpo⟩
  have hes {r : Set (Finset ℕ)} {t : Finset ℕ} (hr : st r ∈ N) (hrt : IsCond H r t)
      (hrp : r ⊆ p) : ∃ k, e k = r := by
    obtain ⟨n, hn, hnr⟩ := hfs.2 _ hr
    rw [← en_de (α := ℕ) hn] at hnr
    refine ⟨de ℕ n, (hek hnr hr).trans ?_⟩
    rw [ite_eq_left (hpC (hm.trans hr) hrt hrp), rd_st]
  have he : STerm V (fun ρ ↦ e (de ℕ (ρ 0))) := by
    have h1 : DefTerm V (fun ρ ↦ en.{u} (de ℕ (ρ 2))) := .en (.ofDef (.var 2))
    have h2 : DefinablePred V (fun ρ ↦ de (Finset ℕ) (ρ 1) ∈ rd (Finset ℕ) (ρ 0)) :=
      Term.mem (.ofDef (.var 1)) (.ofDef (.var 0))
    have h3 : DefinablePred V (fun ρ ↦ de (Finset ℕ) (ρ 1) ∈ p) :=
      Term.mem (.ofDef (.var 1)) (.const hpV)
    change DefinablePred V (fun ρ ↦ ∃ y ∈ N, ZFSet.pair (en (de ℕ (ρ 1))) y ∈ f ∧
      (y ∈ W ∧ de (Finset ℕ) (ρ 0) ∈ rd (Finset ℕ) y ∨
        y ∉ W ∧ de (Finset ℕ) (ρ 0) ∈ p))
    zfdef [h1, h2, h3]
  choose τ hτc using fun k ↦ (heN k).2.2
  have hτ : Fn V τ := by
    have hea : STerm V (fun ρ ↦ e (de ℕ (ρ 1))) :=
      rel2 (R := fun s i ↦ s ∈ e i) he (.ofDef (.var 0)) (.ofDef (.var 2))
    refine (STerm.isCond hH.mem (S := fun ρ ↦ e (de ℕ (ρ 1))) (f := fun ρ ↦ de (Finset ℕ) (ρ 0))
      hea (.ofDef (.var 0))).of_iff fun ρ _ ↦ ?_
    exact ⟨fun h ↦ h.stem_unique (hτc _), fun h ↦ h ▸ hτc _⟩
  obtain ⟨k₀, hk₀⟩ := hes hpN hpo subset_rfl
  refine ⟨e, τ, k₀, ⟨he, hτ, hτc, fun k ↦ (heN k).2.1, hk₀⟩, fun n k t hd ↦ ?_⟩
  obtain ⟨d, hdN, hdt, hdk, hd⟩ := hpick (en n) (elemSubmodel_omega_subset hm.mem hm.regular
    hm.omega hm.elem.2.2 ⟨_, hpN⟩ (en_mem_omega n)) (en_mem_omega n) _ t (heN k).1 hd
  obtain ⟨k', rfl⟩ := hes hdN hdt (hdk.trans (heN k).2.1)
  exact ⟨k', hdk, (hτc k').stem_unique hdt, hd⟩

omit [TransitiveModel V] in
/-- Unpairing is definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.Term.unpair {t : (ℕ → ZFSet.{u}) → ℕ}
    (ht : Term V t) : Term V (fun ρ ↦ (t ρ).unpair) := Term.dec (α := ℕ × ℕ) ht

/-- **Choice with lower bounds.** Finite pieces of the members `C n k` of a family beyond given
numbers can be chosen in such a way that they can be combined along every function. -/
theorem exists_choice (hH : Merging V H) {C : ℕ → ℕ → Set (Finset ℕ)}
    (hC : DefinablePred V (fun ρ ↦ de (Finset ℕ) (ρ 0) ∈ C (de ℕ (ρ 1)) (de ℕ (ρ 2))))
    (h : ∀ n k, st (C n k) ∈ H) : ∃ v, Combining V H v ∧ ∀ n k b l,
      v (Nat.pair (Nat.pair k n) b, l) ∈ C n k ∧
        ∀ a ∈ v (Nat.pair (Nat.pair k n) b, l), b ≤ a := by
  let R : Set (ℕ × Finset ℕ) := {x | x.2 ∈ C x.1.unpair.1.unpair.2 x.1.unpair.1.unpair.1 ∧
    x.2.Nonempty ∧ ∀ a ∈ x.2, x.1.unpair.2 ≤ a}
  have hR : Real V R := by
    refine STerm.real (T := R) ?_
    have h1 : Term V (fun ρ ↦ (de (ℕ × Finset ℕ) (ρ 0)).1.unpair) :=
      .unpair (.fst (.ofDef (.var 0)))
    have h2 : Term V (fun ρ ↦ (de (ℕ × Finset ℕ) (ρ 0)).2) := .snd (.ofDef (.var 0))
    refine .and ?_ (.and h2.finNonempty (all_coded (.imp (Term.finMem (.ofDef (.var 0)) h2.shift)
      (Term.le (.snd h1.shift) (.ofDef (.var 0))))))
    have h3 : STerm V (fun ρ ↦ C (de ℕ (ρ 0)) (de ℕ (ρ 1))) := hC
    have h4 : STerm V (fun ρ ↦ C (de (ℕ × ℕ) (ρ 0)).1 (de (ℕ × ℕ) (ρ 0)).2) := by
      refine (ex_coded (P := fun n ρ ↦ n = (de (ℕ × ℕ) (ρ 1)).1 ∧ ∃ k, k = (de (ℕ × ℕ) (ρ 1)).2 ∧
        de (Finset ℕ) (ρ 0) ∈ C n k) (.and ((Term.ofDef (.var 0)).eq (.fst (.ofDef (.var 2))))
          (ex_coded (.and ((Term.ofDef (.var 0)).eq (.snd (.ofDef (.var 3))))
            ((hC.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl))))).of_iff
              fun _ _ ↦ ⟨?_, fun h ↦ ⟨_, rfl, _, rfl, h⟩⟩
      rintro ⟨_, rfl, _, rfl, h⟩
      exact h
    exact rel2 (α := Finset ℕ) (β := ℕ × ℕ) (R := fun u x ↦ u ∈ C x.1 x.2) h4 h2
      (.prodMk (.snd (.unpair (.fst h1))) (.fst (.unpair (.fst h1))))
  obtain ⟨v, hv, hvR⟩ := hH.choose hR fun k ↦
    hH.tail (h k.unpair.1.unpair.2 k.unpair.1.unpair.1) k.unpair.2
  refine ⟨v, hv, fun n k b l ↦ ?_⟩
  obtain ⟨h1, -, h2⟩ := hvR (Nat.pair (Nat.pair k n) b) l
  simp only [Nat.unpair_pair] at h1 h2
  exact ⟨h1, h2⟩

/-! ### Conditions deciding a value -/

/-- The condition `d` decides that `x` is the value at `n`, according to the table `E`. -/
def Val (E : ZFSet.{u}) (n : ℕ) (x : ZFSet.{u}) (d : Set (Finset ℕ)) : Prop :=
  ZFSet.pair (st d) (ZFSet.pair (en n) x) ∈ E

/-- Deciding a value is definable. -/
theorem definable_val {E : ZFSet.{u}} (hE : E ∈ V) {n : (ℕ → ZFSet.{u}) → ℕ} (hn : Term V n)
    {x : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hx : DefTerm V x) {d : (ℕ → ZFSet.{u}) → Set (Finset ℕ)}
    (hd : STerm V d) : DefinablePred V (fun ρ ↦ Val E (n ρ) (x ρ) (d ρ)) := by
  have h1 := DefTerm.en hn
  have h2 := hd.st
  unfold Val
  zfdef [h1, h2, hx]

section Table

open PartitionForcing

variable {hH : Merging V H} {X E x : ZFSet.{u}} {d r : Set (Finset ℕ)} {n : ℕ}

/-- Stronger conditions decide the same value. -/
theorem Val.mono (hE : Table (poset hH) (st p) X E) (h : Val E n x d) (hr : Real V r)
    (hrt : IsCond H r t) (hrd : r ⊆ d) : Val E n x r := by
  obtain ⟨q, o, hq, hqo, he⟩ := mem_poset.mp (hE.sub _ _ _ h).1
  obtain rfl : d = q := by rw [← rd_st.{u} d, he, rd_st]
  exact hE.down _ _ _ _ h (st_le hr hq hrt hqo hrd)

/-- **Numbered conditions for dense sets.** Below each condition there is a sequence of conditions
such that, for each member and each set of a sequence of open dense sets, the steps to stems of
members which belong to the dense set form a member of the family. -/
theorem exists_numbering_dense (hH : Merging V H) (hp : Real V p) (hpo : IsCond H p o)
    {R : ℕ → Set (Finset ℕ) → Prop}
    (hR : ∀ {n : (ℕ → ZFSet.{u}) → ℕ} {d : (ℕ → ZFSet.{u}) → Set (Finset ℕ)}, Term V n →
      STerm V d → DefinablePred V (fun ρ ↦ R (n ρ) (d ρ)))
    (hmono : ∀ n q r t, R n q → r ⊆ q → Real V r → IsCond H r t → R n r)
    (hdense : ∀ n, DenseBelow V H (R n) p) :
    ∃ e τ k₀, IsNumbering V H p e τ k₀ ∧ ∀ n k,
      st {u ∈ Steps (e k) (τ k) | ∃ k', e k' ⊆ e k ∧ τ k' = τ k ∪ u ∧ R n (e k')} ∈ H := by
  obtain ⟨e, τ, k₀, h, hc⟩ := exists_numbering hH hp hpo
    (R := fun a d ↦ R (de ℕ a) d) (hR (.ofDef (.var 0)) (.ofDef (.var 1)))
  refine ⟨e, τ, k₀, h, fun n k ↦ ?_⟩
  have hopen : IsOpenSet V H (R n) := ⟨hR (.const n) (.ofDef (.var 0)), fun _ _ _ ↦ hmono n _ _ _⟩
  refine hH.up (hH.near (h.real k) (h.cond k) hopen
    (fun q t hq hqt hqe ↦ hdense n q t hq hqt (hqe.trans (h.sub k))) (h.cond k).stem) (STerm.real
    (T := {u ∈ Steps (e k) (τ k) | _}) (.and (Term.mem (.ofDef (.var 0)) (.steps (.const (h.real k))
      (.const _))) (ex_coded (.and ((h.app (.ofDef (.var 0))).subset (.const (h.real k))) (.and
        ((h.def_τ.app (.ofDef (.var 0))).eq (.union (.const _) (.ofDef (.var 1))))
          (hR (.const n) (h.app (.ofDef (.var 0))))))))) ?_
  rintro u ⟨hu, d, hd, hdu, hde, hv⟩
  obtain ⟨k', h1, h2, h3⟩ := hc n k _ ⟨d, hd, hdu, hde, by rwa [de_en]⟩
  exact ⟨hu, k', h1, h2, by rwa [de_en] at h3⟩

/-- The values at the numbers below `n` can be decided at the same time. -/
theorem denseBelow_vals (hE : Table (poset hH) (st p) X E) (hp : Real V p) (hpo : IsCond H p o)
    (n : ℕ) : DenseBelow V H (fun d ↦ ∀ i, i < n → ∃ x ∈ X, Val E i x d) p := by
  induction n with
  | zero => exact fun q t hq hqt _ ↦ ⟨q, t, hq, hqt, subset_rfl, fun _ h ↦ absurd h (by omega)⟩
  | succ n ih =>
    intro q t hq hqt hqp
    obtain ⟨r, s, hr, hrs, hrq, h⟩ := ih q t hq hqt hqp
    obtain ⟨a, haq, x, hx⟩ := hE.dense _ (en_mem_omega n) _
      (st_le hr hp hrs hpo (hrq.trans hqp))
    obtain ⟨ha, -, hle⟩ := le_iff.mp haq
    obtain ⟨d, o', hd, hdo, rfl⟩ := mem_poset.mp ha
    have hdr := st_subset_st.mp hle
    refine ⟨d, o', hd, hdo, hdr.trans hrq, fun i hi ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · obtain ⟨y, hy, hv⟩ := h i hi
      exact ⟨y, hy, hv.mono hE hd hdo hdr⟩
    · exact ⟨x, (hE.sub _ _ _ hx).2.2, hx⟩

/-- **Numbered conditions for a table.** Below each condition there is a sequence of conditions
such that, for each member and each `n`, the steps to stems of members deciding the value at
`n` form a member of the family. -/
theorem exists_numbering_table (hE : Table (poset hH) (st p) X E) (hp : Real V p)
    (hpo : IsCond H p o) : ∃ e τ k₀, IsNumbering V H p e τ k₀ ∧ ∀ n k,
      st {u ∈ Steps (e k) (τ k) | ∃ k', e k' ⊆ e k ∧ τ k' = τ k ∪ u ∧
        ∃ x ∈ X, Val E n x (e k')} ∈ H :=
  exists_numbering_dense hH hp hpo (R := fun n d ↦ ∃ x ∈ X, Val E n x d)
    (fun hn hd ↦ .bex' (.const hE.set) (definable_val hE.mem hn.shift (.var 0) hd.shift))
    (fun _ _ _ _ ⟨x, hx, hq⟩ hrq hr hrt ↦ ⟨x, hx, hq.mono hE hr hrt hrq⟩)
    fun n q t hq hqt hqp ↦ by
      obtain ⟨r, s, hr, hrs, hrq, h⟩ := denseBelow_vals hE hp hpo (n + 1) q t hq hqt hqp
      exact ⟨r, s, hr, hrs, hrq, h n n.lt_succ_self⟩

end Table

end TopologyByExample.Forcing.MergeTree
