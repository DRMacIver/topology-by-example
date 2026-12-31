/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Proper
public import TopologyByExample.Forcing.MeasuredQSet.Start
public import TopologyByExample.Forcing.MeasuredQSet.Supply
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# The trees for the first stage

A table of names of double sequences of tests and a sequence of conditions are given. We combine the
first `c` rows of the table to one row, whose values are the concatenations of the tests. For each
condition in the sequence we choose a smaller one whose nodes decide all values of the combined row.
The tree of this condition, with empty tests at the first places, can be used for the first
stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PartitionTight Encodable
open ProperIteration CreatureQSet CreatureQSet.Params PointKept RandomKept
open RandomGuess hiding Table Le
open scoped ENNReal

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H θ N Γ W r : ZFSet.{u}} {l : ℕ → ℕ} {c m : ℕ}

/-! ### The combined row -/

/-- The concatenation of a list of tests. -/
def comb (ts : List Test) : Test := (ts.flatMap Prod.fst, ts.flatMap Prod.snd)

/-- Concatenation is primitive recursive. -/
theorem primrec_comb : Primrec comb :=
  (Primrec.list_flatMap .id (Primrec.fst.comp₂ Primrec₂.right)).pair
    (Primrec.list_flatMap .id (Primrec.snd.comp₂ Primrec₂.right))

/-- The condition `p` decides that the tests at the place `m` of the first rows are those in the
list. -/
def Lists (Γ p : ZFSet.{u}) (c m : ℕ) (ts : List Test) : Prop := ts.length = c ∧
  ∀ (e : ℕ) t, ts[e]? = some t →
    ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat (encode t))) ∈ Γ

/-- The table of the combined row. -/
noncomputable def combRow (P : ForcingPoset V) (Γ : ZFSet.{u}) (c : ℕ) : ZFSet.{u} :=
  ZFSet.pairSep (fun p y ↦ ∃ m ts, Lists Γ p c m ts ∧
    y = ZFSet.pair (zfNat m) (zfNat (encode (comb ts)))) P.P (ZFSet.prod ZFSet.omega ZFSet.omega)

/-- The members of the combined row. -/
theorem mem_combRow {P : ForcingPoset V} {p b : ZFSet.{u}} (hp : p ∈ P.P) :
    ZFSet.pair p (ZFSet.pair (zfNat m) b) ∈ combRow P Γ c ↔
      ∃ ts, Lists Γ p c m ts ∧ b = zfNat (encode (comb ts)) := by
  refine pair_mem_pairSep.trans ⟨?_, ?_⟩
  · rintro ⟨-, -, m', ts, h, he⟩
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ts, zfNat_injective h1 ▸ h, rfl⟩
  · rintro ⟨ts, h, rfl⟩
    exact ⟨hp, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, m, ts, h, rfl⟩

/-- The combined row is a table. -/
theorem table_combRow {P : ForcingPoset V} (h : RandomGuess.Table P natPairs testCodes W Γ)
    (hV : combRow P Γ c ∈ V) (q : ZFSet.{u}) :
    PartitionForcing.Table P q ZFSet.omega (combRow P Γ c) where
  mem := hV
  set := omega_mem
  sub s n x hs := by
    obtain ⟨h1, h2, -⟩ := pair_mem_pairSep.mp hs
    exact ⟨h1, ZFSet.pair_mem_prod.mp h2⟩
  down s t n x hs ht := by
    obtain ⟨h1, h2, m, ts, ⟨h3, h4⟩, h5⟩ := pair_mem_pairSep.mp hs
    exact pair_mem_pairSep.mpr ⟨ht.mem_left, h2, m, ts, ⟨h3, fun e t he ↦ h.down ht (h4 e t he)⟩,
      h5⟩
  uniq s n x x' h1 h2 := by
    obtain ⟨-, -, m, ts, ⟨h3, h4⟩, h5⟩ := pair_mem_pairSep.mp h1
    obtain ⟨-, -, m', ts', ⟨h3', h4'⟩, h5'⟩ := pair_mem_pairSep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h5
    obtain ⟨h6, rfl⟩ := ZFSet.pair_inj.mp h5'
    obtain rfl := zfNat_injective h6
    have : ts = ts' := by
      refine List.ext_getElem (h3.trans h3'.symm) fun e h1 h2 ↦ ?_
      exact encode_injective (zfNat_injective (h.unique (h4 e _ (List.getElem?_eq_getElem h1))
        (h4' e _ (List.getElem?_eq_getElem h2))))
    rw [this]
  dense n hn s hs := by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨q', hq, hd⟩ := h.exists_decides (zfNat_mem_omega (c + m + 1)) hs.mem_left
    have key (e : ℕ) : ∃ t : Test, e < c → ZFSet.pair q' (ZFSet.pair
        (ZFSet.pair (zfNat e) (zfNat m)) (zfNat (encode t))) ∈ Γ := by
      by_cases he : e < c
      · obtain ⟨a, ha, h1⟩ := hd _ (zfNat_mem_iff.mpr (show e < c + m + 1 by omega)) _
          (zfNat_mem_iff.mpr (show m < c + m + 1 by omega))
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp (natSet_subset _ ha)
        obtain ⟨t, rfl⟩ := zfNat_mem_natSet.mp ha
        exact ⟨t, fun _ ↦ h1⟩
      · exact ⟨([], []), fun h ↦ (he h).elim⟩
    choose t ht using key
    refine ⟨q', hq, _, (mem_combRow hq.mem_left).mpr ⟨(List.range c).map t, ⟨by simp,
      fun e t' he ↦ ?_⟩, rfl⟩⟩
    obtain ⟨he', h1⟩ := List.getElem?_eq_some_iff.mp he
    simp only [List.length_map, List.length_range] at he'
    simp only [List.getElem_map, List.getElem_range] at h1
    exact h1 ▸ ht e he'

/-- The combined row belongs to the submodel. -/
theorem combRow_mem (hN : ArithModel V θ N) {P : ForcingPoset V} (hP : P.P ∈ N) (hΓ : Γ ∈ N)
    (c : ℕ) : combRow P Γ c ∈ N := by
  have hne := hN.nonempty
  have hω := hN.omega
  have hωω := PPointLimit.Model.prod_mem hN.model hω hω
  have h𝒩 := hN.arithClosed
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model hN (R := fun n b _ ↦ ∃ ts : List Test, encode ts = n ∧
    ts.length = c ∧ encode (comb ts) = b) (by arith h𝒩 [primrec_comb])
  obtain ⟨ψ, hψ, hψi⟩ := exists_rel_model hN (R := fun n e v ↦ ∃ (ts : List Test) (t : Test),
    encode ts = n ∧ ts[e]? = some t ∧ encode t = v) (by arith h𝒩)
  refine Eq.mp (congrArg (· ∈ N) (ZFSet.ext fun z ↦ ?_)) (sep_mem_model hN.model
    (PPointLimit.Model.prod_mem hN.model hP hωω) (R := fun z ↦ ∃ p ∈ P.P, ∃ m ∈ ZFSet.omega.{u},
      ∃ b ∈ ZFSet.omega.{u}, (∃ y ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega,
        y = ZFSet.pair m b ∧ z = ZFSet.pair p y) ∧ ∃ n ∈ ZFSet.omega.{u},
        ZFSet.pair n (ZFSet.pair b b) ∈ φ ∧ ∀ e ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u},
          ZFSet.pair n (ZFSet.pair e v) ∈ ψ → ∃ x ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega,
            x = ZFSet.pair e m ∧ ZFSet.pair p (ZFSet.pair x v) ∈ Γ)
      (by bdef hne))
  rw [ZFSet.mem_sep, combRow, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨-, p, hp, m, hm, b, hb, ⟨_, -, rfl, rfl⟩, n, hn, h1, h2⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨ts, rfl, h3, rfl⟩ := (hφi _ _ _).mp h1
    refine ⟨p, hp, _, ZFSet.pair_mem_prod.mpr ⟨hm, hb⟩, rfl, m, ts, ⟨h3, fun e t he ↦ ?_⟩, rfl⟩
    obtain ⟨_, -, rfl, h4⟩ := h2 _ (zfNat_mem_omega e) _ (zfNat_mem_omega _)
      ((hψi _ _ _).mpr ⟨ts, t, rfl, he, rfl⟩)
    exact h4
  · rintro ⟨p, hp, _, hy, rfl, m, ts, ⟨h3, h4⟩, rfl⟩
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hy⟩, p, hp, _, zfNat_mem_omega m, _, zfNat_mem_omega _,
      ⟨_, hy, rfl, rfl⟩, _, zfNat_mem_omega (encode ts), (hφi _ _ _).mpr ⟨ts, rfl, h3, rfl⟩,
      fun e he v hv h5 ↦ ?_⟩
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
    obtain ⟨ts', t, h6, h7, rfl⟩ := (hψi _ _ _).mp h5
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨he, zfNat_mem_omega m⟩, rfl,
      h4 e t (encode_injective h6 ▸ h7)⟩

/-! ### Refinements -/

/-- The function `f` chooses, for each member of the sequence `r` of conditions, a smaller one which
decides the name with the table `G`. -/
def Refines (E : Env.{u}) (r G f : ZFSet.{u}) : Prop := ∀ L ∈ ZFSet.omega.{u}, ∃ S' ∈ E.C,
  ZFSet.pair L S' ∈ f ∧ (∀ S'' ∈ E.C, ZFSet.pair L S'' ∈ f → S'' = S') ∧
    (∀ p ∈ E.C, ZFSet.pair L p ∈ r → ∀ x ∈ S', x ∈ p) ∧ DecNat E S' G

/-- The formula for refinements can be used in submodels. -/
theorem bdef_refines {E : Env.{u}} {G : ZFSet.{u}} (h : E.In {x | x ∈ N}) (hne : ∃ a, a ∈ N)
    (hr : r ∈ N) (hG : G ∈ N) : BDef N fun ρ ↦ Refines E r G (ρ 0) := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16⟩ := h
  simp only [Set.mem_ofPred_eq] at *
  unfold Refines DecNat Env.IsCone
  bdef hne

/-- The relation between a number and a refinement is definable. -/
theorem definable_refines {E : Env.{u}} {G : ZFSet.{u}} (h : E.In V) (hr : r ∈ V) (hG : G ∈ V) :
    Definable2 V fun L S' ↦ (∀ p ∈ E.C, ZFSet.pair L p ∈ r → ∀ x ∈ S', x ∈ p) ∧
      DecNat E S' G := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16⟩ := h
  unfold DecNat Env.IsCone
  zfdef

/-- **A sequence of refinements in the submodel.** -/
theorem exists_refinements (h : Setting D V T Y H θ N l) (hr : r ∈ N)
    (hrf : ZFSet.IsFunc ZFSet.omega (D.conds V T Y) r) {G : ZFSet.{u}} (hG : G ∈ N)
    (hGt : ∀ p, PartitionForcing.Table (D.poset h.sub h.T_mem h.Y_mem) p ZFSet.omega G) :
    ∃ (f : ZFSet.{u}) (s : ℕ → ZFSet.{u}), Family N (D.conds V T Y) f s ∧
      ∀ j, s j ⊆ apply r (zfNat j) ∧ ∀ m, ∃ k, DecidesVal (s j) G m k := by
  have hN := h.model
  have hne := hN.nonempty
  have hω := hN.omega
  have hVt {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ V := hN.model.trans hx
  have hC : D.conds V T Y ∈ N := h.env.C
  have hrF := isFunction_of_isFunc hrf
  have hrp {L : ZFSet.{u}} (hL : L ∈ ZFSet.omega) : ZFSet.pair L (apply r L) ∈ r :=
    pair_apply_mem hrF ((dom_eq_of_isFunc hrf).symm ▸ hL)
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (hVt hω) (hVt hC)
    (definable_refines h.env_mem (hVt hr) (hVt hG)) fun L hL ↦ by
      have hp := apply_mem_codomain hrf hL
      obtain ⟨hpV, hpc⟩ := (mem_conds_of_valid h.sub h.valid).mp hp
      obtain ⟨l₀, h1⟩ := hpc.exists_step_levels h.valid h.sub h.T_mem h.Y_mem hpV (hGt _)
        (empty_mem V) (fun x hx ↦ (ZFSet.notMem_empty x hx).elim) (by simp) 0
      obtain ⟨q, hq, hqs, hqd⟩ := h1 l₀ le_rfl
      have hqC := (mem_conds_of_valid h.sub h.valid).mpr ⟨hq, hqs.cond⟩
      exact ⟨q, hqC, fun p _ hp' x hx ↦ apply_eq_of_mem hrF hp' ▸ hqs.sub hx,
        (decNat_iff h.sub h.valid hqC).mpr hqd⟩
  have hFF := isFunction_of_isFunc hFf
  obtain ⟨f, hf, hfs, hfc⟩ := exists_mem_model hN.model (PPointLimit.Model.prod_mem hN.model hω hC)
    (R := fun f ↦ (∀ q ∈ f, q ∈ ZFSet.prod ZFSet.omega (D.conds V T Y)) ∧
      Refines (env D V T Y H) r G f)
    (.and (by have := PPointLimit.Model.prod_mem hN.model hω hC; bdef hne)
    (bdef_refines h.env hne hr hG))
    hF hFf.1 ⟨fun q hq ↦ hFf.1 hq, fun L hL ↦ ⟨_, apply_mem_codomain hFf hL,
      pair_apply_mem hFF ((dom_eq_of_isFunc hFf).symm ▸ hL),
      fun S'' _ h1 ↦ (apply_eq_of_mem hFF h1).symm, hFs L hL⟩⟩
  choose s hsC hsf hsu hs hsd using fun L : ℕ ↦ hfc _ (zfNat_mem_omega L)
  refine ⟨f, s, ⟨hf, hC, hsC, fun L y ↦ ⟨fun hy ↦ hsu L y
    (ZFSet.pair_mem_prod.mp (hfs _ hy)).2 hy, fun hy ↦ hy ▸ hsf L⟩⟩, fun L ↦ ⟨?_,
      (decNat_iff h.sub h.valid (hsC L)).mp (hsd L)⟩⟩
  exact hs L _ (apply_mem_codomain hrf (zfNat_mem_omega L)) (hrp (zfNat_mem_omega L))

/-! ### The trees -/

/-- The tests which are decided by the nodes of the condition `S`. The tests with an index below
`j` are empty, the other ones are given by the table `G`. -/
def decAt (G S : ZFSet.{u}) (j : ℕ) (u : List ℕ) (m : ℕ) (t : Test) : Prop :=
  (m < j ∧ t = ([], [])) ∨ (j ≤ m ∧ Val G S u m (encode t))

/-- One rate suffices for finitely many ones. -/
theorem exists_sum_width (E : ℕ → ℕ) (c : ℕ) : ∃ E', (∀ e < c, E e ≤ E') ∧ ∀ q ≥ E',
    ∑ e ∈ Finset.range c, maxWidth (E e) q ≤ maxWidth E' q := by
  induction c with
  | zero => exact ⟨0, fun e he ↦ (Nat.not_lt_zero e he).elim, fun q _ ↦ by simp⟩
  | succ c ih =>
    obtain ⟨E', h1, h2⟩ := ih
    obtain ⟨E'', h3, h4⟩ := Stage.exists_width E' (E c)
    refine ⟨E'', fun e he ↦ ?_, fun q hq ↦ ?_⟩
    · rcases Nat.lt_succ_iff_lt_or_eq.mp he with he | rfl
      · exact (h1 e he).trans ((le_max_left _ _).trans h3)
      · exact (le_max_right _ _).trans h3
    · rw [Finset.sum_range_succ]
      exact (Nat.add_le_add_right (h2 q (((le_max_left _ _).trans h3).trans hq)) _).trans (h4 q hq)

/-- Combining tests of weight at most `x` costs at most `x` per test. -/
theorem weight_comb_le {ts : List Test} {x : ℝ≥0∞}
    (h : ∀ t ∈ ts, weight {s | s ∈ t.1} ≤ x) : weight {s | s ∈ (comb ts).1} ≤ ts.length * x := by
  induction ts with
  | nil => simp [comb, weight]
  | cons t ts ih =>
    have h1 : {s | s ∈ (comb (t :: ts)).1} = {s | s ∈ t.1} ∪ {s | s ∈ (comb ts).1} := by
      ext s
      simp [comb]
    rw [h1, List.length_cons, Nat.cast_succ, add_mul, one_mul, add_comm]
    exact (weight_union_le _ _).trans (add_le_add (h t (by simp))
      (ih fun t' ht' ↦ h t' (List.mem_cons_of_mem _ ht')))

/-- The sum of the permitted widths bounds every fibre of the combined test. -/
theorem encard_comb_le {q : ℕ} {w : Str} {E : ℕ → ℕ} {ts : List Test}
    (h : ∀ (e : ℕ) t, ts[e]? = some t → (fib t q w).encard ≤ maxWidth (E e) q) :
    (fib (comb ts) q w).encard ≤ (∑ e ∈ Finset.range ts.length, maxWidth (E e) q : ℕ) := by
  induction ts using List.reverseRecOn with
  | nil => simp [comb, fib]
  | append_singleton ts t ih =>
    have h1 : fib (comb (ts ++ [t])) q w = fib (comb ts) q w ∪ fib t q w := by
      ext v
      simp only [fib, comb, List.flatMap_append, List.mem_append, Set.mem_union, Set.mem_ofPred_eq,
        or_and_right, exists_or, List.flatMap_singleton]
    rw [h1, List.length_append, List.length_singleton, Finset.sum_range_succ, Nat.cast_add]
    refine (Set.encard_union_le _ _).trans (add_le_add (ih fun e t' he ↦ h e t' ?_)
      (h ts.length t (by simp)))
    rw [List.getElem?_append_left (List.getElem?_eq_some_iff.mp he).1, he]

/-- **The trees for the first stage satisfy the requirements.** -/
theorem isTree_decAt (h : Setting D V T Y H θ N l)
    (hΓ : RandomGuess.Table (D.poset h.sub h.T_mem h.Y_mem) natPairs testCodes W Γ)
    (hG : combRow (D.poset h.sub h.T_mem h.Y_mem) Γ c ∈ V) {E : ℕ → ℕ} {E' : ℕ}
    (hW : ∀ e < c, ∀ m t, ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat (encode t)) ∈ W →
      Small (E e) m t) (hE : ∀ e < c, E e ≤ E')
    (hE' : ∀ q ≥ E', ∑ e ∈ Finset.range c, maxWidth (E e) q ≤ maxWidth E' q) {S : ZFSet.{u}}
    (hS : S ∈ D.conds V T Y)
    (hd : ∀ m, ∃ k, DecidesVal S (combRow (D.poset h.sub h.T_mem h.Y_mem) Γ c) m k) (j : ℕ) :
    (Stage.bare (fun u ↦ node u ∈ S)
      (decAt (combRow (D.poset h.sub h.T_mem h.Y_mem) Γ c) S j)).IsTree c E' := by
  set G := combRow (D.poset h.sub h.T_mem h.Y_mem) Γ c with hGd
  have hSc := ((mem_conds_of_valid h.sub h.valid).mp hS).2
  have hGt := table_combRow (c := c) hΓ hG
  have hsnoc (u : List ℕ) (d : ℕ) : snoc (node.{u} u) (zfNat d) = node (app u d) :=
    (node_concat u d).symm
  have hmono {u v : List ℕ} {m b : ℕ} (h1 : Val G S u m b) (huv : u <+: v) (hv : node v ∈ S) :
      Val G S v m b := by
    refine ⟨hv, (hGt S).down _ _ _ _ h1.2 ((poset_le h.sub h.T_mem h.Y_mem).mpr
      ⟨cone_mem_conds h.sub h.valid hS hv, cone_mem_conds h.sub h.valid hS h1.1,
        cone_sub_cone hSc.tree (fun _ h ↦ h) (node_mem v) (node_mem u)
          (node_subset_iff.mpr huv)⟩)⟩
  have hval {u : List ℕ} {m : ℕ} {t : Test} (h1 : Val G S u m (encode t)) :
      ∃ ts, Lists Γ (subtreeAt S (node u)) c m ts ∧ t = comb ts := by
    obtain ⟨ts, h2, h3⟩ := (mem_combRow (cone_mem_conds h.sub h.valid hS h1.1)).mp h1.2
    exact ⟨ts, h2, encode_injective (zfNat_injective h3)⟩
  have hsm {p : ZFSet.{u}} {m : ℕ} {ts : List Test} (h1 : Lists Γ p c m ts) {e : ℕ} {t : Test}
      (he : ts[e]? = some t) : Small (E e) m t :=
    hW e (h1.1 ▸ (List.getElem?_eq_some_iff.mp he).1) m t (hΓ.small (h1.2 e t he))
  exact {
    down := fun {u d} hu ↦ hSc.down _ hu _ (node_mem u)
      (node_subset_iff.mpr (List.prefix_append u [d]))
    next := fun {u} hu ↦ by
      obtain ⟨d, hd⟩ := hSc.next _ hu
      exact ⟨d, by rw [hsnoc] at hd; exact hd⟩
    lt := fun {u d} hu ↦ by
      have hu' : node (app u d) ∈ S := hu
      have h1 := lt_of_lab hSc.sub (hSc.down _ hu' _ (node_mem u)
        (node_subset_iff.mpr (List.prefix_append u [d])))
          (mem_nums_lab.mpr (hsnoc u d ▸ hu') : d ∈ nums (lab S (node u)))
      rwa [lh_node, h.labels] at h1
    mono := fun {u m t d} hu ht ↦ ht.imp id fun ⟨h1, h2⟩ ↦
      ⟨h1, hmono h2 (List.prefix_append u [d]) hu⟩
    unique := fun {u m t t'} _ h1 h2 ↦ by
      rcases h1 with ⟨h1, rfl⟩ | ⟨h1, h3⟩ <;> rcases h2 with ⟨h2, rfl⟩ | ⟨h2, h4⟩
      · rfl
      · omega
      · omega
      · exact encode_injective (zfNat_injective ((hGt S).uniq _ _ _ _ h3.2 h4.2))
    light := fun {u m t} _ h1 ↦ by
      rcases h1 with ⟨-, rfl⟩ | ⟨-, h1⟩
      · simp [weight]
      · obtain ⟨ts, h2, rfl⟩ := hval h1
        refine h2.1 ▸ weight_comb_le fun t ht ↦ ?_
        obtain ⟨e, he⟩ := List.mem_iff_getElem?.mp ht
        exact (hsm h2 he).weight
    level := fun {u m t q s v} _ h1 hq ↦ by
      rcases h1 with ⟨-, rfl⟩ | ⟨-, h1⟩
      · simp at hq
      · obtain ⟨ts, h2, rfl⟩ := hval h1
        obtain ⟨t, ht, hq⟩ := List.mem_flatMap.mp hq
        obtain ⟨e, he⟩ := List.mem_iff_getElem?.mp ht
        exact (hsm h2 he).level _ _ _ hq
    width := fun {u m t} _ h1 q hq w ↦ by
      rcases h1 with ⟨-, rfl⟩ | ⟨-, h1⟩
      · simp [fib]
      · obtain ⟨ts, h2, rfl⟩ := hval h1
        refine (encard_comb_le fun e t he ↦ (hsm h2 he).width q ((hE e (h2.1 ▸
          (List.getElem?_eq_some_iff.mp he).1)).trans hq) w).trans (Nat.cast_le.mpr ?_)
        rw [h2.1]
        exact hE' q hq
    total := fun m ↦ by
      rcases Nat.lt_or_ge m j with hm | hm
      · exact ⟨0, fun u _ _ ↦ ⟨_, .inl ⟨hm, rfl⟩⟩⟩
      obtain ⟨k, hk⟩ := hd m
      refine ⟨k, fun u hu hl ↦ ?_⟩
      have hw : node (u.take k) ∈ S := hSc.down _ hu _ (node_mem _)
        (node_subset_iff.mpr (List.take_prefix k u))
      obtain ⟨x, -, hx⟩ := hk _ hw (by rw [lh_node, List.length_take_of_le hl])
      obtain ⟨ts, -, rfl⟩ := (mem_combRow (cone_mem_conds h.sub h.valid hS hw)).mp hx
      exact ⟨comb ts, .inr ⟨hm, hmono ⟨hw, hx⟩ (List.take_prefix k u) hu⟩⟩ }

end TopologyByExample.Forcing.MeasuredQSet
