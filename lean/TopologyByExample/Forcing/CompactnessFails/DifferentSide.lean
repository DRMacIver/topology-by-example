/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Poset
public import TopologyByExample.Forcing.IndependentSplitting.Uniform
public import TopologyByExample.Forcing.CanjarIteration.Definable
import Mathlib.Order.Filter.Finite
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Finite families of partial functions

A side condition of size `m` is a sequence of `m` partial functions on the natural numbers. A
relation on the natural numbers is allowed to grow by pairs outside the graphs of these functions.
Two side conditions have a common strengthening, and a sequence of side conditions of the same size
has a limit along an ultrafilter. This compactness is used to keep families of functions unbounded.

* `Side.exists_join`, `Side.exists_free`: joins and free values.
* `exists_limit_side`: limits along ultrafilters.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Different

open TransitiveModel CanjarIteration Hechler TopologyByExample.IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N] {m m' H H' s t a k : ZFSet.{u}}

/-- The set `H` is a sequence of partial functions with index in `m`. -/
@[expose] def Side (m H : ZFSet.{u}) : Prop :=
  H ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega) ∧
    (∀ i ∈ ZFSet.omega.{u}, ∀ a ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      ZFSet.pair i (ZFSet.pair a k) ∈ H → i ∈ m) ∧
    ∀ i ∈ ZFSet.omega.{u}, ∀ a ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ∀ l ∈ ZFSet.omega.{u},
      ZFSet.pair i (ZFSet.pair a k) ∈ H → ZFSet.pair i (ZFSet.pair a l) ∈ H → k = l

/-- The pair `(a, k)` belongs to one of the graphs. -/
@[expose] def Blocked (H a k : ZFSet.{u}) : Prop :=
  ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i (ZFSet.pair a k) ∈ H

/-- The empty sequence. -/
theorem side_empty (m : ZFSet.{u}) : Side m ∅ :=
  ⟨ZFSet.empty_subset _, fun _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim,
    fun _ _ _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- Nothing is blocked by the empty sequence. -/
theorem not_blocked_empty : ¬ Blocked ∅ a k := fun ⟨_, _, h⟩ ↦ ZFSet.notMem_empty _ h

/-- The sequence of length one of a partial function. -/
theorem exists_side_of_function {f : ZFSet.{u}} (hf : f ∈ N)
    (h : ∀ a ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ∀ l ∈ ZFSet.omega.{u},
      ZFSet.pair a k ∈ f → ZFSet.pair a l ∈ f → k = l) :
    ∃ H ∈ N, Side (zfNat 1) H ∧ ∀ a ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      Blocked H a k ↔ ZFSet.pair a k ∈ f := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  let H := ZFSet.sep (fun z ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    z = ZFSet.pair ∅ (ZFSet.pair a k) ∧ ZFSet.pair a k ∈ f)
    (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hH : H ∈ N := by
    refine sep_mem' (prod_mem hω (prod_mem hω hω)) ?_
    definable_terms
  have hHm {i a k : ZFSet.{u}} : ZFSet.pair i (ZFSet.pair a k) ∈ H ↔
      i = ∅ ∧ a ∈ ZFSet.omega.{u} ∧ k ∈ ZFSet.omega.{u} ∧ ZFSet.pair a k ∈ f := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, a', ha, k', hk, he, h⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
      subst h2 h3
      exact ⟨h1, ha, hk, h⟩
    · rintro ⟨rfl, ha, hk, h⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩⟩,
        a, ha, k, hk, rfl, h⟩
  refine ⟨H, hH, ⟨ZFSet.sep_subset, fun i _ a _ k _ h ↦ ?_, fun i _ a ha k hk l hl h1 h2 ↦
    h a ha k hk l hl (hHm.mp h1).2.2.2 (hHm.mp h2).2.2.2⟩, fun a ha k hk ↦
      ⟨fun ⟨i, _, h⟩ ↦ (hHm.mp h).2.2.2, fun h ↦ ⟨∅, ZFSet.omega_zero, hHm.mpr ⟨rfl, ha, hk, h⟩⟩⟩⟩
  rw [(hHm.mp h).1]
  exact ZFSet.mem_insert _ _

/-- Two sequences are joined into one. -/
theorem Side.exists_join (h : Side m H) (h' : Side m' H') (hm : m ∈ ZFSet.omega.{u})
    (hm' : m' ∈ ZFSet.omega.{u}) (hH : H ∈ N) (hH' : H' ∈ N) :
    ∃ l ∈ ZFSet.omega.{u}, ∃ J ∈ N, Side l J ∧ ∀ a ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      Blocked J a k ↔ Blocked H a k ∨ Blocked H' a k := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨δ, hδ⟩ := CreatureQSet.exists_width_of_primrec (V := N) (f := fun n ↦ 2 * n)
    (Primrec.nat_iff.mp (Primrec.nat_mul.comp (.const 2) .id))
  obtain ⟨ε, hε⟩ := CreatureQSet.exists_width_of_primrec (V := N) (f := fun n ↦ 2 * n + 1)
    (Primrec.nat_iff.mp (Primrec.succ.comp (Primrec.nat_mul.comp (.const 2) .id)))
  have hδN := hδ.mem
  have hεN := hε.mem
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm'
  let J := ZFSet.sep (fun z ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    z = ZFSet.pair j (ZFSet.pair a k) ∧ ∃ i ∈ ZFSet.omega.{u},
      (ZFSet.pair i j ∈ δ ∧ ZFSet.pair i (ZFSet.pair a k) ∈ H) ∨
      (ZFSet.pair i j ∈ ε ∧ ZFSet.pair i (ZFSet.pair a k) ∈ H'))
    (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hJ : J ∈ N := by
    refine sep_mem' (prod_mem hω (prod_mem hω hω)) ?_
    definable_terms
  have hJm {a k : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) (j : ℕ) :
      ZFSet.pair (zfNat j) (ZFSet.pair a k) ∈ J ↔
      ∃ i : ℕ, (j = 2 * i ∧ ZFSet.pair (zfNat i) (ZFSet.pair a k) ∈ H) ∨
        (j = 2 * i + 1 ∧ ZFSet.pair (zfNat i) (ZFSet.pair a k) ∈ H') := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, j', hj, a', -, k', -, he, i, hi, h⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
      subst h1 h2 h3
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      rw [CreatureQSet.Width.pair_iff hδ, CreatureQSet.Width.pair_iff hε] at h
      exact ⟨i, h⟩
    · rintro ⟨i, h⟩
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩⟩,
        _, zfNat_mem_omega j, a, ha, k, hk, rfl, _, zfNat_mem_omega i, ?_⟩
      rwa [CreatureQSet.Width.pair_iff hδ, CreatureQSet.Width.pair_iff hε]
  refine ⟨zfNat (2 * max m m' + 2), zfNat_mem_omega _, J, hJ, ⟨ZFSet.sep_subset,
    fun j hj a ha k hk hjJ ↦ ?_, fun j hj a ha k hk l hl h1 h2 ↦ ?_⟩, fun a ha k hk ↦ ⟨?_, ?_⟩⟩
  · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨i, ⟨rfl, hi⟩ | ⟨rfl, hi⟩⟩ := (hJm ha hk j).mp hjJ
    · have := zfNat_mem_iff.mp (h.2.1 _ (zfNat_mem_omega i) a ha k hk hi)
      exact zfNat_mem_iff.mpr (by omega)
    · have := zfNat_mem_iff.mp (h'.2.1 _ (zfNat_mem_omega i) a ha k hk hi)
      exact zfNat_mem_iff.mpr (by omega)
  · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨i, hi⟩ := (hJm ha hk j).mp h1
    obtain ⟨i', hi'⟩ := (hJm ha hl j).mp h2
    rcases hi with ⟨h3, hi⟩ | ⟨h3, hi⟩ <;> rcases hi' with ⟨h4, hi'⟩ | ⟨h4, hi'⟩
    · obtain rfl : i = i' := by omega
      exact h.2.2 _ (zfNat_mem_omega i) a ha k hk l hl hi hi'
    · omega
    · omega
    · obtain rfl : i = i' := by omega
      exact h'.2.2 _ (zfNat_mem_omega i) a ha k hk l hl hi hi'
  · rintro ⟨j, hj, h⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨i, ⟨-, hi⟩ | ⟨-, hi⟩⟩ := (hJm ha hk j).mp h
    · exact .inl ⟨_, zfNat_mem_omega i, hi⟩
    · exact .inr ⟨_, zfNat_mem_omega i, hi⟩
  · rintro (⟨i, hi, h⟩ | ⟨i, hi, h⟩) <;> obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    · exact ⟨_, zfNat_mem_omega (2 * i), (hJm ha hk _).mpr ⟨i, .inl ⟨rfl, h⟩⟩⟩
    · exact ⟨_, zfNat_mem_omega (2 * i + 1), (hJm ha hk _).mpr ⟨i, .inr ⟨rfl, h⟩⟩⟩

/-- Some value is outside all the partial functions. -/
theorem Side.exists_free (h : Side m H) (hm : m ∈ ZFSet.omega.{u}) (ha : a ∈ ZFSet.omega.{u}) :
    ∃ k ∈ ZFSet.omega.{u}, ¬ Blocked H a k := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have key (j : ℕ) : ∃ b : ℕ, ∀ i < j, ∀ k : ℕ,
      ZFSet.pair (zfNat i) (ZFSet.pair a (zfNat k)) ∈ H → k < b := by
    induction j with
    | zero => exact ⟨0, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩
    | succ j ih =>
      obtain ⟨b, hb⟩ := ih
      by_cases hj : ∃ k : ℕ, ZFSet.pair (zfNat j) (ZFSet.pair a (zfNat k)) ∈ H
      · obtain ⟨k, hk⟩ := hj
        refine ⟨max b (k + 1), fun i hi l hl ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
        · exact lt_max_of_lt_left (hb i hi l hl)
        · have := zfNat_injective (h.2.2 _ (zfNat_mem_omega i) a ha _ (zfNat_mem_omega l) _
            (zfNat_mem_omega k) hl hk)
          exact lt_max_of_lt_right (by omega)
      · refine ⟨b, fun i hi l hl ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
        · exact hb i hi l hl
        · exact (hj ⟨l, hl⟩).elim
  obtain ⟨b, hb⟩ := key m
  refine ⟨zfNat b, zfNat_mem_omega b, fun ⟨i, hi, hiH⟩ ↦ ?_⟩
  have him := h.2.1 i hi a ha _ (zfNat_mem_omega b) hiH
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  exact lt_irrefl b (hb i (zfNat_mem_iff.mp him) b hiH)

/-- A finite sequence can be extended to any length by pairs which are not blocked. -/
theorem Side.exists_extension (h : Side m H) (hm : m ∈ ZFSet.omega.{u}) (hs : s ∈ FS.{u}) {d : ℕ}
    (hd : dom s = zfNat d) (n : ℕ) : ∃ t ∈ FS.{u}, s ⊆ t ∧ dom t = zfNat (d + n) ∧
      ∀ a ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair a k ∈ t →
        ZFSet.pair a k ∉ s → ¬ Blocked H a k := by
  induction n with
  | zero => exact ⟨s, hs, fun _ h ↦ h, hd, fun _ _ _ _ h1 h2 ↦ (h2 h1).elim⟩
  | succ n ih =>
    obtain ⟨t, ht, hst, hn, hfree⟩ := ih
    have hdt := finSeqs_dom_mem_omega ht
    obtain ⟨k, hk, hkf⟩ := h.exists_free hm hdt
    refine ⟨snoc t k, snoc_mem_finSeqs ht hk, fun x hx ↦ subset_snoc _ _ (hst hx), ?_,
      fun a ha l hl h1 h2 ↦ ?_⟩
    · rw [dom_snoc ht hk]
      rw [hn]
      rfl
    · rcases mem_snoc.mp h1 with he | h1
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact hkf
      · exact hfree a ha l hl h1 h2

/-- The filter on the natural numbers of an ultrafilter of the model. -/
private noncomputable def toFilter {U : ZFSet.{u}} (hU : IsUltrafilterIn N U) : Filter ℕ where
  sets := {X | ∃ A ∈ U, ∀ v : ℕ, zfNat v ∈ A → v ∈ X}
  univ_sets := by
    have h : ZFSet.omega.{u} ∈ U := by
      rcases hU.ultra _ omega_mem fun _ h ↦ h with h | h
      · exact h
      · obtain ⟨j, -, -, hj⟩ := hU.often _ h _ ZFSet.omega_zero
        obtain ⟨h1, h2⟩ := ZFSet.mem_sdiff.mp hj
        exact (h2 h1).elim
    exact ⟨_, h, fun _ _ ↦ trivial⟩
  sets_of_superset := fun ⟨A, hA, h⟩ hs ↦ ⟨A, hA, fun v hv ↦ hs (h v hv)⟩
  inter_sets := fun ⟨A, hA, h⟩ ⟨A', hA', h'⟩ ↦ ⟨A ∩ A', hU.inter A hA A' hA', fun v hv ↦
    ⟨h v (ZFSet.mem_inter.mp hv).1, h' v (ZFSet.mem_inter.mp hv).2⟩⟩

/-- **Limits of side conditions.** For a sequence in the model of side conditions of size `m` there
is a side condition `J` of size `m` in the model such that whenever finitely many pairs are not
blocked by `J`, they are not blocked by some late member of the sequence. -/
theorem exists_limit_side {S : ZFSet.{u}} (hS : S ∈ N) (hm : m ∈ ZFSet.omega.{u})
    {Hs : ℕ → ZFSet.{u}} (hH : ∀ v, Side m (Hs v))
    (hSH : ∀ v : ℕ, ∀ z ∈ ZFSet.prod ZFSet.omega.{u} (ZFSet.prod ZFSet.omega ZFSet.omega),
      ZFSet.pair (zfNat v) z ∈ S ↔ z ∈ Hs v) :
    ∃ J ∈ N, Side m J ∧ ∀ t ∈ FS.{u}, ∀ w : ℕ, ∃ v ≥ w, ∀ a ∈ ZFSet.omega.{u},
      ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair a k ∈ t → ¬ Blocked J a k → ¬ Blocked (Hs v) a k := by
  obtain ⟨U, hU⟩ := exists_isUltrafilterIn (N := N)
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hUN := hU.mem
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  let J := ZFSet.sep (fun z ↦ ∃ A ∈ U, ∀ v ∈ A, ZFSet.pair v z ∈ S)
    (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hJ : J ∈ N := by
    refine sep_mem' (prod_mem hω (prod_mem hω hω)) ?_
    definable_terms
  let 𝒰 := toFilter hU
  have hev {X : ℕ → Prop} : (∀ᶠ v in 𝒰, X v) ↔ ∃ A ∈ U, ∀ v : ℕ, zfNat v ∈ A → X v := Iff.rfl
  have hbot : 𝒰.NeBot := ⟨fun he ↦ by
    obtain ⟨A, hA, h⟩ : (∅ : Set ℕ) ∈ 𝒰 := he ▸ Filter.mem_bot
    obtain ⟨j, hj, -, hjA⟩ := hU.often A hA _ ZFSet.omega_zero
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact h j hjA⟩
  have htail (w : ℕ) : ∀ᶠ v in 𝒰, w ≤ v := by
    rcases hU.ultra (zfNat w) (trans hω (zfNat_mem_omega w))
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega w)) with h | h
    · obtain ⟨j, hj, hwj, hjw⟩ := hU.often _ h _ (zfNat_mem_omega w)
      exact (ZFSet.mem_asymm hwj hjw).elim
    · exact hev.mpr ⟨_, h, fun v hv ↦ not_lt.mp fun hvw ↦
        (ZFSet.mem_sdiff.mp hv).2 (zfNat_mem_iff.mpr hvw)⟩
  have hsec {z : ZFSet.{u}} (hz : z ∈ ZFSet.prod ZFSet.omega.{u}
      (ZFSet.prod ZFSet.omega ZFSet.omega)) :
      (z ∈ J → ∀ᶠ v in 𝒰, z ∈ Hs v) ∧ (z ∉ J → ∀ᶠ v in 𝒰, z ∉ Hs v) := by
    have hzN := trans (prod_mem hω (prod_mem hω hω)) hz
    let A := ZFSet.sep (fun v ↦ ZFSet.pair v z ∈ S) ZFSet.omega
    have hA : A ∈ N := by
      refine sep_mem' hω ?_
      definable_terms
    constructor
    · intro h
      obtain ⟨-, A, hA, h⟩ := ZFSet.mem_sep.mp h
      exact hev.mpr ⟨A, hA, fun v hv ↦ (hSH v z hz).mp (h _ hv)⟩
    · intro h
      rcases hU.ultra A hA ZFSet.sep_subset with hAU | hAU
      · exact (h (ZFSet.mem_sep.mpr ⟨hz, A, hAU, fun v hv ↦ (ZFSet.mem_sep.mp hv).2⟩)).elim
      · refine hev.mpr ⟨_, hAU, fun v hv hvz ↦ (ZFSet.mem_sdiff.mp hv).2 (ZFSet.mem_sep.mpr
          ⟨zfNat_mem_omega v, (hSH v z hz).mpr hvz⟩)⟩
  have hz {i a k : ZFSet.{u}} (hi : i ∈ ZFSet.omega.{u}) (ha : a ∈ ZFSet.omega.{u})
      (hk : k ∈ ZFSet.omega.{u}) : ZFSet.pair i (ZFSet.pair a k) ∈ ZFSet.prod ZFSet.omega.{u}
        (ZFSet.prod ZFSet.omega ZFSet.omega) :=
    ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩⟩
  refine ⟨J, hJ, ⟨ZFSet.sep_subset, fun i hi a ha k hk h ↦ ?_, fun i hi a ha k hk l hl h1 h2 ↦ ?_⟩,
    fun t ht w ↦ ?_⟩
  · obtain ⟨v, hv⟩ := ((hsec (hz hi ha hk)).1 h).exists
    exact (hH v).2.1 i hi a ha k hk hv
  · obtain ⟨v, hv, hv'⟩ := (((hsec (hz hi ha hk)).1 h1).and ((hsec (hz hi ha hl)).1 h2)).exists
    exact (hH v).2.2 i hi a ha k hk l hl hv hv'
  · obtain ⟨d, hd⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
    have hall : ∀ᶠ v in 𝒰, ∀ a ∈ Finset.range d, ∀ i ∈ Finset.range m,
        ZFSet.pair (zfNat i) (ZFSet.pair (zfNat a) (apply t (zfNat a))) ∉ J →
          ZFSet.pair (zfNat i) (ZFSet.pair (zfNat a) (apply t (zfNat a))) ∉ Hs v := by
      refine (Filter.eventually_all_finset _).mpr fun a ha ↦
        (Filter.eventually_all_finset _).mpr fun i _ ↦ ?_
      have hat : (zfNat a : ZFSet.{u}) ∈ dom t := hd ▸ zfNat_mem_iff.mpr (Finset.mem_range.mp ha)
      by_cases h : ZFSet.pair (zfNat i) (ZFSet.pair (zfNat a) (apply t (zfNat a))) ∈ J
      · exact .of_forall fun v h' ↦ (h' h).elim
      · exact ((hsec (hz (zfNat_mem_omega i) (zfNat_mem_omega a)
          (finSeqs_apply_mem_omega ht hat))).2 h).mono fun v hv _ ↦ hv
    obtain ⟨v, hv, hwv⟩ := (hall.and (htail w)).exists
    refine ⟨v, hwv, fun a ha k hk hak hJ ⟨i, hi, hiv⟩ ↦ ?_⟩
    have hav : a ∈ dom t := mem_dom.mpr ⟨k, hak⟩
    have hka := apply_eq_of_mem (isFunction_of_isFunc (finSeqs_isFunc_dom ht)) hak
    have him := (hH v).2.1 i hi a ha k hk hiv
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    have := hv a (Finset.mem_range.mpr (zfNat_mem_iff.mp (hd ▸ hav))) i
      (Finset.mem_range.mpr (zfNat_mem_iff.mp him))
    rw [hka] at this
    exact this (fun h ↦ hJ ⟨_, hi, h⟩) hiv

end TopologyByExample.Forcing.Different
