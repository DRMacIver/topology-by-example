/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.MergingFamilies.Numbering
public import TopologyByExample.Forcing.FiniteNorm.Iterand

/-!
# The forcing with trees of finite sets is almost bounding

For each name of a function there is a function `g` in the model such that for every infinite set
`A` of the model some stronger condition forces that the named function is at most `g` infinitely
often in `A`. Fix a sequence of conditions in which near extensions deciding the values can be
taken, and a choice of these extensions. The value `g n` bounds the values at `n` decided by the
finitely many extensions with numbers at most `n`. Given the set `A`, each step of the fusion
decides the value at a member of `A` which is larger than all numbers used up to there.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H : ZFSet.{u}}

/-- The forcing with trees of finite sets relative to a merging family is almost bounding. -/
theorem poset_almostBounding (hH : Merging V H) : FiniteNorm.AlmostBounding V (poset hH) := by
  intro x hx E hE
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_poset.mp hx
  have hEV := hE.mem
  obtain ⟨e, τ, k₀, h, hC⟩ := exists_numbering_table hE hp hpo
  -- the condition `k` results from the step `u` below the condition `i` and decides at `n`
  let Dec (n i k : ℕ) (u : Finset ℕ) (G : ℕ) : Prop := e k ⊆ e i ∧ τ k = τ i ∪ u ∧
    ∃ x, x ≤ G ∧ Val E n (en x) (e k)
  have hDec {n i k G : (ℕ → ZFSet.{u}) → ℕ} {u : (ℕ → ZFSet.{u}) → Finset ℕ} (hn : Term V n)
      (hi : Term V i) (hk : Term V k) (hu : Term V u) (hG : Term V G) :
      DefinablePred V (fun ρ ↦ Dec (n ρ) (i ρ) (k ρ) (u ρ) (G ρ)) :=
    .and ((h.app hk).subset (h.app hi)) (.and ((h.def_τ.app hk).eq (.union (h.def_τ.app hi) hu))
      (ex_coded (.and (Term.le (.ofDef (.var 0)) hG.shift)
        (definable_val hEV hn.shift (.en (α := ℕ) (.ofDef (.var 0))) (h.app hk.shift)))))
  let C (n i : ℕ) : Set (Finset ℕ) := {u ∈ Steps (e i) (τ i) | ∃ k G, Dec n i k u G}
  obtain ⟨v, hv, hvC⟩ := exists_choice hH (C := C) (.and (Term.mem (.ofDef (.var 0))
      (.steps (h.app (.ofDef (.var 2))) (h.def_τ.app (.ofDef (.var 2))))) (ex_coded (ex_coded
        (hDec (.ofDef (.var 3)) (.ofDef (.var 4)) (.ofDef (.var 1)) (.ofDef (.var 2))
          (.ofDef (.var 0)))))) fun n i ↦ by
    convert hC n i using 4 with u
    refine and_congr_right fun _ ↦ exists_congr fun k ↦
      ⟨fun ⟨G, h1, h2, x, _, hx⟩ ↦ ⟨h1, h2, _, en_mem_omega x, hx⟩,
      fun ⟨h1, h2, x, hx, h3⟩ ↦ ⟨de ℕ x, h1, h2, _, le_rfl, by rwa [en_de hx]⟩⟩
  -- the bound
  obtain ⟨g, hg, hgv⟩ := exists_fn (N := V) (Q := fun n G ↦ ∀ i, i ≤ n → ∀ b, b ≤ n → ∀ l, l ≤ n →
      ∃ k, Dec n i k (v (Nat.pair (Nat.pair i n) b, l)) G) (by
    refine all_coded (.imp (Term.le (.ofDef (.var 0)) (.ofDef (.var 1))) (all_coded (.imp
      (Term.le (.ofDef (.var 0)) (.ofDef (.var 2))) (all_coded (.imp
        (Term.le (.ofDef (.var 0)) (.ofDef (.var 3))) (ex_coded ?_))))))
    exact hDec (.ofDef (.var 4)) (.ofDef (.var 3)) (.ofDef (.var 0)) (hv.1.app (.prodMk (.natPair
      (.natPair (.ofDef (.var 3)) (.ofDef (.var 4))) (.ofDef (.var 2))) (.ofDef (.var 1))))
        (.ofDef (.var 5))) fun n ↦ by
    choose k G hk using fun i b l ↦ (hvC n i b l).1.2
    refine ⟨(Finset.range (n + 1)).sup fun i ↦ (Finset.range (n + 1)).sup fun b ↦
      (Finset.range (n + 1)).sup fun l ↦ G i b l, fun i hi b hb l hl ↦ ⟨k i b l, ?_⟩⟩
    obtain ⟨h1, h2, x, hx, h3⟩ := hk i b l
    refine ⟨h1, h2, x, hx.trans ?_, h3⟩
    have hr {m : ℕ} (hm : m ≤ n) : m ∈ Finset.range (n + 1) :=
      Finset.mem_range.mpr (Nat.lt_succ_of_le hm)
    exact (Finset.le_sup (f := fun l ↦ G i b l) (hr hl)).trans ((Finset.le_sup
      (f := fun b ↦ (Finset.range (n + 1)).sup fun l ↦ G i b l) (hr hb)).trans (Finset.le_sup
        (f := fun i ↦ (Finset.range (n + 1)).sup fun b ↦ (Finset.range (n + 1)).sup fun l ↦
          G i b l) (hr hi)))
  obtain ⟨γ, hγ⟩ : ∃ γ, Width V g γ := by
    refine exists_width (R := fun a b ↦ b ∈ (ZFSet.omega : ZFSet.{u}) ∧ de ℕ b = g (de ℕ a))
      ?_ fun n m ↦ ?_
    · have h1 : DefinablePred V (fun ρ ↦ de ℕ (ρ 1) = g (de ℕ (ρ 0))) :=
        (Term.ofDef (.var 1)).eq (hg.app (.ofDef (.var 0)))
      unfold Definable2
      zfdef [h1]
    · have hd (n : ℕ) : de ℕ (zfNat.{u} n) = n := de_en n
      rw [hd, hd]
      exact and_iff_right (zfNat_mem_omega m)
  refine ⟨γ, mem_omegaFunsIn.mpr ⟨hγ.mem, hγ.func⟩, fun A hA hAi ↦ ?_⟩
  -- the next member of the given set
  obtain ⟨z, hz, hzA⟩ := exists_fn (N := V) (Q := fun n a ↦ a ∈ rd ℕ A ∧ n ≤ a) (.and
    (Term.mem (.ofDef (.var 1)) (.ofDef (.const hA))) (Term.le (.ofDef (.var 0)) (.ofDef (.var 1))))
    fun n ↦ by
      obtain ⟨a, ha, hna⟩ := hAi.2 _ (zfNat_mem_omega n)
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp (hAi.1 ha)
      exact ⟨a, ha, ((zfNat_mem_zfNat_iff _ _).mp hna).le⟩
  have hcnd {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term V t) : Term V (fun ρ ↦ cnd (t ρ)) :=
    .fst (.unpair (.fst (.unpair ht)))
  let φ (x : ℕ × ℕ) : ℕ := Nat.pair (Nat.pair (cnd x.1) (z (x.1 + x.2))) x.2
  have hφ : Fn V φ := by
    have h1 : Term V (fun ρ ↦ (de (ℕ × ℕ) (ρ 0)).1) := .fst (.ofDef (.var 0))
    have h2 : Term V (fun ρ ↦ (de (ℕ × ℕ) (ρ 0)).2) := .snd (.ofDef (.var 0))
    exact .natPair (.natPair (hcnd h1) (hz.app (.add h1 h2))) h2
  obtain ⟨q, hq, hqo, hqe, hfus⟩ := exists_fusion hH h.def_e h.def_τ h.cond hv hφ
    (D := fun n _ k ↦ ∃ a, a ∈ rd ℕ A ∧ n ≤ a ∧ ∃ x, x ≤ g a ∧ Val E a (en x) (e k)) (by
      refine ex_coded (.and (Term.mem (.ofDef (.var 0)) (.ofDef (.const hA))) (.and
        (Term.le (.ofDef (.var 1)) (.ofDef (.var 0))) (ex_coded (.and
          (Term.le (.ofDef (.var 0)) (hg.app (.ofDef (.var 1)))) ?_))))
      exact definable_val hEV (.ofDef (.var 1)) (.en (α := ℕ) (.ofDef (.var 0)))
        (h.app (.ofDef (.var 4)))) (fun n b ↦ by
      obtain ⟨h1, h2⟩ := hvC (z (n + b)) (cnd n) b n.unpair.2
      obtain ⟨hzA, hzn⟩ := hzA (n + b)
      have hc : cnd n ≤ n := (Nat.unpair_left_le _).trans (Nat.unpair_left_le _)
      have hl : n.unpair.2 ≤ n := Nat.unpair_right_le _
      obtain ⟨k, h3, h4, x, hx, h5⟩ := hgv (z (n + b)) (cnd n) (by omega) b (by omega) _
        (show n.unpair.2 ≤ _ by omega)
      exact ⟨h1.1, h2, k, ⟨_, hzA, by omega, x, hx, h5⟩, h4, h3⟩) k₀
  rw [h.start] at hqe
  have ho : τ k₀ = o := (h.start ▸ h.cond k₀).stem_unique hpo
  rw [ho] at hqo
  refine ⟨_, st_le hq hp hqo hpo hqe, fun m hm s hs ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨hs, -, hsq⟩ := le_iff.mp hs
  obtain ⟨c, u, hc, hcu, rfl⟩ := mem_poset.mp hs
  obtain ⟨t, ht, k, n, -, hn, ⟨a, ha, hna, x, hx, hxE⟩, -, hle⟩ :=
    hfus c u hcu (st_subset_st.mp hsq) (m + 1)
  have hcV : Real V (above t c) := STerm.real (T := above t c) (.above (.const _) (.const hc))
  have hmn : m + 1 ≤ n := hn ▸ (Nat.unpair_right_le _).trans (Nat.unpair_left_le _)
  refine ⟨_, st_le hcV hc (hcu.above ht) hcu above_subset, en a, ha,
    (zfNat_mem_zfNat_iff _ _).mpr (show m < a by omega), en x,
    hxE.mono hE hcV (hcu.above ht) hle, ?_⟩
  rw [show apply γ (en a) = zfNat (g a) from
    apply_eq_of_mem (isFunction_of_isFunc hγ.func) (hγ.val a)]
  exact zfNat_subset_iff.mpr hx

end TopologyByExample.Forcing.MergeTree
