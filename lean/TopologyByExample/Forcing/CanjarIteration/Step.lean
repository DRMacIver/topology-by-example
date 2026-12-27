/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Promise
public import TopologyByExample.Forcing.Cardinals.CountableUnions
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.PPoint.Basic

/-!
# Adding one promise

Let `F` be a countable set of promises kept by the sets of an ultrafilter, and let every set of
the ultrafilter meet every row of a relation between stems and pairs of natural numbers. If the
family of functions is unbounded, then one of them can be promised for this relation without
losing consistency.

For each `n` a compactness argument gives a number `f(n)` such that in every partition of ω into
`n` pieces, one piece keeps the first `n` promises and meets the first `n` rows below `f(n)`. A
member of the family exceeding `f` infinitely often can be promised.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N]
  {O S L E r B C F i j γ V n l A A' b h : ZFSet.{u}}

/-- The set `A` has an element beyond `n`, keeps the promises with index below `n`, and meets the
rows with index below `n` with values below `l`. -/
def Strong (O S L E B C F i j γ n l A : ZFSet.{u}) : Prop :=
  (∃ x ∈ A, n ⊆ x) ∧
  (∀ c ∈ n, ∀ α ∈ O, ∀ ξ ∈ O, ZFSet.pair α ξ ∈ F → ∀ s ∈ S, ∀ m ∈ ZFSet.omega,
    ZFSet.pair (ZFSet.pair (ZFSet.pair α ξ) (ZFSet.pair s m)) c ∈ i →
      Keeps S L E B C α ξ s m A) ∧
  ∀ c ∈ n, ∀ s ∈ S, ZFSet.pair s c ∈ j → ∃ t ∈ S, Reach L E s t A ∧
    ∃ v ∈ l, ZFSet.pair γ (ZFSet.pair t (ZFSet.pair n v)) ∈ C

omit [TransitiveModel N] in
private theorem reach_finite (hst : Stems N S L E r) {s t : ZFSet.{u}} (hs : s ∈ S) (ht : t ∈ S)
    (hr : Reach L E s t A) : ∃ b : ℕ, ∀ A', (∀ k ∈ zfNat b, k ∈ A → k ∈ A') →
      Reach L E s t A' := by
  obtain ⟨b, hb, h⟩ := hst.finite s hs t ht hr.1
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
  exact ⟨b, fun A' hA ↦ ⟨hr.1, fun k hk he ↦ hA k (h k hk he) (hr.2 k hk he)⟩⟩

omit [TransitiveModel N] in
/-- A set of the ultrafilter is strong for a reason involving finitely many of its elements. -/
theorem strong_finite (hst : Stems N S L E r) (n : ℕ) (hA : A ⊆ ZFSet.omega)
    (hf : ¬ Fails O S L E B C F A)
    (hi : ∀ x y c, ZFSet.pair x c ∈ i → ZFSet.pair y c ∈ i → x = y)
    (hj : ∀ x y c, ZFSet.pair x c ∈ j → ZFSet.pair y c ∈ j → x = y)
    (hrow : ∀ s ∈ S, ∃ t ∈ S, Reach L E s t A ∧ ∃ v ∈ ZFSet.omega,
      ZFSet.pair γ (ZFSet.pair t (ZFSet.pair (zfNat n) v)) ∈ C) :
    ∃ b : ℕ, ∀ l : ℕ, b ≤ l → ∀ A', (∀ k ∈ zfNat b, k ∈ A → k ∈ A') →
      Strong O S L E B C F i j γ (zfNat n) (zfNat l) A' := by
  classical
  simp only [Fails, not_or, not_exists, not_and, not_not, not_forall] at hf
  obtain ⟨hf₁, hf₂⟩ := hf
  obtain ⟨x, hx, hxn⟩ := hf₁ (zfNat n) (zfNat_mem_omega n)
  obtain ⟨x, rfl⟩ := mem_omega_iff.mp (hA hx)
  have hsub {b c : ℕ} (hbc : b ≤ c) {A' : ZFSet.{u}}
      (hh : ∀ k ∈ zfNat c, k ∈ A → k ∈ A') : ∀ k ∈ zfNat b, k ∈ A → k ∈ A' :=
    fun k hk ↦ hh k (zfNat_subset_iff.mpr hbc hk)
  obtain ⟨b₁, hb₁⟩ := exists_common_bound (n := n) (P := fun c b ↦ ∀ A',
    (∀ k ∈ zfNat b, k ∈ A → k ∈ A') → ∀ α ∈ O, ∀ ξ ∈ O, ZFSet.pair α ξ ∈ F → ∀ s ∈ S,
      ∀ m ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair (ZFSet.pair α ξ) (ZFSet.pair s m)) (zfNat c) ∈ i →
          Keeps S L E B C α ξ s m A') (fun c b b' hb hP A' hA' ↦ hP A' (hsub hb hA')) (by
      intro c _
      by_cases hex : ∃ α ∈ O, ∃ ξ ∈ O, ZFSet.pair α ξ ∈ F ∧ ∃ s ∈ S, ∃ m ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair (ZFSet.pair α ξ) (ZFSet.pair s m)) (zfNat c) ∈ i
      · obtain ⟨α, hα, ξ, hξ, hF, s, hs, m, hm, hc⟩ := hex
        obtain ⟨p, hp, hmp, t, ht, hr, hv⟩ := hf₂ α hα ξ hξ hF s hs m hm
        obtain ⟨b, hb⟩ := reach_finite hst hs ht hr
        refine ⟨b, fun A' hA' α' _ ξ' _ _ s' _ m' _ hc' ↦ ?_⟩
        obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp (hi _ _ _ hc' hc)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
        exact ⟨p, hp, hmp, t, ht, hb A' hA', hv⟩
      · exact ⟨0, fun A' _ α hα ξ hξ hF s hs m hm hc ↦
          (hex ⟨α, hα, ξ, hξ, hF, s, hs, m, hm, hc⟩).elim⟩)
  obtain ⟨b₂, hb₂⟩ := exists_common_bound (n := n) (P := fun c b ↦ ∀ l : ℕ, b ≤ l → ∀ A',
    (∀ k ∈ zfNat b, k ∈ A → k ∈ A') → ∀ s ∈ S, ZFSet.pair s (zfNat c) ∈ j → ∃ t ∈ S,
      Reach L E s t A' ∧ ∃ v ∈ zfNat l,
        ZFSet.pair γ (ZFSet.pair t (ZFSet.pair (zfNat n) v)) ∈ C)
    (fun c b b' hb hP l hl A' hA' ↦ hP l (hb.trans hl) A' (hsub hb hA')) (by
      intro c _
      by_cases hex : ∃ s ∈ S, ZFSet.pair s (zfNat c) ∈ j
      · obtain ⟨s, hs, hc⟩ := hex
        obtain ⟨t, ht, hr, v, hv, hC⟩ := hrow s hs
        obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
        obtain ⟨b, hb⟩ := reach_finite hst hs ht hr
        refine ⟨max b (v + 1), fun l hl A' hA' s' _ hc' ↦ ?_⟩
        obtain rfl := hj _ _ _ hc' hc
        exact ⟨t, ht, hb A' (hsub (le_max_left _ _) hA'), zfNat v,
          zfNat_mem_iff.mpr ((le_max_right b (v + 1)).trans hl), hC⟩
      · exact ⟨0, fun _ _ _ _ s hs hc ↦ (hex ⟨s, hs, hc⟩).elim⟩)
  refine ⟨max (x + 1) (max b₁ b₂), fun l hl A' hA' ↦ ⟨⟨zfNat x, hA' _ ?_ hx, ?_⟩, ?_, ?_⟩⟩
  · exact zfNat_mem_iff.mpr (lt_of_lt_of_le (Nat.lt_succ_self x) (le_max_left _ _))
  · exact zfNat_subset_iff.mpr (not_lt.mp fun h ↦ hxn (zfNat_mem_iff.mpr h))
  · intro c hc
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hc)
    exact hb₁ c (zfNat_mem_iff.mp hc) A'
      (hsub ((le_max_left _ _).trans (le_max_right _ _)) hA')
  · intro c hc
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hc)
    exact hb₂ c (zfNat_mem_iff.mp hc) l (((le_max_right _ _).trans (le_max_right _ _)).trans hl) A'
      (hsub ((le_max_right _ _).trans (le_max_right _ _)) hA')

/-- The filter of all collections containing a set of the P-point `V`. -/
private noncomputable def outer (hV : IsPPointIn N V) : Filter ZFSet.{u} where
  sets := {X | ∃ Y ∈ V, ∀ x ∈ Y, x ∈ X}
  univ_sets := ⟨_, hV.omega_mem, fun _ _ ↦ trivial⟩
  sets_of_superset := fun ⟨Y, hY, h⟩ hs ↦ ⟨Y, hY, fun x hx ↦ hs (h x hx)⟩
  inter_sets := fun ⟨Y, hY, h⟩ ⟨Z, hZ, h'⟩ ↦ ⟨Y ∩ Z, hV.inter hY hZ, fun x hx ↦
    ⟨h x (ZFSet.mem_inter.mp hx).1, h' x (ZFSet.mem_inter.mp hx).2⟩⟩

private theorem eventually_all {ℱ : Filter ZFSet.{u}} (n : ℕ) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ k : ℕ, k < n → ∀ᶠ x in ℱ, P (zfNat k) x) : ∀ᶠ x in ℱ, ∀ k ∈ zfNat n, P k x := by
  have := (Filter.eventually_all_finset (Finset.range n) (l := ℱ)
    (p := fun k x ↦ P (zfNat k) x)).mpr fun k hk ↦ h k (Finset.mem_range.mp hk)
  refine this.mono fun x hx k hk ↦ ?_
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hk)
  exact hx k (Finset.mem_range.mpr (zfNat_mem_iff.mp hk))

/-- A sequence of functions from ω to a natural number converges along a P-point. -/
theorem exists_limit (hV : IsPPointIn N V) (n : ℕ) {H : ZFSet.{u}} (hH : H ∈ N)
    (hHf : ZFSet.IsFunc ZFSet.omega (funsIn N ZFSet.omega (zfNat n)) H) :
    ∃ h ∈ N, ZFSet.IsFunc ZFSet.omega (zfNat n) h ∧ ∀ b : ℕ, ∃ l : ℕ,
      b ≤ l ∧ ∀ k ∈ zfNat b, ∀ j : ZFSet.{u}, ZFSet.pair k j ∈ h →
        ZFSet.pair k j ∈ apply H (zfNat l) := by
  have hn : (zfNat n : ZFSet.{u}) ∈ N := trans omega_mem (zfNat_mem_omega n)
  have hVN := hV.mem
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have hFN : funsIn N ZFSet.omega (zfNat n) ∈ N := funsIn_mem hωN hn
  have happ (l) (hl : l ∈ ZFSet.omega) : ZFSet.IsFunc ZFSet.omega (zfNat n) (apply H l) :=
    ((mem_funsIn (M := N) omega_mem hn).mp (apply_mem_codomain hHf hl)).2
  have hpair (l) (hl : l ∈ ZFSet.omega) : ZFSet.pair l (apply H l) ∈ H :=
    pair_apply_mem (isFunction_of_isFunc hHf) ((dom_eq_of_isFunc hHf).symm ▸ hl)
  let X (k j : ZFSet.{u}) := ZFSet.sep (fun l ↦ ∃ g ∈ funsIn N ZFSet.omega (zfNat n),
    ZFSet.pair l g ∈ H ∧ ZFSet.pair k j ∈ g) ZFSet.omega
  have hX {k j l} : l ∈ X k j ↔ l ∈ ZFSet.omega ∧ ZFSet.pair k j ∈ apply H l := by
    refine ZFSet.mem_sep.trans (and_congr_right fun hl ↦ ⟨fun ⟨g, _, hg, h⟩ ↦ ?_, fun h ↦
      ⟨_, apply_mem_codomain hHf hl, hpair l hl, h⟩⟩)
    rwa [apply_eq_of_mem (isFunction_of_isFunc hHf) hg]
  have hXN (k) (hk : k ∈ ZFSet.omega) (j) (hj : j ∈ zfNat n) : X k j ∈ N := by
    have hk := trans hωN hk
    have hj := trans hn hj
    refine sep_mem' omega_mem ?_
    zfdef
  let h := ZFSet.sep (fun p ↦ ∃ k ∈ ZFSet.omega, ∃ j ∈ zfNat n, p = ZFSet.pair k j ∧
    ∃ Y ∈ V, ∀ l ∈ Y, ∃ g ∈ funsIn N ZFSet.omega (zfNat n), ZFSet.pair l g ∈ H ∧
      ZFSet.pair k j ∈ g) (ZFSet.prod ZFSet.omega (zfNat n))
  have hh : h ∈ N := by
    refine sep_mem' (prod_mem omega_mem hn) ?_
    zfdef
  have hhp {k j} : ZFSet.pair k j ∈ h ↔ k ∈ ZFSet.omega ∧ j ∈ zfNat n ∧
      ∀ᶠ l in outer hV, l ∈ ZFSet.omega ∧ ZFSet.pair k j ∈ apply H l := by
    constructor
    · intro hp
      obtain ⟨-, k', hk, j', hj, he, Y, hY, hl⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hk, hj, Y, hY, fun l hlY ↦ hX.mp (ZFSet.mem_sep.mpr ⟨hV.subset hY hlY, hl l hlY⟩)⟩
    · rintro ⟨hk, hj, Y, hY, hl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hj⟩, k, hk, j, hj, rfl, Y, hY,
        fun l hlY ↦ (ZFSet.mem_sep.mp (hX.mpr (hl l hlY))).2⟩
  have hNB : (outer hV).NeBot := ⟨fun he ↦ by
    have : (∅ : Set ZFSet.{u}) ∈ outer hV := he ▸ Filter.mem_bot
    obtain ⟨Y, hY, h⟩ := this
    obtain ⟨x, hx⟩ := hV.nonempty hY
    exact h x hx⟩
  have hhf : ZFSet.IsFunc ZFSet.omega (zfNat n) h := by
    refine ⟨fun p hp ↦ (ZFSet.mem_sep.mp hp).1, fun k hk ↦ ?_⟩
    have : ∃ j ∈ zfNat n, X k j ∈ V := by
      by_contra! hno
      have : ∀ᶠ l in outer hV, ∀ j ∈ zfNat n, l ∈ ZFSet.omega ∧ l ∉ X k j :=
        eventually_all (P := fun j l ↦ l ∈ ZFSet.omega ∧ l ∉ X k j) n fun j hj ↦ by
          have hj := zfNat_mem_iff.mpr hj
          refine ⟨_, (hV.dichotomy (hXN k hk _ hj)
            fun _ h ↦ (hX.mp h).1).resolve_left (hno _ hj), fun x hx ↦ ZFSet.mem_sdiff.mp hx⟩
      have hω : ∀ᶠ l in outer hV, l ∈ ZFSet.omega := ⟨_, hV.omega_mem, fun _ h ↦ h⟩
      obtain ⟨l, hl, hlω⟩ := (this.and hω).exists
      obtain ⟨j, hj, -⟩ := (happ l hlω).2 k hk
      exact (hl j (ZFSet.pair_mem_prod.mp ((happ l hlω).1 hj)).2).2 (hX.mpr ⟨hlω, hj⟩)
    obtain ⟨j, hj, hjV⟩ := this
    have hkj := hhp.mpr ⟨hk, hj, _, hjV, fun l hl ↦ hX.mp hl⟩
    refine ⟨j, hkj, fun j' hj' ↦ ?_⟩
    obtain ⟨l, h₁, h₂⟩ := ((hhp.mp hkj).2.2.and (hhp.mp hj').2.2).exists
    exact (isFunction_of_isFunc (happ l h₁.1)).2 _ _ _ h₂.2 h₁.2
  refine ⟨h, hh, hhf, fun b ↦ ?_⟩
  have h₁ : ∀ᶠ l in outer hV, ∀ k ∈ zfNat b, k ∈ l ∧ ∀ j, ZFSet.pair k j ∈ h →
      ZFSet.pair k j ∈ apply H l :=
    eventually_all (P := fun k l ↦ k ∈ l ∧ ∀ j, ZFSet.pair k j ∈ h →
      ZFSet.pair k j ∈ apply H l) b fun k _ ↦ by
        obtain ⟨j, hj, hu⟩ := hhf.2 _ (zfNat_mem_omega k)
        have ht : ∀ᶠ l in outer hV, zfNat k ∈ l :=
          ⟨_, hV.tail hV.omega_mem (zfNat_mem_omega (k + 1)), fun l hl ↦ by
            obtain ⟨hl, hkl⟩ := ZFSet.mem_sdiff.mp hl
            obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
            rw [zfNat_mem_iff] at hkl
            exact zfNat_mem_iff.mpr (by omega)⟩
        exact (ht.and (hhp.mp hj).2.2).mono fun l hl ↦ ⟨hl.1, fun j' hj' ↦
          (hu j' hj') ▸ hl.2.2⟩
  obtain ⟨l, hl, hlω⟩ := (h₁.and (⟨_, hV.omega_mem, fun _ h ↦ h⟩ :
    ∀ᶠ l in outer hV, l ∈ ZFSet.omega)).exists
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hlω
  exact ⟨l, not_lt.mp fun h ↦ ZFSet.mem_irrefl _ (hl _ (zfNat_mem_iff.mpr h)).1,
    fun k hk ↦ (hl k hk).2⟩

/-- One of the fibres of a function from ω to a natural number is in the ultrafilter. -/
theorem exists_fibre_mem {W : Ultrafilter ZFSet.{u}} (hω : {x | x ∈ ZFSet.omega} ∈ W) (n : ℕ)
    (hh : ZFSet.IsFunc ZFSet.omega (zfNat n) h) :
    ∃ j ∈ zfNat n, {x | x ∈ ZFSet.sep (fun x ↦ ZFSet.pair x j ∈ h) ZFSet.omega} ∈ W := by
  by_contra! hno
  have : ∀ᶠ x in (W : Filter ZFSet.{u}), ∀ j ∈ zfNat n,
      x ∉ ZFSet.sep (fun x ↦ ZFSet.pair x j ∈ h) ZFSet.omega :=
    eventually_all (P := fun j x ↦ x ∉ ZFSet.sep (fun x ↦ ZFSet.pair x j ∈ h) ZFSet.omega) n
      fun j hj ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hno _ (zfNat_mem_iff.mpr hj))
  obtain ⟨x, hx, hxω⟩ := (this.and hω).exists
  obtain ⟨j, hj, -⟩ := hh.2 x hxω
  exact hx j (ZFSet.pair_mem_prod.mp (hh.1 hj)).2 (ZFSet.mem_sep.mpr ⟨hxω, hj⟩)

/-- Every function from ω to `n` in the model has a strong fibre. -/
def Covers (N : Set ZFSet.{u}) (O S L E B C F i j γ n l : ZFSet.{u}) : Prop :=
  ∀ h ∈ N, ZFSet.IsFunc ZFSet.omega n h → ∃ k ∈ n, ∃ A ∈ N, A ⊆ ZFSet.omega ∧
    (∀ x ∈ ZFSet.omega, x ∈ A ↔ ZFSet.pair x k ∈ h) ∧ Strong O S L E B C F i j γ n l A

/-- The bound for the values in the first `n` rows, by compactness. -/
theorem exists_covers (hst : Stems N S L E r) (hO : O ∈ N) (hB : B ∈ N) (hC : C ∈ N) (hF : F ∈ N)
    (hiN : i ∈ N) (hjN : j ∈ N) (hγ : γ ∈ N) (hV : IsPPointIn N V)
    {W : Ultrafilter ZFSet.{u}} (hω : {x | x ∈ ZFSet.omega} ∈ W)
    (hW : ∀ A ∈ N, A ⊆ ZFSet.omega → {x | x ∈ A} ∈ W → ¬ Fails O S L E B C F A)
    (hi : ∀ x y c, ZFSet.pair x c ∈ i → ZFSet.pair y c ∈ i → x = y)
    (hj : ∀ x y c, ZFSet.pair x c ∈ j → ZFSet.pair y c ∈ j → x = y)
    (hrow : ∀ A ∈ N, A ⊆ ZFSet.omega → {x | x ∈ A} ∈ W → ∀ s ∈ S, ∀ n ∈ ZFSet.omega, ∃ t ∈ S,
      Reach L E s t A ∧ ∃ v ∈ ZFSet.omega,
        ZFSet.pair γ (ZFSet.pair t (ZFSet.pair n v)) ∈ C) (n : ℕ) :
    ∃ l ∈ ZFSet.omega, Covers N O S L E B C F i j γ (zfNat n) l := by
  have hn : (zfNat n : ZFSet.{u}) ∈ N := trans omega_mem (zfNat_mem_omega n)
  obtain ⟨hS, hL, hE⟩ := And.intro hst.mem (And.intro hst.rel hst.new)
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  by_contra! hno
  have hFN : funsIn N ZFSet.omega (zfNat n) ∈ N := funsIn_mem omega_mem hn
  obtain ⟨H, hH, hHf, hHb⟩ := exists_selector_of_definable (I := ZFSet.omega)
    (B := funsIn N ZFSet.omega (zfNat n)) (P := fun l h ↦ ¬ ∃ k ∈ zfNat n, ∃ A ∈ N,
      A ⊆ ZFSet.omega ∧ (∀ x ∈ ZFSet.omega, x ∈ A ↔ ZFSet.pair x k ∈ h) ∧
        Strong O S L E B C F i j γ (zfNat n) l A) hωN hFN (by
      unfold Definable2 Strong Keeps Reach
      zfdef) (by
      intro l hl
      have := hno l hl
      unfold Covers at this
      push Not at this
      obtain ⟨h, hh, hf, hb⟩ := this
      refine ⟨h, (mem_funsIn omega_mem hn).mpr ⟨hh, hf⟩, ?_⟩
      push Not
      exact hb)
  obtain ⟨h, hh, hhf, hlim⟩ := exists_limit hV n hH hHf
  obtain ⟨k, hk, hkW⟩ := exists_fibre_mem hω n hhf
  have hkN := trans hn hk
  have hsub : ZFSet.sep (fun x ↦ ZFSet.pair x k ∈ h) ZFSet.omega ⊆ ZFSet.omega :=
    fun _ h ↦ (ZFSet.mem_sep.mp h).1
  have hfN := fibre_mem hh hkN
  obtain ⟨b, hb⟩ := strong_finite (γ := γ) (C := C) (F := F) hst n hsub (hW _ hfN hsub hkW) hi hj
    fun s hs ↦ hrow _ hfN hsub hkW s hs _ (zfNat_mem_omega n)
  obtain ⟨l, hbl, hl⟩ := hlim b
  have hlH := apply_mem hH (trans hωN (zfNat_mem_omega l))
  refine hHb _ (zfNat_mem_omega l) ⟨k, hk, _, fibre_mem hlH hkN,
    fun _ h ↦ (ZFSet.mem_sep.mp h).1, fun x hx ↦ ZFSet.mem_sep.trans (and_iff_right hx), ?_⟩
  exact hb l hbl _ fun x hx hxA ↦
    ZFSet.mem_sep.mpr ⟨hsub hxA, hl x hx k (ZFSet.mem_sep.mp hxA).2⟩

/-- A new promise can be made for a relation all of whose rows are positive. -/
theorem exists_promise (hst : Stems N S L E r) (hO : O ∈ N) (hB : B ∈ N) (hC : C ∈ N) (hF : F ∈ N)
    (hγ : γ ∈ O) (hV : IsPPointIn N V) (hu : Unbounded N O B)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ B) (hFc : IsCountableIn N F)
    {W : Ultrafilter ZFSet.{u}} (hω : {x | x ∈ ZFSet.omega} ∈ W)
    (hW : ∀ A ∈ N, A ⊆ ZFSet.omega → {x | x ∈ A} ∈ W → ¬ Fails O S L E B C F A)
    (hrow : ∀ A ∈ N, A ⊆ ZFSet.omega → {x | x ∈ A} ∈ W → ∀ s ∈ S, ∀ n ∈ ZFSet.omega, ∃ t ∈ S,
      Reach L E s t A ∧ ∃ v ∈ ZFSet.omega,
        ZFSet.pair γ (ZFSet.pair t (ZFSet.pair n v)) ∈ C) :
    ∃ ξ ∈ O, Consistent N O S L E B C (insert (ZFSet.pair γ ξ) F) := by
  have hγN := trans hO hγ
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨hS, hL, hE⟩ := And.intro hst.mem (And.intro hst.rel hst.new)
  obtain ⟨j, hjN, hjf, hj⟩ := hst.countable
  obtain ⟨i, hiN, hif, hi⟩ := isCountableIn_prod hF (prod_mem hS hωN) hFc
    (isCountableIn_prod hS hωN hst.countable isCountableIn_omega)
  have hcov := exists_covers hst hO hB hC hF hiN hjN hγN hV hω hW
    (fun x y c hx hy ↦ hi x (ZFSet.pair_mem_prod.mp (hif.1 hx)).1 y
      (ZFSet.pair_mem_prod.mp (hif.1 hy)).1 c (ZFSet.pair_mem_prod.mp (hif.1 hy)).2 hx hy)
    (fun x y c hx hy ↦ hj x (ZFSet.pair_mem_prod.mp (hjf.1 hx)).1 y
      (ZFSet.pair_mem_prod.mp (hjf.1 hy)).1 c (ZFSet.pair_mem_prod.mp (hjf.1 hy)).2 hx hy) hrow
  obtain ⟨f, hf, hff, hfc⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := ZFSet.omega)
    (P := fun n l ↦ Covers N O S L E B C F i j γ n l) hωN hωN (by
      unfold Definable2 Covers Strong Keeps Reach
      zfdef) (by
      intro n hn
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact hcov n)
  obtain ⟨ξ, hξ, hinf⟩ := hu f hf fun n hn ↦ by
    obtain ⟨v, hv, -⟩ := hff.2 n hn
    exact ⟨v, (ZFSet.pair_mem_prod.mp (hff.1 hv)).2, hv⟩
  refine ⟨ξ, hξ, fun k hk h hh hhf ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  by_contra! hno
  -- Beyond some index every failure of a piece prevents it from being strong.
  have hbad : ∀ c < k, ∃ b : ℕ, ∀ n : ℕ, b ≤ n → ∀ A ∈ N, A ⊆ ZFSet.omega →
      (∀ x ∈ ZFSet.omega, x ∈ A ↔ ZFSet.pair x (zfNat c) ∈ h) → ∀ l,
      (∀ v ∈ l, ZFSet.pair ξ (ZFSet.pair (zfNat n) v) ∈ B) → l ⊆ ZFSet.omega →
        ¬ Strong O S L E B C F i j γ (zfNat n) l A := by
    intro c hc
    have hcN := trans hωN (zfNat_mem_omega c)
    have hfail := hno _ (zfNat_mem_iff.mpr hc) _ (fibre_mem hh hcN)
      (fun _ h ↦ (ZFSet.mem_sep.mp h).1) (fun x hx ↦ ZFSet.mem_sep.trans (and_iff_right hx))
    have heq {A : ZFSet.{u}} (hA : A ⊆ ZFSet.omega)
        (h' : ∀ x ∈ ZFSet.omega, x ∈ A ↔ ZFSet.pair x (zfNat c) ∈ h) :
        A = ZFSet.sep (fun x ↦ ZFSet.pair x (zfNat c) ∈ h) ZFSet.omega := by
      ext x
      exact ⟨fun hx ↦ ZFSet.mem_sep.mpr ⟨hA hx, (h' x (hA hx)).mp hx⟩, fun hx ↦
        (h' x (ZFSet.mem_sep.mp hx).1).mpr (ZFSet.mem_sep.mp hx).2⟩
    have hidx {q J D : ZFSet.{u}} (hJ : ZFSet.IsFunc D ZFSet.omega J) (hq : q ∈ D) :
        ∃ b : ℕ, ZFSet.pair q (zfNat b) ∈ J := by
      obtain ⟨b, hb, -⟩ := hJ.2 q hq
      obtain ⟨b, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hJ.1 hb)).2
      exact ⟨b, hb⟩
    obtain ⟨m, hm, hbd⟩ | ⟨α, hα, η, hη, hP, s, hs, m, hm, hk⟩ := hfail
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      refine ⟨m, fun n hn A _ hAω hA l _ _ hst ↦ ?_⟩
      rw [heq hAω hA] at hst
      obtain ⟨x, hx, hnx⟩ := hst.1
      exact ZFSet.mem_irrefl _ (hnx (zfNat_subset_iff.mpr hn (hbd x hx)))
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    rcases ZFSet.mem_insert_iff.mp hP with hP | hP
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      obtain ⟨b, hb⟩ := hidx hjf hs
      refine ⟨max m (b + 1), fun n hn A _ hAω hA l hl hlω hst ↦ hk ?_⟩
      rw [heq hAω hA] at hst
      obtain ⟨t, ht, hr, v, hv, hvC⟩ := hst.2.2 _
        (zfNat_mem_iff.mpr ((le_max_right m _).trans hn)) s hs hb
      exact ⟨_, zfNat_mem_omega n, zfNat_subset_iff.mpr ((le_max_left _ _).trans hn), t, ht, hr,
        v, hlω hv, hvC, hl v hv⟩
    · obtain ⟨b, hb⟩ := hidx hif (ZFSet.pair_mem_prod.mpr ⟨hP, ZFSet.pair_mem_prod.mpr ⟨hs, hm⟩⟩)
      refine ⟨b + 1, fun n hn A _ hAω hA l _ _ hst ↦ hk ?_⟩
      rw [heq hAω hA] at hst
      exact hst.2.1 _ (zfNat_mem_iff.mpr hn) α hα η hη hP s hs _ hm hb
  obtain ⟨b, hb⟩ := exists_common_bound (fun _ _ _ hbc h n hn ↦ h n (hbc.trans hn)) k hbad
  obtain ⟨n, hn, hbn, l, hl, hnl, hlB⟩ := hinf (zfNat (max b k)) (zfNat_mem_omega _)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hbn := zfNat_subset_iff.mp hbn
  have hkn : (zfNat k : ZFSet.{u}) ⊆ zfNat n := zfNat_subset_iff.mpr ((le_max_right _ _).trans hbn)
  have hcv := hfc _ hn
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) hnl] at hcv
  obtain ⟨c, hc, A, hA, hAω, hAh, hs⟩ := hcv h hh ⟨fun p hp ↦ by
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hhf.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hkn hy⟩, hhf.2⟩
  obtain ⟨x, hx, -⟩ := hs.1
  have hck := (ZFSet.pair_mem_prod.mp (hhf.1 ((hAh x (hAω hx)).mp hx))).2
  obtain ⟨c, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hck)
  exact hb c (zfNat_mem_iff.mp hck) n ((le_max_left _ _).trans hbn) A hA hAω hAh l
    (fun v hv ↦ hdown _ _ _ _ hv hlB) (isOrdinal_omega.isTransitive _ hl) hs

end TopologyByExample.Forcing.CanjarIteration
