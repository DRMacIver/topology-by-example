/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.Conditions
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep

/-!
# Continuous reading of countably many names by Silver conditions

Let `S k j r` be a definable relation in a countable transitive model `W`. It stands for countably
many names for sets of natural numbers: the `k`-th set given by a Silver generic filter `H` consists
of the numbers `j` such that `S k j r` for some `r ∈ H`.

* `exists_deciding`: below each Silver condition there is a condition `f` such that all statements
  "`j` belongs to the `k`-th set" are decided by finitely many conditions, below `f`.
* `exists_cover`: let `Φ` be an automorphism of the sets of natural numbers in `W` modulo finite
  sets, and suppose that for each generic filter `H` which contains `f₀`, and for all sets `a`
  outside the places of `f₀`, if the trace on `a` of the set given by `H` is a set `b` in `W`, then
  the trace on `Φ a` of one of the sets named by `S` is `Φ b`, modulo finite sets. Then countably
  many continuous functions in `W` cover `Φ` on the subsets of an infinite set outside the places of
  `f₀`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel TrivialAutomorphisms Silver PPointLimit PartitionForcing
open OpenProblems.Solutions.OcaTrivial
open FilterMiller hiding Ext

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V)
  {S T : ℕ → ℕ → ZFSet.{u} → Prop} {f : ZFSet.{u}} {x : Set ℕ}

/-- The relation `S` is definable over `V`. -/
@[expose] def DefRel (V : Set ZFSet.{u}) (S : ℕ → ℕ → ZFSet.{u} → Prop) : Prop :=
  DefinablePred V (fun ρ ↦ S (de ℕ (ρ 0)) (de ℕ (ρ 1)) (ρ 2))

theorem DefRel.subst (h : DefRel V S) {k j : (ℕ → ZFSet.{u}) → ℕ} (hk : Term V k) (hj : Term V j)
    (i : ℕ) : DefinablePred V (fun ρ ↦ S (k ρ) (j ρ) (ρ i)) := by
  have h' : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ S (de ℕ (ρ 0)) (de ℕ (ρ 1)) (ρ 2)) := h
  have h1 : DefinablePred V (fun ρ ↦ ∃ a : ℕ, a = k ρ ∧ ∃ b : ℕ, b = j ρ ∧ S a b (ρ i)) :=
    ex_coded (.and (Term.eq (.ofDef (.var 0)) hk.shift) (ex_coded
      (.and (Term.eq (.ofDef (.var 0)) hj.shift.shift)
        (h'.reindex (fun | 0 => 1 | 1 => 0 | _ => i + 2)))))
  exact h1.of_iff fun ρ _ ↦ ⟨fun ⟨_, h1, _, h2, h⟩ ↦ h1 ▸ h2 ▸ h, fun h ↦ ⟨_, rfl, _, rfl, h⟩⟩

/-- The condition `d` forces that `j` does not belong to the `k`-th set. -/
@[expose] def Refutes (S : ℕ → ℕ → ZFSet.{u} → Prop) (k j : ℕ) (d : ZFSet.{u}) : Prop :=
  ∀ r ∈ (silver hV).P, S k j r → ¬ (silver hV).Compat d r

theorem refutes_def (hS : DefRel V S) : DefRel V (Refutes hV S) := by
  have h1 : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ S (de ℕ (ρ 1)) (de ℕ (ρ 2)) (ρ 0)) :=
    hS.subst (.ofDef (.var 1)) (.ofDef (.var 2)) 0
  have h2 := (silver hV).P_mem
  have h3 := definable_le (silver hV)
  unfold DefRel Refutes ForcingPoset.Compat
  zfdef [h1, h3]

/-- Some condition related to `k` and `j` is contained in the finite extension of `f` which agrees
with `x` below `m`. -/
@[expose] def Decides (T : ℕ → ℕ → ZFSet.{u} → Prop) (f : ZFSet.{u}) (k j : ℕ) (x : Set ℕ) (m : ℕ) :
    Prop :=
  ∃ r ∈ (silver hV).P, T k j r ∧ r ⊆ restr f x m

theorem decides_def (hT : DefRel V T) (hf : f ∈ V) {k j m : (ℕ → ZFSet.{u}) → ℕ}
    {x : (ℕ → ZFSet.{u}) → Set ℕ} (hk : Term V k) (hj : Term V j) (hm : Term V m)
    (hx : STerm V x) : DefinablePred V (fun ρ ↦ Decides hV T f (k ρ) (j ρ) (x ρ) (m ρ)) := by
  have w : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
  have h : DefinablePred V (fun ρ ↦ ∃ r ∈ (silver hV).P, T (k ρ) (j ρ) r ∧
      ∀ n : ℕ, n ∈ places r → (n ∈ places f ∨ n < m ρ) ∧ (n ∈ ones r ↔ n ∈ x ρ)) :=
    .bex_const trans (silver hV).P_mem (.and (hT.subst hk.shift hj.shift 0)
      (all_coded (P := fun n ρ ↦ n ∈ places (ρ 0) → (n ∈ places f ∨ n < m (fun i ↦ ρ (i + 1))) ∧
        (n ∈ ones (ρ 0) ↔ n ∈ x (fun i ↦ ρ (i + 1))))
        (.imp (Term.mem w (places_sterm (k := 1))) (.and
        (.or (Term.mem w (.const (real_places hf))) (Term.lt w hm.shift.shift))
        (.iff (Term.mem w (ones_sterm (k := 1))) (Term.mem w hx.shift.shift))))))
  refine h.of_iff fun ρ _ ↦ exists_congr fun r ↦ and_congr_right fun hr ↦ and_congr_right fun _ ↦ ?_
  conv_rhs => rw [← graph_places ((mem_silver hV).mp hr).2]
  exact (graph_subset (D' := places f ∪ Iio (m ρ)) (X' := x ρ)).symm

theorem Decides.mono {k j m n : ℕ} (h : Decides hV T f k j x m) (hmn : m ≤ n) :
    Decides hV T f k j x n := let ⟨r, hr, h1, h2⟩ := h; ⟨r, hr, h1, h2.trans (restr_mono hmn)⟩

theorem Decides.congr {k j m : ℕ} {y : Set ℕ} (h : Decides hV T f k j x m) (hx : Fits x f)
    (hy : Fits y f) (hxy : ∀ n, n < m → (n ∈ x ↔ n ∈ y)) : Decides hV T f k j y m := by
  rwa [Decides, ← restr_congr hx hy hxy]

theorem Decides.not_refutes (hf : f ∈ (silver hV).P) (hx : Fits x f) {k j m n : ℕ}
    (h : Decides hV S f k j x m) : ¬ Decides hV (Refutes hV S) f k j x n := by
  rintro ⟨d, hd, hdS, h2⟩
  obtain ⟨r, hr, h1, h3⟩ := h
  obtain ⟨hfV, hfs⟩ := (mem_silver hV).mp hf
  have h4 := (mem_silver hV).mpr ⟨restr_mem_model hfV hx (max m n), isSilver_restr hfs _⟩
  refine hdS r hr h1 ⟨_, h4, (silver_le hV).mpr ⟨(mem_silver hV).mp h4, (mem_silver hV).mp hd,
    h2.trans (restr_mono (le_max_right _ _))⟩, (silver_le hV).mpr ⟨(mem_silver hV).mp h4,
      (mem_silver hV).mp hr, h3.trans (restr_mono (le_max_left _ _))⟩⟩

/-- **Continuous reading.** Below each condition there is a condition `f` such that, for each set
which fits `f`, all statements about the sets named by `S` are decided by finite parts of it. -/
theorem exists_deciding (hS : DefRel V S) {f₀ : ZFSet.{u}} (hf₀ : f₀ ∈ (silver hV).P) :
    ∃ f, (silver hV).Le f f₀ ∧ ∀ k j x, Fits x f →
      ∃ m, Decides hV S f k j x m ∨ Decides hV (Refutes hV S) f k j x m := by
  have hPV := (silver hV).P_mem
  have hle := definable_le (silver hV)
  let D (n a : ZFSet.{u}) : Prop :=
    (∃ r ∈ (silver hV).P, S (de (ℕ × ℕ) n).1 (de (ℕ × ℕ) n).2 r ∧ (silver hV).Le a r) ∨
      Refutes hV S (de (ℕ × ℕ) n).1 (de (ℕ × ℕ) n).2 a
  have hD : Definable2 V D := by
    have w (k : ℕ) : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ k)) := .ofDef (.var k)
    have h1 := hS.subst (w 1).fst (w 1).snd 0
    have h2 := (refutes_def hV hS).subst (w 0).fst (w 0).snd 1
    refine .or ?_ h2
    zfdef [h1, hle]
  let E := ZFSet.pairSep D ZFSet.omega (silver hV).P
  have hE : E ∈ V := pairSep_mem hD omega_mem hPV
  have hEi {n a : ZFSet.{u}} :
      ZFSet.pair n a ∈ E ↔ n ∈ ZFSet.omega ∧ a ∈ (silver hV).P ∧ D n a := by
    constructor
    · intro h
      obtain ⟨_, hn, _, ha, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hn, ha, h⟩
    · exact fun ⟨hn, ha, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hn, _, ha, rfl, h⟩
  obtain ⟨θ, hθ, hr, h1, -, N, hN, hPN, hlN, hEN, hfN⟩ :=
    RowHitting.exists_submodel (silver hV) hE hf₀
  have hm : Model V θ N := ⟨hθ, hr, h1, hN⟩
  have hNV := hN.1
  have hωN := elemSubmodel_omega_subset hθ hr hm.omega hN.2.2 ⟨_, hPN⟩
  have hden (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) (q : ZFSet.{u}) (hqN : q ∈ N)
      (hq : q ∈ (silver hV).P) : ∃ a ∈ N, ZFSet.pair n a ∈ E ∧ (silver hV).Le a q := by
    have h2 : ZFSet.sep (fun a ↦ ZFSet.pair n a ∈ E) (silver hV).P ∈ N :=
      elemSubmodel_sep_mem_of_pureDelta0 hθ hr hm.omega hN hPN (PureDelta0.pair_mem 1 0 2) [n, E]
        (by
          simp only [List.mem_cons, List.not_mem_nil, or_false]
          rintro _ (rfl | rfl)
          exacts [hωN hn, hEN]) fun _ _ ↦ Iff.rfl
    obtain ⟨a, ha, haN, haq⟩ := elemSubmodel_dense_witness hθ hr hN.2.2 (silver hV) hPN hlN h2
      (fun q hq ↦ by
        by_cases h : ∃ r ∈ (silver hV).P, S (de (ℕ × ℕ) n).1 (de (ℕ × ℕ) n).2 r ∧
          (silver hV).Compat q r
        · obtain ⟨r, hr, hS, e, he, h3, h4⟩ := h
          exact ⟨e, ZFSet.mem_sep.mpr ⟨he, hEi.mpr ⟨hn, he, .inl ⟨r, hr, hS, h4⟩⟩⟩, h3⟩
        · push Not at h
          exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, hEi.mpr ⟨hn, hq, .inr h⟩⟩, .refl hq⟩) hq hqN
    exact ⟨a, haN, (ZFSet.mem_sep.mp ha).2, haq⟩
  let E' := ZFSet.pairSep (fun n a ↦ a ∈ N ∧ ZFSet.pair n a ∈ E) ZFSet.omega (silver hV).P
  have hE' : E' ∈ V := pairSep_mem (by zfdef) omega_mem hPV
  have hEi' {n a : ZFSet.{u}} : ZFSet.pair n a ∈ E' ↔ a ∈ N ∧ ZFSet.pair n a ∈ E := by
    constructor
    · intro h
      obtain ⟨_, hn, _, ha, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun ⟨ha, h⟩ ↦ ZFSet.mem_pairSep.mpr
        ⟨_, (hEi.mp h).1, _, (hEi.mp h).2.1, rfl, ha, h⟩
  obtain ⟨f, hf, A, -, hAE, hA⟩ := silver_finitelyDecisive hV θ N hm hPN hlN E' hE'
    (fun n a h ↦ ⟨(hEi'.mp h).1, (hEi.mp (hEi'.mp h).2).2.1⟩)
    (fun n hn q hqN hq ↦ let ⟨a, haN, ha, haq⟩ := hden n hn q hqN hq; ⟨a, hEi'.mpr ⟨haN, ha⟩, haq⟩)
    f₀ hfN hf₀
  refine ⟨f, hf, fun k j x hx ↦ ?_⟩
  obtain ⟨h2, h3⟩ := hA (Coded.enc (k, j))
  have h4 (a : ZFSet.{u}) (ha : ZFSet.pair (zfNat (Coded.enc (k, j))) a ∈ A) :
      a ∈ (silver hV).P ∧ ((∃ r ∈ (silver hV).P, S k j r ∧ (silver hV).Le a r) ∨
        Refutes hV S k j a) := by
    obtain ⟨-, h4, h5⟩ := hEi.mp (hEi'.mp (hAE ha)).2
    have h6 : de (ℕ × ℕ) (zfNat.{u} (Coded.enc (k, j))) = (k, j) := de_en (k, j)
    simp only [D, h6] at h5
    exact ⟨h4, h5⟩
  obtain ⟨d, hd, m, hdm⟩ := exists_subset_restr hV hf.mem_left
    (Set.finite_of_encard_le_coe (k := 2 ^ Coded.enc (k, j)) (by exact_mod_cast h2))
    (fun a ha ↦ (h4 a ha).1) h3 hx
  refine ⟨m, ?_⟩
  obtain ⟨hdP, ⟨r, hr, hS, hdr⟩ | h⟩ := h4 d hd
  · exact .inl ⟨r, hr, hS, ((silver_le hV).mp hdr).2.2.trans hdm⟩
  · exact .inr ⟨d, hdP, h, hdm⟩

/-- The set which agrees with `f`, with `b` on `a`, and with `v` elsewhere. -/
private def glue (f : ZFSet.{u}) (a v b : Set ℕ) : Set ℕ :=
  {n | n ∈ ones f ∨ (n ∉ places f ∧ ((n ∈ a ∧ n ∈ b) ∨ (n ∉ a ∧ n ∈ v)))}

private theorem fits_glue (f : ZFSet.{u}) (a v b : Set ℕ) : Fits (glue f a v b) f :=
  fun n hn ↦ by simp only [glue, mem_ofPred_eq]; tauto

private theorem glue_congr {f : ZFSet.{u}} {a v b v' b' : Set ℕ} {n : ℕ} (hv : n ∈ v ↔ n ∈ v')
    (hb : n ∈ b ↔ n ∈ b') : n ∈ glue f a v b ↔ n ∈ glue f a v' b' := by
  simp only [glue, mem_ofPred_eq, hv, hb]

private theorem glue_sterm (hf : f ∈ V) {a : Set ℕ} (ha : Real V a)
    {v b : (ℕ → ZFSet.{u}) → Set ℕ} (hv : STerm V v) (hb : STerm V b) :
    STerm V (fun ρ ↦ glue f a (v ρ) (b ρ)) := by
  have w : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
  exact .setOf (.or (Term.mem w (.const (real_ones hf)))
    (.and (Term.mem w (.const (real_places hf))).not
      (.or (.and (Term.mem w (.const ha)) (Term.mem w hb.shift))
        (.and (Term.mem w (.const ha)).not (Term.mem w hv.shift)))))

private theorem coe_sterm {v : (ℕ → ZFSet.{u}) → Finset ℕ} (hv : Term V v) :
    STerm V (fun ρ ↦ (v ρ : Set ℕ)) :=
  .setOf (Term.finMem (.ofDef (.var 0)) hv.shift)

/-- The indices of the functions: a name, a finite modification of its value, and the values of the
generic set outside `a`. -/
private abbrev Idx : Type := (ℕ × ℕ × Finset ℕ) × Finset ℕ

end TopologyByExample.Forcing.TrivialInPowerRows

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel TrivialAutomorphisms Silver PPointLimit PartitionForcing
open OpenProblems.Solutions.OcaTrivial
open FilterMiller hiding Ext

variable {M W : CTM.{u}} (hV : M.carrier ⊆ W.carrier) {S : ℕ → ℕ → ZFSet.{u} → Prop}
  {Φ : Set ℕ → Set ℕ}

/-- **The cover by continuous functions.** -/
theorem exists_cover (hS : DefRel W.carrier S) (hΦ : PartialAut Φ {A | Real W.carrier A})
    (hm : ∀ A, Real W.carrier A → Real W.carrier (Φ A)) {f₀ : ZFSet.{u}}
    (hf₀ : f₀ ∈ (silver hV).P)
    (hC : ∀ a b, Real W.carrier a → Real W.carrier b → b ⊆ a → Disjoint a (places f₀) →
      ∀ H, IsGeneric (silver hV) H → f₀ ∈ H → (∀ n ∈ a, n ∈ real H ↔ n ∈ b) →
        ∃ k, ∀ᶠ j in atTop, j ∈ Φ a → ((∃ r ∈ H, S k j r) ↔ j ∈ Φ b)) :
    ∃ a, Real W.carrier a ∧ a.Infinite ∧ Disjoint a (places f₀) ∧
      ∃ E, Real W.carrier E ∧ Continuous W.carrier E ∧
        ∀ b, Real W.carrier b → ∃ i, value E i b =* Φ (b ∩ a) := by
  classical
  obtain ⟨f, hff₀, hdec⟩ := exists_deciding hV hS hf₀
  have hf := hff₀.mem_left
  obtain ⟨hfV, hfs⟩ := (mem_silver hV).mp hf
  have hf₀f := ((silver_le hV).mp hff₀).2.2
  have hpl : places f₀ ⊆ places f := fun n hn ↦
    ((subset_iff ((mem_silver hV).mp hf₀).2 hfs).mp hf₀f n hn).1
  have w (k : ℕ) : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have hD : Real W.carrier (places f)ᶜ := (STerm.const (real_places hfV)).compl.real
  obtain ⟨R, hR, hRi, hRD, hRd⟩ := exists_three hD (infinite_free hfs)
  let a := R 0
  let c := (places f)ᶜ \ a
  have ha : Real W.carrier a := hR 0
  have hcN : Real W.carrier c := hD.diff ha
  have hci : c.Infinite := (hRi 1).mono fun n hn ↦
    ⟨hRD 1 hn, fun h ↦ disjoint_left.mp (hRd 0 (by omega) 1 (by omega) (by omega)) h hn⟩
  have hap : ∀ n ∈ a, n ∉ places f := fun n hn ↦ hRD 0 hn
  have hap₀ : Disjoint a (places f₀) := disjoint_left.mpr fun n hn h ↦ hap n hn (hpl h)
  let X (v b : Set ℕ) : Set ℕ := glue f a v b
  have hX (v b : Set ℕ) : Fits (X v b) f := fits_glue f a v b
  let ix (i : ℕ) : Idx := Coded.dec i
  let E : Set (ℕ × ℕ × ℕ × Finset ℕ) := {p | p.2.1 ∈ Φ a ∧
    ((p.2.1 < (ix p.1).1.2.1 ∧ p.2.1 ∈ (ix p.1).1.2.2) ∨ ((ix p.1).1.2.1 ≤ p.2.1 ∧
      Decides hV S f (ix p.1).1.1 p.2.1 (X (ix p.1).2 (p.2.2.2 : Set ℕ)) p.2.2.1))}
  have hE : Real W.carrier E := by
    have v : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ × Finset ℕ) (ρ 0)) :=
      .ofDef (.var 0)
    have hi : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ ix (de (ℕ × ℕ × ℕ × Finset ℕ) (ρ 0)).1) :=
      .dec v.fst
    exact STerm.real (.setOf (.and (Term.mem v.snd.fst (.const (hm a ha)))
      (.or (.and (Term.lt v.snd.fst hi.fst.snd.fst) (Term.finMem v.snd.fst hi.fst.snd.snd))
        (.and (Term.le hi.fst.snd.fst v.snd.fst) (decides_def hV hS hfV hi.fst.fst v.snd.fst
          v.snd.snd.fst (glue_sterm hfV ha (coe_sterm hi.snd) (coe_sterm v.snd.snd.snd)))))))
  have hval (i j : ℕ) (b : Set ℕ) : j ∈ value E i b ↔ j ∈ Φ a ∧
      ((j < (ix i).1.2.1 ∧ j ∈ (ix i).1.2.2) ∨ ((ix i).1.2.1 ≤ j ∧
        ∃ m, Decides hV S f (ix i).1.1 j (X (ix i).2 b) m)) := by
    constructor
    · rintro ⟨s, ⟨h1, h2⟩, hs⟩
      refine ⟨h1, h2.imp_right fun ⟨h3, h4⟩ ↦
        ⟨h3, s.1, h4.congr hV (hX _ _) (hX _ _) fun n hn ↦ ?_⟩⟩
      exact glue_congr Iff.rfl (hs n hn).symm
    · rintro ⟨h1, h2 | ⟨h3, m, h4⟩⟩
      · exact ⟨(0, ∅), ⟨h1, .inl h2⟩, fun n hn ↦ absurd hn (Nat.not_lt_zero n)⟩
      · have hs : Reads b (m, (Finset.range m).filter (· ∈ b)) := fun n hn ↦ by
          rw [Finset.mem_filter, Finset.mem_range, and_iff_right hn]
        exact ⟨_, ⟨h1, .inr ⟨h3, h4.congr hV (hX _ _) (hX _ _) fun n hn ↦
          glue_congr Iff.rfl (hs n hn)⟩⟩, hs⟩
  refine ⟨a, ha, hRi 0, hap₀, E, hE, fun i j b _ ↦ ?_, fun b hb ↦ ?_⟩
  · -- continuity
    obtain ⟨m, hd⟩ := hdec (ix i).1.1 j _ (hX (ix i).2 b)
    refine ⟨m, fun b' _ hbb ↦ ?_⟩
    rw [hval, hval]
    refine and_congr_right fun _ ↦ or_congr Iff.rfl (and_congr_right fun _ ↦ ?_)
    have hXX (n : ℕ) (hn : n < m) : n ∈ X (ix i).2 b ↔ n ∈ X (ix i).2 b' :=
      glue_congr Iff.rfl (hbb n hn).symm
    rcases hd with h | h
    · exact iff_of_true ⟨m, h.congr hV (hX _ _) (hX _ _) hXX⟩ ⟨m, h⟩
    · exact iff_of_false
        (fun ⟨_, h'⟩ ↦ h'.not_refutes hV hf (hX _ _) (h.congr hV (hX _ _) (hX _ _) hXX))
        (fun ⟨_, h'⟩ ↦ h'.not_refutes hV hf (hX _ _) h)
  · -- the cover
    by_contra! hno
    let β := b ∩ a
    have hβ : Real W.carrier β := hb.inter ha
    have hβa := (almostEq_iff_eventually.mp (hΦ.inter _ hβ _ ha))
    rw [inter_eq_self_of_subset_left (inter_subset_right : β ⊆ a)] at hβa
    let iy (p : ℕ) : ℕ × ℕ × Finset ℕ := Coded.dec p
    let U : Set (ℕ × ℕ × Finset ℕ) := {p | ∃ j : ℕ, j ∈ Φ a ∧
      ((j < (iy p.1).2.1 ∧ ¬(j ∈ (iy p.1).2.2 ↔ j ∈ Φ β)) ∨ ((iy p.1).2.1 ≤ j ∧
        ((Decides hV S f (iy p.1).1 j (X (p.2.2 : Set ℕ) b) p.2.1 ∧ j ∉ Φ β) ∨
          (Decides hV (Refutes hV S) f (iy p.1).1 j (X (p.2.2 : Set ℕ) b) p.2.1 ∧ j ∈ Φ β))))}
    have hU : Real W.carrier U := by
      have v : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × Finset ℕ) (ρ 1)) :=
        .ofDef (.var 1)
      have hi : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ iy (de (ℕ × ℕ × Finset ℕ) (ρ 1)).1) :=
        .dec v.fst
      have hβ' : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0) ∈ Φ β) :=
        Term.mem (w 0) (.const (hm β hβ))
      have hx := glue_sterm hfV ha (coe_sterm v.snd.snd) (.const hb)
      exact STerm.real (.setOf (ex_coded (.and (Term.mem (w 0) (.const (hm a ha)))
        (.or (.and (Term.lt (w 0) hi.snd.fst) (.not (.iff (Term.finMem (w 0) hi.snd.snd) hβ')))
          (.and (Term.le hi.snd.fst (w 0)) (.or
            (.and (decides_def hV hS hfV hi.fst (w 0) v.snd.fst hx) hβ'.not)
            (.and (decides_def hV (refutes_def hV hS) hfV hi.fst (w 0) v.snd.fst hx) hβ')))))))
    have hdense (p : ℕ) (s : ℕ × Finset ℕ) : ∃ s', Ext s' s ∧ (p, s') ∈ U := by
      have h1 := hno (Coded.enc ((iy p, s.2) : Idx))
      rw [almostEq_iff_eventually] at h1
      obtain ⟨j, h2, h3⟩ := (Filter.not_eventually.mp h1).and_eventually hβa |>.exists
      rw [hval] at h2
      have he : ix (Coded.enc ((iy p, s.2) : Idx)) = (iy p, s.2) := Coded.dec_enc _
      rw [he] at h2
      dsimp only at h2
      have hja : j ∈ Φ a := by
        by_contra h
        exact h2 (iff_of_false (fun h' ↦ h h'.1) fun h' ↦ h (h3.mp h').2)
      by_cases hj : j < (iy p).2.1
      · refine ⟨s, .refl s, j, hja, .inl ⟨hj, fun h ↦ h2 ?_⟩⟩
        rw [← h, and_iff_right hja]
        exact ⟨fun h ↦ h.elim (·.2) fun h ↦ absurd h.1 (not_le.mpr hj), fun h ↦ .inl ⟨hj, h⟩⟩
      · have hj' := not_lt.mp hj
        obtain ⟨m, hd⟩ := hdec (iy p).1 j _ (hX (s.2 : Set ℕ) b)
        refine ⟨(max s.1 m, s.2), ⟨le_max_left _ _, fun _ _ ↦ Iff.rfl⟩, j, hja, .inr ⟨hj', ?_⟩⟩
        rcases hd with h | h
        · exact .inl ⟨h.mono hV (le_max_right _ _),
            fun h' ↦ h2 (iff_of_true ⟨hja, .inr ⟨hj', m, h⟩⟩ h')⟩
        · refine .inr ⟨h.mono hV (le_max_right _ _), by_contra fun h' ↦ h2 (iff_of_false ?_ h')⟩
          rintro ⟨-, h4 | ⟨-, _, h4⟩⟩
          exacts [hj h4.1, h4.not_refutes hV hf (hX _ _) h]
    obtain ⟨Z, g, hZ, hg, hZi, hZc, hgZ, hcube⟩ := exists_cube hcN hci hU hdense
    -- the condition whose free places form `Z`
    let h := graph.{u} Zᶜ (X g b)
    have hhP : h ∈ (silver hV).P := (mem_silver hV).mpr
      ⟨graph_mem (STerm.const hZ).compl.real (glue_sterm hfV ha (.const hg) (.const hb)).real,
        isSilver_graph (by rwa [compl_compl])⟩
    have hfh : f ⊆ h := by
      conv_lhs => rw [← graph_places hfs]
      exact graph_subset.mpr fun n hn ↦ ⟨fun h ↦ (hZc h).1 hn, (hX g b n hn).symm⟩
    obtain ⟨H, hH, hhH⟩ := exists_generic W (silver hV) hhP
    have hfH : f ∈ H := hH.upward hhH hf
      ((silver_le hV).mpr ⟨(mem_silver hV).mp hhP, ⟨hfV, hfs⟩, hfh⟩)
    have hxh (n : ℕ) (hn : n ∉ Z) : n ∈ real H ↔ n ∈ X g b := by
      have := fits_real hV hH hhH n (by rw [places_graph]; exact hn)
      rw [this, ones_graph, mem_inter_iff, mem_compl_iff, and_iff_right hn]
    have haZ : ∀ n ∈ a, n ∉ Z := fun n hn h ↦ (hZc h).2 hn
    obtain ⟨k, hk⟩ := hC a β ha hβ inter_subset_right hap₀ H hH (hH.upward hfH hf₀ hff₀)
      fun n hn ↦ by
        have h1 := hap n hn
        have h2 : n ∉ ones f := fun h ↦ h1 (.inr h)
        rw [hxh n (haZ n hn)]
        simp only [X, glue, mem_ofPred_eq, β, mem_inter_iff]
        tauto
    obtain ⟨m₀, hm₀⟩ := eventually_atTop.mp hk
    obtain ⟨s, ⟨j, hja, hj⟩, hs⟩ := hcube
      (Coded.enc ((k, m₀, (Finset.range m₀).filter (· ∈ Φ β)) : ℕ × ℕ × Finset ℕ)) (real H ∩ Z)
      inter_subset_right
    have he : iy (Coded.enc ((k, m₀, (Finset.range m₀).filter (· ∈ Φ β)) : ℕ × ℕ × Finset ℕ)) =
      (k, m₀, (Finset.range m₀).filter (· ∈ Φ β)) := Coded.dec_enc _
    rw [he] at hj
    dsimp only at hj
    have hXH (n : ℕ) (hn : n < s.1) : n ∈ X (s.2 : Set ℕ) b ↔ n ∈ real H := by
      have h1 := hs n hn
      rw [Finset.mem_coe.symm] at h1
      by_cases hnZ : n ∈ Z
      · obtain ⟨h2, h3⟩ := hZc hnZ
        have h2 : n ∉ places f := h2
        have h4 : n ∉ ones f := fun h ↦ h2 (.inr h)
        have h5 : n ∉ g := fun h ↦ disjoint_left.mp hgZ h hnZ
        simp only [X, glue, mem_ofPred_eq, ← h1, mem_union, mem_inter_iff]
        tauto
      · rw [hxh n hnZ]
        refine glue_congr ?_ Iff.rfl
        rw [← h1, mem_union, mem_inter_iff]
        tauto
    have hrH := fits_real hV hH hfH
    have hmemH {r : ZFSet.{u}} (hr : r ∈ (silver hV).P) (h : r ⊆ restr f (real H) s.1) : r ∈ H :=
      have h1 := restr_mem hV hH hfH s.1
      hH.upward h1 hr ((silver_le hV).mpr
        ⟨(mem_silver hV).mp (hH.subset h1), (mem_silver hV).mp hr, h⟩)
    rcases hj with ⟨hj, h1⟩ | ⟨hj, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
    · refine h1 ?_
      rw [Finset.mem_filter, Finset.mem_range, and_iff_right hj]
    · obtain ⟨r, hr, hS, h3⟩ := h1.congr hV (hX _ _) hrH hXH
      exact h2 ((hm₀ j hj hja).mp ⟨r, hmemH hr h3, hS⟩)
    · obtain ⟨d, hd, hdS, h3⟩ := h1.congr hV (hX _ _) hrH hXH
      obtain ⟨r, hr, hS⟩ := (hm₀ j hj hja).mpr h2
      exact hdS r (hH.subset hr) hS (hH.compat (hmemH hd h3) hr)

/-- **The local step in the model.** Under the assumption of `exists_cover`, a relation with finite
rows induces the automorphism on an infinite set outside the places of `f₀`. -/
theorem exists_inducedOn_of_names (hS : DefRel W.carrier S)
    (hΦ : PartialAut Φ {A | Real W.carrier A}) (hm : ∀ A, Real W.carrier A → Real W.carrier (Φ A))
    (hdef : ∀ T : (ℕ → ZFSet.{u}) → Set ℕ, STerm W.carrier T →
      STerm W.carrier (fun ρ ↦ Φ (T ρ))) {f₀ : ZFSet.{u}} (hf₀ : f₀ ∈ (silver hV).P)
    (hC : ∀ a b, Real W.carrier a → Real W.carrier b → b ⊆ a → Disjoint a (places f₀) →
      ∀ H, IsGeneric (silver hV) H → f₀ ∈ H → (∀ n ∈ a, n ∈ real H ↔ n ∈ b) →
        ∃ k, ∀ᶠ j in atTop, j ∈ Φ a → ((∃ r ∈ H, S k j r) ↔ j ∈ Φ b)) :
    ∃ B, Real W.carrier B ∧ B.Infinite ∧ Disjoint B (places f₀) ∧
      ∃ g, Real W.carrier g ∧ InducedOn W.carrier Φ B g := by
  obtain ⟨a, ha, hai, had, E, hE, hEc, hcov⟩ := exists_cover hV hS hΦ hm hf₀ hC
  obtain ⟨B, hBa, hB, hBi, h⟩ := exists_inducedOn_of_continuous hΦ hm hdef ha hai hE hEc hcov
  exact ⟨B, hB, hBi, had.mono_left hBa, h⟩

end TopologyByExample.Forcing.TrivialInPowerRows
