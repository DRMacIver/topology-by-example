/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Submodel
public import TopologyByExample.Forcing.TestSystems.Merge
public import TopologyByExample.Forcing.TrivialMiller.Generic
import TopologyByExample.Forcing.CreatureQSet.Fusion
import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.PartitionTight.Strings
import TopologyByExample.Forcing.TrivialGluing.RandomTrees
import TopologyByExample.Forcing.Arithmetic.Submodel

/-!
# Reading of names for random forcing

Let `N` be a countable elementary submodel which contains random forcing for one real and a table
of names of a sequence of natural numbers. Then the submodel contains, for each place `m`, a
sequence of conditions which decide the value at `m`, such that each condition is compatible with
one of them. The trees of strings and the decided values are arithmetical in reals of the submodel.

* `exists_code_mem`: the coding of the strings belongs to the submodel.
* `Reading`, `exists_reading`: the sequences of conditions.
* `ar_strs_seq`: sequences of conditions of the submodel are arithmetical.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialMiller

open TransitiveModel PartitionForcing PartitionTight PPointLimit RandomGuess TrivialGluing Encodable

/-! ### Predense sequences in the submodel -/

section CCC

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {θ N C U K X m p : ZFSet.{u}}

/-- For the place `m` the relation `ν` gives a sequence of conditions which decide the value and
are predense. -/
private def Row (P le C K m ν : ZFSet.{u}) : Prop :=
  (∀ i ∈ ZFSet.omega, ∃ p ∈ P, ZFSet.pair i p ∈ ν) ∧
  (∀ i ∈ ZFSet.omega, ∀ p ∈ P, ∀ q ∈ P, ZFSet.pair i p ∈ ν → ZFSet.pair i q ∈ ν → p = q) ∧
  (∀ i ∈ ZFSet.omega, ∀ p ∈ P, ZFSet.pair i p ∈ ν →
    ∃ a ∈ C, ZFSet.pair p (ZFSet.pair m a) ∈ K) ∧
  ∀ p ∈ P, ∃ i ∈ ZFSet.omega, ∃ q ∈ P, ZFSet.pair i q ∈ ν ∧
    ∃ r ∈ P, ZFSet.pair r p ∈ le ∧ ZFSet.pair r q ∈ le

private theorem exists_row (hQ : HasCCC V Q) (hC : C ∈ V) (hK : K ∈ V)
    (hT : Table Q ZFSet.omega C U K) (hm : m ∈ ZFSet.omega) :
    ∃ ν ∈ powersetIn V (ZFSet.prod ZFSet.omega Q.P), Row Q.P Q.le C K m ν := by
  have hP := Q.P_mem
  have hmV := trans (omega_mem (M := V)) hm
  have hS : ZFSet.sep (fun p ↦ ∃ a ∈ C, ZFSet.pair p (ZFSet.pair m a) ∈ K) Q.P ∈ V :=
    sep_mem_of_definable (by zfdef) hP
  obtain ⟨A, hA, hAS, hAm⟩ := exists_max_antichain_in_subset Q hS ZFSet.sep_subset
  obtain ⟨hAV, hAa⟩ := (mem_antichainsIn Q).mp hA
  have hd {p : ZFSet.{u}} (hp : p ∈ Q.P) : ∃ q ∈ A, Q.Compat p q := by
    obtain ⟨p', a, h1, h2⟩ := hT.dense p hp m hm
    obtain ⟨q, hq, r, hr, h3, h4⟩ :=
      hAm p' (ZFSet.mem_sep.mpr ⟨h1.mem_left, a, (hT.mem h2).2.2, h2⟩)
    exact ⟨q, hq, r, hr, h3.trans h1, h4⟩
  obtain ⟨x₀, hx₀, -⟩ := hd Q.one_mem_P
  obtain ⟨ν, hν, hf, hr⟩ := CreatureQSet.exists_repeating hAV (hQ A hAV hAa) hx₀
  have hfn := isFunction_of_isFunc hf
  have hAP : A ⊆ Q.P := fun x hx ↦ (ZFSet.mem_sep.mp (hAS hx)).1
  refine ⟨ν, (mem_powersetIn (prod_mem omega_mem hP)).mpr ⟨hν, fun z hz ↦ ?_⟩, fun i hi ↦ ?_,
    fun i _ p _ q _ h1 h2 ↦ hfn.2 _ _ _ h1 h2, fun i _ p _ h ↦ ?_, fun p hp ↦ ?_⟩
  · obtain ⟨i, hi, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hAP hp⟩
  · obtain ⟨p, hp, -⟩ := hf.2 i hi
    exact ⟨p, hAP (ZFSet.pair_mem_prod.mp (hf.1 hp)).2, hp⟩
  · exact (ZFSet.mem_sep.mp (hAS (ZFSet.pair_mem_prod.mp (hf.1 h)).2)).2
  · obtain ⟨q, hq, r, h1⟩ := hd hp
    obtain ⟨i, -, hi⟩ := hr q hq 0
    exact ⟨_, zfNat_mem_omega i, q, hAP hq, hi, r, h1⟩

/-- The relation `X` gives such sequences for all places. -/
private def Rows (P le C K X : ZFSet.{u}) : Prop :=
  (∀ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, ∃ p ∈ P, ZFSet.pair (ZFSet.pair m i) p ∈ X) ∧
  (∀ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, ∀ p ∈ P, ∀ q ∈ P, ZFSet.pair (ZFSet.pair m i) p ∈ X →
    ZFSet.pair (ZFSet.pair m i) q ∈ X → p = q) ∧
  (∀ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, ∀ p ∈ P, ZFSet.pair (ZFSet.pair m i) p ∈ X →
    ∃ a ∈ C, ZFSet.pair p (ZFSet.pair m a) ∈ K) ∧
  ∀ m ∈ ZFSet.omega, ∀ p ∈ P, ∃ i ∈ ZFSet.omega, ∃ q ∈ P, ZFSet.pair (ZFSet.pair m i) q ∈ X ∧
    ∃ r ∈ P, ZFSet.pair r p ∈ le ∧ ZFSet.pair r q ∈ le

private theorem exists_rows (hQ : HasCCC V Q) (hC : C ∈ V) (hK : K ∈ V)
    (hT : Table Q ZFSet.omega C U K) :
    ∃ X ∈ V, X ⊆ ZFSet.prod grid Q.P ∧ Rows Q.P Q.le C K X := by
  have hP := Q.P_mem
  have hl := Q.le_mem
  have hω := omega_mem (M := V)
  have hB := powersetIn_mem (M := V) (prod_mem hω hP)
  obtain ⟨Φ, hΦ, hf, h⟩ := exists_selector_of_definable hω hB
    (P := fun m ν ↦ Row Q.P Q.le C K m ν) (by unfold Row; zfdef) fun m hm ↦
      exists_row hQ hC hK hT hm
  have hfn := isFunction_of_isFunc hf
  let X := ZFSet.pairSep (fun x p ↦ ∃ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, x = ZFSet.pair m i ∧
    ∃ ν ∈ powersetIn V (ZFSet.prod ZFSet.omega Q.P), ZFSet.pair m ν ∈ Φ ∧ ZFSet.pair i p ∈ ν)
    grid Q.P
  have hX {m i p : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hi : i ∈ ZFSet.omega) (hp : p ∈ Q.P) :
      ZFSet.pair (ZFSet.pair m i) p ∈ X ↔ ZFSet.pair i p ∈ apply Φ m := by
    have hd := pair_apply_mem hfn ((dom_eq_of_isFunc hf).symm ▸ hm)
    refine pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩, hp, m, hm, i, hi,
      rfl, _, apply_mem_codomain hf hm, hd, h⟩⟩
    rintro ⟨-, -, m', -, i', -, h1, ν, -, h2, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    exact hfn.2 _ _ _ h2 hd ▸ h3
  refine ⟨X, pairSep_mem (by zfdef) (prod_mem hω hω) hP, fun z hz ↦ ?_, fun m hm i hi ↦ ?_,
    fun m hm i hi p hp q hq h1 h2 ↦ ?_, fun m hm i hi p hp h1 ↦ ?_, fun m hm p hp ↦ ?_⟩
  · obtain ⟨x, hx, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hp⟩
  · obtain ⟨p, hp, h1⟩ := (h m hm).1 i hi
    exact ⟨p, hp, (hX hm hi hp).mpr h1⟩
  · exact (h m hm).2.1 i hi p hp q hq ((hX hm hi hp).mp h1) ((hX hm hi hq).mp h2)
  · exact (h m hm).2.2.1 i hi p hp ((hX hm hi hp).mp h1)
  · obtain ⟨i, hi, q, hq, h1, h2⟩ := (h m hm).2.2.2 p hp
    exact ⟨i, hi, q, hq, (hX hm hi hq).mpr h1, h2⟩

private theorem exists_rows_mem (hm : Model V θ N) (hPN : Has N Q) (hQ : HasCCC V Q) (hC : C ∈ N)
    (hK : K ∈ N) (hT : Table Q ZFSet.omega C U K) : ∃ X ∈ N, Rows Q.P Q.le C K X := by
  obtain ⟨X, hX, hXs, h⟩ := exists_rows hQ (hm.trans hC) (hm.trans hK) hT
  have hω := omega_in hm hPN
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have hP := hPN.carrier
  have hl := hPN.order
  have hg := grid_in hm hPN
  -- Pairs of numbers are bounded by the set of all pairs.
  let R (X : ZFSet.{u}) : Prop :=
    (∀ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, ∃ p ∈ Q.P, ∃ x ∈ grid, x = ZFSet.pair m i ∧
      ZFSet.pair x p ∈ X) ∧
    (∀ x ∈ grid, ∀ p ∈ Q.P, ∀ q ∈ Q.P, ZFSet.pair x p ∈ X → ZFSet.pair x q ∈ X → p = q) ∧
    (∀ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, ∀ x ∈ grid, ∀ p ∈ Q.P, x = ZFSet.pair m i →
      ZFSet.pair x p ∈ X → ∃ a ∈ C, ZFSet.pair p (ZFSet.pair m a) ∈ K) ∧
    ∀ m ∈ ZFSet.omega, ∀ p ∈ Q.P, ∃ i ∈ ZFSet.omega, ∃ q ∈ Q.P, ∃ x ∈ grid, x = ZFSet.pair m i ∧
      ZFSet.pair x q ∈ X ∧ ∃ r ∈ Q.P, ZFSet.pair r p ∈ Q.le ∧ ZFSet.pair r q ∈ Q.le
  have hR (X : ZFSet.{u}) : R X ↔ Rows Q.P Q.le C K X := by
    refine and_congr ?_ (and_congr ?_ (and_congr ?_ ?_))
    · refine forall₂_congr fun m hm ↦ forall₂_congr fun i hi ↦ exists_congr fun p ↦
        and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩, rfl, h⟩⟩
      rintro ⟨_, -, rfl, h⟩
      exact h
    · constructor
      · exact fun h m hm i hi ↦ h _ (ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩)
      · intro h x hx
        obtain ⟨m, hm, i, hi, rfl⟩ := ZFSet.mem_prod.mp hx
        exact h m hm i hi
    · refine forall₂_congr fun m hm ↦ forall₂_congr fun i hi ↦ ?_
      constructor
      · exact fun h p hp ↦ h _ (ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩) p hp rfl
      · rintro h _ - p hp rfl
        exact h p hp
    · refine forall₂_congr fun m hm ↦ forall₂_congr fun p hp ↦ exists_congr fun i ↦
        and_congr_right fun hi ↦ exists_congr fun q ↦ and_congr_right fun _ ↦
          ⟨?_, fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩, rfl, h⟩⟩
      rintro ⟨_, -, rfl, h⟩
      exact h
  obtain ⟨Y, hY, h'⟩ := exists_mem_model hm (prod_in hm hg hP) (R := R) (by unfold R; bdef hne) hX
    hXs ((hR X).mpr h)
  exact ⟨Y, hY, (hR Y).mp h'⟩

end CCC

/-! ### Conditions as trees of strings -/

variable {W : CTM.{u}} {θ N C U K Z r : ZFSet.{u}}

/-- The set `Z` consists of the pairs of a string and its number. -/
@[expose] def IsCoding (Z : ZFSet.{u}) : Prop :=
  ∀ (s : Str) (n : ℕ), ZFSet.pair (toSet s) (zfNat.{u} n) ∈ Z ↔ encode s = n

/-- The set of all finite binary sequences belongs to the submodel. -/
private theorem full_in (hm : Model W.carrier θ N) (hPN : Has N (randomTrees W.carrier)) :
    rndBinSeqs.{u} ∈ N := by
  have hne : ∃ a, a ∈ N := ⟨_, hPN.carrier⟩
  have hP := hPN.carrier
  have hone := (randomTrees W.carrier).one_mem_P
  have h1 := sep_mem_model hm hP (R := fun T ↦ ∀ S ∈ (randomTrees W.carrier).P, ∀ t ∈ S, t ∈ T)
    (by bdef hne)
  obtain ⟨T, hTN, hT⟩ := hm.pick h1 ⟨_, ZFSet.mem_sep.mpr
    ⟨hone, fun S hS t ht ↦ randomTreesP_subset hS ht⟩⟩
  obtain ⟨hT, h⟩ := ZFSet.mem_sep.mp hT
  exact (randomTreesP_subset hT).antisymm (fun t ht ↦ h _ hone t ht) ▸ hTN

/-- **The coding of the strings belongs to the submodel.** -/
theorem exists_code_mem (hm : ArithModel W.carrier θ N) (hPN : Has N (randomTrees W.carrier)) :
    ∃ Z ∈ N, IsCoding Z := by
  have hne := hm.nonempty
  have hω := hm.omega
  have h2 := hm.nat 2
  have hB := full_in hm.model hPN
  have hA := hm.arithClosed
  obtain ⟨R, hR, hRp⟩ := exists_bdef hm (Q := fun p : ℕ × ℕ × ℕ × ℕ × ℕ ↦
    ∃ (s : Str) (b : Bool), encode s = p.1 ∧ s[p.2.1]? = some b ∧ encode b = p.2.2.1) (by
      arith hA [Primrec.list_getElem?])
  obtain ⟨S, hS, hSp⟩ := exists_bdef hm (Q := fun p : ℕ × ℕ × ℕ × ℕ × ℕ ↦
    ∃ s : Str, encode s = p.1) (by arith hA)
  let F (z : ZFSet.{u}) : Prop := ∃ c ∈ z, ∃ t ∈ c, ∃ n ∈ c, z = ZFSet.pair t n ∧ S n n n n n ∧
    n ∈ ZFSet.omega ∧ ∀ i ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      (ZFSet.pair i b ∈ t → R n i b b b) ∧ (R n i b b b → ZFSet.pair i b ∈ t)
  have e1 : BDef N fun ρ ↦ R (ρ 2) (ρ 1) (ρ 0) (ρ 0) (ρ 0) :=
    bdef_reindex hR fun | 0 => 2 | 1 => 1 | _ => 0
  have e2 : BDef N fun ρ ↦ S (ρ 0) (ρ 0) (ρ 0) (ρ 0) (ρ 0) := bdef_reindex hS fun _ ↦ 0
  refine ⟨ZFSet.sep F (ZFSet.prod rndBinSeqs ZFSet.omega), sep_mem_model hm.model
    (prod_in hm.model hB hω) (by unfold F; bdef hne [e1, e2]), fun s n ↦ ?_⟩
  have key (s' : Str) (i : ℕ) (b : Bool) :
      R (zfNat (encode s')) (zfNat i) (bit b) (bit b) (bit b) ↔ s'[i]? = some b := by
    refine (hRp _ i (encode b) (encode b) (encode b)).trans
      ⟨?_, fun h ↦ ⟨s', b, rfl, h, rfl⟩⟩
    rintro ⟨s, b', hs, h, hb⟩
    obtain rfl := encode_injective hs
    obtain rfl := encode_injective hb
    exact h
  constructor
  · intro h
    obtain ⟨c, -, t, -, n', -, he, hn, -, h⟩ := (ZFSet.mem_sep.mp h).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨s', hs'⟩ := (hSp n n n n n).mp hn
    obtain rfl : encode s' = n := hs'
    refine congrArg encode (List.ext_getElem? fun i ↦ Option.ext fun b ↦ ?_)
    rw [← key s' i b, ← pair_mem_toSet.{u}]
    exact ⟨(h _ (zfNat_mem_omega i) _ (bit_mem b)).1, (h _ (zfNat_mem_omega i) _ (bit_mem b)).2⟩
  · rintro rfl
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨toSet_mem s, zfNat_mem_omega _⟩,
      {toSet s, zfNat (encode s)}, by simp [ZFSet.pair], _, by simp, _, by simp, rfl,
      (hSp _ _ _ _ _).mpr ⟨s, rfl⟩, zfNat_mem_omega _, fun i hi c hc ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨b, rfl⟩ := exists_bit hc
    rw [key, pair_mem_toSet]
    exact ⟨id, id⟩

/-- **Sequences of conditions of the submodel are arithmetical.** -/
theorem ar_strs_seq (hm : ArithModel W.carrier θ N) (hPN : Has N (randomTrees W.carrier))
    (hZ : Z ∈ N) (hZc : IsCoding Z) (hr : r ∈ N)
    (hrf : ZFSet.IsFunc ZFSet.omega (randomTrees W.carrier).P r) :
    Ar (reals N) fun p : ℕ × Str ↦ p.2 ∈ strs (apply r (zfNat p.1)) := by
  have hne := hm.nonempty
  have hP := hPN.carrier
  have hA := hm.arithClosed
  have h := ar_of_bdef hm (R := fun i n _ _ _ ↦ ∃ p ∈ (randomTrees W.carrier).P,
    ZFSet.pair i p ∈ r ∧ ∃ t ∈ p, ZFSet.pair t n ∈ Z) (by bdef hne)
  refine (h.comp hA (f := fun p : ℕ × Str ↦ (p.1, encode p.2, 0, 0, 0)) (by arith hA)).of_iff
    fun ⟨i, s⟩ ↦ ?_
  have hfn := isFunction_of_isFunc hrf
  have hi := pair_apply_mem hfn ((dom_eq_of_isFunc hrf).symm ▸ zfNat_mem_omega i)
  constructor
  · rintro ⟨p, hp, h1, t, ht, h2⟩
    obtain rfl := hfn.2 _ _ _ h1 hi
    obtain ⟨s', rfl⟩ := exists_toSet (randomTreesP_subset hp ht)
    obtain rfl := encode_injective ((hZc _ _).mp h2)
    exact ht
  · intro h
    exact ⟨_, apply_mem_codomain hrf (zfNat_mem_omega i), hi, _, h, (hZc _ _).mpr rfl⟩

/-- For each `m` the conditions `c m l` decide the value `v m l` at `m`, and a dense set of
conditions lies below them. Trees and values are arithmetical in reals of the submodel. -/
structure Reading (W : CTM.{u}) (N K : ZFSet.{u}) (c : ℕ → ℕ → ZFSet.{u}) (v : ℕ → ℕ → ℕ) :
    Prop where
  mem : ∀ m l, c m l ∈ (randomTrees W.carrier).P
  decides : ∀ m l, ZFSet.pair (c m l) (ZFSet.pair (zfNat m) (zfNat (v m l))) ∈ K
  dense : ∀ m, ∃ D ∈ W.carrier, (∀ p ∈ D, ∃ l, (randomTrees W.carrier).Le p (c m l)) ∧
    ∀ p ∈ (randomTrees W.carrier).P, ∃ q ∈ D, (randomTrees W.carrier).Le q p
  ar_tree : Ar (reals N) fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ strs (c p.1.1 p.1.2)
  ar_value : Ar (reals N) fun p : (ℕ × ℕ) × ℕ ↦ v p.1.1 p.1.2 = p.2

/-- **Names of sequences of numbers have readings.** -/
theorem exists_reading (hm : ArithModel W.carrier θ N) (hPN : Has N (randomTrees W.carrier))
    (hC : C ∈ N) (hCω : C ⊆ ZFSet.omega) (hK : K ∈ N)
    (hT : Table (randomTrees W.carrier) ZFSet.omega C U K) : ∃ c v, Reading W N K c v := by
  have hne := hm.nonempty
  have hP := hPN.carrier
  have hA := hm.arithClosed
  have hg := grid_in hm.model hPN
  obtain ⟨Z, hZ, hZc⟩ := exists_code_mem hm hPN
  obtain ⟨X, hX, h1, h2, h3, h4⟩ := exists_rows_mem hm.model hPN
    (separable_randomTrees W).sigmaLinkedIn.hasCCC hC hK hT
  have hn := zfNat_mem_omega.{u}
  have h5 (m l : ℕ) : ∃ p ∈ (randomTrees W.carrier).P,
      ZFSet.pair (ZFSet.pair (zfNat m) (zfNat l)) p ∈ X ∧
      ∃ a : ℕ, ZFSet.pair p (ZFSet.pair (zfNat m) (zfNat a)) ∈ K := by
    obtain ⟨p, hp, h⟩ := h1 _ (hn m) _ (hn l)
    obtain ⟨a, ha, h'⟩ := h3 _ (hn m) _ (hn l) p hp h
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (hCω ha)
    exact ⟨p, hp, h, a, h'⟩
  choose c hc hcX v hv using h5
  have hu {m l : ℕ} {p : ZFSet.{u}} (hp : p ∈ (randomTrees W.carrier).P)
      (h : ZFSet.pair (ZFSet.pair (zfNat m) (zfNat l)) p ∈ X) : p = c m l :=
    h2 _ (hn m) _ (hn l) p hp _ (hc m l) h (hcX m l)
  refine ⟨c, v, hc, hv, fun m ↦ ?_, ?_, ?_⟩
  · have hω := omega_mem (M := W.carrier)
    have hXW := hm.model.trans hX
    have hPW := (randomTrees W.carrier).P_mem
    have hlW := (randomTrees W.carrier).le_mem
    have hxW := trans hω (hn m)
    refine ⟨ZFSet.sep (fun p ↦ ∃ i ∈ ZFSet.omega, ∃ q ∈ (randomTrees W.carrier).P,
      ZFSet.pair (ZFSet.pair (zfNat m) i) q ∈ X ∧ ZFSet.pair p q ∈ (randomTrees W.carrier).le)
      (randomTrees W.carrier).P, sep_mem_of_definable (by zfdef) hPW, fun p hp ↦ ?_, fun p hp ↦ ?_⟩
    · obtain ⟨-, i, hi, q, hq, h, h'⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp hi
      exact ⟨l, hu hq h ▸ h'⟩
    · obtain ⟨i, hi, q, hq, h, r, hr, h6, h7⟩ := h4 _ (hn m) p hp
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, i, hi, q, hq, h, h7⟩, h6⟩
  · have h := ar_of_bdef hm (R := fun m l n _ _ ↦ ∃ p ∈ (randomTrees W.carrier).P,
      ∃ x ∈ grid, x = ZFSet.pair m l ∧ ZFSet.pair x p ∈ X ∧ ∃ t ∈ p, ZFSet.pair t n ∈ Z)
      (by bdef hne)
    refine (h.comp hA (f := fun p : (ℕ × ℕ) × Str ↦ (p.1.1, p.1.2, encode p.2, 0, 0))
      (by arith hA)).of_iff fun ⟨⟨m, l⟩, s⟩ ↦ ?_
    constructor
    · rintro ⟨p, hp, _, -, rfl, h6, t, ht, h7⟩
      obtain ⟨s', rfl⟩ := exists_toSet (randomTreesP_subset hp ht)
      obtain rfl := encode_injective ((hZc _ _).mp h7)
      exact hu hp h6 ▸ ht
    · exact fun h ↦ ⟨_, hc m l, _, ZFSet.pair_mem_prod.mpr ⟨hn m, hn l⟩, rfl, hcX m l, _, h,
        (hZc _ _).mpr rfl⟩
  · have h := ar_of_bdef hm (R := fun m l a _ _ ↦ ∃ p ∈ (randomTrees W.carrier).P,
      ∃ x ∈ grid, x = ZFSet.pair m l ∧ ZFSet.pair x p ∈ X ∧ ZFSet.pair p (ZFSet.pair m a) ∈ K)
      (by bdef hne)
    refine (h.comp hA (f := fun p : (ℕ × ℕ) × ℕ ↦ (p.1.1, p.1.2, p.2, 0, 0))
      (by arith hA)).of_iff fun ⟨⟨m, l⟩, a⟩ ↦ ?_
    constructor
    · rintro ⟨p, hp, _, -, rfl, h6, h7⟩
      obtain rfl := hu hp h6
      exact zfNat_injective (hT.unique (hv m l) h7)
    · intro (h : v m l = a)
      subst h
      exact ⟨_, hc m l, _, ZFSet.pair_mem_prod.mpr ⟨hn m, hn l⟩, rfl, hcX m l, hv m l⟩

end TopologyByExample.Forcing.TrivialMiller
