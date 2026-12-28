/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiTrees.Late
public import TopologyByExample.Forcing.OstaszewskiTrees.Reflect
public import TopologyByExample.Forcing.Sequence.Finite
public import TopologyByExample.Forcing.TreePoset.Main
import TopologyByExample.Forcing.Definability.Choice

/-!
# Extending conditions into late neighbourhoods

Let `T` be a countably compact dense system of neighbourhoods. A condition `p` of the poset which
destroys Souslin trees, in a countable elementary submodel `K` of height `δ`, forces a set of
countable ordinals to be uncountable. Then for each neighbourhood `U` of a point from `δ` on and
each finite set of branches of length `δ` which are free for `p` there is an extension of `p` in
`K` which puts a point of `U` into the set and leaves the branches free.

For a finite set `t` of nodes of level `d` let `E(d, t)` be the set of all points which are put
into the set by an extension of `p` below level `d` which leaves `t` free. At the height `d` of a
submodel finitely many sets `E(d, t)` have a common point, by the main lemma on the poset. As the
system is countably compact, some late point is in the closure of all sets `E(d, t)`. The set of
points with this property for some `d` belongs to `K` and is uncountable, so that reflection gives
such a point in `U ∩ K`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T D B F K a d p s t v x n α η θ : ZFSet.{u}}

/-- Every sequence of countable ordinals has a cluster point. -/
@[expose] def IsCompactIn (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : Prop :=
  ∀ f ∈ V, ZFSet.IsFunc ZFSet.omega (aleph1In V) f → ∃ x ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u},
    ∀ k ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, k ∈ i ∧ ∃ b, ZFSet.pair i b ∈ f ∧ Nb T x n b

/-- An extension of `p` with nodes of level at most `d`, for which `t` is free, puts `v` into the
set. -/
@[expose] def Puts (C D p d t v : ZFSet.{u}) : Prop :=
  ∃ q ∈ C, CondLe q p ∧ ZFSet.pair q v ∈ D ∧ ∃ b G, q = ZFSet.pair b G ∧
    (∀ e ∈ b, LevLe e d) ∧ Free t b

theorem pureDelta0_puts (C D p d t v : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Puts (ρ C) (ρ D) (ρ p) (ρ d) (ρ t) (ρ v)) :=
  (PureDelta0.bex C ((pureDelta0_condLe 0 (p + 1)).and ((PureDelta0.pair_mem 0 (v + 1) (D + 1)).and
    (PureDelta0.bex_pair 0 ((PureDelta0.ball 1 (pureDelta0_levLe 0 (d + 4))).and
      (pureDelta0_free (t + 3) 1)))))).of_iff fun _ ↦ Iff.rfl

/-- The point `x` is in the closure of all sets of points which are put into the set by
extensions below some level `d` leaving a given finite set of nodes at `d` free. -/
private def Hit (V : Set ZFSet.{u}) [TransitiveModel V] (T D p α s x : ZFSet.{u}) : Prop :=
  ∃ d ∈ aleph1In V, α ⊆ d ∧ ∀ t ∈ fins V, (∀ c ∈ t, Lev c d) → Above t s →
    ∀ m ∈ ZFSet.omega.{u}, ∃ v ∈ aleph1In V, Nb T x m v ∧ Puts (conds V) D p d t v

/-- There are arbitrarily late points in the closure of all these sets. -/
private theorem exists_hit (h : IsDenseSystemIn V T) (hc : IsCompactIn V T)
    (hD : IsTable (treePoset V) D) (hp : ZFSet.pair a F ∈ conds V)
    (hl : Late (treePoset V) D (ZFSet.pair a F)) (hα : α ∈ aleph1In V) (ha : ∀ e ∈ a, LevLe e α)
    (hs : s ∈ fins V) (hsl : ∀ c ∈ s, Lev c α) (hsa : Free s a) (hη : η ∈ aleph1In V) :
    ∃ x ∈ aleph1In V, η ∈ x ∧ Hit V T D (ZFSet.pair a F) α s x := by
  have h1 := aleph1In_mem (M := V)
  have hpV := trans conds_mem hp
  have hsV := trans fins_mem hs
  have hαV := trans h1 hα
  have hηV := trans h1 hη
  have hDV := hD.mem
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V)
    [conds V, D, ZFSet.pair a F, s, α, η] (by simp [conds_mem, hpV, hsV, hαV, hηV, hDV])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hPK, hDK, hpK, hsK, hαK, hηK⟩ := hk
  have h1K := hK.aleph1 hPK
  have hd := hK.height_mem
  have ho := isOrdinal_aleph1In.mem hd
  set d := Model.height V K with hdef
  have hαd : α ⊆ d := ho.isTransitive _ (mem_height hαK hα)
  have hsKs := fins_subset hK hsK hs
  -- the sets of nodes at height `d` are listed
  obtain ⟨θ', K', hK', hk⟩ := exists_model_list (V := V) [conds V, d, s]
    (by simp [conds_mem, trans h1 hd, hsV])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hPK', hdK', hsK'⟩ := hk
  obtain ⟨e, he, hef, hes⟩ :=
    hasSurjectionIn_of_hasInjectionIn hK'.elem.1 omega_mem hPK' hK'.elem.2.1
  let R (i v : ZFSet.{u}) : Prop := η ∈ v ∧ ∀ j ∈ i, ∀ t ∈ fins V, ZFSet.pair j t ∈ e →
    (∀ c ∈ t, Lev c d) → Above t s → Puts (conds V) D (ZFSet.pair a F) d t v
  have hR : Definable2 V R := (((PureDelta0.mem 2 1).and (.ball 0 (.ball 4
    ((PureDelta0.pair_mem 1 0 6).imp ((PureDelta0.ball 0 (pureDelta0_lev 0 8)).imp
      ((pureDelta0_above 0 8).imp (pureDelta0_puts 9 10 11 7 0 3))))))).toDefinable2 (M := V)
        [η, fins V, e, d, s, conds V, D, ZFSet.pair a F]
        (by simp [hηV, fins_mem, he, trans h1 hd, hsV, conds_mem, hDV, hpV])).of_iff
          fun _ _ ↦ Iff.rfl
  let E := ZFSet.sep (fun q ↦ (∃ v ∈ aleph1In V, η ∈ v ∧ ZFSet.pair q v ∈ D) ∨
    ∀ r ∈ conds V, CondLe r q → ¬ CondLe r (ZFSet.pair a F)) (conds V)
  have hE : E ∈ K := hK.sep hPK ((PureDelta0.bex 1 ((PureDelta0.mem 3 0).and
    (PureDelta0.pair_mem 1 0 4))).or (.ball 4 ((pureDelta0_condLe 0 1).imp
      (pureDelta0_condLe 0 6).not))) [aleph1In V, η, D, conds V, ZFSet.pair a F]
    (by simp [h1K, hηK, hDK, hPK, hpK]) fun _ _ ↦ Iff.rfl
  have hEd : (treePoset V).IsDense E := fun q hq ↦ by
    by_cases hr : ∃ r ∈ conds V, CondLe r q ∧ CondLe r (ZFSet.pair a F)
    · obtain ⟨r, hr, hrq, hrp⟩ := hr
      obtain ⟨r', hr', hrr, v, hv, hηv, hrv⟩ := hl r hr (le_iff.mpr ⟨hr, hp, hrp⟩) η hη
      exact ⟨r', ZFSet.mem_sep.mpr ⟨hr', .inl ⟨v, hv, hηv, hrv⟩⟩,
        hrr.trans (le_iff.mpr ⟨hr, hq, hrq⟩)⟩
    · push Not at hr
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hr⟩, .refl hq⟩
  have hex (i) (hi : i ∈ ZFSet.omega.{u}) : ∃ v ∈ aleph1In V, R i v := by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    -- the union of the first sets of nodes
    obtain ⟨X, hXf, hXl, hXs, hX⟩ : ∃ X ∈ fins V, (∀ c ∈ X, Lev c d) ∧ Above X s ∧
        ∀ j ∈ zfNat i, ∀ t ∈ fins V, ZFSet.pair j t ∈ e → (∀ c ∈ t, Lev c d) → Above t s →
          t ⊆ X := by
      clear hi
      induction i with
      | zero => exact ⟨∅, empty_mem_fins, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
          fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
      | succ i ih =>
        obtain ⟨X, hXf, hXl, hXs, hX⟩ := ih
        have hold {j t : ZFSet.{u}} (hj : j ∈ zfNat i.succ) (hjt : ZFSet.pair j t ∈ e) :
            j ∈ zfNat i ∨ t = apply e (zfNat i) := by
          obtain ⟨j, hji, rfl⟩ := mem_zfNat_nat_iff.mp hj
          rcases (Nat.lt_succ_iff.mp hji).lt_or_eq with hlt | rfl
          · exact .inl (mem_zfNat_nat_iff.mpr ⟨j, hlt, rfl⟩)
          · exact .inr (apply_eq_of_mem (isFunction_of_isFunc hef) hjt).symm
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
    obtain ⟨hqP, ⟨v, hv, hηv, hqv⟩ | hno⟩ := ZFSet.mem_sep.mp hqE
    · obtain ⟨b, G, rfl⟩ := exists_of_mem_conds hqP
      obtain ⟨-, -, -, -, α₁, hα₁, hl₁, -⟩ := pair_mem_conds.mp hqP
      obtain ⟨α', hαK', hα', hl'⟩ := hK.witness h1K (P := fun α ↦ ∀ c ∈ b, LevLe c α)
        (PureDelta0.ball 1 (pureDelta0_levLe 0 1)) [b] (by simpa using (hK.unpair hqK).1)
        (fun _ _ ↦ Iff.rfl) ⟨α₁, hα₁, hl₁⟩
      refine ⟨v, hv, hηv, fun j hj t ht hjt htl hts ↦ ⟨_, hqP, (le_iff.mp hqp).2.2, hqv, b, G, rfl,
        fun c hc ↦ (hl' c hc).mono (ho.isTransitive _ (mem_height hαK' hα')),
        (hq b G rfl).of_subset (hX j hj t ht hjt htl hts)⟩⟩
    · exact (hno q hqP (le_iff.mp ((treePoset V).le_refl q hqP)).2.2 (le_iff.mp hqp).2.2).elim
  obtain ⟨f, hf, hff, hfR⟩ := exists_selector_of_definable omega_mem h1 hR hex
  obtain ⟨x, hx, hcl⟩ := hc f hf hff
  have hval {i b : ZFSet.{u}} (hi : i ∈ ZFSet.omega.{u}) (hib : ZFSet.pair i b ∈ f) : R i b :=
    apply_eq_of_mem (isFunction_of_isFunc hff) hib ▸ hfR i hi
  refine ⟨x, hx, ?_, d, hd, hαd, fun t ht htl hts m hm ↦ ?_⟩
  · obtain ⟨i, hi, -, b, hib, hxb⟩ := hcl _ (zfNat_mem_omega 0) _ (zfNat_mem_omega 0)
    have hηb := (hval hi hib).1
    rcases h.nb_le (zfNat_mem_omega 0) hxb with rfl | hbx
    exacts [hηb, (isOrdinal_aleph1In.mem hx).isTransitive.mem_trans hηb hbx]
  · have htK : t ∈ K' := hK'.finite_mem hPK' (mem_fins.mp ht).2 fun c hc ↦ by
      obtain ⟨c₀, hc₀, S, y, rfl, _, x, rfl, rfl, -⟩ := hts c hc
      exact node_mem_of_level hK' ((mem_fins.mp ht).1 hc)
        (hK'.unpair (fins_subset hK' hsK' hs hc₀)).1 ((lev_pair.mp (htl _ hc)).symm ▸ hdK')
    obtain ⟨j, hj, hjt⟩ := hes t htK
    obtain ⟨i, hi, hji, b, hib, hxb⟩ := hcl m hm j hj
    exact ⟨b, (h.nb_mem hxb).2, hxb, (hval hi hib).2 j hji t ht hjt htl hts⟩

/-- **Extension into a late neighbourhood.** Below a condition of the submodel which forces the set
to be uncountable there is one in the submodel which puts a point of a given neighbourhood of a
late point into the set, and which leaves finitely many given branches free. -/
theorem exists_put (hK : Model V θ K) (hP : conds V ∈ K) (hTK : T ∈ K) (hDK : D ∈ K)
    (h : IsDenseSystemIn V T) (hc : IsCompactIn V T) (hD : IsTable (treePoset V) D)
    (hp : p ∈ conds V) (hpK : p ∈ K) (hl : Late (treePoset V) D p)
    (hBf : Set.Finite {x | x ∈ B}) (hB : ∀ d ∈ B, IsBranch V (Model.height V K) d)
    (hBT : ∀ T x, ZFSet.pair T x ∈ B → T ∈ K) (hfree : ∀ a F, p = ZFSet.pair a F → Free B a)
    (hx : x ∈ aleph1In V) (hxK : x ∉ Model.height V K) (hn : n ∈ ZFSet.omega.{u}) :
    ∃ q ∈ conds V, q ∈ K ∧ CondLe q p ∧ (∀ b G, q = ZFSet.pair b G → Free B b) ∧
      ∃ v ∈ aleph1In V, Nb T x n v ∧ ZFSet.pair q v ∈ D := by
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
  let Y := ZFSet.sep (Hit V T D (ZFSet.pair a F) α s) (aleph1In V)
  have hY : Y ∈ K := hK.sep h1K (.bex 1 ((PureDelta0.subset 9 0).and (.ball 3 ((PureDelta0.ball 0
    (pureDelta0_lev 0 2)).imp ((pureDelta0_above 0 11).imp (.ball 5 (.bex 4
      ((delta0_nb 9 4 1 0).and (pureDelta0_puts 8 10 11 3 2 0)))))))))
    [aleph1In V, fins V, ZFSet.omega, conds V, T, D, ZFSet.pair a F, α, s]
    (by simp [h1K, hFK, hωK, hP, hTK, hDK, hpK, hαK, hsK]) fun _ _ ↦ Iff.rfl
  have hYu : ¬ IsCountableIn V Y := not_isCountableIn_of_unbounded (hK.trans hY) ZFSet.sep_subset
    fun η hη ↦ by
      obtain ⟨x, hx, hηx, h⟩ := exists_hit h hc hD hp hl hα hla
        (cut_mem_fins hFs hBf) (fun c hc ↦ (mem_cut.mp hc).2.1) hsa hη
      exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, h⟩, hηx⟩
  obtain ⟨y, hy, hyK, hxy⟩ := h.reflect hK hTK hY ZFSet.sep_subset hYu hx hxK hn
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, hm⟩ := h.exists_nb_subset hxy
  have hmK : zfNat m ∈ K := hK.countable_subset hωK isCountableIn_omega (zfNat_mem_omega m)
  obtain ⟨d, hdK, hd, hαd, hdt⟩ := hK.witness h1K ((PureDelta0.subset 8 0).and (.ball 2
    ((PureDelta0.ball 0 (pureDelta0_lev 0 2)).imp ((pureDelta0_above 0 10).imp (.ball 4 (.bex 3
      ((delta0_nb 8 13 1 0).and (pureDelta0_puts 7 9 10 3 2 0))))))))
    [aleph1In V, fins V, ZFSet.omega, conds V, T, D, ZFSet.pair a F, α, s, y]
    (by simp [h1K, hFK, hωK, hP, hTK, hDK, hpK, hαK, hsK, hyK]) (fun _ _ ↦ Iff.rfl)
    (ZFSet.mem_sep.mp hy).2
  have hdδ := mem_height hdK hd
  have htK := model_cut_mem hK hFs hBf hBT hdK
  obtain ⟨v, hvK, hv, hyv, hput⟩ := hK.witness h1K
    ((delta0_nb 1 2 3 0).and (pureDelta0_puts 4 5 6 7 8 0))
    [T, y, zfNat m, conds V, D, ZFSet.pair a F, d, cut V B d]
    (by simp [hTK, hyK, hmK, hP, hDK, hpK, hdK, htK]) (fun _ _ ↦ Iff.rfl)
    (hdt _ (cut_mem_fins hFs hBf) (fun c hc ↦ (mem_cut.mp hc).2.1) (above_cut hB hαδ hαd) _
      (zfNat_mem_omega m))
  obtain ⟨q, hqK, hq, hqp, hqv, b, G, rfl, hbl, hbf⟩ := hK.witness hP
    ((pureDelta0_condLe 0 1).and ((PureDelta0.pair_mem 0 2 3).and (.bex_pair 0
      ((PureDelta0.ball 1 (pureDelta0_levLe 0 7)).and (pureDelta0_free 7 1)))))
    [ZFSet.pair a F, v, D, d, cut V B d] (by simp [hpK, hvK, hDK, hdK, htK])
    (fun _ _ ↦ Iff.rfl) hput
  refine ⟨_, hq, hqK, hqp, fun b' G' he ↦ ?_, v, hv, hm v hyv, hqv⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  intro c hc e he hec
  obtain ⟨c', hc', hcc⟩ := (hB c hc).exists_cut hc hdδ
  exact hbf c' hc' e he (nodeLe_of_level hFs hc hec hcc (hbl e he) (mem_cut.mp hc').2.1)

end TopologyByExample.Forcing.SubOstaszewski
