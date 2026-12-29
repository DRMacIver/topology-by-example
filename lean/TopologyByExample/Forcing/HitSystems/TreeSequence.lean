/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Late
public import TopologyByExample.Forcing.OstaszewskiTrees.TreeExtend
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
import TopologyByExample.Forcing.TreePoset.Properness

/-!
# A sequence leaving finitely many branches free

For a name for a family of objects with supports, take a countable model and
work at its height. Every finite set of nodes at this height above the given
nodes eventually admits each member of the sequence. The supports eventually
miss a neighbourhood of each point of a prescribed initial segment.
Only the relation between compact sets and supports must be definable.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit TreePoset ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A D B F K a d p s t v x n α η θ : ZFSet.{u}}

/-- A single sequence of values serves every finite set of nodes above `s`. -/
theorem exists_puts_sequence (σ : ZFSet.{u} → ZFSet.{u})
    (hm : Definable2 V fun c v ↦ Miss V T c (σ v)) (hA : A ∈ V)
    (hD : IsFamily (treePoset V) A D) (hp : ZFSet.pair a F ∈ conds V)
    (hl : ∀ r ∈ conds V, (treePoset V).Le r (ZFSet.pair a F) → ∀ c ∈ codes V,
      ∃ q ∈ conds V, (treePoset V).Le q r ∧ ∃ v ∈ A, Miss V T c (σ v) ∧ ZFSet.pair q v ∈ D)
    (hα : α ∈ aleph1In V) (ha : ∀ e ∈ a, LevLe e α)
    (hs : s ∈ fins V) (hsl : ∀ c ∈ s, Lev c α) (hsa : Free s a) (hη : η ∈ aleph1In V) :
    ∃ d ∈ aleph1In V, α ⊆ d ∧ ∃ f : ℕ → ZFSet.{u}, (∀ i, f i ∈ A) ∧
      (∀ x ∈ η, ∀ᶠ i in Filter.atTop, ∀ y ∈ σ (f i), ¬ Nb T x (zfNat 0) y) ∧
      ∀ t ∈ fins V, (∀ c ∈ t, Lev c d) → Above t s →
        ∀ᶠ i in Filter.atTop, Puts (conds V) D (ZFSet.pair a F) d t (f i) := by
  have h1 := aleph1In_mem (M := V)
  have hpV := trans conds_mem hp
  have hsV := trans fins_mem hs
  have hαV := trans h1 hα
  have hηV := trans h1 hη
  have hDV := hD.mem
  let C := ZFSet.pairSep (fun c v ↦ Miss V T c (σ v)) (codes V) A
  have hC : C ∈ V := pairSep_mem hm codes_mem hA
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V)
    [conds V, D, ZFSet.pair a F, s, α, η, A, C]
      (by simp [conds_mem, hpV, hsV, hαV, hηV, hDV, hA, hC])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hPK, hDK, hpK, hsK, hαK, hηK, hAK, hCK⟩ := hk
  have h1K := hK.aleph1 hPK
  have hd := hK.height_mem
  have ho := isOrdinal_aleph1In.mem hd
  let d := Model.height V K
  have hαd : α ⊆ d := ho.isTransitive _ (mem_height hαK hα)
  have hsKs := fins_subset hK hsK hs
  -- the sets of nodes at height `d` and the sets of indices below `η` are listed
  obtain ⟨θ', K', hK', hk⟩ := exists_model_list (V := V) [conds V, d, s, η]
    (by simp [d, conds_mem, trans h1 hd, hsV, hηV])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hPK', hdK', hsK', hηK'⟩ := hk
  obtain ⟨e, he, hef, hes⟩ :=
    hasSurjectionIn_of_hasInjectionIn hK'.elem.1 omega_mem hPK' hK'.elem.2.1
  let R (i : ℕ) (v : ZFSet.{u}) : Prop := (∀ j < i, ∀ c ∈ codes V, ZFSet.pair (zfNat j) c ∈ e →
      c ⊆ ZFSet.prod η ZFSet.omega → Miss V T c (σ v)) ∧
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
    let E := ZFSet.sep (fun q ↦ (∃ v ∈ A, ZFSet.pair c₀ v ∈ C ∧ ZFSet.pair q v ∈ D) ∨
      ∀ r ∈ conds V, CondLe r q → ¬ CondLe r (ZFSet.pair a F)) (conds V)
    have hE : E ∈ K := hK.sep hPK ((PureDelta0.bex 1 ((PureDelta0.pair_mem 4 0 3).and
      (PureDelta0.pair_mem 1 0 5))).or (.ball 5
        ((pureDelta0_condLe 0 1).imp (pureDelta0_condLe 0 7).not)))
      [A, C, c₀, D, conds V, ZFSet.pair a F]
      (by simp [hAK, hCK, hc₀K, hDK, hPK, hpK]) fun _ _ ↦ Iff.rfl
    have hEd : (treePoset V).IsDense E := fun q hq ↦ by
      by_cases hr : ∃ r ∈ conds V, CondLe r q ∧ CondLe r (ZFSet.pair a F)
      · obtain ⟨r, hr, hrq, hrp⟩ := hr
        obtain ⟨r', hr', hrr, v, hv, hcv, hrv⟩ := hl r hr (le_iff.mpr ⟨hr, hp, hrp⟩) c₀ hc₀
        exact ⟨r', ZFSet.mem_sep.mpr ⟨hr', .inl ⟨v, hv, pair_mem_pairSep.mpr ⟨hc₀, hv, hcv⟩, hrv⟩⟩,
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
      refine ⟨v, hv, fun j hj c hc hjc hcη x hx hcx ↦
        (pair_mem_pairSep.mp hcv).2.2 x hx (hcx.mono (hc₀e j hj c hc hjc hcη)),
        fun j hj t ht hjt htl hts ↦ ⟨_, hqP, (le_iff.mp hqp).2.2, hqv, b, G, rfl,
        fun c hc ↦ (hl' c hc).mono (ho.isTransitive _ (mem_height hαK' hα')),
        (hq b G rfl).of_subset (hX j hj t ht hjt htl hts)⟩⟩
    · exact (hno q hqP (le_iff.mp ((treePoset V).le_refl q hqP)).2.2 (le_iff.mp hqp).2.2).elim
  choose f hfA hfC hfP using hex
  refine ⟨d, hd, hαd, f, hfA, fun x hxη ↦ ?_, fun t ht htl hts ↦ ?_⟩
  · have hxW := (isOrdinal_aleph1In (M := V)).isTransitive _ hη hxη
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
    filter_upwards [Filter.eventually_gt_atTop j] with i hji y hy hxy
    exact hfC i j hji _ hc hjc hcη y hy ⟨x, hxW, _, zfNat_mem_omega 0,
      ZFSet.mem_singleton.mpr rfl, hxy⟩
  · have htK : t ∈ K' := hK'.finite_mem hPK' (mem_fins.mp ht).2 fun c hc ↦ by
      obtain ⟨c₀, hc₀, S, y, rfl, _, x, rfl, rfl, -⟩ := hts c hc
      exact node_mem_of_level hK' ((mem_fins.mp ht).1 hc)
        (hK'.unpair (fins_subset hK' hsK' hs hc₀)).1 ((lev_pair.mp (htl _ hc)).symm ▸ hdK')
    obtain ⟨j, hj, hjt⟩ := hes t htK
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    filter_upwards [Filter.eventually_gt_atTop j] with i hji
    exact hfP i j hji t ht hjt htl hts

end TopologyByExample.Forcing.SubOstaszewski
