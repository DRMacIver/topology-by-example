/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Late
import TopologyByExample.Forcing.OstaszewskiTrees.Master
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.ProperModels.TreeIterand
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.RandomGuess.TotallyProper
import all TopologyByExample.Forcing.OstaszewskiPreservation.FiniteSets
import all TopologyByExample.Forcing.OstaszewskiTrees.TreeExtend

/-!
# The poset which destroys all Souslin trees keeps systems with hits

Let a condition force a family of finite sets of bounded size to be unbounded. We show that at some
level, for all finite sets of nodes of this level above given nodes, the members which extensions
leaving the nodes free put into the family are unbounded. Otherwise take limits of these members,
at each level, along an ultrafilter. The finite sets of limits are an unbounded family, and a
bounded set of members at one level bounds all sets of limits from the levels below.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit TreePoset ProperIteration

variable {w : ℕ∞} {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A D B F K a d p s t v x n α η θ : ZFSet.{u}}

/-- The set `G` meets the compact sets which meet all members put into the family by extensions
below the level `d` which leave a given finite set of nodes at `d` free. -/
private def IsLim (V : Set ZFSet.{u}) [TransitiveModel V] (T A D p s d G : ZFSet.{u}) : Prop :=
  ∀ t ∈ fins V, (∀ c ∈ t, Lev c d) → Above t s → ∀ c ∈ codes V,
    (∀ v ∈ A, Puts (conds V) D p d t v → ¬ Miss V T c v) → ¬ Miss V T c G

/-- There are finite sets of limits which are disjoint from a given countable ordinal. -/
private theorem exists_isLim (h : IsDenseSystemIn V T) (hT : T ∈ V) (hA : A ∈ V) {k : ℕ}
    (hAk : ∀ F ∈ A, {x | x ∈ F}.encard ≤ k)
    (hD : IsFamily (treePoset V) A D) (hp : ZFSet.pair a F ∈ conds V)
    (hl : LateFam T (treePoset V) A D (ZFSet.pair a F)) (hα : α ∈ aleph1In V)
    (ha : ∀ e ∈ a, LevLe e α) (hs : s ∈ fins V) (hsl : ∀ c ∈ s, Lev c α) (hsa : Free s a)
    (hη : η ∈ aleph1In V) :
    ∃ d ∈ aleph1In V, α ⊆ d ∧ ∃ G ∈ finSets V, {x | x ∈ G}.encard ≤ k ∧ (∀ x ∈ G, x ∉ η) ∧
      IsLim V T A D (ZFSet.pair a F) s d G := by
  have h1 := aleph1In_mem (M := V)
  have hpV := trans conds_mem hp
  have hsV := trans fins_mem hs
  have hαV := trans h1 hα
  have hηV := trans h1 hη
  have hDV := hD.mem
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V)
    [conds V, D, ZFSet.pair a F, s, α, η, A, T, codes V]
      (by simp [conds_mem, hpV, hsV, hαV, hηV, hDV, hA, hT, codes_mem])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hPK, hDK, hpK, hsK, hαK, hηK, hAK, hTK, hCK⟩ := hk
  have h1K := hK.aleph1 hPK
  have hd := hK.height_mem
  have ho := isOrdinal_aleph1In.mem hd
  set d := Model.height V K with hdef
  have hαd : α ⊆ d := ho.isTransitive _ (mem_height hαK hα)
  have hsKs := fins_subset hK hsK hs
  -- the sets of nodes at height `d` and the sets of indices below `η` are listed
  obtain ⟨θ', K', hK', hk⟩ := exists_model_list (V := V) [conds V, d, s, η]
    (by simp [conds_mem, trans h1 hd, hsV, hηV])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hPK', hdK', hsK', hηK'⟩ := hk
  obtain ⟨e, he, hef, hes⟩ :=
    hasSurjectionIn_of_hasInjectionIn hK'.elem.1 omega_mem hPK' hK'.elem.2.1
  let R (i : ℕ) (v : ZFSet.{u}) : Prop := (∀ j < i, ∀ c ∈ codes V, ZFSet.pair (zfNat j) c ∈ e →
      c ⊆ ZFSet.prod η ZFSet.omega → Miss V T c v) ∧
    ∀ j < i, ∀ t ∈ fins V, ZFSet.pair (zfNat j) t ∈ e → (∀ c ∈ t, Lev c d) → Above t s →
      Puts (conds V) D (ZFSet.pair a F) d t v
  have hpp : IsFunction e := isFunction_of_isFunc hef
  have hex (i : ℕ) : ∃ v ∈ A, R i v := by
    -- the union of the first sets of indices
    obtain ⟨c₀, hc₀, hc₀η, hc₀e⟩ : ∃ c₀ ∈ codes V, c₀ ⊆ ZFSet.prod η ZFSet.omega ∧
        ∀ j < i, ∀ c ∈ codes V, ZFSet.pair (zfNat j) c ∈ e → c ⊆ ZFSet.prod η ZFSet.omega →
          c ⊆ c₀ := by
      induction i with
      | zero => exact ⟨∅, mem_codes.mpr ⟨ZFSet.empty_subset _, by simp⟩, ZFSet.empty_subset _,
          fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
      | succ i ih =>
        obtain ⟨c₀, hc₀, hc₀η, h⟩ := ih
        by_cases hg : apply e (zfNat i) ∈ codes V ∧
            apply e (zfNat i) ⊆ ZFSet.prod η ZFSet.omega
        · have hu := mem_codes.mp hc₀
          have hu' := mem_codes.mp hg.1
          refine ⟨c₀ ∪ apply e (zfNat i), mem_codes.mpr ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim
            (hu.1 ·) (hu'.1 ·), (hu.2.union hu'.2).subset fun x hx ↦ ZFSet.mem_union.mp hx⟩,
            fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hc₀η ·) (hg.2 ·), fun j hj c hc hjc hcη x hx ↦
              ?_⟩
          rcases (Nat.lt_succ_iff.mp hj).lt_or_eq with hlt | rfl
          · exact ZFSet.mem_union.mpr (.inl (h j hlt c hc hjc hcη hx))
          · exact ZFSet.mem_union.mpr (.inr ((apply_eq_of_mem hpp hjc).symm ▸ hx))
        · refine ⟨c₀, hc₀, hc₀η, fun j hj c hc hjc hcη ↦ ?_⟩
          rcases (Nat.lt_succ_iff.mp hj).lt_or_eq with hlt | rfl
          · exact h j hlt c hc hjc hcη
          · obtain rfl := apply_eq_of_mem hpp hjc
            exact (hg ⟨hc, hcη⟩).elim
    have hc₀K : c₀ ∈ K := hK.finite_mem hPK (mem_codes.mp hc₀).2 fun x hx ↦ by
      obtain ⟨b, hb, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hc₀η hx)
      exact hK.pair (hK.countable_subset hηK (isCountableIn_of_mem_aleph1In hη) hb)
        (hK.countable_subset (hK.omega_mem hPK) isCountableIn_omega hn)
    let E := ZFSet.sep (fun q ↦ (∃ v ∈ A, Miss V T c₀ v ∧ ZFSet.pair q v ∈ D) ∨
      ∀ r ∈ conds V, CondLe r q → ¬ CondLe r (ZFSet.pair a F)) (conds V)
    have hE : E ∈ K := hK.sep hPK ((PureDelta0.bex 1 ((PureDelta0.ball 0
      (delta0_cov 4 5 6 0 7).not).and (PureDelta0.pair_mem 1 0 7))).or (.ball 7
        ((pureDelta0_condLe 0 1).imp (pureDelta0_condLe 0 9).not)))
      [A, aleph1In V, T, c₀, ZFSet.omega, D, conds V, ZFSet.pair a F]
      (by simp [h1K, hAK, hTK, hc₀K, hK.omega_mem hPK, hDK, hPK, hpK]) fun _ _ ↦ Iff.rfl
    have hEd : (treePoset V).IsDense E := fun q hq ↦ by
      by_cases hr : ∃ r ∈ conds V, CondLe r q ∧ CondLe r (ZFSet.pair a F)
      · obtain ⟨r, hr, hrq, hrp⟩ := hr
        obtain ⟨r', hr', hrr, v, hv, hcv, hrv⟩ := hl r hr (le_iff.mpr ⟨hr, hp, hrp⟩) c₀ hc₀
        exact ⟨r', ZFSet.mem_sep.mpr ⟨hr', .inl ⟨v, hv, hcv, hrv⟩⟩,
          hrr.trans (le_iff.mpr ⟨hr, hq, hrq⟩)⟩
      · push Not at hr
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hr⟩, .refl hq⟩
    -- the union of the first sets of nodes
    obtain ⟨X, hXf, hXl, hXs, hX⟩ : ∃ X ∈ fins V, (∀ c ∈ X, Lev c d) ∧ Above X s ∧
        ∀ j < i, ∀ t ∈ fins V, ZFSet.pair (zfNat j) t ∈ e → (∀ c ∈ t, Lev c d) → Above t s →
          t ⊆ X := by
      clear hc₀e
      induction i with
      | zero => exact ⟨∅, empty_mem_fins, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
          fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
      | succ i ih =>
        obtain ⟨X, hXf, hXl, hXs, hX⟩ := ih
        have hold {j : ℕ} {t : ZFSet.{u}} (hj : j < i + 1) (hjt : ZFSet.pair (zfNat j) t ∈ e) :
            j < i ∨ t = apply e (zfNat i) := by
          rcases (Nat.lt_succ_iff.mp hj).lt_or_eq with hlt | rfl
          · exact .inl hlt
          · exact .inr (apply_eq_of_mem hpp hjt).symm
        by_cases hg : apply e (zfNat i) ∈ fins V ∧ (∀ c ∈ apply e (zfNat i), Lev c d) ∧
            Above (apply e (zfNat i)) s
        · obtain ⟨hg, hgl, hgs⟩ := hg
          obtain ⟨hXn, hXfin⟩ := mem_fins.mp hXf
          obtain ⟨hgn, hgfin⟩ := mem_fins.mp hg
          refine ⟨X ∪ apply e (zfNat i), mem_fins.mpr ⟨fun c hc ↦ ?_, ?_⟩, fun c hc ↦ ?_,
            fun c hc ↦ ?_, fun j hj t ht hjt htl hts c hc ↦ ?_⟩
          · exact (ZFSet.mem_union.mp hc).elim (fun h ↦ hXn h) fun h ↦ hgn h
          · exact (hXfin.union hgfin).subset fun c hc ↦ ZFSet.mem_union.mp hc
          · exact (ZFSet.mem_union.mp hc).elim (hXl c) (hgl c)
          · exact (ZFSet.mem_union.mp hc).elim (hXs c) (hgs c)
          · rcases hold hj hjt with hj | rfl
            exacts [ZFSet.mem_union.mpr (.inl (hX j hj t ht hjt htl hts hc)),
              ZFSet.mem_union.mpr (.inr hc)]
        · refine ⟨X, hXf, hXl, hXs, fun j hj t ht hjt htl hts ↦ ?_⟩
          rcases hold hj hjt with hj | rfl
          exacts [hX j hj t ht hjt htl hts, (hg ⟨ht, htl, hts⟩).elim]
    obtain ⟨hXn, hXfin⟩ := mem_fins.mp hXf
    have hXa : Free X a := hsa.above ha hsl hXn hXs
    obtain ⟨q, hqE, hqK, hqp, hq⟩ := exists_free_extension hK hPK hp hpK hE ZFSet.sep_subset hEd
      hXfin (fun c hc ↦ isBranch_of_node hd (hXn hc) (hXl c hc)) (fun T x hx ↦ by
        obtain ⟨c, hc, S, y, rfl, _, _, h, rfl, -⟩ := hXs _ hx
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
        exact (hK.unpair (hsKs hc)).1) (fun b G he ↦ by
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact hXa)
    obtain ⟨hqP, ⟨v, hv, hcv, hqv⟩ | hno⟩ := ZFSet.mem_sep.mp hqE
    · obtain ⟨b, G, rfl⟩ := exists_of_mem_conds hqP
      obtain ⟨-, -, -, -, α₁, hα₁, hl₁, -⟩ := pair_mem_conds.mp hqP
      obtain ⟨α', hαK', hα', hl'⟩ := hK.witness h1K (P := fun α ↦ ∀ c ∈ b, LevLe c α)
        (PureDelta0.ball 1 (pureDelta0_levLe 0 1)) [b] (by simpa using (hK.unpair hqK).1)
        (fun _ _ ↦ Iff.rfl) ⟨α₁, hα₁, hl₁⟩
      refine ⟨v, hv, fun j hj c hc hjc hcη x hx hcx ↦ hcv x hx (hcx.mono (hc₀e j hj c hc hjc hcη)),
        fun j hj t ht hjt htl hts ↦ ⟨_, hqP, (le_iff.mp hqp).2.2, hqv, b, G, rfl,
        fun c hc ↦ (hl' c hc).mono (ho.isTransitive _ (mem_height hαK' hα')),
        (hq b G rfl).of_subset (hX j hj t ht hjt htl hts)⟩⟩
    · exact (hno q hqP (le_iff.mp ((treePoset V).le_refl q hqP)).2.2 (le_iff.mp hqp).2.2).elim
  choose f hfA hfC hfP using hex
  let u : Ultrafilter ZFSet.{u} := (Filter.hyperfilter ℕ).map zfNat
  let Fs (z : ZFSet.{u}) : Set ZFSet.{u} := {x | ∃ i : ℕ, z = zfNat i ∧ x ∈ f i}
  have hFs (i : ℕ) : Fs (zfNat i) = {x | x ∈ f i} := by
    ext x
    refine ⟨?_, fun hx ↦ ⟨i, rfl, hx⟩⟩
    rintro ⟨j, hj, hx⟩
    exact zfNat_injective hj ▸ hx
  have hev {Φ : ZFSet.{u} → Prop} : (∀ᶠ z in u, Φ z) ↔ ∀ᶠ i in Filter.hyperfilter ℕ,
      Φ (zfNat i) := Iff.rfl
  have hlate (j : ℕ) : ∀ᶠ i in (Filter.hyperfilter ℕ : Filter ℕ), j < i :=
    Nat.hyperfilter_le_atTop (Filter.eventually_gt_atTop j)
  let L : Set ZFSet.{u} :=
    {z | z ∈ aleph1In V ∧ ∀ n : ℕ, ∀ᶠ z' in u, ∃ y ∈ Fs z', Nb T z (zfNat n) y}
  have hL : L.encard ≤ k := encard_limits_le h u (hev.mpr (Filter.Eventually.of_forall fun i ↦ by
    rw [hFs]
    exact hAk _ (hfA i)))
  obtain ⟨G, hG, hGm⟩ := Runs.IsFins.exists_eq (fun _ ↦ mem_finSets)
    (Set.finite_of_encard_le_coe hL) fun z hz ↦ hz.1
  refine ⟨d, hd, hαd, G, hG, (Set.ext hGm : {x | x ∈ G} = L) ▸ hL, fun x hx hxη ↦ ?_,
    fun t ht htl hts c hc hcA hcG ↦ ?_⟩
  · -- a point below `η` is not a limit
    obtain ⟨hxW, hxL⟩ := (hGm x).mp hx
    have hcη : {ZFSet.pair x (zfNat 0)} ⊆ ZFSet.prod η ZFSet.omega.{u} := fun z hz ↦
      ZFSet.mem_singleton.mp hz ▸ ZFSet.pair_mem_prod.mpr ⟨hxη, zfNat_mem_omega 0⟩
    have hc : {ZFSet.pair x (zfNat 0)} ∈ codes V := mem_codes.mpr ⟨fun z hz ↦
      ZFSet.mem_singleton.mp hz ▸ ZFSet.pair_mem_prod.mpr ⟨hxW, zfNat_mem_omega 0⟩, by simp⟩
    have hcK : {ZFSet.pair x (zfNat 0)} ∈ K' := hK'.finite_mem hPK' (mem_codes.mp hc).2
      fun z hz ↦ ZFSet.mem_singleton.mp hz ▸ hK'.pair
        (hK'.countable_subset hηK' (isCountableIn_of_mem_aleph1In hη) hxη)
        (hK'.countable_subset (hK'.omega_mem hPK') isCountableIn_omega (zfNat_mem_omega 0))
    obtain ⟨j, hj, hjc⟩ := hes _ hcK
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨i, ⟨y, hy, hxy⟩, hji⟩ := ((hev.mp (hxL 0)).and (hlate j)).exists
    rw [hFs] at hy
    exact hfC i j hji _ hc hjc hcη y hy ⟨x, hxW, _, zfNat_mem_omega 0,
      ZFSet.mem_singleton.mpr rfl, hxy⟩
  · -- the limits meet the compact set
    have htK : t ∈ K' := hK'.finite_mem hPK' (mem_fins.mp ht).2 fun c hc ↦ by
      obtain ⟨c₀, hc₀, S, y, rfl, _, x, rfl, rfl, -⟩ := hts c hc
      exact node_mem_of_level hK' ((mem_fins.mp ht).1 hc)
        (hK'.unpair (fins_subset hK' hsK' hs hc₀)).1 ((lev_pair.mp (htl _ hc)).symm ▸ hdK')
    obtain ⟨j, hj, hjt⟩ := hes t htK
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    have hCp := h.cpt_cov (mem_codes.mp hc).2
    have hφ (z : ZFSet.{u}) : ∃ n : ℕ, Cov V T c z → ∀ᶠ z' in u,
        ¬ ∃ y ∈ Fs z', Nb T z (zfNat n) y := by
      by_cases hz : Cov V T c z
      · by_contra hno'
        rw [not_exists] at hno'
        refine hcG z ((hGm z).mpr ⟨hCp.1 z hz, fun n ↦ ?_⟩) hz
        by_contra hno
        exact hno' n fun _ ↦ Ultrafilter.eventually_not.mpr hno
      · exact ⟨0, fun h ↦ (hz h).elim⟩
    choose φ hφ using hφ
    obtain ⟨Z, hZ, hZf, hZc⟩ := hCp.2 φ
    obtain ⟨i, hi, hji⟩ := ((hev.mp ((Filter.eventually_all_finite hZf).mpr
      fun z hz ↦ hφ z (hZ hz))).and (hlate j)).exists
    have := hcA _ (hfA i) (hfP i j hji t ht hjt htl hts)
    unfold Miss at this
    push Not at this
    obtain ⟨y, hy, hyc⟩ := this
    obtain ⟨z, hz, hzy⟩ := hZc y hyc
    exact hi z hz ⟨y, by rw [hFs]; exact hy, hzy⟩

/-- At the level `d` the members put into the family by extensions which leave a finite set of
nodes above `s` free are always unbounded. -/
private def IsGood (V : Set ZFSet.{u}) [TransitiveModel V] (T A D p s d : ZFSet.{u}) : Prop :=
  ∀ t ∈ fins V, (∀ c ∈ t, Lev c d) → Above t s → ∀ c ∈ codes V, ∃ v ∈ A, Miss V T c v ∧
    Puts (conds V) D p d t v

/-- **There is a good level.** -/
private theorem exists_isGood (h : IsDenseSystemIn V T) (hf : IsHitIn w V T) (hT : T ∈ V)
    (hA : A ∈ V) {k : ℕ} (hkw : (k : ℕ∞) ≤ w) (hAk : ∀ F ∈ A, {x | x ∈ F}.encard ≤ k)
    (hD : IsFamily (treePoset V) A D) (hp : ZFSet.pair a F ∈ conds V)
    (hl : LateFam T (treePoset V) A D (ZFSet.pair a F)) (hα : α ∈ aleph1In V)
    (ha : ∀ e ∈ a, LevLe e α) (hs : s ∈ fins V) (hsl : ∀ c ∈ s, Lev c α) (hsa : Free s a) :
    ∃ d ∈ aleph1In V, α ⊆ d ∧ IsGood V T A D (ZFSet.pair a F) s d := by
  by_contra! hno
  have h1 := aleph1In_mem (M := V)
  have hWo := isOrdinal_aleph1In (M := V)
  have hpV := trans conds_mem hp
  have hsV := trans fins_mem hs
  have hαV := trans h1 hα
  have hDV := hD.mem
  have hkV : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
  have hms := definable_miss hT
  have hpu : Definable3 V (Puts (conds V) D (ZFSet.pair a F)) :=
    ((pureDelta0_puts 3 4 5 0 1 2).toDefinable3 (M := V) [conds V, D, ZFSet.pair a F]
      (by simp [conds_mem, hDV, hpV])).of_iff fun _ _ ↦ Iff.rfl
  have hlev : Definable2 V Lev := ((pureDelta0_lev 0 1).toDefinable2 (M := V) [] (by simp)).of_iff
    fun _ _ ↦ Iff.rfl
  have hab : Definable2 V Above :=
    ((pureDelta0_above 0 1).toDefinable2 (M := V) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl
  have hfV := fins_mem (V := V)
  have hcV := codes_mem (N := V)
  -- the finite sets of limits
  let Y := ZFSet.sep (fun G ↦ HasInjectionIn V G (zfNat k) ∧ ∃ d ∈ aleph1In V, α ⊆ d ∧
    IsLim V T A D (ZFSet.pair a F) s d G) (finSets V)
  have hY : Y ∈ V := sep_mem_of_definable (by
    unfold HasInjectionIn IsInjection IsLim; zfdef [hms, hpu, hlev, hab]) finSets_mem
  have hi {G : ZFSet.{u}} (hG : G ∈ V) :
      HasInjectionIn V G (zfNat k) ↔ {x | x ∈ G}.encard ≤ k := by
    rw [PartitionForcing.hasInjectionIn_iff_size hG hkV
      (PartitionForcing.size_zfNat k ▸ ENat.natCast_ne_top k), PartitionForcing.size_zfNat,
      PartitionForcing.size]
  have hYl := hf Y hY ZFSet.sep_subset (.inr ⟨k, hkw, fun G hG ↦ (hi (trans finSets_mem
    (ZFSet.sep_subset hG))).mp (ZFSet.mem_sep.mp hG).2.1⟩) fun c hc ↦ by
      obtain ⟨η, hη, hcη⟩ := exists_bound_cov (fun _ _ _ hn _ hb ↦ h.nb_le hn hb) hc
      obtain ⟨d, hd, hαd, G, hG, hGk, hGη, hlim⟩ := exists_isLim h hT hA hAk hD hp hl hα ha hs
        hsl hsa hη
      exact ⟨G, ZFSet.mem_sep.mpr ⟨hG, (hi (trans finSets_mem hG)).mpr hGk, d, hd, hαd, hlim⟩,
        fun x hx hcx ↦ hGη x hx (hcη x hcx)⟩
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V)
    [conds V, D, ZFSet.pair a F, s, α, A, T, codes V, Y]
      (by simp [conds_mem, hpV, hsV, hαV, hDV, hA, hT, codes_mem, hY])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hPK, hDK, hpK, hsK, hαK, hAK, hTK, hCK, hYK⟩ := hk
  have hδ := hK.height_mem
  have h1K := hK.aleph1 hPK
  have hαδ : α ⊆ Model.height V K := (hWo.mem hδ).isTransitive _ (mem_height hαK hα)
  -- a bounded set of members at the height of the submodel
  have hbad := hno _ hδ hαδ
  unfold IsGood at hbad
  push Not at hbad
  obtain ⟨t, ht, htl, hts, c, hc, hct⟩ := hbad
  obtain ⟨η, hη, hcη⟩ := exists_bound_cov (fun _ _ _ hn _ hb ↦ h.nb_le hn hb) hc
  obtain ⟨x, hx, hlt⟩ := exists_finite_bound (N := V) (F := {η, Model.height V K}) (by simp)
    (by simp [hη, hδ])
  obtain ⟨n, hn⟩ := h.exists_nb_disjoint (h.cpt_cov (mem_codes.mp hc).2) hx
    fun hcx ↦ ZFSet.mem_asymm (hlt η (by simp)) (hcη x hcx)
  obtain ⟨G, hG, hGK, hxG⟩ := h.reflect_family hK hTK hYK hYl hx
    (fun h ↦ ZFSet.mem_asymm h (hlt _ (by simp))) (zfNat_mem_omega n)
  obtain ⟨d, hdK, hd, hαd, hlim⟩ := hK.witness h1K (P := fun d ↦ α ⊆ d ∧
      IsLim V T A D (ZFSet.pair a F) s d G)
    ((PureDelta0.subset 1 0).and (.ball 3 ((PureDelta0.ball 0 (pureDelta0_lev 0 2)).imp
      ((pureDelta0_above 0 5).imp (.ball 6 ((PureDelta0.ball 8 ((pureDelta0_puts 10 11 12 3 2 0).imp
        (PureDelta0.ball 0 (delta0_cov 6 14 2 0 15).not).not)).imp
          (PureDelta0.ball 14 (delta0_cov 5 13 1 0 14).not).not))))))
    [α, aleph1In V, fins V, s, codes V, A, conds V, D, ZFSet.pair a F, T, ZFSet.omega, G]
    (by simp [hαK, h1K, model_fins_mem hK hPK, hsK, hCK, hAK, hPK, hDK, hpK, hTK,
      hK.omega_mem hPK, hGK])
    (fun _ _ ↦ Iff.rfl) (ZFSet.mem_sep.mp hG).2.2
  have hdδ := mem_height hdK hd
  obtain ⟨htn, htf⟩ := mem_fins.mp ht
  have hB (c) (hc : c ∈ t) : IsBranch V (Model.height V K) c :=
    isBranch_of_node hδ (htn hc) (htl c hc)
  have hFn := funs_of_branch hB
  refine hlim _ (cut_mem_fins hFn htf) (fun c hc ↦ (mem_cut.mp hc).2.1) (fun e he ↦ ?_) c hc
    (fun v hv ⟨q, hq, hqp, hqv, b, G', he, hbl, hbf⟩ hcv ↦ hct v hv hcv ⟨q, hq, hqp, hqv, b, G', he,
      fun e he ↦ (hbl e he).mono ((hWo.mem hδ).isTransitive _ hdδ), fun c hc e he hec ↦ ?_⟩)
      fun y hy hcy ↦ hn y hcy (hxG y hy)
  · obtain ⟨-, hel, c', hc', hec⟩ := mem_cut.mp he
    obtain ⟨b, hb, hbc⟩ := hts c' hc'
    exact ⟨b, hb, nodeLe_of_level hFn hc' hbc hec ((hsl b hb).le.mono hαd) hel⟩
  · obtain ⟨c', hc', hcc⟩ := (hB c hc).exists_cut hc hdδ
    exact hbf c' hc' e he (nodeLe_of_level hFn hc hec hcc (hbl e he) (mem_cut.mp hc').2.1)

/-- **Extension into a late neighbourhood.** Below a condition of the submodel which forces the
family to be unbounded there is one in the submodel which puts a member contained in a given
neighbourhood of a late point into the family, and which leaves finitely many given branches
free. -/
private theorem exists_put_fam (hK : Model V θ K) (hP : conds V ∈ K) (hTK : T ∈ K) (hDK : D ∈ K)
    (hAK : A ∈ K) (hCK : codes V ∈ K) (h : IsDenseSystemIn V T) (hf : IsHitIn w V T)
    (hAs : A ⊆ finSets V) {k : ℕ} (hkw : (k : ℕ∞) ≤ w)
    (hAk : ∀ F ∈ A, {x | x ∈ F}.encard ≤ k)
    (hD : IsFamily (treePoset V) A D)
    (hp : p ∈ conds V) (hpK : p ∈ K) (hl : LateFam T (treePoset V) A D p)
    (hBf : Set.Finite {x | x ∈ B}) (hB : ∀ d ∈ B, IsBranch V (Model.height V K) d)
    (hBT : ∀ T x, ZFSet.pair T x ∈ B → T ∈ K) (hfree : ∀ a F, p = ZFSet.pair a F → Free B a)
    (hx : x ∈ aleph1In V) (hxK : x ∉ Model.height V K) (hn : n ∈ ZFSet.omega.{u}) :
    ∃ q ∈ conds V, q ∈ K ∧ CondLe q p ∧ (∀ b G, q = ZFSet.pair b G → Free B b) ∧
      ∃ v ∈ A, Near T x n v ∧ ZFSet.pair q v ∈ D := by
  obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hp
  have haK := (hK.unpair hpK).1
  have h1K := hK.aleph1 hP
  have hFK := model_fins_mem hK hP
  have hωK := hK.omega_mem hP
  have hFs := funs_of_branch hB
  have ha := hfree a F rfl
  have hWo := isOrdinal_aleph1In (M := V)
  have ho := hWo.mem hK.height_mem
  obtain ⟨-, -, -, -, α₀, hα₀, hl₀, -⟩ := pair_mem_conds.mp hp
  obtain ⟨α, hαK, hα, hla⟩ := hK.witness h1K (P := fun α ↦ ∀ c ∈ a, LevLe c α)
    (PureDelta0.ball 1 (pureDelta0_levLe 0 1)) [a] (by simpa using haK) (fun _ _ ↦ Iff.rfl)
    ⟨α₀, hα₀, hl₀⟩
  have hαδ := mem_height hαK hα
  let s := cut V B α
  have hsK : s ∈ K := model_cut_mem hK hFs hBf hBT hαK
  have hsa : Free s a := fun c hc e he hec ↦ by
    obtain ⟨-, -, d, hd, hcd⟩ := mem_cut.mp hc
    exact ha d hd e he (hec.trans hcd)
  obtain ⟨d, hdK, hd, hαd, hgood⟩ := hK.witness h1K (P := fun d ↦ α ⊆ d ∧
      IsGood V T A D (ZFSet.pair a F) (cut V B α) d)
    ((PureDelta0.subset 1 0).and (.ball 3 ((PureDelta0.ball 0 (pureDelta0_lev 0 2)).imp
      ((pureDelta0_above 0 5).imp (.ball 6 (.bex 8 ((PureDelta0.ball 0
        (delta0_cov 6 14 2 0 15).not).and (pureDelta0_puts 10 11 12 3 2 0))))))))
    [α, aleph1In V, fins V, cut V B α, codes V, A, conds V, D, ZFSet.pair a F, T, ZFSet.omega]
    (by simp [hαK, h1K, hFK, model_cut_mem hK hFs hBf hBT hαK, hCK, hAK, hP, hDK, hpK, hTK,
      hK.omega_mem hP])
    (fun _ _ ↦ Iff.rfl) (exists_isGood h hf (hK.trans hTK) (hK.trans hAK) hkw hAk hD hp hl hα hla
      (cut_mem_fins hFs hBf) (fun c hc ↦ (mem_cut.mp hc).2.1) hsa)
  have hdδ := mem_height hdK hd
  have htK := model_cut_mem hK hFs hBf hBT hdK
  let Y := ZFSet.sep (Puts (conds V) D (ZFSet.pair a F) d (cut V B d)) A
  have hY : Y ∈ K := hK.sep hAK (pureDelta0_puts 1 2 3 4 5 0)
    [conds V, D, ZFSet.pair a F, d, cut V B d] (by simp [hP, hDK, hpK, hdK, htK]) fun _ _ ↦ Iff.rfl
  obtain ⟨v, hv, hvK, hxv⟩ := h.reflect_family hK hTK hY (hf Y (hK.trans hY)
    (fun v hv ↦ hAs (ZFSet.sep_subset hv)) (.inr ⟨k, hkw, fun v hv ↦ hAk v (ZFSet.sep_subset hv)⟩)
      fun c hc ↦ by
        obtain ⟨v, hv, hcv, hput⟩ := hgood _ (cut_mem_fins hFs hBf)
          (fun c hc ↦ (mem_cut.mp hc).2.1) (above_cut hB hαδ hαd) c hc
        exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, hput⟩, hcv⟩) hx hxK hn
  obtain ⟨hv, hput⟩ := ZFSet.mem_sep.mp hv
  obtain ⟨q, hqK, hq, hqp, hqv, b, G, rfl, hbl, hbf⟩ := hK.witness hP
    ((pureDelta0_condLe 0 1).and ((PureDelta0.pair_mem 0 2 3).and (.bex_pair 0
      ((PureDelta0.ball 1 (pureDelta0_levLe 0 7)).and (pureDelta0_free 7 1)))))
    [ZFSet.pair a F, v, D, d, cut V B d] (by simp [hpK, hvK, hDK, hdK, htK])
    (fun _ _ ↦ Iff.rfl) hput
  refine ⟨_, hq, hqK, hqp, fun b' G' he ↦ ?_, v, hv, hxv, hqv⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  intro c hc e he hec
  obtain ⟨c', hc', hcc⟩ := (hB c hc).exists_cut hc hdδ
  exact hbf c' hc' e he (nodeLe_of_level hFs hc hec hcc (hbl e he) (mem_cut.mp hc').2.1)

/-- Below a condition which forces the family given by a table to be unbounded the family can be
settled. -/
private theorem exists_settledFam (hT : T ∈ V) (h : IsDenseSystemIn V T) (hf : IsHitIn w V T)
    (hA : A ∈ V) (hAs : A ⊆ finSets V) {k : ℕ} (hkw : (k : ℕ∞) ≤ w)
    (hAk : ∀ F ∈ A, {x | x ∈ F}.encard ≤ k)
    (hD : IsFamily (treePoset V) A D) (hp : p ∈ conds V) (hl : LateFam T (treePoset V) A D p) :
    ∃ q, (treePoset V).Le q p ∧ ∃ β ∈ aleph1In V, SettledFam T (treePoset V) A D q β := by
  have hDV := hD.mem
  have hpV := trans conds_mem hp
  have h1 := aleph1In_mem (M := V)
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V) [conds V, T, D, p, A, codes V]
    (by simp [conds_mem, hT, hpV, hDV, hA, codes_mem])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hPK, hTK, hDK, hpK, hAK, hCK⟩ := hk
  obtain ⟨e, he, x, m, hx, hxe, β, hβ, hcl⟩ := h.exists_list hT hK.height_mem
  -- a natural number stands for the neighbourhood with this index
  let R (z q : ZFSet.{u}) : Prop := z ∈ ZFSet.omega.{u} → CondLe q p →
    ∀ y ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair z (ZFSet.pair y n) ∈ e →
      ∃ v ∈ A, Near T y n v ∧ ZFSet.pair q v ∈ D
  have hcle : Definable2 V CondLe :=
    ((pureDelta0_condLe 0 1).toDefinable2 (M := V) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl
  have hnb := definable_near hT
  let E := ZFSet.pairSep R K (conds V)
  have hKV := hK.elem.1
  have hE : E ∈ V := pairSep_mem (by unfold R; zfdef [hcle, hnb]) hKV conds_mem
  have hEh : Handles V K E := fun z hz a F B hs ↦ by
    by_cases hno : ∃ b G, ZFSet.pair (ZFSet.pair b G) B ∈ stages V K (Model.height V K) ∧
        CondLe (ZFSet.pair b G) (ZFSet.pair a F) ∧ CondLe (ZFSet.pair b G) p ∧ z ∈ ZFSet.omega
    · obtain ⟨b, G, hs', hle, hbp, hzω⟩ := hno
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hzω
      obtain ⟨⟨hq, hqK⟩, ⟨hBs, hBf⟩, hB, hfr⟩ := (mem_stages hKV).mp hs'
      obtain ⟨r, hr, hrK, hrq, hrB, v, hv, hxv, hrv⟩ := exists_put_fam hK hPK hTK hDK hAK hCK h hf
        hAs hkw hAk hD hq hqK
        (hl.mono (le_iff.mpr ⟨hq, hp, hbp⟩)) hBf hB
        (fun T x hx ↦ (ZFSet.pair_mem_prod.mp (hBs hx)).1) (fun a' F' he ↦ by
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact hfr) (hx j).1 (hx j).2 (zfNat_mem_omega (m j))
      obtain ⟨c, H, rfl⟩ := exists_of_mem_conds hr
      refine ⟨c, H, (mem_stages hKV).mpr ⟨⟨hr, hrK⟩, ⟨hBs, hBf⟩, hB, hrB c H rfl⟩, hrq.trans hle,
        pair_mem_sep.mpr ⟨hz, hr, fun _ _ y _ n _ hj ↦ ?_⟩⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hxe j _).mp hj)
      exact ⟨v, hv, hxv, hrv⟩
    · have hr := ((mem_stages hKV).mp hs).1.1
      have hle := (le_iff.mp ((treePoset V).le_refl _ hr)).2.2
      refine ⟨a, F, hs, hle, pair_mem_sep.mpr ⟨hz, hr, fun hzω hp' ↦ ?_⟩⟩
      exact (hno ⟨a, F, hs, hle, hp', hzω⟩).elim
  obtain ⟨i, I, hI⟩ := IsoPair.refl hK.mem hK.regular hK.large hK.elem
  obtain ⟨r, rfl, hr, hrE, q, hq⟩ := exists_master_of_handles I hPK (hI _ hPK) hE hEh hp hpK
  refine ⟨q, (hq 0).1, β, hβ, fun a ha hβa n hn s hs hsq ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcl a ha hβa n hn
  have hjK : zfNat j ∈ K :=
    hK.countable_subset (hK.omega_mem hPK) isCountableIn_omega (zfNat_mem_omega j)
  obtain ⟨k, hk⟩ := hrE _ hjK
  obtain ⟨-, -, hR⟩ := pair_mem_sep.mp hk
  have hkp : CondLe (r k) (r 0) := by
    clear hk hR
    induction k with
    | zero => exact (le_iff.mp ((treePoset V).le_refl _ hp)).2.2
    | succ k ih => exact (le_iff.mp (hr k).2).2.2.trans ih
  obtain ⟨v, hv, hxv, hrv⟩ := hR (zfNat_mem_omega j) hkp _ (hx j).1 _
    (zfNat_mem_omega (m j)) ((hxe j _).mpr rfl)
  exact ⟨s, hs, .refl hs, v, hv, fun b hb ↦ hj b (hxv b hb), hD.down hrv (hsq.trans (hq k).1)⟩

/-- **Preservation.** The poset which destroys all Souslin trees keeps systems with hits. -/
theorem isHitIn_treePoset {M : CTM.{u}} (hT : T ∈ M.carrier) (h : IsDenseSystemIn M.carrier T)
    (hf : IsHitIn w M.carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric (treePoset M.carrier) G) :
    IsHitIn w (M.extend _ hG).carrier T := by
  have h1 := proper_preserves_aleph1 M _ isProperIn_treePoset hG
  have hMM := subset_genericExtension (treePoset M.carrier) hG.one_mem
  intro Y hY hYs hYm hYu
  obtain ⟨A, hA, hAs, hAm, hYA⟩ := exists_narrow_ground h1 hYs hYm
  rcases hAm with ⟨hw, β, hβ, hAβ⟩ | ⟨k, hkw, hAk⟩
  · -- no countable families are added
    have hβM := trans aleph1In_mem hβ
    have hAc : IsCountableIn M.carrier A := isCountableIn_of_subset hA (b3FinSubsetsIn_mem hβM)
      (fun F hF ↦ (mem_finSubsetsIn_iff hβM).mpr
        ⟨hAβ F hF, (mem_finSets.mp (hAs hF)).2⟩)
      (b3_hasInjectionIn_finSubsetsIn hβM omega_mem (isCardinalIn_alephNatIn 0)
        (fun _ h ↦ h) (isCountableIn_of_mem_aleph1In hβ))
    have hYM := (RandomGuess.hasMasters_of_totallyProper totallyProper_treePoset).noNew
      _ hG A hA Y hY hYA (isCountableIn_of_subset hY (hMM hA) hYA (hAc.in_larger_model hMM))
    exact (hasLimits_congr h1).mpr (hf Y hYM (hYA.trans hAs)
      (.inl ⟨hw, β, hβ, fun F hF ↦ hAβ F (hYA hF)⟩) ((unbdd_congr h1).mp hYu))
  · exact hasLimits_extend hG h1 hT hA (fun D hD p hp hl ↦
      exists_settledFam hT h hf hA hAs hkw hAk hD hp hl) hY hYA hYu

/-- The poset which destroys all Souslin trees keeps full systems of neighbourhoods. -/
theorem isFullIn_treePoset {M : CTM.{u}} (hT : T ∈ M.carrier) (h : IsDenseSystemIn M.carrier T)
    (hf : IsFullIn M.carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric (treePoset M.carrier) G) :
    IsFullIn (M.extend _ hG).carrier T :=
  isHitIn_top.mp (isHitIn_treePoset hT h (isHitIn_top.mpr hf) hG)

end TopologyByExample.Forcing.SubOstaszewski
