/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Outputs
public import TopologyByExample.Forcing.Preservation.CCC

/-!
# Ground labels for countable sequences in a ccc extension

Suppose that a family of sequences with values in a fixed ground set is indexed by a
ground set. In the ground model, label the countably many possible values at each index
and argument by distinct natural numbers. Thus the family in the extension is given by
a family of reals and a single ground parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.FSFrame

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {H : Set ZFSet.{u}}
  {V : Set ZFSet.{u}} [TransitiveModel V] {I κ D i e : ZFSet.{u}}

/-- The labels supplied by `D` at `i` uniquely identify the values of `e`. -/
def Labels (D i e : ZFSet.{u}) : Prop :=
  ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∃ C, IsInjection C ZFSet.omega (apply D (ZFSet.pair i n)) ∧
    apply e n ∈ C

/-- A single ground set of labels for every member of an indexed family in a ccc extension. -/
theorem exists_labels (hH : IsGeneric Q H) (hcc : HasCCC M.carrier Q)
    (hI : I ∈ M.carrier) (hκ : κ ∈ M.carrier)
    {f : ZFSet.{u} → ZFSet.{u}}
    (hf : DefTerm (M.extend Q hH).carrier fun ρ ↦ f (ρ 0))
    (hfi : ∀ i ∈ I, ZFSet.IsFunc ZFSet.omega κ (f i)) :
    ∃ D ∈ M.carrier, ∀ i ∈ I, Labels D i (f i) := by
  have hs : M.carrier ⊆ (M.extend Q hH).carrier := subset_genericExtension Q hH.one_mem
  have hA := prod_mem hI omega_mem
  obtain ⟨g, hg, hgF, hgV⟩ := exists_selector_of_definable (hs hA) (hs hκ)
    (P := fun z y ↦ y = apply (f (pairFst z)) (pairSnd z)) (by
      have hf' : DefTerm (M.extend Q hH).carrier fun ρ ↦ f (pairFst (ρ 0)) := by
        exact DefTerm.app1 (F := f) (by
          exact hf.graph.of_iff fun _ _ ↦ Iff.rfl) (by
            intro x hx
            exact hf.mem (fun _ ↦ x) fun _ ↦ hx) (defTerm_fst (.var 0))
      exact .eq' (.var 1) (hf'.apply (defTerm_snd (.var 0)))) (by
      intro z hz
      obtain ⟨i, hi, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
      rw [pairFst_pair, pairSnd_pair]
      exact ⟨_, apply_mem_codomain (hfi i hi) hn, rfl⟩)
  obtain ⟨C, hC, -, -, hcs, hcv⟩ := ccc_countable_approx M Q hcc hH hA hκ hg hgF
  have hInj : Definable3 M.carrier IsInjection :=
    (Delta0Pred.isInjection TransitiveModel.trans TransitiveModel.nonempty 0 1 2).toDefinable
  obtain ⟨D, hD, -, hd⟩ := exists_selector_of_definable hA
    (powersetIn_mem (prod_mem hκ omega_mem))
    (P := fun z d ↦ IsInjection (apply C z) ZFSet.omega d)
    (hInj.app ((DefTerm.const hC).apply (.var 0)) (.const omega_mem) (.var 1)) (by
      intro z hz
      obtain ⟨hs, d, hd, hi⟩ := hcs z hz
      refine ⟨d, (mem_powersetIn (prod_mem hκ omega_mem)).mpr ⟨hd, ?_⟩, hi⟩
      intro y hy
      obtain ⟨a, ha, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hy)
      exact ZFSet.pair_mem_prod.mpr ⟨hs ha, hn⟩)
  refine ⟨D, hD, fun i hi n hn ↦ ?_⟩
  have hz := ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩
  refine ⟨_, hd _ hz, ?_⟩
  have hv := hcv _ hz
  rwa [hgV _ hz, pairFst_pair, pairSnd_pair] at hv

/-- The graph, coded as a real, of the labels of the sequence. -/
def labelCode (D i e : ZFSet.{u}) : ZFSet.{u} :=
  st {p : ℕ × ℕ | ZFSet.pair (apply e (zfNat p.1)) (zfNat p.2) ∈
    apply D (ZFSet.pair i (zfNat p.1))}

theorem defTerm_labelCode {d a t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hd : DefTerm V d) (ha : DefTerm V a) (ht : DefTerm V t) :
    DefTerm V fun ρ ↦ labelCode (d ρ) (a ρ) (t ρ) := by
  have hp : Term V fun ρ ↦ de (ℕ × ℕ) (ρ 0) := .ofDef (.var 0)
  exact defTerm_st (.setOf (.mem'
    ((ht.shift.apply (defTerm_en hp.fst)).pair (defTerm_en hp.snd))
    (hd.shift.apply (ha.shift.pair (defTerm_en hp.fst)))))

/-- Recover a graph on `ω` with values in `κ` by reading the labels. -/
def fromLabels (κ D i t : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ m : ℕ, (de ℕ (pairFst z), m) ∈ rd (ℕ × ℕ) t ∧
    ZFSet.pair (pairSnd z) (zfNat m) ∈ apply D (ZFSet.pair i (pairFst z)))
    (ZFSet.prod ZFSet.omega κ)

theorem defTerm_fromLabels {d a t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hκ : κ ∈ V) (hd : DefTerm V d) (ha : DefTerm V a) (ht : DefTerm V t) :
    DefTerm V fun ρ ↦ fromLabels κ (d ρ) (a ρ) (t ρ) := by
  have hm : Term V fun ρ ↦ de ℕ (ρ 0) := .ofDef (.var 0)
  have hz : DefTerm V fun ρ ↦ pairFst (ρ 1) := defTerm_fst (.var 1)
  exact .sep (.const (prod_mem omega_mem hκ)) (ex_coded (.and
    (Term.mem ((Term.ofDef hz).prodMk hm) (.ofDef ht.shift.shift))
    (.mem' ((defTerm_snd (.var 1)).pair (defTerm_en hm))
      (hd.shift.shift.apply (ha.shift.shift.pair hz)))))

theorem Labels.recover (h : Labels D i e) (hf : ZFSet.IsFunc ZFSet.omega κ e) :
    fromLabels κ D i (labelCode D i e) = e := by
  have hpair (n : ℕ) (x : ZFSet.{u}) (hx : x ∈ κ) :
      ZFSet.pair (zfNat n) x ∈ fromLabels κ D i (labelCode D i e) ↔
        ZFSet.pair (zfNat n) x ∈ e := by
    have hn := zfNat_mem_omega.{u} n
    obtain ⟨C, hd, hC⟩ := h _ hn
    rw [fromLabels, ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩),
      labelCode, rd_st, pairFst_pair, pairSnd_pair, pair_mem_iff_eq_apply hf hn]
    have he : de ℕ (zfNat.{u} n) = n := nt_zfNat n
    rw [he]
    constructor
    · rintro ⟨m, hm, hx'⟩
      exact hd.2 x (ZFSet.pair_mem_prod.mp (hd.1.1 hx')).1 _ hC _ (zfNat_mem_omega m) hx' hm
    · rintro rfl
      obtain ⟨m, hmx, -⟩ := hd.1.2 _ hC
      have hm := (ZFSet.pair_mem_prod.mp (hd.1.1 hmx)).2
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨m, hmx, hmx⟩
  ext z
  by_cases hz : z ∈ ZFSet.prod ZFSet.omega κ
  · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact hpair n x hx
  · exact iff_of_false (fun h ↦ hz (ZFSet.mem_sep.mp h).1) fun h ↦ hz (hf.1 h)

end TopologyByExample.RandomAutomorphisms
