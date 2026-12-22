/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.Basic

/-!
# Fusion for Mathias forcing

Suppose that for every finite increasing sequence `u` we have an open dense family of infinite sets.
Then any infinite set `A` has an infinite subset `B` such that, for every `u` built from `B`, the
part of `B` above `u` belongs to the family for `u`. The set `B` consists of the least elements of
a decreasing sequence of infinite sets.

As a consequence, a hereditary property of conditions which passes from all one-step extensions to
the condition itself is decided by shrinking the infinite part of a condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s t v A B X p q k m : ZFSet.{u}}

/-- `m` is the least element of `X`. -/
def Least (X m : ZFSet.{u}) : Prop := m ∈ X ∧ ∀ k ∈ X, m = k ∨ m ∈ k

/-- A nonempty set of natural numbers has a least member. -/
theorem exists_least (hX : X ⊆ ZFSet.omega) (hk : k ∈ X) : ∃ m, Least X m := by
  classical
  have h : ∃ i : ℕ, zfNat i ∈ X := by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hX hk)
    exact ⟨i, hk⟩
  refine ⟨_, Nat.find_spec h, fun l hl ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hX hl)
  rcases (Nat.find_min' h hl).eq_or_lt with he | he
  · exact .inl (congrArg zfNat he)
  · exact .inr (zfNat_mem_iff.mpr he)

omit [TransitiveModel N] in
/-- The order of the natural numbers is transitive. -/
theorem mem_trans_omega {k l m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (h : k ∈ l) (h' : l ∈ m) :
    k ∈ m :=
  (isOrdinal_omega.mem hm).isTransitive _ h' h

/-- The members of `X` larger than `m`. -/
theorem exists_beyond (hX : X ∈ N) (hi : IsInfiniteSubOmega X) (hm : m ∈ ZFSet.omega) :
    ∃ Y ∈ N, IsInfiniteSubOmega Y ∧ Y ⊆ X ∧ ∀ k ∈ Y, m ∈ k := by
  refine ⟨ZFSet.sep (fun k ↦ m ∈ k) X, sep_mem_of_definable
    (((PureDelta0.mem 0 1).toDefinablePred.spec (trans omega_mem hm)).of_iff
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ]) hX,
    ⟨fun _ h ↦ hi.1 (ZFSet.sep_subset h), fun n hn ↦ ?_⟩, ZFSet.sep_subset,
    fun k hk ↦ (ZFSet.mem_sep.mp hk).2⟩
  have ho := isOrdinal_omega.{u}
  rcases (ho.mem hn).mem_trichotomous (ho.mem hm) with h | h | h
  · obtain ⟨k, hk, hmk⟩ := hi.2 m hm
    exact ⟨k, ZFSet.mem_sep.mpr ⟨hk, hmk⟩, mem_trans_omega (hi.1 hk) h hmk⟩
  · obtain ⟨k, hk, hmk⟩ := hi.2 m hm
    exact ⟨k, ZFSet.mem_sep.mpr ⟨hk, hmk⟩, h ▸ hmk⟩
  · obtain ⟨k, hk, hnk⟩ := hi.2 n hn
    exact ⟨k, ZFSet.mem_sep.mpr ⟨hk, mem_trans_omega (hi.1 hk) h hnk⟩, hnk⟩

/-- The set of sequences built from `s` and `A`. -/
noncomputable def nodes (s A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (Node s A) (finSeqs ZFSet.omega)

/-- The members of the set of nodes. -/
theorem mem_nodes (hs : s ∈ finSeqs ZFSet.omega) (hA : A ⊆ ZFSet.omega) :
    t ∈ nodes s A ↔ Node s A t :=
  ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨h.seq hs hA, h⟩⟩

/-- The set of nodes of a condition belongs to the model. -/
theorem nodes_mem (h : Cond N s A) : nodes s A ∈ N := by
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hs : s ∈ N := trans hF h.seq
  have hd := (((delta0_flat 0 1 2).toDefinablePred (M := N)).spec hs).spec (code_mem hs h.mem)
  have he : nodes s A = ZFSet.sep (Flat s (code s A)) (finSeqs ZFSet.omega) :=
    ZFSet.ext fun t ↦ by
      rw [nodes, ZFSet.mem_sep, ZFSet.mem_sep]
      exact and_congr_right fun ht ↦ node_iff h.seq h.inf.1 ht
  rw [he]
  exact sep_mem_of_definable (hd.of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ]) hF

omit [TransitiveModel N] in
/-- There are finitely many nodes with terms below a given bound. -/
theorem finite_nodes (s A : ZFSet.{u}) (l : ℕ) :
    {t | Node s A t ∧ Above t (zfNat l)}.Finite := by
  induction l with
  | zero =>
    refine (Set.finite_singleton s).subset ?_
    rintro t ⟨ht, ha⟩
    cases ht with
    | base => rfl
    | step _ _ _ => exact (ZFSet.notMem_empty _ (above_snoc_iff.mp ha).2).elim
  | succ l ih =>
    refine (((ih.image fun t ↦ snoc t (zfNat l)).union ih).union
      (Set.finite_singleton s)).subset ?_
    rintro t ⟨ht, ha⟩
    cases ht with
    | base => exact .inr rfl
    | @step t k ht hk hak =>
      obtain ⟨h1, h2⟩ := above_snoc_iff.mp ha
      rcases ZFSet.mem_insert_iff.mp h2 with rfl | h2
      · exact .inl (.inl ⟨t, ⟨ht, hak⟩, rfl⟩)
      · refine .inl (.inr ⟨.step ht hk hak, above_snoc_iff.mpr ⟨?_, h2⟩⟩)
        exact hak.mono h2 (zfNat_mem_omega l)

/-- The family of properties `R u` is closed under shrinking the infinite part of a condition with
stem `u`. -/
def Hereditary (N : Set ZFSet.{u}) (s A : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ t X Y, Node s A t → Cond N t X → Cond N t Y → X ⊆ A → Y ⊆ X → R t X → R t Y

/-- For each sequence `t` the property `R t` can be achieved by shrinking the infinite part of a
condition with stem `t`. -/
def Attainable (N : Set ZFSet.{u}) (s A : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ t X, Node s A t → Cond N t X → X ⊆ A → ∃ Y, Cond N t Y ∧ Y ⊆ X ∧ R t Y

/-- One step of a fusion. -/
def Step (s A : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) (X Y : ZFSet.{u}) : Prop :=
  Y ⊆ X ∧ ∀ m ∈ X, (∀ k ∈ X, m = k ∨ m ∈ k) → (∀ k ∈ Y, m ∈ k) ∧
    ∀ t ∈ nodes s A, (∀ v ∈ ran t, v = m ∨ v ∈ m) → R t Y

/-- The infinite subsets of `A` in the model. -/
noncomputable def parts (N : Set ZFSet.{u}) [TransitiveModel N] (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep IsInfiniteSubOmega (powersetIn N A)

/-- The members of the set of infinite subsets. -/
theorem mem_parts (hA : A ∈ N) : X ∈ parts N A ↔ X ∈ N ∧ X ⊆ A ∧ IsInfiniteSubOmega X := by
  rw [parts, ZFSet.mem_sep, mem_powersetIn hA, and_assoc]

/-- Being an infinite set of natural numbers is definable. -/
theorem definable_inf : Definable1 N IsInfiniteSubOmega :=
  ((((PureDelta0.ball 1 (PureDelta0.mem 0 1)).and
    (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.mem 1 0)))).toDefinablePred.spec
      omega_mem).of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ]; rfl)

/-- The set of infinite subsets belongs to the model. -/
theorem parts_mem (hA : A ∈ N) : parts N A ∈ N :=
  sep_mem_of_definable definable_inf (powersetIn_mem hA)

/-- The relation `Step` is definable for a definable family of relations. -/
theorem definable_step (h : Cond N s A) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable3 N R) : Definable3 N (fun x X Y ↦ Step s A (R x) X Y) := by
  have hT : IsTransitiveClass N := trans
  refine ((PureDelta0.subset 2 1).toDefinablePred.and (DefinablePred.ball hT 1
    (((PureDelta0.ball 2 ((PureDelta0.eq 1 0).or (PureDelta0.mem 1 0))).toDefinablePred).imp
      ((PureDelta0.ball 3 (PureDelta0.mem 1 0)).toDefinablePred.and
        (DefinablePred.ball_const hT (nodes_mem h)
          ((PureDelta0.ball_ran 0
            ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2))).toDefinablePred.imp
              (hR.reindex (fun | 0 => 2 | 1 => 0 | _ => 4)))))))).of_iff fun _ _ ↦ Iff.rfl

/-- Finitely many requirements are met at once, for increasing values of a parameter. -/
theorem exists_step {ι : Type*} [Preorder ι] (h : Cond N s A)
    {R : ι → ZFSet.{u} → ZFSet.{u} → Prop}
    (hm : ∀ i j t X, i ≤ j → Node s A t → R i t X → R j t X)
    (hs : ∀ i, Hereditary N s A (R i))
    (hd : ∀ i t X, Node s A t → Cond N t X → X ⊆ A → ∃ j ≥ i, ∃ Y, Cond N t Y ∧ Y ⊆ X ∧ R j t Y)
    (i : ι) (hX : X ∈ parts N A) : ∃ j ≥ i, ∃ Y ∈ parts N A, Step s A (R j) X Y := by
  obtain ⟨hXN, hXA, hXi⟩ := (mem_parts h.mem).mp hX
  obtain ⟨k, hk⟩ := nonempty_of_inf hXi
  obtain ⟨m, hmX, hml⟩ := exists_least hXi.1 hk
  have hmo := hXi.1 hmX
  obtain ⟨Y₀, hY₀, hi₀, hs₀, hb₀⟩ := exists_beyond hXN hXi hmo
  obtain ⟨l, hl⟩ := mem_omega_iff.mp (ZFSet.omega_succ hmo)
  have hcond {t Y} (ht : Node s A t) (ha : Above t (zfNat l)) (hY : Y ∈ N)
      (hYi : IsInfiniteSubOmega Y) (hs : Y ⊆ Y₀) : Cond N t Y := by
    refine ⟨ht.seq h.seq h.inf.1, h.incr.trans ht h.inf.1, hY, hYi, fun k hk ↦ ?_⟩
    have hmk := hb₀ k (hs hk)
    intro v hv
    have := hl ▸ ha v hv
    rcases ZFSet.mem_insert_iff.mp this with rfl | h
    · exact hmk
    · exact mem_trans_omega (hYi.1 hk) h hmk
  have key : ∀ U ⊆ {t | Node s A t ∧ Above t (zfNat l)}, U.Finite →
      ∃ j ≥ i, ∃ Y ∈ N, IsInfiniteSubOmega Y ∧ Y ⊆ Y₀ ∧ ∀ t ∈ U, R j t Y := by
    intro U hU hfin
    induction U, hfin using Set.Finite.induction_on with
    | empty => exact ⟨i, le_refl i, Y₀, hY₀, hi₀, fun _ h ↦ h, by simp⟩
    | @insert t U _ _ ih =>
      obtain ⟨j, hj, Y, hY, hYi, hYs, hYR⟩ := ih fun _ h ↦ hU (.inr h)
      obtain ⟨ht, hta⟩ := hU (.inl rfl)
      have hYA : Y ⊆ A := fun _ h ↦ hXA (hs₀ (hYs h))
      obtain ⟨j', hj', Z, hZ, hZY, hZR⟩ := hd j t Y ht (hcond ht hta hY hYi hYs) hYA
      refine ⟨j', hj.trans hj', Z, hZ.mem, hZ.inf, fun _ h ↦ hYs (hZY h), ?_⟩
      rintro w (rfl | hw)
      · exact hZR
      obtain ⟨hw', hwa⟩ := hU (.inr hw)
      exact hs _ _ _ _ hw' (hcond hw' hwa hY hYi hYs)
        (hcond hw' hwa hZ.mem hZ.inf fun _ h ↦ hYs (hZY h)) hYA hZY
          (hm _ _ _ _ hj' hw' (hYR w hw))
  obtain ⟨j, hj, Y, hY, hYi, hYs, hYR⟩ := key _ subset_rfl (finite_nodes s A l)
  refine ⟨j, hj, Y, (mem_parts h.mem).mpr ⟨hY, fun _ h ↦ hXA (hs₀ (hYs h)), hYi⟩,
    fun _ h ↦ hs₀ (hYs h), fun m' hm' hl' ↦ ?_⟩
  have he : m' = m := (hl' m hmX).elim id fun h1 ↦ (hml m' hm').elim Eq.symm
    fun h2 ↦ (ZFSet.mem_asymm h1 h2).elim
  subst he
  refine ⟨fun k hk ↦ hb₀ k (hYs hk), fun t ht htm ↦ hYR t
    ⟨(mem_nodes h.seq h.inf.1).mp ht, fun v hv ↦ hl ▸ ZFSet.mem_insert_iff.mpr (htm v hv)⟩⟩

/-- The least elements of a fusion sequence form the required set. -/
theorem fusion_of_chain (h : Cond N s A) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hs : Hereditary N s A R) {f : ZFSet.{u}} (hf : f ∈ funsIn N ZFSet.omega (parts N A))
    (h0 : R s (apply f ∅))
    (hstep : ∀ n : ℕ, Step s A R (apply f (zfNat n)) (apply f (zfNat (n + 1)))) :
    ∃ B, Cond N s B ∧ B ⊆ A ∧ ∀ t, Node s B t → R t (tail t B) := by
  obtain ⟨hfN, hff⟩ := (mem_funsIn omega_mem (parts_mem h.mem)).mp hf
  have hfn (n : ℕ) : apply f (zfNat n) ∈ N ∧ apply f (zfNat n) ⊆ A ∧
      IsInfiniteSubOmega (apply f (zfNat n)) :=
    (mem_parts h.mem).mp (apply_mem_codomain hff (zfNat_mem_omega n))
  have hpair (n : ℕ) : ZFSet.pair (zfNat n) (apply f (zfNat n)) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)
  have hex (n : ℕ) : ∃ m, Least (apply f (zfNat n)) m :=
    let ⟨_, hk⟩ := nonempty_of_inf (hfn n).2.2
    exists_least (hfn n).2.2.1 hk
  choose a ha hal using hex
  have hanti {i j : ℕ} (hij : i ≤ j) : apply f (zfNat j) ⊆ apply f (zfNat i) := by
    induction j, hij using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ j _ ih => exact fun _ h ↦ ih ((hstep j).1 h)
  have hnext (n : ℕ) := (hstep n).2 (a n) (ha n) (hal n)
  have hlt {i j : ℕ} (hij : i < j) : a i ∈ a j := (hnext i).1 _ (hanti hij (ha j))
  have hao (n : ℕ) : a n ∈ ZFSet.omega := (hfn n).2.2.1 (ha n)
  have hge (n : ℕ) : zfNat n ∈ a (n + 1) := by
    induction n with
    | zero =>
      obtain ⟨j, hj⟩ := mem_omega_iff.mp (hao 1)
      have := hj ▸ hlt Nat.zero_lt_one
      rw [hj]
      obtain ⟨i, hi⟩ := mem_omega_iff.mp (hao 0)
      rw [hi] at this
      exact zfNat_mem_iff.mpr ((Nat.zero_le i).trans_lt (zfNat_mem_iff.mp this))
    | succ n ih =>
      have h2 := hlt (Nat.lt_succ_self (n + 1))
      obtain ⟨i, hi⟩ := mem_omega_iff.mp (hao (n + 1))
      obtain ⟨j, hj⟩ := mem_omega_iff.mp (hao (n + 1 + 1))
      rw [hi] at ih h2
      rw [hj] at h2 ⊢
      have := zfNat_mem_iff.mp ih
      have := zfNat_mem_iff.mp h2
      exact zfNat_mem_iff.mpr (by omega)
  let B := ZFSet.sep (fun k ↦ ∃ n ∈ ZFSet.omega, ∃ X ∈ parts N A, ZFSet.pair n X ∈ f ∧
    k ∈ X ∧ ∀ l ∈ X, k = l ∨ k ∈ l) ZFSet.omega
  have hBmem {k} : k ∈ B ↔ ∃ n : ℕ, k = a n := by
    constructor
    · intro hk
      obtain ⟨-, n, hn, X, -, hX, hkX, hl⟩ := ZFSet.mem_sep.mp hk
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hff) hX
      refine ⟨n, (hl _ (ha n)).elim id fun h1 ↦ (hal n k hkX).elim Eq.symm
        fun h2 ↦ (ZFSet.mem_asymm h1 h2).elim⟩
    · rintro ⟨n, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨hao n, _, zfNat_mem_omega n, _,
        apply_mem_codomain hff (zfNat_mem_omega n), hpair n, ha n, hal n⟩
  have hBN : B ∈ N := sep_mem_of_definable
    ((((((PureDelta0.bex 0 (PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and
      ((PureDelta0.mem 5 0).and (PureDelta0.ball 0 ((PureDelta0.eq 6 0).or
        (PureDelta0.mem 6 0))))))).toDefinablePred.spec omega_mem).spec
          (parts_mem h.mem)).spec hfN)).of_iff fun _ _ ↦ by
            simp only [envCons_zero, envCons_succ]) omega_mem
  have hBA : B ⊆ A := fun k hk ↦ by
    obtain ⟨n, rfl⟩ := hBmem.mp hk
    exact (hfn n).2.1 (ha n)
  have hBi : IsInfiniteSubOmega B := ⟨ZFSet.sep_subset, fun n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, hBmem.mpr ⟨n + 1, rfl⟩, hge n⟩⟩
  have hB := h.shrink hBN hBi hBA
  refine ⟨B, hB, hBA, fun t ht ↦ ?_⟩
  cases ht with
  | base =>
    rw [hB.tail_eq]
    refine hs s _ _ .base (h.shrink (hfn 0).1 (hfn 0).2.2 (hfn 0).2.1) hB (hfn 0).2.1
      (fun k hk ↦ ?_) h0
    obtain ⟨n, rfl⟩ := hBmem.mp hk
    exact hanti n.zero_le (ha n)
  | @step t k ht hk hak =>
    obtain ⟨n, rfl⟩ := hBmem.mp hk
    have hn : Node s B (snoc t (a n)) := .step ht hk hak
    have hnA := hn.mono hBA
    refine hs _ _ _ hnA ⟨hnA.seq h.seq h.inf.1, h.incr.trans hnA h.inf.1, (hfn (n + 1)).1,
      (hfn (n + 1)).2.2, fun l hl ↦ ?_⟩ (hB.node hn) (hfn (n + 1)).2.1 (fun l hl ↦ ?_)
      ((hnext n).2 _ ((mem_nodes h.seq h.inf.1).mpr hnA) fun v hv ↦ ?_)
    · have hl' := (hnext n).1 l hl
      exact above_snoc_iff.mpr ⟨hak.mono hl' ((hfn (n + 1)).2.2.1 hl), hl'⟩
    · obtain ⟨hl, hla⟩ := mem_tail.mp hl
      obtain ⟨i, rfl⟩ := hBmem.mp hl
      have hai := (above_snoc_iff.mp hla).2
      refine hanti (Nat.succ_le_of_lt ?_) (ha i)
      by_contra hni
      rcases (Nat.le_of_not_lt hni).eq_or_lt with rfl | h'
      · exact ZFSet.mem_irrefl _ hai
      · exact ZFSet.mem_asymm hai (hlt h')
    · obtain ⟨i, hi⟩ := mem_ran.mp hv
      rcases mem_snoc.mp hi with he | hi
      · exact .inl (ZFSet.pair_inj.mp he).2
      · exact .inr (hak v (mem_ran.mpr ⟨i, hi⟩))

/-- Fusion of open dense requirements on all sequences built from a condition. -/
theorem fusion (h : Cond N s A) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (hs : Hereditary N s A R) (hd : Attainable N s A R) :
    ∃ B, Cond N s B ∧ B ⊆ A ∧ ∀ t, Node s B t → R t (tail t B) := by
  obtain ⟨X₀, hX₀, hXA, h0⟩ := hd s A .base h fun _ h ↦ h
  obtain ⟨f, hf, hf0, hstep⟩ := exists_omega_chain_of_step (parts_mem h.mem)
    ((mem_parts h.mem).mpr ⟨hX₀.mem, hXA, hX₀.inf⟩)
    (definable_step h (R := fun _ ↦ R) (hR.reindex (· + 1))) fun _ _ X hX ↦ by
      obtain ⟨_, -, Y, hY, h'⟩ := exists_step (ι := Unit) h (R := fun _ ↦ R)
        (fun _ _ _ _ _ _ h ↦ h) (fun _ ↦ hs)
        (fun _ t X ht hX hXA ↦ ⟨(), le_refl _, hd t X ht hX hXA⟩) () hX
      exact ⟨Y, hY, h'⟩
  exact fusion_of_chain h hs hf (hf0.symm ▸ h0) hstep

/-- A property which holds for a condition if it holds for all its one-step extensions. -/
def Joinable (N : Set ZFSet.{u}) (s A : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ t X, Node s A t → Cond N t X → X ⊆ A → (∀ k ∈ X, R (snoc t k) (tail (snoc t k) X)) → R t X

/-- A hereditary joinable property is decided by shrinking the infinite part. -/
theorem pure_decision (h : Cond N s A) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (hs : Hereditary N s A R) (hj : Joinable N s A R) :
    ∃ B, Cond N s B ∧ B ⊆ A ∧ (R s B ∨ ∀ t X, Node s B t → Cond N t X → X ⊆ B → ¬ R t X) := by
  have hT : IsTransitiveClass N := trans
  have hno : Definable2 N (fun t X ↦ ∀ Y ∈ powersetIn N A, IsInfiniteSubOmega Y → Y ⊆ X →
      ¬ R t Y) :=
    (DefinablePred.ball_const hT (powersetIn_mem h.mem) ((definable_inf.reindex (fun _ ↦ 0)).imp
      ((PureDelta0.subset 0 2).toDefinablePred.imp
        (hR.reindex (fun | 0 => 1 | _ => 0)).not))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨B, hB, hBA, hB'⟩ := fusion h (R := fun t X ↦ R t X ∨ ∀ Y ∈ powersetIn N A,
      IsInfiniteSubOmega Y → Y ⊆ X → ¬ R t Y) ((hR.or hno).of_iff fun _ _ ↦ Iff.rfl)
    (fun t X Y ht hX hY hXA hYX h' ↦ h'.imp (hs t X Y ht hX hY hXA hYX)
      fun h' Z hZ hZi hZY ↦ h' Z hZ hZi fun _ h ↦ hYX (hZY h)) fun t X ht hX hXA ↦ by
      by_cases he : ∃ Y ∈ powersetIn N A, IsInfiniteSubOmega Y ∧ Y ⊆ X ∧ R t Y
      · obtain ⟨Y, hY, hYi, hYX, hYR⟩ := he
        exact ⟨Y, hX.shrink ((mem_powersetIn h.mem).mp hY).1 hYi hYX, hYX, .inl hYR⟩
      · push Not at he
        exact ⟨X, hX, fun _ h ↦ h, .inr he⟩
  have hsB : Hereditary N s B R := fun t X Y ht hX hY hXB ↦
    hs t X Y (ht.mono hBA) hX hY fun _ h ↦ hBA (hXB h)
  let Q (t : ZFSet.{u}) := R t (tail t B)
  have hBN := hB.mem
  have hQ : DefinablePred N (fun ρ ↦ R (ρ 0) (tail (ρ 0) B)) := by
    have hd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ k ∈ ρ 0, k ∈ ρ 1 ∧ Above (ρ 2) k) ∧
        ∀ k ∈ ρ 1, Above (ρ 2) k → k ∈ ρ 0) :=
      (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (delta0_above 3 0))).and
        (PureDelta0.ball 1 ((delta0_above 3 0).imp (PureDelta0.mem 0 1)))
    refine (DefinablePred.ex ((((hd.toDefinablePred (M := N)).reindex
      (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hBN).and
        (hR.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ ↦ ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    constructor
    · rintro ⟨Y, -, ⟨h1, h2⟩, h⟩
      have he : Y = tail (ρ 0) B := ZFSet.ext fun k ↦ ⟨fun hk ↦ mem_tail.mpr (h1 k hk),
        fun hk ↦ h2 k (mem_tail.mp hk).1 (mem_tail.mp hk).2⟩
      exact he ▸ h
    · exact fun h ↦ ⟨_, tail_mem (hρ 0) hBN,
        ⟨fun k hk ↦ mem_tail.mp hk, fun k hk ha ↦ mem_tail.mpr ⟨hk, ha⟩⟩, h⟩
  have hQs : Definable2 N (fun t X ↦ Q t ∨ ∀ k ∈ X, ¬ Q (snoc t k)) := by
    refine ((hQ.reindex (fun _ ↦ 0)).or (DefinablePred.ball hT 1
      (DefinablePred.all ((PureDelta0.isSnoc 2 1 0).toDefinablePred.imp
        (hQ.reindex (fun _ ↦ 0)).not)))).of_iff fun ρ hρ ↦ ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine or_congr_right (forall₂_congr fun k hk ↦ ⟨fun h' ↦ h' _ ?_ rfl, fun h' _ _ he ↦ he ▸ h'⟩)
    have hk' := hT (hρ 1) hk
    exact insert_mem (pair_mem (dom_mem (hρ 0)) hk') (hρ 0)
  obtain ⟨C, hC, hCB, hC'⟩ := fusion hB hQs
    (fun t X Y _ _ _ _ hYX h' ↦ h'.imp_right fun h' k hk ↦ h' k (hYX hk)) fun t X ht hX hXB ↦ by
      by_cases hq : Q t
      · exact ⟨X, hX, fun _ h ↦ h, .inl hq⟩
      have hd : Definable1 N (fun k ↦ Q (snoc t k)) := by
        have htN : t ∈ N := trans (finSeqs_mem_of_mem omega_mem) hX.seq
        refine ((DefinablePred.ex ((PureDelta0.isSnoc 1 2 0).toDefinablePred.and
          (hQ.reindex (fun _ ↦ 0)))).spec htN).of_iff fun ρ hρ ↦ ?_
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦
          ⟨_, insert_mem (pair_mem (dom_mem htN) (hρ 0)) htN, rfl, h⟩⟩
      let Y := ZFSet.sep (fun k ↦ Q (snoc t k)) X
      have hYN : Y ∈ N := sep_mem_of_definable hd hX.mem
      have hYX : Y ⊆ X := ZFSet.sep_subset
      have hfin : ¬ IsInfiniteSubOmega Y := fun hYi ↦ by
        have hY := hX.shrink hYN hYi hYX
        have hYB : Y ⊆ B := fun _ h ↦ hXB (hYX h)
        have hRY : R t Y := by
          refine hj t Y (ht.mono hBA) hY (fun _ h ↦ hBA (hYB h)) fun k hk ↦ ?_
          have hkn : Node s B (snoc t k) := .step ht (hYB hk) (hY.above k hk)
          exact hsB _ _ _ hkn (hB.node hkn) (hY.node (.step .base hk (hY.above k hk)))
            (tail_subset _ _) (tail_mono hYB) (ZFSet.mem_sep.mp hk).2
        have hBt := hB' t ht
        exact hBt.elim hq fun h' ↦ h' Y ((mem_powersetIn h.mem).mpr
          ⟨hYN, fun _ h ↦ hBA (hYB h)⟩) hYi
          (fun k hk ↦ mem_tail.mpr ⟨hYB hk, hY.above k hk⟩) hRY
      have hbd : ∃ n ∈ ZFSet.omega, ∀ k ∈ Y, n ∉ k := by
        by_contra hno
        push Not at hno
        exact hfin ⟨fun _ h ↦ hX.inf.1 (hYX h), hno⟩
      obtain ⟨n, hn, hnY⟩ := hbd
      obtain ⟨Z, hZ, hZi, hZX, hZn⟩ := exists_beyond hX.mem hX.inf hn
      exact ⟨Z, hX.shrink hZ hZi hZX, hZX, .inr fun k hk hq ↦
        hnY k (ZFSet.mem_sep.mpr ⟨hZX hk, hq⟩) (hZn k hk)⟩
  refine ⟨C, hC, fun _ h ↦ hBA (hCB h), ?_⟩
  by_cases hq : Q s
  · have hq' : R s (tail s B) := hq
    rw [hB.tail_eq] at hq'
    exact .inl (hs s B C .base hB hC hBA hCB hq')
  refine .inr fun t X ht hX hXC hRX ↦ ?_
  have hall : ∀ t, Node s C t → ¬ Q t := by
    intro t ht
    induction ht with
    | base => exact hq
    | @step t k ht hk ha ih =>
      exact (hC' t ht).resolve_left ih k (mem_tail.mpr ⟨hk, ha⟩)
  have hXB : X ⊆ B := fun _ h ↦ hCB (hXC h)
  exact (hB' t (ht.mono hCB)).elim (hall t ht) fun h' ↦ h' X ((mem_powersetIn h.mem).mpr
    ⟨hX.mem, fun _ h ↦ hBA (hXB h)⟩) hX.inf (fun k hk ↦ mem_tail.mpr ⟨hXB hk, hX.above k hk⟩) hRX

end TopologyByExample.Forcing.Mathias
