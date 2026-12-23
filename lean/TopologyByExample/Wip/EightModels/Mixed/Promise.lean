/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Targets
import all TopologyByExample.Forcing.TreeIteration.SouslinPreserve

/-!
# Conditional promises

A conditional promise is a set `Z` of triples `(v, β, s)`, where `v` is a condition of the poset
`Q` and `s` is a finite set of nodes of targets of height `β`. The condition `u` puts `s` into the
promise at `β` if `(v, β, s) ∈ Z` for some `v ≥ u`. We ask that `u` then has, for every larger
countable height `γ`, an extension which puts some refinement of `s` into the promise at `γ`. So a
conditional promise is a name for a promise, or for the empty set.

If a promise belongs to a countable elementary submodel of height `δ`, and `u` puts `s` into it,
then for every finite set `E` of nodes some extension of `u` puts into it at `δ` a refinement of
`s` which misses `E`. For, the pairs of a node of a target and a condition which avoid the promise
are dense, and the product of the target and `Q` is ccc.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit TreePoset

/-- The condition `u` puts the set `s` into the promise `Z` at the height `β`. Here `L` is the
order of the poset. -/
def On (L Z u β s : ZFSet.{u}) : Prop :=
  ∃ v w, ZFSet.pair v w ∈ Z ∧ ZFSet.pair u v ∈ L ∧ w = ZFSet.pair β s

/-- The condition `u` puts some set into the promise `Z`. -/
def Act (L Z u : ZFSet.{u}) : Prop := ∃ v w, ZFSet.pair v w ∈ Z ∧ ZFSet.pair u v ∈ L

/-- The set `Z` is a conditional promise. The parameters are the set `P` of conditions, their
order `L`, the first uncountable ordinal `W` and the set `f` of finite sets of nodes. -/
def IsProm (P L W f Z : ZFSet.{u}) : Prop :=
  ∀ u ∈ P, ∀ β ∈ W, ∀ s ∈ f, On L Z u β s → (∀ c ∈ s, Lev c β) ∧
    ∀ γ ∈ W, β ⊆ γ → ∃ v ∈ P, ZFSet.pair v u ∈ L ∧ ∃ t ∈ f, On L Z v γ t ∧ Above t s

section Bounded

/-- The relation `On` is bounded. -/
theorem pureDelta0_on (L Z u β s : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ On (ρ L) (ρ Z) (ρ u) (ρ β) (ρ s)) :=
  (PureDelta0.bex_pair_mem Z ((PureDelta0.pair_mem (u + 2) 1 (L + 2)).and
    (PureDelta0.isPair (β + 2) (s + 2) 0))).of_iff fun _ ↦ Iff.rfl

/-- The relation `Act` is bounded. -/
theorem pureDelta0_act (L Z u : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Act (ρ L) (ρ Z) (ρ u)) :=
  (PureDelta0.bex_pair_mem Z (PureDelta0.pair_mem (u + 2) 1 (L + 2))).of_iff fun _ ↦ Iff.rfl

/-- Being a conditional promise is bounded. -/
theorem pureDelta0_isProm (P L W f Z : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsProm (ρ P) (ρ L) (ρ W) (ρ f) (ρ Z)) :=
  (PureDelta0.ball P (.ball (W + 1) (.ball (f + 2) ((pureDelta0_on (L + 3) (Z + 3) 2 1 0).imp
    ((PureDelta0.ball 0 (pureDelta0_lev 0 2)).and (.ball (W + 3) ((PureDelta0.subset 2 0).imp
      (.bex (P + 4) ((PureDelta0.pair_mem 0 4 (L + 5)).and (.bex (f + 5)
        ((pureDelta0_on (L + 6) (Z + 6) 1 2 0).and (pureDelta0_above 0 3)))))))))))).of_iff
          fun _ ↦ Iff.rfl

end Bounded

variable (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)

/-- The set of triples of a condition, a countable ordinal and a finite set of nodes. -/
def triples : ZFSet.{u} := ZFSet.prod Q.P (ZFSet.prod (aleph1In V) (tfins V Q))

/-- The set of conditional promises. -/
def proms : ZFSet.{u} :=
  ZFSet.sep (IsProm Q.P Q.le (aleph1In V) (tfins V Q)) (powersetIn V (triples V Q))

/-- The submodel `K` contains the parameters of the construction. -/
structure Has (K : ZFSet.{u}) : Prop where
  carrier : Q.P ∈ K
  le : Q.le ∈ K
  one : Q.one ∈ K
  fins : tfins V Q ∈ K

variable {V Q}
variable {T S x y c d e s t u v a p q r w α β γ δ D E X Z θ K : ZFSet.{u}}

/-- The set of triples is in the model. -/
theorem triples_mem : triples V Q ∈ V := prod_mem Q.P_mem (prod_mem aleph1In_mem tfins_mem)

/-- The set of triples is in the submodel. -/
theorem Has.triples (h : Has V Q K) (hK : Model V θ K) : triples V Q ∈ K :=
  model_prod_mem hK h.carrier (model_prod_mem hK (hK.aleph1 h.carrier) h.fins)

/-- The defining property of the conditional promises. -/
theorem mem_proms : Z ∈ proms V Q ↔ Z ∈ V ∧ Z ⊆ triples V Q ∧
    IsProm Q.P Q.le (aleph1In V) (tfins V Q) Z := by
  rw [proms, ZFSet.mem_sep, mem_powersetIn triples_mem, and_assoc]

/-- The set of conditional promises is in the model. -/
theorem proms_mem : proms V Q ∈ V :=
  sep_mem_of_definable (((pureDelta0_isProm 1 2 3 4 0).toDefinable1 (M := V)
    [Q.P, Q.le, aleph1In V, tfins V Q] (by
      simp [Q.P_mem, Q.le_mem, aleph1In_mem, tfins_mem])).of_iff fun _ _ ↦ Iff.rfl)
        (powersetIn_mem triples_mem)

/-- An element of a promise puts its set into it. -/
theorem on_of_mem (h : ZFSet.pair v (ZFSet.pair β s) ∈ Z) (hu : Q.Le u v) : On Q.le Z u β s :=
  ⟨v, _, h, hu, rfl⟩

/-- The components of a member of a promise. -/
theorem mem_of_on (hZ : Z ⊆ triples V Q) (h : On Q.le Z u β s) :
    β ∈ aleph1In V ∧ s ∈ tfins V Q := by
  obtain ⟨v, _, h, -, rfl⟩ := h
  exact ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hZ h)).2

/-- Stronger conditions put more into a promise. -/
theorem On.mono (h : On Q.le Z u β s) (hv : Q.Le v u) : On Q.le Z v β s := by
  obtain ⟨p, w, h, hu, he⟩ := h
  exact ⟨p, w, h, Q.le_trans hv hu, he⟩

/-- Activity passes to stronger conditions. -/
theorem Act.mono (h : Act Q.le Z u) (hv : Q.Le v u) : Act Q.le Z v := by
  obtain ⟨p, w, h, hu⟩ := h
  exact ⟨p, w, h, Q.le_trans hv hu⟩

/-- A condition which puts a set into a promise is active. -/
theorem On.act (h : On Q.le Z u β s) : Act Q.le Z u := by
  obtain ⟨p, w, h, hu, -⟩ := h
  exact ⟨p, w, h, hu⟩

/-- An active condition puts some set into the promise. -/
theorem Act.exists_on (hZ : Z ⊆ triples V Q) (h : Act Q.le Z u) :
    ∃ β ∈ aleph1In V, ∃ s ∈ tfins V Q, On Q.le Z u β s := by
  obtain ⟨v, w, h, hu⟩ := h
  obtain ⟨β, hβ, s, hs, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hZ h)).2
  exact ⟨β, hβ, s, hs, v, _, h, hu, rfl⟩

/-- The two parts of the definition of a conditional promise. -/
theorem prom_spec (hZ : Z ∈ proms V Q) (h : On Q.le Z u β s) : (∀ c ∈ s, Lev c β) ∧
    ∀ γ ∈ aleph1In V, β ⊆ γ → ∃ v, Q.Le v u ∧ ∃ t ∈ tfins V Q, On Q.le Z v γ t ∧ Above t s := by
  obtain ⟨-, hs, hp⟩ := mem_proms.mp hZ
  obtain ⟨hβ, hsf⟩ := mem_of_on hs h
  have hu : u ∈ Q.P := by
    obtain ⟨_, _, -, h, -⟩ := h
    exact ForcingPoset.Le.mem_left h
  obtain ⟨h₁, h₂⟩ := hp u hu β hβ s hsf h
  refine ⟨h₁, fun γ hγ hs ↦ ?_⟩
  obtain ⟨v, -, h⟩ := h₂ γ hγ hs
  exact ⟨v, h⟩

/-- Finite sets of nodes of the submodel have their elements in the submodel. -/
theorem tfins_sub (hK : Model V θ K) (hs : s ∈ tfins V Q) (hsK : s ∈ K) : s ⊆ K :=
  fins_subset hK hsK (tfins_subset hs)

/-- The pairs of a node `y` of `T` and a condition `u` such that `u` puts into `Z`, at a height at
most that of `y`, a refinement of `t` without a node below `y`. -/
def Off (L W f Z T t y u : ZFSet.{u}) : Prop :=
  ∃ β ∈ W, ∃ s ∈ f, On L Z u β s ∧ (∀ x ∈ β, x ∈ dom y) ∧ Above s t ∧
    ∀ c ∈ s, ¬ ∃ S x, c = ZFSet.pair S x ∧ S = T ∧ x ⊆ y

/-- The relation `Off` is bounded. -/
theorem pureDelta0_off (L W f Z T t y u : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Off (ρ L) (ρ W) (ρ f) (ρ Z) (ρ T) (ρ t) (ρ y) (ρ u)) :=
  (PureDelta0.bex W (.bex (f + 1) ((pureDelta0_on (L + 2) (Z + 2) (u + 2) 1 0).and
    ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 (y + 3))).and ((pureDelta0_above 0 (t + 2)).and
      (.ball 0 (PureDelta0.bex_pair 0 ((PureDelta0.eq 1 (T + 5)).and
        (PureDelta0.subset 0 (y + 5)))).not)))))).of_iff fun _ ↦ Iff.rfl

/-- One step of the refinement: the set can be moved off one node of height `δ`. -/
theorem exists_off (hK : Model V θ K) (hH : Has V Q K) (hZ : Z ∈ proms V Q) (hZK : Z ∈ K)
    (hβK : β ∈ K) (htK : t ∈ K) (h : On Q.le Z u β t) (hT : T ∈ targets V Q) (hTK : T ∈ K)
    (hx : x ∈ T) (hxδ : dom x = Model.height V K) : ∃ v, Q.Le v u ∧ ∃ γ ∈ K, ∃ s ∈ K,
      On Q.le Z v γ s ∧ Above s t ∧ ∀ c ∈ s, ¬ NodeLe c (ZFSet.pair T x) := by
  have hZs := (mem_proms.mp hZ).2.1
  obtain ⟨hβ, htf⟩ := mem_of_on hZs h
  have huP : u ∈ Q.P := by
    obtain ⟨_, _, -, h, -⟩ := h
    exact ForcingPoset.Le.mem_left h
  have hTt := target_tree hT
  obtain ⟨hTV, hTS⟩ := mem_trees.mp hTt
  have h1K := hK.aleph1 hβK
  let R (y w : ZFSet.{u}) := Off Q.le (aleph1In V) (tfins V Q) Z T t y w ∨
    ∀ v ∈ Q.P, ZFSet.pair v w ∈ Q.le → ¬ On Q.le Z v β t
  let D := ZFSet.sep (fun z ↦ ∃ y w, z = ZFSet.pair y w ∧ R y w) (ZFSet.prod T Q.P)
  have hD : D ∈ K := by
    refine hK.sep (model_prod_mem hK hTK hH.carrier) (R := fun ρ ↦ ∃ y w, ρ 0 = ZFSet.pair y w ∧
      (Off (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) y w ∨
        ∀ v ∈ ρ 7, ZFSet.pair v w ∈ ρ 1 → ¬ On (ρ 1) (ρ 4) v (ρ 8) (ρ 6)))
      (.bex_pair 0 ((pureDelta0_off 3 4 5 6 7 8 1 0).or (.ball 9 ((PureDelta0.pair_mem 0 1 4).imp
        (pureDelta0_on 4 7 0 11 9).not))))
      [Q.le, aleph1In V, tfins V Q, Z, T, t, Q.P, β] ?_ fun _ _ ↦ Iff.rfl
    simp [hH.le, h1K, hH.fins, hZK, hTK, htK, hH.carrier, hβK]
  have hDm {y w} : ZFSet.pair y w ∈ D ↔ (y ∈ T ∧ w ∈ Q.P) ∧ R y w := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨y, w, rfl, h⟩⟩
    rintro ⟨_, _, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have hdense : ∀ y ∈ T, ∀ w ∈ Q.P, ∃ y' w', ZFSet.pair y' w' ∈ D ∧ y ⊆ y' ∧ Q.Le w' w := by
    intro y hy w hw
    by_cases hon : ∃ v ∈ Q.P, ZFSet.pair v w ∈ Q.le ∧ On Q.le Z v β t
    swap
    · push Not at hon
      exact ⟨y, w, hDm.mpr ⟨⟨hy, hw⟩, .inr hon⟩, fun _ h ↦ h, Q.le_refl w hw⟩
    obtain ⟨v, hv, hvw, hon⟩ := hon
    obtain ⟨γ, hγ, hβγ, -, hinf⟩ := exists_infinite_level hTt hy hβ
    obtain ⟨v', hv', s, hs, hon', hst⟩ := (prom_spec hZ hon).2 γ hγ hβγ
    obtain ⟨y', ⟨hy', hyd, hyy⟩, hys⟩ : ∃ y', (y' ∈ T ∧ dom y' = γ ∧ y ⊆ y') ∧
        ZFSet.pair T y' ∉ s := by
      by_contra hn
      push Not at hn
      exact hinf (((mem_tfins.mp hs).2.preimage (f := fun y ↦ ZFSet.pair T y) fun _ _ _ _ h ↦
        (ZFSet.pair_inj.mp h).2).subset fun y hy ↦ hn y hy)
    refine ⟨y', v', hDm.mpr ⟨⟨hy', hv'.mem_left⟩, .inl ⟨γ, hγ, s, hs, hon', fun a ha ↦
      hyd.symm ▸ ha, hst, ?_⟩⟩, hyy, Q.le_trans hv' hvw⟩
    rintro c hc ⟨S, z, rfl, rfl, hz⟩
    refine hys ?_
    rwa [← eq_of_dom (tree_isFunction hTS hy') hz (fun _ h ↦ h)
      ((lev_pair.mp ((prom_spec hZ hon').1 _ hc)).trans hyd.symm)]
  obtain ⟨y, w, hyD, hyK, hwK, hcomp, v, hvu, hvw⟩ := exists_meet hK hT hTK hH.carrier hH.le hD
    ZFSet.sep_subset hdense hx huP
  obtain ⟨⟨hy, hw⟩, hR⟩ := hDm.mp hyD
  have hyx : y ⊆ x := by
    refine hcomp.elim (fun hxy ↦ ?_) id
    have h₁ := mem_height (model_dom_mem hK hyK) (hTS.isOrdinal_dom hy)
    rw [← hxδ] at h₁
    obtain ⟨b, hb⟩ := mem_dom.mp h₁
    exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨b, hxy hb⟩)).elim
  rcases hR with hoff | hno
  swap
  · exact (hno v hvw.mem_left hvw (h.mono hvu)).elim
  obtain ⟨γ, hγK, hγ, s, hs, hon, hγy, hst, hsy⟩ := hK.witness h1K (P := fun γ ↦ ∃ s ∈ tfins V Q,
      On Q.le Z w γ s ∧ (∀ x ∈ γ, x ∈ dom y) ∧ Above s t ∧
        ∀ c ∈ s, ¬ ∃ S x, c = ZFSet.pair S x ∧ S = T ∧ x ⊆ y)
    (R := fun ρ ↦ ∃ s ∈ ρ 1, On (ρ 2) (ρ 3) (ρ 4) (ρ 0) s ∧ (∀ x ∈ ρ 0, x ∈ dom (ρ 5)) ∧
      Above s (ρ 6) ∧ ∀ c ∈ s, ¬ ∃ S x, c = ZFSet.pair S x ∧ S = ρ 7 ∧ x ⊆ ρ 5)
    (.bex 1 ((pureDelta0_on 3 4 5 1 0).and ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 7)).and
      ((pureDelta0_above 0 7).and (.ball 0 (PureDelta0.bex_pair 0 ((PureDelta0.eq 1 11).and
        (PureDelta0.subset 0 9))).not)))))
    [tfins V Q, Q.le, Z, w, y, t, T] (by simp [hH.fins, hH.le, hZK, hwK, hyK, htK, hTK])
    (fun _ _ ↦ Iff.rfl) hoff
  obtain ⟨s, hsK, -, hon, hst, hsy⟩ := hK.witness hH.fins (P := fun s ↦ On Q.le Z w γ s ∧
      Above s t ∧ ∀ c ∈ s, ¬ ∃ S x, c = ZFSet.pair S x ∧ S = T ∧ x ⊆ y)
    (R := fun ρ ↦ On (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 0) ∧ Above (ρ 0) (ρ 5) ∧
      ∀ c ∈ ρ 0, ¬ ∃ S x, c = ZFSet.pair S x ∧ S = ρ 6 ∧ x ⊆ ρ 7)
    ((pureDelta0_on 1 2 3 4 0).and ((pureDelta0_above 0 5).and (.ball 0 (PureDelta0.bex_pair 0
      ((PureDelta0.eq 1 9).and (PureDelta0.subset 0 10))).not)))
    [Q.le, Z, w, γ, t, T, y] (by simp [hH.le, hZK, hwK, hγK, htK, hTK, hyK])
    (fun _ _ ↦ Iff.rfl) ⟨s, hs, hon, hst, hsy⟩
  refine ⟨v, hvu, γ, hγK, s, hsK, hon.mono hvw, hst, fun c hc hcx ↦ ?_⟩
  obtain ⟨S, z, rfl, _, _, h', rfl, hzx⟩ := hcx
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  refine hsy _ hc ⟨_, z, rfl, rfl, subset_of_dom (tree_isFunction hTS hx) hzx hyx ?_⟩
  exact fun a ha ↦ hγy a (lev_pair.mp ((prom_spec hZ hon).1 _ hc) ▸ ha)

/-- **Room at the height of a submodel.** If `u` puts a set `t` of the submodel into a promise of
the submodel, then for every finite set `E` of nodes some extension of `u` puts a refinement of
`t` which misses `E` into the promise at the height of the submodel. -/
theorem exists_refine (hK : Model V θ K) (hH : Has V Q K) (hZ : Z ∈ proms V Q) (hZK : Z ∈ K)
    (hβK : β ∈ K) (htK : t ∈ K) (h : On Q.le Z u β t) (hE : E ⊆ tnodes V Q)
    (hEf : Set.Finite {x | x ∈ E}) : ∃ v, Q.Le v u ∧ ∃ s ∈ tfins V Q,
      On Q.le Z v (Model.height V K) s ∧ Above s t ∧ ∀ c ∈ s, c ∉ E := by
  have hZs := (mem_proms.mp hZ).2.1
  have ho := isOrdinal_aleph1In.mem hK.height_mem
  set δ := Model.height V K with hδ
  have hnode {c : ZFSet.{u}} (s : ZFSet.{u}) (hs : s ∈ tfins V Q) (hc : c ∈ s) : NodeLe c c := by
    obtain ⟨T, -, x, -, rfl⟩ := mem_nodes.mp ((mem_fins.mp (tfins_subset hs)).1 hc)
    exact nodeLe_pair.mpr ⟨rfl, fun _ h ↦ h⟩
  have key (A : Set ZFSet.{u}) (hA : A.Finite) (hAE : A ⊆ {e | e ∈ E ∧ Lev e δ}) :
      ∃ v, Q.Le v u ∧ ∃ γ ∈ K, ∃ s ∈ K, On Q.le Z v γ s ∧ Above s t ∧
        ∀ e ∈ A, ∀ c ∈ s, ¬ NodeLe c e := by
    induction A, hA using Set.Finite.induction_on with
    | empty =>
      have hu : u ∈ Q.P := by
        obtain ⟨_, _, -, h, -⟩ := h
        exact ForcingPoset.Le.mem_left h
      exact ⟨u, .refl hu, β, hβK, t, htK, h, fun d hd ↦ ⟨d, hd, hnode t (mem_of_on hZs h).2 hd⟩,
        fun e he ↦ he.elim⟩
    | @insert e A _ _ ih =>
      obtain ⟨v, hv, γ, hγK, s, hsK, hon, hst, ha⟩ := ih fun x hx ↦
        hAE (Set.mem_insert_of_mem _ hx)
      obtain ⟨heE, hel⟩ := hAE (Set.mem_insert e A)
      by_cases hno : ∀ c ∈ s, ¬ NodeLe c e
      · refine ⟨v, hv, γ, hγK, s, hsK, hon, hst, fun x hx ↦ ?_⟩
        rcases Set.mem_insert_iff.mp hx with rfl | hx
        exacts [hno, ha x hx]
      push Not at hno
      obtain ⟨c, hcs, hce⟩ := hno
      obtain ⟨T, x₀, rfl, _, x, rfl, rfl, -⟩ := hce
      have hTK := (hK.unpair (tfins_sub hK (mem_of_on hZs hon).2 hsK hcs)).1
      obtain ⟨hT, hx⟩ := pair_mem_tnodes.mp (hE heE)
      obtain ⟨w, hw, η, hηK, r, hrK, hon', hrs, hr⟩ := exists_off hK hH hZ hZK hγK hsK hon hT hTK
        hx (lev_pair.mp hel)
      refine ⟨w, Q.le_trans hw hv, η, hηK, r, hrK, hon', hrs.trans hst, fun e he c hc hce ↦ ?_⟩
      rcases Set.mem_insert_iff.mp he with rfl | he
      · exact hr c hc hce
      · obtain ⟨b, hb, hbc⟩ := hrs c hc
        exact ha e he b hb (hbc.trans hce)
  obtain ⟨v, hv, γ, hγK, s, hsK, hon, hst, ha⟩ := key {e | e ∈ E ∧ Lev e δ}
    (hEf.subset fun _ h ↦ h.1) subset_rfl
  obtain ⟨w, hw, r, hr, hon', hrs⟩ := (prom_spec hZ hon).2 δ hK.height_mem
    (ho.isTransitive _ (mem_height hγK (mem_of_on hZs hon).1))
  refine ⟨w, Q.le_trans hw hv, r, hr, hon', hrs.trans hst, fun c hc hcE ↦ ?_⟩
  obtain ⟨b, hb, hbc⟩ := hrs c hc
  exact ha c ⟨hcE, (prom_spec hZ hon').1 c hc⟩ b hb hbc

/-- An active condition has an extension which puts a set of the submodel into the promise. -/
theorem exists_on_mem (hQ : HasCCC V Q) (hK : Model V θ K) (hH : Has V Q K) (hZ : Z ∈ proms V Q)
    (hZK : Z ∈ K) (h : Act Q.le Z u) :
    ∃ v, Q.Le v u ∧ ∃ β ∈ K, ∃ s ∈ K, On Q.le Z v β s := by
  have hZs := (mem_proms.mp hZ).2.1
  have h1K := hK.aleph1 hZK
  have hu : u ∈ Q.P := by
    obtain ⟨_, _, -, h⟩ := h
    exact ForcingPoset.Le.mem_left h
  let D := ZFSet.sep (fun w ↦ Act Q.le Z w ∨ ∀ v ∈ Q.P, ZFSet.pair v w ∈ Q.le → ¬ Act Q.le Z v) Q.P
  have hD : D ∈ K := hK.sep hH.carrier ((pureDelta0_act 1 2 0).or (.ball 3
    ((PureDelta0.pair_mem 0 1 2).imp (pureDelta0_act 2 3 0).not))) [Q.le, Z, Q.P]
    (by simp [hH.le, hZK, hH.carrier]) fun _ _ ↦ Iff.rfl
  obtain ⟨w, hwD, hwK, v, hvu, hvw⟩ := exists_meet_poset hQ hK hH.carrier hH.le hD ZFSet.sep_subset
    (fun p hp ↦ by
      by_cases hex : ∃ v ∈ Q.P, ZFSet.pair v p ∈ Q.le ∧ Act Q.le Z v
      · obtain ⟨v, hv, hvp, ha⟩ := hex
        exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl ha⟩, hvp⟩
      · push Not at hex
        exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr hex⟩, .refl hp⟩) hu
  rcases (ZFSet.mem_sep.mp hwD).2 with ha | hno
  swap
  · exact (hno v hvw.mem_left hvw (h.mono hvu)).elim
  obtain ⟨β, hβK, -, s, hs, hon⟩ := hK.witness h1K (P := fun β ↦ ∃ s ∈ tfins V Q,
      On Q.le Z w β s) (R := fun ρ ↦ ∃ s ∈ ρ 1, On (ρ 2) (ρ 3) (ρ 4) (ρ 0) s)
    (.bex 1 (pureDelta0_on 3 4 5 1 0)) [tfins V Q, Q.le, Z, w]
    (by simp [hH.fins, hH.le, hZK, hwK]) (fun _ _ ↦ Iff.rfl) (ha.exists_on hZs)
  obtain ⟨s, hsK, -, hon⟩ := hK.witness hH.fins (P := fun s ↦ On Q.le Z w β s)
    (pureDelta0_on 1 2 3 4 0) [Q.le, Z, w, β] (by simp [hH.le, hZK, hwK, hβK])
    (fun _ _ ↦ Iff.rfl) ⟨s, hs, hon⟩
  exact ⟨v, hvu, β, hβK, s, hsK, hon.mono hvw⟩

/-- There is a countable elementary submodel containing the parameters and a given list. -/
theorem exists_model_has (Q : ForcingPoset V) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ V) :
    ∃ θ K, Model V θ K ∧ Has V Q K ∧ ∀ x ∈ l, x ∈ K := by
  obtain ⟨θ, K, hK, h⟩ := exists_model_list (V := V) (Q.P :: Q.le :: Q.one :: tfins V Q :: l)
    (by simpa [Q.P_mem, Q.le_mem, Q.one_mem, tfins_mem] using hl)
  simp only [List.mem_cons, forall_eq_or_imp] at h
  exact ⟨θ, K, hK, ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩, h.2.2.2.2⟩

/-- **Room at one height.** At some countable height every condition active for the promise can
be extended so as to put into it a set which misses a given finite set of nodes. -/
theorem exists_spread (hQ : HasCCC V Q) (hZ : Z ∈ proms V Q) :
    ∃ α ∈ aleph1In V, ∀ E ∈ tfins V Q, ∀ u ∈ Q.P, Act Q.le Z u → ∃ v ∈ Q.P,
      ZFSet.pair v u ∈ Q.le ∧ ∃ s ∈ tfins V Q, On Q.le Z v α s ∧ ∀ c ∈ s, c ∉ E := by
  obtain ⟨θ, K, hK, hH, hl⟩ := exists_model_has Q [Z] (by simp [(mem_proms.mp hZ).1])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq] at hl
  refine ⟨_, hK.height_mem, fun E hE u _ ha ↦ ?_⟩
  obtain ⟨hEn, hEf⟩ := mem_tfins.mp hE
  obtain ⟨v, hv, β, hβ, t, ht, hon⟩ := exists_on_mem hQ hK hH hZ hl ha
  obtain ⟨w, hw, s, hs, hon', -, hsE⟩ := exists_refine hK hH hZ hl hβ ht hon hEn hEf
  exact ⟨w, hw.mem_left, Q.le_trans hw hv, s, hs, hon', hsE⟩

end TopologyByExample.Forcing.EightModels.Mixed
