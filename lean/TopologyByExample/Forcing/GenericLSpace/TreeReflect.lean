/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Late
public import TopologyByExample.Forcing.PartitionTight.Closure
public import TopologyByExample.Forcing.TreePoset.Model
public import TopologyByExample.Forcing.CompactLSpaces.Tuples
public import TopologyByExample.Forcing.GenericLSpace.TreePoset
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# The poset of finite trees and countable elementary submodels

Let `K` be a countable elementary submodel of height `δ` and let `r` be a condition with the level
`δ`. The part of `r` below `δ` belongs to `K`. Each property of `r` with parameters in `K` is shared
by a condition of `K` which extends this part, and which is compatible with `r`. This gives:

* `treePoset_hasCCC`: the poset satisfies the countable chain condition;
* `exists_later`: a finite sequence of nodes which belongs to a named family can be put above
  a sequence at an earlier level of the same family;
* `exists_fitting`: a value of a named function at `k` can be forced to a number which is
  independent of the level where the first `k` nodes at `e` are used.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GenericLSpace

open TransitiveModel FiniteTrees PPointLimit TreePoset PartitionTight SubOstaszewski
  TopologyByExample.Forcing.CompactLSpaces

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K x y r s D : ZFSet.{u}} {d e δ : Lev V}

theorem exists_height (hK : Model V θ K) : ∃ δ : Lev V, lev δ = Model.height V K :=
  exists_lev hK.height_mem

theorem lev_mem_model (hδ : lev δ = Model.height V K) : lev d ∈ K ↔ d < δ := by
  rw [← lev_mem_lev, hδ]
  exact ⟨fun h ↦ mem_height h (lev_mem d), fun h ↦ (ZFSet.mem_inter.mp h).1⟩

/-- A finite tree with levels in the submodel belongs to the submodel. -/
theorem mem_model (hK : Model V θ K) (hδ : lev δ = Model.height V K) (hy : y ∈ K)
    (hx : x ∈ finRels V) (hl : ∀ {u v : Lev V × ℕ}, Rel x u v → u.1 < δ ∧ v.1 < δ) : x ∈ K := by
  have hx := mem_finRels.mp hx
  have hω := hK.omega_mem hy
  have hc {u : Lev V × ℕ} (hu : u.1 < δ) : code u ∈ K := by
    obtain ⟨d, n⟩ := u
    rw [code_eq]
    exact hK.pair ((lev_mem_model hδ).mpr hu)
      (hK.countable_subset hω isCountableIn_omega (zfNat_mem_omega n))
  refine hK.finite_mem hy hx.2 fun z hz ↦ ?_
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hx.1 hz)
  obtain ⟨u, rfl⟩ := exists_code ha
  obtain ⟨v, rfl⟩ := exists_code hb
  exact hK.pair (hc (hl hz).1) (hc (hl hz).2)

/-- The levels of a finite tree in the submodel belong to the submodel. -/
theorem level_lt (hK : Model V θ K) (hδ : lev δ = Model.height V K) (hxK : x ∈ K)
    (hx : x ∈ finRels V) (hd : IsLevel (Rel (V := V) x) d) : d < δ := by
  obtain ⟨n, hn⟩ := hd
  have hx' := mem_finRels.mp hx
  have hs := hK.countable_subset hxK
    (CccPrecaliber.isCountableIn_of_finite (trans finRels_mem hx) hx'.2) hn
  have h := (hK.unpair hs).1
  rw [code_eq] at h
  exact (lev_mem_model hδ).mp (hK.unpair h).1

/-- Conditions have extensions with a given level. -/
theorem exists_level_le (hx : x ∈ (treePoset V).P) (d : Lev V) : ∃ y, (treePoset V).Le y x ∧
    IsLevel (Rel y) d ∧ ∀ u : Lev V × ℕ, u.1 ≠ d → Rel y u u → Rel x u u := by
  by_cases hd : IsLevel (Rel x) d
  · exact ⟨x, (treePoset V).le_refl x hx, hd, fun _ _ h ↦ h⟩
  have hb := isLevel_bot hx
  obtain ⟨q, hq, hqx, hqd, -, hn⟩ := (isTree hx).exists_level hd
    ⟨bot V, (bot_le d).lt_of_ne fun h ↦ hd (h ▸ hb), hb⟩ (B := fun _ ↦ False) fun _ _ _ ↦ Iff.rfl
  obtain ⟨y, hy, rfl⟩ := exists_le hx hq hqx
  exact ⟨y, hy, hqd, hn⟩

/-- Conditions have extensions with finitely many given levels. -/
theorem exists_levels_le (hx : x ∈ (treePoset V).P) (F : Finset (Lev V)) :
    ∃ y, (treePoset V).Le y x ∧ (∀ d ∈ F, IsLevel (Rel y) d) ∧
      ∀ u : Lev V × ℕ, IsLevel (Rel x) u.1 → Rel y u u → Rel x u u := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨x, (treePoset V).le_refl x hx, by simp, fun _ _ h ↦ h⟩
  | insert d F _ ih =>
    obtain ⟨y, hy, hF, hn⟩ := ih
    by_cases hyd : IsLevel (Rel (V := V) y) d
    · refine ⟨y, hy, fun a ha ↦ ?_, hn⟩
      rcases Finset.mem_insert.mp ha with rfl | ha
      exacts [hyd, hF a ha]
    obtain ⟨z, hz, hd, hn'⟩ := exists_level_le hy.mem_left d
    have hyz := (treePoset_le.mp hz).2.2
    refine ⟨z, hz.trans hy, fun a ha ↦ ?_, fun u hu huz ↦ hn u hu (hn' u ?_ huz)⟩
    · rcases Finset.mem_insert.mp ha with rfl | ha
      exacts [hd, (hF a ha).mono hyz.sub]
    · rintro rfl
      exact hyd (hu.mono (treePoset_le.mp hy).2.2.sub)

/-- The part of a condition below a level. -/
theorem exists_part (hx : x ∈ (treePoset V).P) (hd : bot V < d) :
    ∃ y, (treePoset V).Le x y ∧ Rel y = below (Rel x) d := by
  have ht := isTree_below (isTree hx) d
  obtain ⟨y, hy, hyx⟩ := exists_finRel ht.finite
  refine ⟨y, treePoset_le.mpr ⟨hx, mem_treePoset.mpr ⟨hy, ?_, ?_⟩, ?_⟩, hyx⟩ <;> rw [hyx]
  exacts [ht, ⟨(mem_treePoset.mp hx).2.2, hd⟩, ext_below (isTree hx) d]

/-- The parameters used in the reflection of conditions. -/
structure Good (V : Set ZFSet.{u}) [TransitiveModel V] (θ K : ZFSet.{u}) (δ : Lev V) : Prop where
  model : Model V θ K
  height : lev δ = Model.height V K
  poset : (treePoset V).P ∈ K
  order : (treePoset V).le ∈ K

theorem exists_good (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ V) :
    ∃ θ K, ∃ δ : Lev V, Good V θ K δ ∧ ∀ x ∈ l, x ∈ K := by
  obtain ⟨θ, K, hK, h⟩ := exists_model_list (V := V) ((treePoset V).P :: (treePoset V).le :: l)
    fun x hx ↦ by
      simp only [List.mem_cons] at hx
      rcases hx with rfl | rfl | hx
      exacts [(treePoset V).P_mem, (treePoset V).le_mem, hl x hx]
  obtain ⟨δ, hδ⟩ := exists_height hK
  exact ⟨θ, K, δ, ⟨hK, hδ, h _ (by simp), h _ (by simp)⟩, fun x hx ↦ h x (by simp [hx])⟩

theorem Good.bot_lt (h : Good V θ K δ) : bot V < δ := by
  refine (lev_mem_model h.height).mp ?_
  rw [lev_bot]
  exact h.model.countable_subset (h.model.omega_mem h.poset) isCountableIn_omega ZFSet.omega_zero

theorem Good.exists_mem (h : Good V θ K δ) {A : ZFSet.{u}} (hA : A ∈ K) {R : ZFSet.{u} → Prop}
    (hR : BDef K (fun ρ ↦ R (ρ 0))) (hx : ∃ x ∈ A, R x) : ∃ x ∈ K, x ∈ A ∧ R x := by
  obtain ⟨x, hx, hRx⟩ := hx
  obtain ⟨y, hy, hyA⟩ := h.model.pick (sep_mem_model h.model hA hR) ⟨x, ZFSet.mem_sep.mpr ⟨hx, hRx⟩⟩
  exact ⟨y, hy, ZFSet.mem_sep.mp hyA⟩

/-- **Reflection of conditions.** -/
theorem Good.reflect (h : Good V θ K δ) (hr : r ∈ (treePoset V).P) {R : ZFSet.{u} → Prop}
    (hR : BDef K (fun ρ ↦ R (ρ 0))) (hRr : R r) :
    ∃ s ∈ K, s ∈ (treePoset V).P ∧ R s ∧ (∀ d : Lev V, IsLevel (Rel s) d → d < δ) ∧
      Ext (Rel (V := V) s) (below (Rel r) δ) := by
  obtain ⟨y, hry, hy⟩ := exists_part hr h.bot_lt
  have hyP := (treePoset_le.mp hry).2.1
  have hyK : y ∈ K := mem_model h.model h.height h.poset (mem_treePoset.mp hyP).1 fun {u v} huv ↦ by
    have ht := isTree hyP
    have h1 := ht.left huv
    have h2 := ht.right huv
    rw [hy] at h1 h2
    exact ⟨h1.2, h2.2⟩
  have hne : ∃ a, a ∈ K := ⟨_, h.poset⟩
  have hle := h.order
  obtain ⟨s, hsK, hs, hRs, hsy⟩ := h.exists_mem h.poset
    (R := fun s ↦ R s ∧ ZFSet.pair s y ∈ (treePoset V).le) (by bdef hne [hR]) ⟨r, hr, hRr, hry⟩
  refine ⟨s, hsK, hs, hRs, fun d hd ↦ level_lt h.model h.height hsK (mem_treePoset.mp hs).1 hd, ?_⟩
  rw [← hy]
  exact (treePoset_le.mp hsy).2.2

/-- The poset satisfies the countable chain condition. -/
theorem treePoset_hasCCC : HasCCC V (treePoset V) := by
  intro A hA hanti
  obtain ⟨θ, K, δ, h, hK⟩ := exists_good (V := V) [A] (by simpa using hA)
  have hAK : A ∈ K := hK A (by simp)
  have hne : ∃ a, a ∈ K := ⟨_, h.poset⟩
  have hle := h.order
  refine hasInjectionIn_trans hA (h.model.elem.1) omega_mem
    (hasInjectionIn_of_subset hA fun x hx ↦ ?_) h.model.elem.2.1
  obtain ⟨r, hrx, hrδ, -⟩ := exists_level_le (hanti.1 hx) δ
  have hr := hrx.mem_left
  obtain ⟨s, hsK, hs, hRs, hsδ, hsr⟩ := h.reflect hr
    (R := fun s ↦ ∃ y ∈ A, ZFSet.pair s y ∈ (treePoset V).le) (by bdef hne) ⟨x, hx, hrx⟩
  obtain ⟨y, hyK, hy, hsy⟩ := h.exists_mem hAK (by bdef hne) hRs
  obtain ⟨q, hq, hqr, hqs, -⟩ := (isTree hr).exists_common (isTree hs) hrδ hsr hsδ
    ⟨bot V, h.bot_lt, isLevel_bot hr⟩ (ι := Empty) (ν := Empty.elim) (w := Empty.elim)
    (fun i ↦ i.elim) (fun i ↦ i.elim) fun i ↦ i.elim
  obtain ⟨z, hzr, rfl⟩ := exists_le hr hq hqr
  have hzs : (treePoset V).Le z s := treePoset_le.mpr ⟨hzr.mem_left, hs, hqs⟩
  by_cases hxy : x = y
  · exact hxy ▸ hyK
  · exact (hanti.2 x hx y hy hxy ⟨z, hzr.mem_left, hzr.trans hrx, hzs.trans hsy⟩).elim

/-- The poset has at most `ℵ₁` conditions. -/
theorem treePoset_small : HasInjectionIn V (treePoset V).P (aleph1In V) := by
  have hW := aleph1In_mem (M := V)
  have hc := isCardinalIn_aleph1In (M := V)
  have hω : ZFSet.omega.{u} ⊆ aleph1In V := omega_subset_aleph1In
  have hn : HasInjectionIn V (nodes V) (aleph1In V) := hasInjectionIn_prod_of_bounds hW hc hω hW
    omega_mem (hasInjectionIn_refl hW) (hasInjectionIn_of_subset omega_mem hω)
  have hN := prod_mem (nodes_mem (V := V)) nodes_mem
  exact hasInjectionIn_trans (treePoset V).P_mem finRels_mem hW
    (hasInjectionIn_of_subset (treePoset V).P_mem fun x hx ↦ (mem_treePoset.mp hx).1)
    (b3_hasInjectionIn_finSubsetsIn hN hW hc hω
      (hasInjectionIn_prod_of_bounds hW hc hω nodes_mem nodes_mem hn hn))

/-- Infinitely many levels lie between a level of the submodel and its height. -/
theorem Good.exists_between (h : Good V θ K δ) (he : e < δ) {F : Set (Lev V)} (hF : F.Finite) :
    ∃ x, e < x ∧ x < δ ∧ x ∉ F := by
  by_contra! hno
  have hfin : {x | e ≤ x ∧ x < δ}.Finite := (hF.insert e).subset fun x hx ↦ by
    rcases hx.1.eq_or_lt with h1 | h1
    exacts [.inl h1.symm, .inr (hno x h1 hx.2)]
  obtain ⟨m, ⟨hem, hmδ⟩, hm⟩ := Set.exists_max_image _ id hfin ⟨e, le_rfl, he⟩
  obtain ⟨x, hx⟩ := exists_lev (V := V) ((isLimitOrdinal_aleph1In (M := V)).2.2 _ (lev_mem m))
  have hmx : m < x := lev_mem_lev.mp (hx ▸ ZFSet.mem_insert _ _)
  have hmK := (lev_mem_model h.height).mpr hmδ
  have hxδ : x < δ := (lev_mem_model h.height).mp (hx ▸ elemSubmodel_insert_mem h.model.mem
    h.model.regular h.model.omega h.model.elem.2.2 hmK hmK)
  exact (hm x ⟨hem.trans hmx.le, hxδ⟩).not_gt hmx

/-- The levels in a finite set of the model. -/
theorem exists_levels {a : ZFSet.{u}} (ha : a ∈ finSets V) :
    ∃ F : Finset (Lev V), ∀ x, x ∈ F ↔ lev x ∈ a := by
  have h : {x : Lev V | lev x ∈ a}.Finite :=
    (mem_finSets.mp ha).2.preimage fun _ _ _ _ h ↦ lev_inj.mp h
  exact ⟨h.toFinset, fun x ↦ h.mem_toFinset⟩

/-! ### Named families of finite sequences of nodes -/

local notation "Seqs" => finSeqs ZFSet.omega

variable (V) in
/-- The triples of a countable ordinal, a finite sequence of numbers and a finite set of
ordinals. -/
@[expose] noncomputable def triples : ZFSet.{u} :=
  ZFSet.prod (aleph1In V) (ZFSet.prod Seqs (finSets V))

theorem seq_unique {f i n m : ZFSet.{u}} (hf : f ∈ Seqs) (hn : ZFSet.pair i n ∈ f)
    (hm : ZFSet.pair i m ∈ f) : n = m := by
  obtain ⟨k, -, h⟩ := mem_finSeqs.mp hf
  exact (isFunction_of_isFunc h).2 _ _ _ hn hm

theorem seq_nat {f i n : ZFSet.{u}} (hf : f ∈ Seqs) (hn : ZFSet.pair i n ∈ f) :
    i ∈ ZFSet.omega ∧ n ∈ ZFSet.omega := by
  obtain ⟨k, hk, h⟩ := mem_finSeqs.mp hf
  have := ZFSet.pair_mem_prod.mp (h.1 hn)
  exact ⟨isOrdinal_omega.isTransitive.mem_trans this.1 hk, this.2⟩

/-- **Later members of a family.** Let `D` be a name of a family of triples `(d, (f, a))`, and
`b` a level. For some level `δ` above `b`: if a condition `r` puts `(d, (f, a))` with `δ ≤ d` into
the family, and the nodes `(d, f i)` have predecessors of different kinds at levels up to `b`,
then an extension `s` puts a triple `(d', (f', a'))` with `d' < δ` into the family such that
`(d', f' i)` is a predecessor of `(d, f i)` for all `i`. -/
theorem exists_later (hD : IsFamily (treePoset V) (triples V) D) (b : Lev V) :
    ∃ δ : Lev V, b < δ ∧ ∀ r ∈ (treePoset V).P, ∀ d : Lev V, δ ≤ d → ∀ f a,
      ZFSet.pair r (ZFSet.pair (lev d) (ZFSet.pair f a)) ∈ D →
      (∀ i n : ℕ, ZFSet.pair (zfNat i) (zfNat n) ∈ f → Rel r (d, n) (d, n)) →
      (∀ i j n m : ℕ, ZFSet.pair (zfNat i) (zfNat n) ∈ f → ZFSet.pair (zfNat j) (zfNat m) ∈ f →
        i ≠ j → ∃ e ≤ b, ∃ k l, Rel r (d, n) (e, k) ∧ Rel r (d, m) (e, l) ∧ ¬ (Act k ↔ Act l)) →
      ∃ s, (treePoset V).Le s r ∧ ∃ d' < δ, ∃ f' ∈ Seqs, ∃ a',
        ZFSet.pair s (ZFSet.pair (lev d') (ZFSet.pair f' a')) ∈ D ∧ SameDom f f' ∧
        ∀ i n n' : ℕ, ZFSet.pair (zfNat i) (zfNat n) ∈ f → ZFSet.pair (zfNat i) (zfNat n') ∈ f' →
          Rel s (d, n) (d', n') := by
  have hsV : (Seqs : ZFSet.{u}) ∈ V := finSeqs_mem_of_mem omega_mem
  obtain ⟨θ, K, δ, h, hK⟩ := exists_good (V := V)
    [D, lev b, ZFSet.omega, aleph1In V, Seqs, finSets V, nodes V, triples V,
      ZFSet.prod Seqs (finSets V)] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hD.mem, trans aleph1In_mem (lev_mem b), omega_mem, aleph1In_mem, hsV, finSets_mem,
        nodes_mem, prod_mem aleph1In_mem (prod_mem hsV finSets_mem), prod_mem hsV finSets_mem⟩)
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hK
  obtain ⟨hDK, hbK, hωK, hWK, hSK, hFK, hNK, hTK, hQK⟩ := hK
  have hbδ := (lev_mem_model h.height).mp hbK
  refine ⟨δ, hbδ, fun r₀ hr₀ d hδd f a hrD₀ hfn₀ hfa₀ ↦ ?_⟩
  obtain ⟨r, hrr, hrδ, -⟩ := exists_level_le hr₀ δ
  have hr := hrr.mem_left
  have hrD := hD.down hrD₀ hrr
  have hsub {u v : Lev V × ℕ} (h : Rel r₀ u v) : Rel r u v := (treePoset_le.mp hrr).2.2.sub h
  have ht := isTree hr
  have hT := ZFSet.pair_mem_prod.mp (hD.sub hrD)
  have hfa := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hT.2).2
  have hfK : f ∈ K := h.model.countable_subset hSK isCountableIn_finSeqs_omega hfa.1
  have hne : ∃ a, a ∈ K := ⟨_, h.poset⟩
  have hNc {i n : ℕ} {f} (hf : f ∈ (Seqs : ZFSet.{u})) (hn : ZFSet.pair (zfNat i) (zfNat n) ∈ f)
      {m : ℕ} (hm : ZFSet.pair (zfNat i) (zfNat m) ∈ f) : n = m :=
    zfNat_injective (seq_unique hf hn hm)
  -- the predecessors below `δ` of the nodes of the sequence
  obtain ⟨Z, hZK, hZ⟩ : ∃ Z ∈ K, ∀ (i : ℕ) (v : Lev V × ℕ), ZFSet.pair (zfNat i) (code v) ∈ Z ↔
      ∃ n : ℕ, ZFSet.pair (zfNat i) (zfNat n) ∈ f ∧ Rel r (d, n) v ∧ v.1 < δ := by
    obtain ⟨l, hl, hfl⟩ := mem_finSeqs.mp hfa.1
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
    let g (z : ZFSet.{u} × (Lev V × ℕ)) : ZFSet.{u} := ZFSet.pair z.1 (code z.2)
    let S : Set (ZFSet.{u} × (Lev V × ℕ)) := {z | ∃ i n : ℕ, z.1 = zfNat i ∧
      ZFSet.pair (zfNat i) (zfNat n) ∈ f ∧ Rel r (d, n) z.2 ∧ z.2.1 < δ}
    have hS : S.Finite := by
      refine (((Set.finite_le_nat l).image fun i ↦ zfNat.{u} i).prod (finite_nodes ht)).subset ?_
      rintro ⟨x, v⟩ ⟨i, n, rfl, h1, h2, -⟩
      exact ⟨⟨i, (zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp (hfl.1 h1)).1).le, rfl⟩, ht.right h2⟩
    have hmem (z) (hz : z ∈ g '' S) : z ∈ K := by
      obtain ⟨⟨x, ⟨e, m⟩⟩, ⟨i, n, rfl, -, -, he⟩, rfl⟩ := hz
      have hω {k : ℕ} : zfNat.{u} k ∈ K :=
        h.model.countable_subset hωK isCountableIn_omega (zfNat_mem_omega k)
      simp only [g, code_eq]
      exact h.model.pair hω (h.model.pair ((lev_mem_model h.height).mpr he) hω)
    obtain ⟨Z, -, hZ⟩ := PartitionForcing.finite_mem (V := V) (hS.image g)
      fun z hz ↦ h.model.trans (hmem z hz)
    refine ⟨Z, h.model.finite_mem hDK ((hS.image g).subset fun z hz ↦ (hZ z).mp hz)
      fun z hz ↦ hmem z ((hZ z).mp hz), fun i v ↦ (hZ _).trans ⟨?_, ?_⟩⟩
    · rintro ⟨⟨x, w⟩, ⟨j, n, hj, h1, h2, h3⟩, he⟩
      obtain ⟨hx, hw⟩ := ZFSet.pair_inj.mp he
      obtain rfl := code_inj.mp hw
      obtain rfl := zfNat_injective (hj.symm.trans hx)
      exact ⟨n, h1, h2, h3⟩
    · exact fun ⟨n, h1, h2, h3⟩ ↦ ⟨(zfNat i, v), ⟨i, n, rfl, h1, h2, h3⟩, rfl⟩
  -- reflection
  let Q (s d' : ZFSet.{u}) : Prop := ∃ q ∈ ZFSet.prod Seqs (finSets V), ∃ o ∈ triples V,
    o = ZFSet.pair d' q ∧ ZFSet.pair s o ∈ D ∧ ∃ f' ∈ (Seqs : ZFSet.{u}), ∃ a' ∈ finSets V,
      q = ZFSet.pair f' a' ∧
      (∀ i ∈ ZFSet.omega.{u}, (∃ n ∈ ZFSet.omega.{u}, ZFSet.pair i n ∈ f) →
        ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair i n ∈ f') ∧
      (∀ i ∈ ZFSet.omega.{u}, (∃ n ∈ ZFSet.omega.{u}, ZFSet.pair i n ∈ f') →
        ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair i n ∈ f) ∧
      ∀ i ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair i n ∈ f' →
        ∃ v ∈ nodes V, v = ZFSet.pair d' n ∧ ZFSet.pair v v ∈ s ∧
          ∀ w ∈ nodes V, ZFSet.pair i w ∈ Z → ZFSet.pair v w ∈ s
  obtain ⟨s, hsK, hs, hQs, hsδ, hsr⟩ := h.reflect hr
    (R := fun s ↦ ∃ d' ∈ aleph1In V, Q s d') (by unfold Q; bdef hne) <| by
      refine ⟨lev d, lev_mem d, _, (ZFSet.pair_mem_prod.mp hT.2).2, _, hT.2, rfl, hrD, f, hfa.1, a,
        hfa.2, rfl, fun _ _ h ↦ h, fun _ _ h ↦ h, fun i hi n hn hin ↦ ?_⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨code (d, n), code_mem _, code_eq, hsub (hfn₀ i n hin), fun w hw hiw ↦ ?_⟩
      obtain ⟨w, rfl⟩ := exists_code hw
      obtain ⟨m, hm, h1, -⟩ := (hZ i w).mp hiw
      obtain rfl := hNc hfa.1 hin hm
      exact h1
  obtain ⟨d', hdK, hd', hQ⟩ := h.exists_mem hWK (by unfold Q; bdef hne) hQs
  obtain ⟨d', rfl⟩ := exists_lev hd'
  have hdδ := (lev_mem_model h.height).mp hdK
  obtain ⟨_, hq, _, ho, rfl, hsD, f', hf', a', ha', rfl, hf1, hf2, hsf⟩ := hQ
  have hdom : SameDom f f' := fun i hi ↦ ⟨hf1 i hi, hf2 i hi⟩
  have hsn (i n : ℕ) (hin : ZFSet.pair (zfNat i) (zfNat n) ∈ f') :
      Rel s (d', n) (d', n) ∧ ∀ w, ZFSet.pair (zfNat i) (code w) ∈ Z → Rel s (d', n) w := by
    obtain ⟨v, -, rfl, h1, h2⟩ := hsf _ (zfNat_mem_omega i) _ (zfNat_mem_omega n) hin
    rw [← code_eq] at h1 h2
    exact ⟨h1, fun w hw ↦ h2 _ (code_mem w) hw⟩
  -- the nodes at `δ`
  have hν (i : {i : ℕ // ∃ n : ℕ, ZFSet.pair (zfNat i) (zfNat n) ∈ f}) :
      ∃ k, Rel r (d, i.property.choose) (δ, k) := by
    have h1 := hsub (hfn₀ i _ i.property.choose_spec)
    rcases hδd.eq_or_lt with h2 | h2
    · exact ⟨i.property.choose, by rw [h2]; exact h1⟩
    · obtain ⟨n, hn⟩ := hrδ
      exact ht.total h1 hn h2
  choose ν hν using hν
  have hw (i : {i : ℕ // ∃ n : ℕ, ZFSet.pair (zfNat i) (zfNat n) ∈ f}) :
      ∃ k : ℕ, ZFSet.pair (zfNat i) (zfNat k) ∈ f' := by
    obtain ⟨n, hn⟩ := i.property
    obtain ⟨k, hk, h1⟩ := hf1 _ (zfNat_mem_omega i) ⟨_, zfNat_mem_omega n, hn⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, h1⟩
  choose w hw using hw
  have hlow (i) {v : Lev V × ℕ} (hv : Rel r (δ, ν i) v) (hvδ : v.1 < δ) : Rel s (d', w i) v :=
    (hsn i _ (hw i)).2 v ((hZ i v).mpr ⟨_, i.property.choose_spec, ht.trans (hν i) hv, hvδ⟩)
  obtain ⟨q, hq, hqr, hqs, hqw, -⟩ := ht.exists_common (isTree hs) hrδ hsr hsδ
    ⟨bot V, h.bot_lt, isLevel_bot hr⟩ (ν := ν) (w := fun i ↦ (d', w i))
    (fun i ↦ ht.right (hν i)) (fun i ↦ ⟨(hsn i _ (hw i)).1, fun v hv hvδ ↦ hlow i hv hvδ⟩)
    fun i j hij ↦ by
      by_cases h1 : i = j
      · rw [h1]
      obtain ⟨e, heb, k, l, hk, hl, hkl⟩ := hfa₀ i j _ _ i.property.choose_spec
        j.property.choose_spec fun h2 ↦ h1 (Subtype.ext h2)
      have heδ : e < δ := heb.trans_lt hbδ
      have h2 (i) {n k} (hn : Rel r (d, n) (δ, ν i)) (hk : Rel r (d, n) (e, k)) :
          Rel r (δ, ν i) (e, k) := by
        obtain ⟨m, hm⟩ := ht.total (ht.right hn) (ht.right hk) heδ
        exact ht.uniq (ht.trans hn hm) hk ▸ hm
      have h3 := ht.twin hij (h2 i (hν i) (hsub hk)) heδ
      exact (hkl (by rw [ht.uniq h3 (h2 j (hν j) (hsub hl))])).elim
  obtain ⟨z, hzr, rfl⟩ := exists_le hr hq hqr
  have hzs : (treePoset V).Le z s := treePoset_le.mpr ⟨hzr.mem_left, hs, hqs⟩
  refine ⟨z, hzr.trans hrr, d', hdδ, f', hf', a', hD.down hsD hzs, hdom, fun i n n' hn hn' ↦ ?_⟩
  have h1 := hq.trans (hqr.sub (hν ⟨i, n, hn⟩)) (hqw ⟨i, n, hn⟩)
  rwa [hNc hfa.1 (Exists.choose_spec (⟨n, hn⟩ : ∃ n : ℕ, ZFSet.pair (zfNat i) (zfNat n) ∈ f)) hn,
    hNc hf' (hw ⟨i, n, hn⟩) hn'] at h1

/-! ### Named functions -/

/-- **Fitting values.** Let `D` be a name of a relation between natural numbers, and let `p` force
that its domain is `ω`. There is a level `δ` above `e` such that for each `r` below `p` and each
level `d` from `δ` on, an extension `s` of `r` forces that some `(k, m)` belongs to the relation,
where all active nodes of `s` at `d` have predecessors with numbers less than `k` at `e`, and where
finitely many levels depending on `m` are levels of `s`. -/
theorem exists_fitting (hD : IsFamily (treePoset V) (ZFSet.prod ZFSet.omega ZFSet.omega) D)
    {p : ZFSet.{u}} (hp : ∀ r, (treePoset V).Le r p → ∀ k : ℕ, ∃ s, (treePoset V).Le s r ∧
      ∃ m : ℕ, ZFSet.pair s (ZFSet.pair (zfNat k) (zfNat m)) ∈ D) (e : Lev V) :
    ∃ δ : Lev V, e < δ ∧ ∀ r, (treePoset V).Le r p → ∀ d, δ ≤ d → ∀ F : ℕ → Finset (Lev V),
      ∃ s, (treePoset V).Le s r ∧ ∃ k m : ℕ, ZFSet.pair s (ZFSet.pair (zfNat k) (zfNat m)) ∈ D ∧
        IsLevel (Rel s) d ∧ (∀ x ∈ F m, IsLevel (Rel s) x) ∧
          ∀ n, Rel s (d, n) (d, n) → ∃ j < k, Rel s (d, n) (e, j) := by
  obtain ⟨θ, K, δ, h, hK⟩ := exists_good (V := V) [D, lev e, ZFSet.omega] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨hD.mem, trans aleph1In_mem (lev_mem e), omega_mem⟩)
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hK
  obtain ⟨hDK, heK, hωK⟩ := hK
  have heδ := (lev_mem_model h.height).mp heK
  refine ⟨δ, heδ, fun r₀ hr₀ d hδd F ↦ ?_⟩
  obtain ⟨r, hrr, hrl, -⟩ := exists_levels_le hr₀.mem_left {δ, d, e}
  have hr := hrr.mem_left
  have ht := isTree hr
  obtain ⟨N, hN⟩ := exists_bound ht
  obtain ⟨r', hr', m₀, hm₀⟩ := hp r (hrr.trans hr₀) N
  have hne : ∃ a, a ∈ K := ⟨_, h.poset⟩
  have hNK : zfNat.{u} N ∈ K :=
    h.model.countable_subset hωK isCountableIn_omega (zfNat_mem_omega N)
  have hrδ : IsLevel (Rel (V := V) r) δ := hrl δ (by simp)
  have hle := h.order
  -- the part of `r` below `δ`
  obtain ⟨y, hry, hy⟩ := exists_part hr h.bot_lt
  have hyP := (treePoset_le.mp hry).2.1
  have hyK : y ∈ K := mem_model h.model h.height h.poset (mem_treePoset.mp hyP).1 fun {u v} huv ↦ by
    have ht := isTree hyP
    have h1 := ht.left huv
    have h2 := ht.right huv
    rw [hy] at h1 h2
    exact ⟨h1.2, h2.2⟩
  obtain ⟨s, hsK, hs, ⟨m, hm, hsm⟩, hsy⟩ := h.exists_mem h.poset
    (R := fun s ↦ (∃ m ∈ ZFSet.omega.{u}, ZFSet.pair s (ZFSet.pair (zfNat N) m) ∈ D) ∧
      ZFSet.pair s y ∈ (treePoset V).le) (by bdef hne)
    ⟨r', hr'.mem_left, ⟨_, zfNat_mem_omega m₀, hm₀⟩, hr'.trans hry⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have hsr := (treePoset_le.mp hsy).2.2
  rw [hy] at hsr
  obtain ⟨q, hq, hqr, hqs, -, hqn⟩ := ht.exists_common (isTree hs) hrδ hsr
    (fun d hd ↦ level_lt h.model h.height hsK (mem_treePoset.mp hs).1 hd)
    ⟨bot V, h.bot_lt, isLevel_bot hr⟩ (ι := Empty) (ν := Empty.elim) (w := Empty.elim)
    (fun i ↦ i.elim) (fun i ↦ i.elim) fun i ↦ i.elim
  obtain ⟨z, hzr, rfl⟩ := exists_le hr hq hqr
  have hzs : (treePoset V).Le z s := treePoset_le.mpr ⟨hzr.mem_left, hs, hqs⟩
  obtain ⟨x, hxz, hxF, hxn⟩ := exists_levels_le hzr.mem_left (F m)
  have hzd : IsLevel (Rel (V := V) z) d := (hrl d (by simp)).mono hqr.sub
  have hxz' := (treePoset_le.mp hxz).2.2
  refine ⟨x, (hxz.trans hzr).trans hrr, N, m, hD.down hsm (hxz.trans hzs), hzd.mono hxz'.sub, hxF,
    fun n hn ↦ ?_⟩
  have h1 := hqn (d, n) hδd (hxn (d, n) hzd hn)
  obtain ⟨a, ha⟩ : IsLevel (Rel (V := V) r) e := hrl e (by simp)
  obtain ⟨j, hj⟩ := ht.total h1 ha (heδ.trans_le hδd)
  exact ⟨j, hN _ _ (ht.right hj), hxz'.sub (hqr.sub hj)⟩

end TopologyByExample.Forcing.GenericLSpace
