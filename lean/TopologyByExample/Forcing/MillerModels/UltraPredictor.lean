/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MillerModels.UltraBigFamily
public import TopologyByExample.Forcing.MillerModels.IterationApproximation

/-!
# The forcing with big families adds a predictor

Let `m` be the generic real of the forcing with big families over a model `N`, and let `W` be a
larger model which has the Laver property over the extension modulo a P-point `U`. For a set `x` of
numbers in `W` the restrictions of `x` to the next element of `m` after `c` are captured, for `c`
in a member of `U`, by `c + 1` sets of the extension. By the stable reading of names, these sets
are determined up to a given bound by the part of `m` below `c`, whenever the next element of `m`
is large. So there is in `N` a sequence of sets which predicts `x` up to the value of any function
of `N`, at some argument where that value is smaller than the next element of `m`.

The statement about restrictions adapts the one for the Laver property in
`TopologyByExample.Forcing.MillerModels.IterationApproximation`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperPreservation PartitionForcing UltraLaver PPointLimit

namespace ProperIteration

/-- The poset adds a function `d` which predicts the sets of numbers of every larger model `W` that
has the Laver property over the generic extension modulo a P-point of a smaller model: for each
such set `x` there is a sequence `a` of sets in the ground model such that every function `b` of
the ground model satisfies `b n < d n` and `x ∩ b n = a n ∩ b n` for some `n`. -/
@[expose] def AddsUltraPredictor (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ d ∈ omegaFunsIn (N.extend Q hH).carrier,
    ∀ L W : CTM.{u}, L.carrier ⊆ N.carrier → (N.extend Q hH).carrier ⊆ W.carrier →
      ∀ U, IsPPointIn L.carrier U → LocalizesMod U L.carrier (N.extend Q hH).carrier W.carrier →
      ∀ x ∈ powersetIn W.carrier ZFSet.omega,
        ∃ a ∈ funsIn N.carrier ZFSet.omega (powersetIn N.carrier ZFSet.omega),
          ∀ b ∈ omegaFunsIn N.carrier, ∃ n ∈ ZFSet.omega, apply b n ∈ apply d n ∧
            ∀ j ∈ apply b n, (j ∈ x ↔ j ∈ apply a n)

variable {U : ZFSet.{u}}

/-- Under the Laver property modulo `U` the restrictions of a set of naturals to the values of a
function are captured by a relation whose `n`-th section has, for all `n` in some member of `U`, at
most `n + 1` members. -/
theorem exists_slimMod_restrictions {L V W : CTM.{u}} (hLV : L.carrier ⊆ V.carrier)
    (hVW : V.carrier ⊆ W.carrier) (hloc : LocalizesMod U L.carrier V.carrier W.carrier)
    {g x : ZFSet.{u}} (hg : g ∈ omegaFunsIn V.carrier) (hx : x ∈ powersetIn W.carrier ZFSet.omega) :
    ∃ S, SlimMod U V.carrier (powersetIn L.carrier ZFSet.omega) (fun n ↦ n + 1) S ∧
      ∀ n ∈ ZFSet.omega, ∃ w, ZFSet.pair n w ∈ S ∧ ∀ j ∈ apply g n, (j ∈ x ↔ j ∈ w) := by
  obtain ⟨hgV, hgf⟩ := mem_omegaFunsIn.mp hg
  have hgW := hVW hgV
  have hxW := ((mem_powersetIn omega_mem).mp hx).1
  let X := powersetIn L.carrier ZFSet.omega
  have hX : X ∈ L.carrier := powersetIn_mem omega_mem
  have hXV := hLV hX
  have hXW := hVW hXV
  obtain ⟨γ, hγ⟩ : ∃ γ, Width L.carrier (fun n ↦ n + 1) γ :=
    exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
      ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
  let F := ZFSet.pairSep (fun n w ↦ ∃ i ∈ ZFSet.omega, ZFSet.pair n i ∈ g ∧ w ⊆ i) ZFSet.omega X
  have hF : F ∈ V.carrier := by
    have hd : Definable2 V.carrier fun n w ↦
      ∃ i ∈ ZFSet.omega, ZFSet.pair n i ∈ g ∧ w ⊆ i := by zfdef
    exact pairSep_mem hd omega_mem hXV
  let f := ZFSet.pairSep (fun n w ↦ ∃ i ∈ ZFSet.omega, ZFSet.pair n i ∈ g ∧ w ⊆ i ∧
    ∀ j ∈ i, (j ∈ x ↔ j ∈ w)) ZFSet.omega X
  have hf : f ∈ W.carrier := by
    have hd : Definable2 W.carrier fun n w ↦ ∃ i ∈ ZFSet.omega, ZFSet.pair n i ∈ g ∧ w ⊆ i ∧
      ∀ j ∈ i, (j ∈ x ↔ j ∈ w) := by zfdef
    exact pairSep_mem hd omega_mem hXW
  have hff : ZFSet.IsFunc ZFSet.omega X f := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, w, hw, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hw⟩
    · obtain ⟨i, hi, hiu⟩ := hgf.2 n hn
      have hiw := (ZFSet.pair_mem_prod.mp (hgf.1 hi)).2
      have hfin : {j | j ∈ i ∧ j ∈ x}.Finite := by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hiw
        have hk : {j | j ∈ zfNat.{u} k}.Finite :=
          Set.encard_ne_top_iff.mp (ne_of_eq_of_ne (size_zfNat k) (ENat.natCast_ne_top k))
        exact hk.subset fun j hj ↦ hj.1
      have hiω := isOrdinal_omega.isTransitive _ hiw
      obtain ⟨w, hw, hwx⟩ := finite_mem (V := L.carrier) hfin
        (fun j hj ↦ trans omega_mem (hiω hj.1))
      refine ⟨w, ZFSet.mem_pairSep.mpr ⟨n, hn, w, (mem_powersetIn omega_mem).mpr
        ⟨hw, fun j hj ↦ hiω ((hwx j).mp hj).1⟩, rfl, i, hiw, hi, fun j hj ↦ ((hwx j).mp hj).1,
        fun j hj ↦ ⟨fun h ↦ (hwx j).mpr ⟨hj, h⟩, fun h ↦ ((hwx j).mp h).2⟩⟩, fun w' hw' ↦ ?_⟩
      obtain ⟨n', -, v, -, he, i', -, hi', hvi, hv⟩ := ZFSet.mem_pairSep.mp hw'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain rfl := hiu i' hi'
      refine ZFSet.ext fun j ↦ ⟨fun hj ↦ (hwx j).mpr ⟨hvi hj, (hv j (hvi hj)).mpr hj⟩, fun hj ↦ ?_⟩
      obtain ⟨hji, hjx⟩ := (hwx j).mp hj
      exact (hv j hji).mp hjx
  have hfin (n : ℕ) : (slice F n).Finite := by
    obtain ⟨i, hi, hiu⟩ := hgf.2 (zfNat n) (zfNat_mem_omega n)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgf.1 hi)).2
    have hk : {w | w ∈ powersetIn L.carrier (zfNat.{u} k)}.Finite :=
      Set.finite_of_encard_le_coe (k := 2 ^ k)
        ((size_powersetIn (V := L.carrier) k).trans (by push_cast; rfl)).le
    refine hk.subset fun w hw ↦ ?_
    obtain ⟨n', -, v, hv, he, i', -, hi', hvi⟩ := ZFSet.mem_pairSep.mp hw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain rfl := hiu i' hi'
    exact (mem_powersetIn (trans omega_mem (zfNat_mem_omega k))).mpr
      ⟨((mem_powersetIn omega_mem).mp hv).1, hvi⟩
  obtain ⟨S, hS, hfS⟩ := hloc _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ hn.trans n.le_succ⟩)
    (fun n ↦ n.succ_pos) X hX F hF
    (fun z hz ↦ by
      obtain ⟨n, hn, w, hw, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hw⟩) hfin f hf hff
    (fun z hz ↦ by
      obtain ⟨n, hn, w, hw, rfl, i, hi, hni, hwi, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.mem_pairSep.mpr ⟨n, hn, w, hw, rfl, i, hi, hni, hwi⟩)
  refine ⟨S, hS, fun n hn ↦ ?_⟩
  obtain ⟨w, hw, -⟩ := hff.2 n hn
  obtain ⟨n', -, v, -, he, i, -, hi, -, h⟩ := ZFSet.mem_pairSep.mp hw
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨w, hfS hw, by rwa [apply_eq_of_mem (isFunction_of_isFunc hgf) hi]⟩

end ProperIteration

namespace FilterMiller

section Helpers

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A definable relation between numbers gives a sequence of sets of numbers in the model. -/
theorem exists_sequence {B : ℕ → ℕ → Prop}
    (hB : DefinablePred V (fun ρ ↦ B (de ℕ (ρ 0)) (de ℕ (ρ 1)))) :
    ∃ a ∈ funsIn V ZFSet.omega (powersetIn V ZFSet.omega),
      ∀ n j, zfNat j ∈ apply a (zfNat n) ↔ B n j := by
  have hB' : DefinablePred V (fun ρ ↦ B (de ℕ (ρ 1)) (de ℕ (ρ 0))) :=
    (hB.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨a, ha, haf, has⟩ := exists_selector_of_definable (M := V) omega_mem
    (powersetIn_mem omega_mem)
    (P := fun n y ↦ ∀ j ∈ ZFSet.omega.{u}, j ∈ y ↔ B (de ℕ n) (de ℕ j)) (by zfdef [hB'])
    fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hr : DefinablePred V (fun ρ ↦ B n (de ℕ (ρ 0))) :=
        rel2 (R := B) hB (.const n) (.ofDef (.var 0))
      refine ⟨ZFSet.sep (fun j ↦ B n (de ℕ j)) ZFSet.omega, (mem_powersetIn omega_mem).mpr
        ⟨sep_mem_of_definable (hr.of_iff fun _ _ ↦ Iff.rfl) omega_mem, ZFSet.sep_subset⟩,
        fun j hj ↦ ?_⟩
      rw [ZFSet.mem_sep, and_iff_right hj]
      exact iff_of_eq (congrArg (B · _) (de_en (α := ℕ) n).symm)
  refine ⟨a, (mem_funsIn omega_mem (powersetIn_mem omega_mem)).mpr ⟨ha, haf⟩, fun n j ↦ ?_⟩
  refine (has _ (zfNat_mem_omega n) _ (zfNat_mem_omega j)).trans ?_
  rw [show de ℕ (zfNat.{u} n) = n from de_en (α := ℕ) n,
    show de ℕ (zfNat.{u} j) = j from de_en (α := ℕ) j]

/-- A definable relation which is total has a definable selector. -/
theorem exists_term {R : ℕ → ℕ → Prop}
    (hR : DefinablePred V (fun ρ ↦ R (de ℕ (ρ 0)) (de ℕ (ρ 1)))) (h : ∀ n, ∃ y, R n y) :
    ∃ f : ℕ → ℕ, (∀ n, R n (f n)) ∧ Term V (fun ρ ↦ f (de ℕ (ρ 0))) := by
  obtain ⟨f, -, hf, hfd⟩ := exists_natSeq (V := V) (R := fun n _ y ↦ R n y)
    ((hR.reindex (fun | 0 => 0 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl) 0 fun n _ ↦ h n
  exact ⟨fun n ↦ f (n + 1), hf, Term.at hfd (.succ (.ofDef (.var 0)))⟩

/-- The functions of the model on the natural numbers. -/
theorem exists_width_of_mem {b : ZFSet.{u}} (hb : b ∈ omegaFunsIn V) : ∃ c, Width V c b := by
  obtain ⟨hbV, hbf⟩ := mem_omegaFunsIn.mp hb
  choose c hc using fun n : ℕ ↦ mem_omega_iff.mp (apply_mem_codomain hbf (zfNat_mem_omega n))
  exact ⟨c, hbV, hbf, fun n ↦ hc n ▸ pair_apply_mem (isFunction_of_isFunc hbf)
    ((dom_eq_of_isFunc hbf).symm ▸ zfNat_mem_omega n)⟩

omit [TransitiveModel V] in
/-- The value of the function represented by a set. -/
theorem apply_width {c : ℕ → ℕ} {b : ZFSet.{u}} (h : Width V c b) (n : ℕ) :
    apply b (zfNat n) = zfNat (c n) := apply_eq_of_mem (isFunction_of_isFunc h.func) (h.val n)

/-- The first component of the pair with a given number is definable. -/
theorem term_unpair_fst {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term V t) :
    Term V (fun ρ ↦ (t ρ).unpair.1) := Term.fst (Term.dec (α := ℕ × ℕ) ht)

/-- The second component of the pair with a given number is definable. -/
theorem term_unpair_snd {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term V t) :
    Term V (fun ρ ↦ (t ρ).unpair.2) := Term.snd (Term.dec (α := ℕ × ℕ) ht)

/-- Finitely many sets of numbers of the model are the rows of a single one. -/
theorem exists_rows (k : ℕ) : ∀ T : Set ZFSet.{u}, T.encard ≤ k → (∀ w ∈ T, w ∈ V) →
    ∃ Y : Set ℕ, Real V Y ∧ ∀ w ∈ T, ∃ i < k, ∀ j, zfNat j ∈ w ↔ Nat.pair i j ∈ Y := by
  induction k with
  | zero =>
    intro T hT _
    obtain rfl : T = ∅ := Set.encard_eq_zero.mp (nonpos_iff_eq_zero.mp (by exact_mod_cast hT))
    exact ⟨∅, STerm.real (by
      have h : DefinablePred V (fun _ ↦ False) := by zfdef
      exact h.of_iff fun _ _ ↦ Iff.rfl), fun w hw ↦ (Set.notMem_empty w hw).elim⟩
  | succ k ih =>
    intro T hT hTV
    rcases T.eq_empty_or_nonempty with rfl | ⟨w₀, hw₀⟩
    · obtain ⟨Y, hY, -⟩ := ih ∅ (by simp) (fun w hw ↦ (Set.notMem_empty w hw).elim)
      exact ⟨Y, hY, fun w hw ↦ (Set.notMem_empty w hw).elim⟩
    · obtain ⟨Y, hY, h⟩ := ih (T \ {w₀}) (by
        rw [← Set.encard_sdiff_singleton_add_one hw₀] at hT
        push_cast at hT
        exact (ENat.add_le_add_iff_right ENat.one_ne_top).mp hT) fun w hw ↦ hTV w hw.1
      have hw : Real V (rd ℕ w₀) := real_rd (hTV w₀ hw₀)
      refine ⟨{e | (e.unpair.1 < k ∧ e ∈ Y) ∨ (e.unpair.1 = k ∧ e.unpair.2 ∈ rd ℕ w₀)},
        STerm.real ?_, fun w hwT ↦ ?_⟩
      · have h1 := term_unpair_fst (V := V) (.ofDef (.var 0))
        have h2 := term_unpair_snd (V := V) (.ofDef (.var 0))
        have hk := Term.const (N := V) k
        have h : DefinablePred V (fun ρ ↦
          ((de ℕ (ρ 0)).unpair.1 < k ∧ de ℕ (ρ 0) ∈ Y) ∨
            ((de ℕ (ρ 0)).unpair.1 = k ∧ (de ℕ (ρ 0)).unpair.2 ∈ rd ℕ w₀)) :=
          ((h1.lt hk).and (Term.mem (.ofDef (.var 0)) (.const hY))).or
            ((h1.eq hk).and (Term.mem h2 (.const hw)))
        exact h
      · by_cases hww : w = w₀
        · subst hww
          refine ⟨k, k.lt_succ_self, fun j ↦ ?_⟩
          simp only [Set.mem_ofPred_eq, Nat.unpair_pair, lt_irrefl, false_and, true_and, false_or]
          exact Iff.rfl
        · obtain ⟨i, hi, hiw⟩ := h w ⟨hwT, hww⟩
          refine ⟨i, hi.trans k.lt_succ_self, fun j ↦ (hiw j).trans ?_⟩
          simp [hi, hi.ne]

end Helpers

/-- **The forcing with big families adds a predictor** for models with the Laver property modulo a
P-point. -/
theorem addsUltraPredictor_fmPoset (N : CTM.{u}) :
    ProperIteration.AddsUltraPredictor N (fmPoset N.carrier) := by
  classical
  intro H hH
  let E := (N.extend _ hH).carrier
  have hNE : N.carrier ⊆ E := subset_genericExtension _ hH.one_mem
  have hR : Real E (realSet H) := realSet_mem hH
  -- the next element of the generic real
  obtain ⟨ν, hν, hνd⟩ : ∃ ν : ℕ → ℕ, (∀ c, ν c ∈ realSet H ∧ c ≤ ν c) ∧
      Term E (fun ρ ↦ ν (de ℕ (ρ 0))) :=
    exists_term (R := fun c i ↦ i ∈ realSet H ∧ c ≤ i) (by rdef) fun c ↦ by
      obtain ⟨i, hi, hci⟩ := realSet_infinite hH c
      exact ⟨i, hi, hci⟩
  obtain ⟨g, hg⟩ := exists_width_of_term hνd
  have hgm : g ∈ omegaFunsIn E := mem_omegaFunsIn.mpr ⟨hg.mem, hg.func⟩
  obtain ⟨d, hd⟩ := exists_width_of_term (V := E) (c := fun n ↦ ν n.unpair.1)
    (Term.at hνd (term_unpair_fst (.ofDef (.var 0))))
  refine ⟨d, mem_omegaFunsIn.mpr ⟨hd.mem, hd.func⟩, fun L W hLN hEW U hu hloc x hx ↦ ?_⟩
  obtain ⟨S, hS, hSx⟩ := ProperIteration.exists_slimMod_restrictions (hLN.trans hNE) hEW hloc hgm hx
  obtain ⟨A, hA, hSA⟩ := hS.bound
  have hSm := hS.mem
  have hAN : A ∈ N.carrier := hLN (hu.mem_model hA)
  have hAE := hNE hAN
  have hXE : powersetIn L.carrier ZFSet.omega ∈ E := hNE (hLN (powersetIn_mem omega_mem))
  -- number the sets in the sections of `S`
  obtain ⟨Y, hY, hYf, hYs⟩ := exists_selector_of_definable (M := E) omega_mem
    (powersetIn_mem omega_mem) (P := fun c y ↦ c ∈ A → ∀ w ∈ powersetIn L.carrier ZFSet.omega,
      ZFSet.pair c w ∈ S → ∃ i, i ≤ de ℕ c ∧ ∀ j, j ∈ rd ℕ w ↔ Nat.pair i j ∈ rd ℕ y) (by
        have h : DefinablePred E (fun ρ ↦ ∃ i, i ≤ de ℕ (ρ 1) ∧
            ∀ j, j ∈ rd ℕ (ρ 0) ↔ Nat.pair i j ∈ rd ℕ (ρ 2)) := by rdef [Term.natPair]
        zfdef [h]) fun c hc ↦ by
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
      by_cases hcA : zfNat c ∈ A
      · obtain ⟨Y, hY, h⟩ := exists_rows (V := E) (c + 1) (slice S c) (hSA c hcA)
          fun w hw ↦ trans hXE (ZFSet.pair_mem_prod.mp (hS.sub hw)).2
        refine ⟨st Y, (mem_powersetIn omega_mem).mpr ⟨hY, st_subset _⟩, fun _ w _ hw ↦ ?_⟩
        obtain ⟨i, hi, hiw⟩ := h w hw
        refine ⟨i, ?_, fun j ↦ ?_⟩
        · rw [show de ℕ (zfNat.{u} c) = c from de_en (α := ℕ) c]
          omega
        · rw [rd_st]
          exact hiw j
      · exact ⟨∅, (mem_powersetIn omega_mem).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩,
          fun h ↦ (hcA h).elim⟩
  let T : ℕ → ℕ → Prop := fun c e ↦ ∃ y ∈ powersetIn E ZFSet.omega,
    ZFSet.pair (zfNat c) y ∈ Y ∧ zfNat e ∈ y
  have hT : DefinablePred E (fun ρ ↦ T (de ℕ (ρ 0)) (de ℕ (ρ 1))) := by
    have hp := powersetIn_mem (M := E) (omega_mem (M := E))
    exact numbers₂ (R := fun c e ↦ ∃ y ∈ powersetIn E ZFSet.omega, ZFSet.pair c y ∈ Y ∧ e ∈ y)
      (by zfdef)
  have hTi (c e : ℕ) : T c e ↔ e ∈ rd ℕ (apply Y (zfNat c)) := by
    constructor
    · rintro ⟨y, -, hy, he⟩
      rwa [apply_eq_of_mem (isFunction_of_isFunc hYf) hy]
    · exact fun h ↦ ⟨_, apply_mem_codomain hYf (zfNat_mem_omega c), pair_apply_mem
        (isFunction_of_isFunc hYf) ((dom_eq_of_isFunc hYf).symm ▸ zfNat_mem_omega c), h⟩
  -- the real coding all these sets and its stable reading
  have hx₀ : Real E {e : ℕ | T e.unpair.1 e.unpair.2} := STerm.real
    (rel2 (R := T) hT (term_unpair_fst (.ofDef (.var 0))) (term_unpair_snd (.ofDef (.var 0))))
  obtain ⟨u, k, hu', hk, hread⟩ := exists_reading hH hx₀
  let B : ℕ → ℕ → Prop := fun n j ↦
    Nat.pair n.unpair.1 (Nat.pair n.unpair.2.unpair.2 j) ∈ u (fs n.unpair.2.unpair.1)
  have hB : DefinablePred N.carrier (fun ρ ↦ B (de ℕ (ρ 0)) (de ℕ (ρ 1))) := by
    have h0 : Term N.carrier (fun ρ ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
    have h1 := term_unpair_snd h0
    exact rel2 (R := fun i s ↦ i ∈ u s) hu'
      (.natPair (term_unpair_fst h0) (.natPair (term_unpair_snd h1) (.ofDef (.var 1))))
      (.fs (term_unpair_fst h1))
  obtain ⟨a, ha, haB⟩ := exists_sequence hB
  refine ⟨a, ha, fun b hb ↦ ?_⟩
  obtain ⟨β, hβ⟩ := exists_width_of_mem hb
  have hβd := term_of_width hβ
  -- bounds for the values of `b` and for the codes
  obtain ⟨b', hb', hb'd⟩ := exists_term (V := N.carrier) (R := fun c y ↦ ∀ s : Finset ℕ,
      (∀ j ∈ s, j < c) → ∀ i ≤ c, β (Nat.pair c (Nat.pair (code s) i)) ≤ y) (by
        have h : DefinablePred N.carrier (fun ρ ↦ β (Nat.pair (de ℕ (ρ 2)) (Nat.pair
            (code (de (Finset ℕ) (ρ 1))) (de ℕ (ρ 0)))) ≤ de ℕ (ρ 3)) :=
          Term.le (Term.at hβd (.natPair (.ofDef (.var 2)) (.natPair (.code (.ofDef (.var 1)))
            (.ofDef (.var 0))))) (.ofDef (.var 3))
        rdef [h]) fun c ↦ by
      refine ⟨(Finset.range c).powerset.sup fun s ↦ (Finset.range (c + 1)).sup fun i ↦
        β (Nat.pair c (Nat.pair (code s) i)), fun s hs i hi ↦ ?_⟩
      have h1 := Finset.le_sup (f := fun i ↦ β (Nat.pair c (Nat.pair (code s) i)))
        (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))
      exact h1.trans (Finset.le_sup (f := fun s ↦ (Finset.range (c + 1)).sup fun i ↦
        β (Nat.pair c (Nat.pair (code s) i))) (Finset.mem_powerset.mpr fun j hj ↦
          Finset.mem_range.mpr (hs j hj)))
  obtain ⟨l, hl, hld⟩ := exists_term (V := N.carrier) (R := fun c y ↦ ∀ i ≤ c, ∀ j < b' c,
      Nat.pair c (Nat.pair i j) < y) (by rdef [Term.natPair, Term.at hb'd]) fun c ↦ by
      refine ⟨((Finset.range (c + 1)).sup fun i ↦ (Finset.range (b' c)).sup fun j ↦
        Nat.pair c (Nat.pair i j)) + 1, fun i hi j hj ↦ Nat.lt_succ_of_le ?_⟩
      have h1 := Finset.le_sup (f := fun j ↦ Nat.pair c (Nat.pair i j)) (Finset.mem_range.mpr hj)
      exact h1.trans (Finset.le_sup (f := fun i ↦ (Finset.range (b' c)).sup fun j ↦
        Nat.pair c (Nat.pair i j)) (Finset.mem_range.mpr (Nat.lt_succ_of_le hi)))
  -- a long gap of the generic real
  obtain ⟨c, hcA, hgap⟩ := exists_gap hH (A := rd ℕ A) (real_rd hAN) (fun m ↦ by
      obtain ⟨z, hz, hmz⟩ := (hu.infinite hA).2 _ (zfNat_mem_omega m)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hu.subset hA hz)
      exact ⟨n, hz, (zfNat_mem_iff.mp hmz).le⟩) (r := fun n ↦ n)
    (k := fun c ↦ b' c + k c (l c) + 1) (.ofDef (.var 0))
    (.succ (.add hb'd (Term.app2 (F := k) hk (.ofDef (.var 0)) hld)))
    fun j ↦ ⟨j, fun _ h ↦ h⟩
  let s := (Finset.range c).filter (· ∈ realSet H)
  have hread := hread c (l c) (fun i hi hci ↦ by have := hgap i hi hci; omega) s fun j ↦ by
    rw [Finset.mem_filter, Finset.mem_range, and_comm]
  obtain ⟨w, hw, hwx⟩ := hSx _ (zfNat_mem_omega c)
  obtain ⟨i, hi, hiw⟩ := hYs _ (zfNat_mem_omega c) hcA w
    (ZFSet.pair_mem_prod.mp (hS.sub hw)).2 hw
  rw [show de ℕ (zfNat.{u} c) = c from de_en (α := ℕ) c] at hi
  have hbd := hb' c s (fun j hj ↦ Finset.mem_range.mp (Finset.mem_filter.mp hj).1) i hi
  have hνc := hgap _ (hν c).1 (hν c).2
  let n := Nat.pair c (Nat.pair (code s) i)
  refine ⟨zfNat n, zfNat_mem_omega n, ?_, fun j hj ↦ ?_⟩
  · rw [apply_width hβ, apply_width hd]
    refine zfNat_mem_iff.mpr ?_
    simp only [n, Nat.unpair_pair]
    omega
  · rw [apply_width hβ] at hj
    obtain ⟨j, hjn, rfl⟩ := mem_zfNat_nat_iff.mp hj
    have hjb : j < b' c := hjn.trans_le hbd
    refine (hwx _ ?_).trans ((hiw j).trans ?_)
    · rw [apply_width hg]
      exact zfNat_mem_iff.mpr (by omega)
    · rw [haB, ← hTi]
      have h := hread _ (hl c i hi j hjb)
      have h' (e : ℕ) : zfNat.{u} e ∈ st {e : ℕ | T e.unpair.1 e.unpair.2} ↔
          T e.unpair.1 e.unpair.2 := en_mem_st (α := ℕ)
      rw [h', Nat.unpair_pair] at h
      simpa only [B, n, Nat.unpair_pair, fs_code] using h

end FilterMiller

end TopologyByExample.Forcing
