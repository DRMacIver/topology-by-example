/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Runs
public import TopologyByExample.Forcing.CompactLSpaces.Internal
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Approximation of active nodes as a catching property

Let nodes be given at each countable ordinal, let `e < ω₁`, and let the finite sets `F₀ ⊆ F₁ ⊆ …`
exhaust the ordinals up to `e`. A task is a pair `(d, a)` of a countable ordinal and a finite set.
A pair `(K, m)` of numbers fits the task if finitely many active nodes at `d`, each of which extends
one of the first `K` nodes at `e`, approximate all active nodes at `d` on the sets `a` and `F_m`.
List the tasks as `(d_ξ, a_ξ)` for `ξ < ω₁`, and let the row of `ξ` consist of the pairs which fit
the task `ξ`.

Suppose that the rows catch the columns `{K} × ω`. So for every uncountable set of tasks there is
some `K` such that each pair `(K, m)` fits one of them. Then the third condition on
the nodes of a compact L-space holds at `e`. For if finite sets `u k` are given for the nodes at
`e`, let `x K` be a number `m` such that `F_m` contains the parts up to `e` of the sets `u k` with
`k < K`. If uncountably many tasks violated the condition, then for some `K` the pair `(K, x K)`
would fit one of these tasks.

The rows are closed downwards in the second coordinate. So the columns have spines, and the
catching property is preserved by the finite support iterations for which this is known in general.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Runs TopologyByExample.Forcing.CompactLSpaces

namespace GenericLSpace

/-- Finitely many active nodes at `d`, each of which extends one of the first `K` nodes at `e`,
approximate all active nodes at `d` on `a` and on the set with number `m` in the list `F`. -/
@[expose] def Fits (S o w F e d a K m : ZFSet.{u}) : Prop :=
  ∃ J ∈ w, ∀ n ∈ w, Tr S d n d → ∃ j ∈ J, ∃ k ∈ K, Tr S d j d ∧
    (∀ x ∈ o, x ∈ e ∨ x = e → Same S d j e k x) ∧ (∀ x ∈ a, x ∈ d → Same S d n d j x) ∧
      ∀ x ∈ o, ZFSet.pair m x ∈ F → Same S d n d j x

/-- The row of `ξ` consists of the pairs which fit the task with number `ξ` in the list `p`. -/
@[expose] noncomputable def fitRows (S o w F A p e : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun ξ z ↦ ∃ d ∈ o, ∃ a ∈ A, Tr p ξ d a ∧ ∃ K ∈ w, ∃ m ∈ w,
    z = ZFSet.pair K m ∧ Fits S o w F e d a K m) o (ZFSet.prod w w)

/-- The set `p` lists the pairs of a countable ordinal and a finite set of smaller ordinals, which
belongs to `A`. Each countable ordinal is the number of one pair. For each countable ordinal,
the pairs of the late numbers have larger first components, and the late pairs have larger
numbers. -/
structure IsTasks (N : Set ZFSet.{u}) [TransitiveModel N] (A p : ZFSet.{u}) : Prop where
  exists_index : ∀ d ∈ aleph1In N, ∀ a ∈ N, FinPart N (aleph1In N) ZFSet.omega a →
    (∀ x ∈ a, x ∈ d) → a ∈ A ∧ ∃ ξ ∈ aleph1In N, Tr p ξ d a
  unique : ∀ ξ d a d' a', Tr p ξ d a → Tr p ξ d' a' → d = d' ∧ a = a'
  total : ∀ ξ ∈ aleph1In N, ∃ d ∈ aleph1In N, ∃ a ∈ A, FinPart N (aleph1In N) ZFSet.omega a ∧
    Tr p ξ d a
  late_index : ∀ β ∈ aleph1In N, ∃ γ ∈ aleph1In N, ∀ d ∈ aleph1In N, γ ∈ d → ∀ ξ ∈ aleph1In N,
    ∀ a, Tr p ξ d a → β ∈ ξ
  late_level : ∀ γ ∈ aleph1In N, ∃ β ∈ aleph1In N, ∀ ξ ∈ aleph1In N, β ∈ ξ → ∀ d ∈ aleph1In N,
    ∀ a, Tr p ξ d a → γ ∈ d

/-- The sections of `F` increase and are finite sets of ordinals up to `e`, and each finite set of
ordinals up to `e` is contained in one of them. -/
structure IsExhaustion (N : Set ZFSet.{u}) [TransitiveModel N] (F e : ZFSet.{u}) : Prop where
  mono : ∀ m ∈ ZFSet.omega, ∀ m' ∈ ZFSet.omega, m ⊆ m' → ∀ x, ZFSet.pair m x ∈ F →
    ZFSet.pair m' x ∈ F
  cover : ∀ c ∈ N, FinPart N (aleph1In N) ZFSet.omega c → ∃ m ∈ ZFSet.omega,
    ∀ x ∈ c, x ∈ e ∨ x = e → ZFSet.pair m x ∈ F
  le : ∀ m ∈ ZFSet.omega, ∀ x, ZFSet.pair m x ∈ F → x ∈ e ∨ x = e
  finite : ∀ m ∈ ZFSet.omega, {x | ZFSet.pair m x ∈ F}.Finite

open PureDelta0 in
private theorem same_def (S d n d' n' x : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Same (ρ S) (ρ d) (ρ n) (ρ d') (ρ n') (ρ x)) :=
  (delta0_tr S d n x).iff (delta0_tr S d' n' x)

open PureDelta0 in
/-- Fitting a task is a bounded formula. -/
theorem delta0_fits (S o w F e d a K m : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Fits (ρ S) (ρ o) (ρ w) (ρ F) (ρ e) (ρ d) (ρ a) (ρ K) (ρ m)) :=
  bex w (ball (w + 1) ((delta0_tr (S + 2) (d + 2) 0 (d + 2)).imp (bex 1 (bex (K + 3)
    ((delta0_tr (S + 4) (d + 4) 1 (d + 4)).and
      ((ball (o + 4) (((mem 0 (e + 5)).or (eq 0 (e + 5))).imp
        (same_def (S + 5) (d + 5) 2 (e + 5) 1 0))).and
      ((ball (a + 4) ((mem 0 (d + 5)).imp (same_def (S + 5) (d + 5) 3 (d + 5) 2 0))).and
        (ball (o + 4) ((pair_mem (m + 5) 0 (F + 5)).imp
          (same_def (S + 5) (d + 5) 3 (d + 5) 2 0))))))))))

theorem mem_fitRows {S o w F A p e ξ K m : ZFSet.{u}} :
    ZFSet.pair ξ (ZFSet.pair K m) ∈ fitRows S o w F A p e ↔ ξ ∈ o ∧ K ∈ w ∧ m ∈ w ∧
      ∃ d ∈ o, ∃ a ∈ A, Tr p ξ d a ∧ Fits S o w F e d a K m := by
  rw [fitRows, Filling.pair_mem_pairSep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨h1, -, d, hd, a, ha, hp, K', hK, m', hm, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, hK, hm, d, hd, a, ha, hp, h⟩
  · rintro ⟨h1, hK, hm, d, hd, a, ha, hp, h⟩
    exact ⟨h1, ⟨hK, hm⟩, d, hd, a, ha, hp, K, hK, m, hm, rfl, h⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S F A p e : ZFSet.{u}}

/-- The rows belong to the model. -/
theorem fitRows_mem (hS : S ∈ N) (hF : F ∈ N) (hA : A ∈ N) (hp : p ∈ N) (he : e ∈ N) :
    fitRows S (aleph1In N) ZFSet.omega F A p e ∈ N :=
  pairSep_mem (((PureDelta0.bex 2 (PureDelta0.bex 7 ((delta0_tr 9 2 1 0).and (PureDelta0.bex 5
    (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 5).and (delta0_fits 8 6 7 9 12 3 2 1 0)))))
      )).toDefinable2 (M := N) [aleph1In N, ZFSet.omega, S, F, A, p, e]
        (by simp [aleph1In_mem, omega_mem, hS, hF, hA, hp, he])).of_iff fun _ _ ↦ Iff.rfl)
          aleph1In_mem (prod_mem omega_mem omega_mem)

/-- The rows are closed downwards in the second coordinate. -/
theorem mem_fitRows_of_subset {o : ZFSet.{u}} (hF : IsExhaustion N F e) {ξ K m m' : ZFSet.{u}}
    (hm : m ∈ ZFSet.omega) (hs : m ⊆ m')
    (h : ZFSet.pair ξ (ZFSet.pair K m') ∈ fitRows S o ZFSet.omega F A p e) :
    ZFSet.pair ξ (ZFSet.pair K m) ∈ fitRows S o ZFSet.omega F A p e := by
  obtain ⟨h1, hK, hm', d, hd, a, ha, hp, J, hJ, h⟩ := mem_fitRows.mp h
  refine mem_fitRows.mpr ⟨h1, hK, hm, d, hd, a, ha, hp, J, hJ, fun n hn hnd ↦ ?_⟩
  obtain ⟨j, hj, k, hk, h2, h3, h4, h5⟩ := h n hn hnd
  exact ⟨j, hj, k, hk, h2, h3, h4, fun x hx hxF ↦ h5 x hx (hF.mono m hm m' hm' hs x hxF)⟩

/-- The columns have spines. -/
theorem spined_fitRows {o W k : ZFSet.{u}} (hF : IsExhaustion N F e) :
    Spined N W (ZFSet.prod ZFSet.omega ZFSet.omega) (fitRows S o ZFSet.omega F A p e)
      (starts N k) := by
  intro c hc
  obtain ⟨n, hn, -, h1, h2⟩ := (ZFSet.mem_sep.mp hc).2
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨σ, hσ, hσf, hσs⟩ := exists_selector_of_definable (M := N) (I := ZFSet.omega)
    (B := ZFSet.prod ZFSet.omega ZFSet.omega) (P := fun m p ↦ p = ZFSet.pair n m) hω
    (prod_mem hω hω) (((PureDelta0.isPair 2 0 1).toDefinable2 (M := N) [n]
      (by simp [trans hω hn])).of_iff fun _ _ ↦ Iff.rfl)
    fun m hm ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩, rfl⟩
  refine ⟨σ, hσ, hσf, fun k hk ↦ (hσs k hk).symm ▸ h1 k hk, fun i hi ↦ ?_⟩
  obtain ⟨m, hm, rfl⟩ := h2 i hi
  refine ⟨m, hm, fun j hj hmj ξ _ hr ↦ ?_⟩
  rw [hσs j hj] at hr
  exact mem_fitRows_of_subset hF hm hmj hr

/-- **Reading from catching.** If the rows of fitting pairs catch the columns, then for each
assignment `U` of finite sets to the nodes at `e`, and almost all `d`, finitely many active nodes at
`d` approximate all active nodes at `d` in the sense of `IsLSpaceNodes.reading`. -/
theorem reading_of_catches (hS : S ∈ N) (hFm : F ∈ N) (hA : A ∈ N) (hpm : p ∈ N)
    (he : e ∈ aleph1In N) (hF : IsExhaustion N F e) (hp : IsTasks N A p) {E : ZFSet.{u}}
    (hE : ∀ c ∈ E, ∃ K ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ZFSet.pair K m ∈ c)
    (h : Catches (aleph1In N) (fitRows S (aleph1In N) ZFSet.omega F A p e) E N) :
    ∀ U ∈ N, (∀ k ∈ ZFSet.omega, ∃ c ∈ N, FinPart N (aleph1In N) ZFSet.omega c ∧
        ∀ x ∈ aleph1In N, ZFSet.pair k x ∈ U → x ∈ c) →
      ∃ b ∈ aleph1In N, ∀ d ∈ aleph1In N, b ∈ d → e ∈ d → ∀ a ∈ N,
        FinPart N (aleph1In N) ZFSet.omega a → ∃ J ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, Tr S d n d →
          ∃ j ∈ J, ∃ k ∈ J, Tr S d j d ∧
            (∀ x ∈ aleph1In N, x ∈ e ∨ x = e → Same S d j e k x) ∧
            (∀ x ∈ a, x ∈ d → Same S d n d j x) ∧
              ∀ x ∈ aleph1In N, ZFSet.pair k x ∈ U → x ∈ e ∨ x = e → Same S d n d j x := by
  intro U hU hUf
  by_contra! hno
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hW := aleph1In_mem (M := N)
  have heN := trans hW he
  obtain ⟨r, hr⟩ : ∃ r, r = fitRows S (aleph1In N) ZFSet.omega F A p e := ⟨_, rfl⟩
  have hrN : r ∈ N := hr ▸ fitRows_mem hS hFm hA hpm heN
  -- The set with number `m` contains the sets given to the first `K` nodes.
  let Big (K m : ZFSet.{u}) := ∀ k ∈ K, ∀ x ∈ aleph1In N, ZFSet.pair k x ∈ U → x ∈ e ∨ x = e →
    ZFSet.pair m x ∈ F
  have hbig (K : ℕ) : ∃ m : ℕ, Big (zfNat K) (zfNat m) := by
    induction K with
    | zero => exact ⟨0, fun k hk ↦ (ZFSet.notMem_empty k hk).elim⟩
    | succ K ih =>
      obtain ⟨m, hm⟩ := ih
      obtain ⟨c, hcN, hc, hcU⟩ := hUf _ (zfNat_mem_omega K)
      obtain ⟨m', hm', hcm⟩ := hF.cover c hcN hc
      obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm'
      refine ⟨max m m', fun k hk x hx hkx hxe ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
      · exact hF.mono _ hm' _ (zfNat_mem_omega _) (zfNat_subset_iff.mpr (le_max_right m m')) x
          (hcm x (hcU x hx hkx) hxe)
      · exact hF.mono _ (zfNat_mem_omega m) _ (zfNat_mem_omega _)
          (zfNat_subset_iff.mpr (le_max_left m m')) x (hm k hk x hx hkx hxe)
  let Y := ZFSet.sep (fun ξ ↦ ∀ K ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u}, Big K m →
    ¬ Tr r ξ K m) (aleph1In N)
  have hY : Y ∈ N := sep_mem_of_definable (((PureDelta0.ball 2 (PureDelta0.ball 3 ((PureDelta0.ball
    1 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 9).imp (((PureDelta0.mem 0 7).or
      (PureDelta0.eq 0 7)).imp (PureDelta0.pair_mem 2 0 8))))).imp
        (delta0_tr 8 2 1 0).not))).toDefinable1 (M := N) [aleph1In N, ZFSet.omega, e, F, U, r]
          (by simp [hW, hω, heN, hFm, hU, hrN])).of_iff fun _ _ ↦ Iff.rfl) hW
  obtain ⟨c, hc, hcov⟩ := h Y hY ZFSet.sep_subset fun β hβ ↦ by
    obtain ⟨γ, hγ, hlate⟩ := hp.late_index β hβ
    obtain ⟨d, hd, hγd, hed, a₀, haN₀, ha₀, hfail₀⟩ := hno γ hγ
    have haN : a₀ ∩ d ∈ N := inter_mem haN₀ (trans hW hd)
    have ha : FinPart N (aleph1In N) ZFSet.omega (a₀ ∩ d) := by
      obtain ⟨h1, n, hn, h2⟩ := ha₀
      have hs : a₀ ∩ d ⊆ a₀ := fun x hx ↦ (ZFSet.mem_inter.mp hx).1
      exact ⟨fun x hx ↦ h1 (hs hx), n, hn, hasInjectionIn_trans haN haN₀ (trans hω hn)
        (hasInjectionIn_of_subset haN hs) h2⟩
    obtain ⟨-, ξ, hξ, hpξ⟩ := hp.exists_index d hd _ haN ha fun x hx ↦ (ZFSet.mem_inter.mp hx).2
    refine ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, fun K hK m hm hKm hrξ ↦ ?_⟩, hlate d hd hγd ξ hξ _ hpξ⟩
    rw [hr] at hrξ
    obtain ⟨-, -, -, d', -, a', -, hpξ', J, hJ, hfit⟩ := mem_fitRows.mp hrξ
    obtain ⟨rfl, rfl⟩ := hp.unique _ _ _ _ _ hpξ hpξ'
    obtain ⟨J, rfl⟩ := mem_omega_iff.mp hJ
    obtain ⟨K, rfl⟩ := mem_omega_iff.mp hK
    obtain ⟨n, hn, hnd, hbad⟩ := hfail₀ _ (zfNat_mem_omega (max J K))
    obtain ⟨j, hj, k, hk, h1, h2, h3, h4⟩ := hfit n hn hnd
    obtain ⟨x, hx, hkx, hxe, hx'⟩ := hbad j (zfNat_subset_iff.mpr (le_max_left J K) hj) k
      (zfNat_subset_iff.mpr (le_max_right J K) hk) h1 h2 fun x hx hxd ↦
        h3 x (ZFSet.mem_inter.mpr ⟨hx, hxd⟩) hxd
    exact hx' (h4 x hx (hKm k hk x hx hkx hxe))
  obtain ⟨K, hK, hKc⟩ := hE c hc
  obtain ⟨K, rfl⟩ := mem_omega_iff.mp hK
  obtain ⟨m, hm⟩ := hbig K
  obtain ⟨ξ, hξ, hξr⟩ := hcov _ (hKc _ (zfNat_mem_omega m))
  exact (ZFSet.mem_sep.mp hξ).2 _ hK _ (zfNat_mem_omega m) hm (hr ▸ hξr)

end GenericLSpace

end TopologyByExample.Forcing
