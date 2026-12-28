/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Souslin.Levels
public import TopologyByExample.Forcing.Souslin.Submodel
public import TopologyByExample.Forcing.TreePoset.Nodes
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Promises

A promise is a set of finite sets of nodes, each at one height, such that every member is refined
by members at all higher countable heights. At some height the members of a nonempty promise
avoid every given finite set. For, a node `x` of a Souslin tree has infinitely many extensions at
some height, so that a member of the promise misses one of them; hence avoiding a member of the
promise is a dense open property of the nodes of the tree, and it holds from some height on.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePoset

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T S x y c d e s t r a α β γ δ X Z θ K E : ZFSet.{u}}

/-- A set of finite sets of nodes, indexed by their height, in which every member is refined at
every higher height. -/
def IsPromise (V : Set ZFSet.{u}) [TransitiveModel V] (Z : ZFSet.{u}) : Prop :=
  ∀ β ∈ aleph1In V, ∀ s ∈ fins V, ZFSet.pair β s ∈ Z → (∀ c ∈ s, Lev c β) ∧
    ∀ γ ∈ aleph1In V, β ⊆ γ → ∃ t ∈ fins V, ZFSet.pair γ t ∈ Z ∧ Above t s

/-- The submodel is closed under domains. -/
theorem model_dom_mem (h : Model V θ K) (hx : x ∈ K) : dom x ∈ K := elemSubmodel_dom_mem h hx

/-- The countable ordinals in the submodel are below its height. -/
theorem mem_height (h : x ∈ K) (hx : x ∈ aleph1In V) : x ∈ Model.height V K :=
  ZFSet.mem_inter.mpr ⟨h, hx⟩

/-- The nodes in the submodel have levels below its height. -/
theorem dom_subset_height (h : Model V θ K) (hT : IsBinarySouslinTreeIn V T) (hx : x ∈ T)
    (hK : x ∈ K) : dom x ⊆ Model.height V K :=
  (isOrdinal_aleph1In.mem h.height_mem).isTransitive _
    (mem_height (model_dom_mem h hK) (hT.isOrdinal_dom hx))

/-- The set of parameters used in most reflection arguments is countable. -/
theorem exists_model_list (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ V) :
    ∃ θ K, Model V θ K ∧ ∀ x ∈ l, x ∈ K := by
  obtain ⟨a, ha, hf, he⟩ := exists_isFiniteIn_of_finite (M := V) (K := {x | x ∈ l})
    (List.finite_toSet l) hl
  obtain ⟨θ, K, hK, hs⟩ := exists_model ha (isCountableIn_of_isFiniteIn ha hf)
  exact ⟨θ, K, hK, fun x hx ↦ hs ((he x).mpr hx)⟩

/-- The elements of a finite set of nodes of the submodel belong to the submodel. -/
theorem fins_subset (h : Model V θ K) (hs : s ∈ K) (hf : s ∈ fins V) : s ⊆ K :=
  h.countable_subset hs (isCountableIn_of_isFiniteIn (trans fins_mem hf)
    (isFiniteIn_of_finite (trans fins_mem hf) (mem_fins.mp hf).2))

/-- Every node of a Souslin tree has infinitely many extensions at some height. -/
theorem exists_infinite_level (hT : T ∈ trees V) (hx : x ∈ T) (hβ : β ∈ aleph1In V) :
    ∃ γ ∈ aleph1In V, β ⊆ γ ∧ dom x ⊆ γ ∧ Set.Infinite {y | y ∈ T ∧ dom y = γ ∧ x ⊆ y} := by
  obtain ⟨hTV, hS⟩ := mem_trees.mp hT
  obtain ⟨θ, K, hK, hl⟩ := exists_model_list (V := V) [T, x, β, ∅, zfNat 1] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl | rfl)
    exacts [hTV, trans hTV hx, trans aleph1In_mem hβ, empty_mem V, zfNat_mem 1])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
  obtain ⟨hTK, hxK, hβK, h0K, h1K⟩ := hl
  have h0 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := (zfNat_mem_iff (m := 0) (n := 2)).mpr (by lia)
  have h1 : zfNat.{u} 1 ∈ zfNat.{u} 2 := (zfNat_mem_iff (m := 1) (n := 2)).mpr (by lia)
  have hne : (∅ : ZFSet.{u}) ≠ zfNat.{u} 1 := zfNat_ne_of_ne (m := 0) (n := 1) (by lia)
  let step (b z : ZFSet.{u}) := insert (ZFSet.pair (dom z) b) z
  have hstep {b z} (hb : b ∈ zfNat.{u} 2) (hbK : b ∈ K) (hz : z ∈ T) (hzK : z ∈ K) :
      step b z ∈ T ∧ step b z ∈ K :=
    ⟨hS.2.2.2.1 z hz b hb, elemSubmodel_insert_mem hK.mem hK.regular hK.omega hK.elem.2.2
      (hK.pair (model_dom_mem hK hzK) hbK) hzK⟩
  let z (n : ℕ) : ZFSet.{u} := (step ∅)^[n] x
  have hzs (n) : z (n + 1) = step ∅ (z n) := Function.iterate_succ_apply' _ _ _
  have hz (n) : z n ∈ T ∧ z n ∈ K := by
    induction n with
    | zero => exact ⟨hx, hxK⟩
    | succ n ih => rw [hzs]; exact hstep h0 h0K ih.1 ih.2
  have hmono : Monotone z := monotone_nat_of_le_succ fun n ↦ by
    rw [hzs]; exact fun p hp ↦ ZFSet.mem_insert_of_mem _ hp
  have hex (n) : ∃ y ∈ T, dom y = Model.height V K ∧ step (zfNat 1) (z n) ⊆ y := by
    have h := hstep h1 h1K (hz n).1 (hz n).2
    exact hS.2.2.2.2.1 _ h.1 _ hK.height_mem (dom_subset_height hK hS h.1 h.2)
  choose y hy hyd hyz using hex
  have hzy (n) : z n ⊆ y n := fun p hp ↦ hyz n (ZFSet.mem_insert_of_mem _ hp)
  refine ⟨Model.height V K, hK.height_mem, (isOrdinal_aleph1In.mem hK.height_mem).isTransitive _
    (mem_height hβK hβ), dom_subset_height hK hS hx hxK, ?_⟩
  refine Set.infinite_of_injective_forall_mem (f := y) ?_ fun n ↦
    ⟨hy n, hyd n, fun p hp ↦ hzy n (hmono (Nat.zero_le n) hp)⟩
  have hlt {m n} (h : m < n) : y m ≠ y n := fun he ↦ by
    have h₁ : ZFSet.pair (dom (z m)) ∅ ∈ y n := hzy n (hmono (Nat.succ_le_of_lt h) (by
      rw [Nat.succ_eq_add_one, hzs]; exact ZFSet.mem_insert _ _))
    have h₂ : ZFSet.pair (dom (z m)) (zfNat 1) ∈ y n := he ▸ hyz m (ZFSet.mem_insert _ _)
    exact hne ((tree_isFunction hS (hy n)).2 _ _ _ h₁ h₂)
  intro m n he
  rcases lt_trichotomy m n with h | h | h
  exacts [(hlt h he).elim, h, (hlt h he.symm).elim]

/-- Some member of `Z` of height at most that of `y` refines `u` and has no node below `y`. -/
def Avoids (V : Set ZFSet.{u}) [TransitiveModel V] (Z v T y : ZFSet.{u}) : Prop :=
  ∃ β ∈ aleph1In V, ∃ w ∈ fins V, ZFSet.pair β w ∈ Z ∧ β ⊆ dom y ∧ Above w v ∧
    ∀ c ∈ w, ¬ NodeLe c (ZFSet.pair T y)

/-- All nodes of a Souslin tree of large height are avoided. -/
theorem exists_avoids (hZV : Z ∈ V) (hZ : IsPromise V Z) (hT : T ∈ trees V)
    (hβ : β ∈ aleph1In V) {v : ZFSet.{u}} (hv : v ∈ fins V) (hvZ : ZFSet.pair β v ∈ Z) :
    ∃ γ ∈ aleph1In V, ∀ y ∈ T, γ ⊆ dom y → Avoids V Z v T y := by
  obtain ⟨hTV, hS⟩ := mem_trees.mp hT
  have hvV := trans fins_mem hv
  have hdef : Definable1 V (fun y ↦ Avoids V Z v T y) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ β ∈ ρ 1, ∃ w ∈ ρ 2, ZFSet.pair β w ∈ ρ 3 ∧
        (∀ x ∈ β, x ∈ dom (ρ 0)) ∧ Above w (ρ 4) ∧
          ∀ c ∈ w, ¬ ∃ S x, c = ZFSet.pair S x ∧ S = ρ 5 ∧ x ⊆ ρ 0) :=
      .bex 1 (.bex 3 ((PureDelta0.pair_mem 1 0 5).and ((PureDelta0.ball 1
        (PureDelta0.mem_dom 0 3)).and ((pureDelta0_above 0 6).and (.ball 0
          (PureDelta0.bex_pair 0 ((PureDelta0.eq 1 10).and (PureDelta0.subset 0 5))).not)))))
    refine (h.toDefinable1 (M := V) [aleph1In V, fins V, Z, v, T] (by
      simp [aleph1In_mem, fins_mem, hZV, hvV, hTV])).of_iff fun ρ _ ↦ ?_
    refine exists_congr fun β ↦ and_congr_right fun _ ↦ exists_congr fun w ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ forall_congr' fun c ↦ imp_congr_right fun _ ↦ not_congr ?_
    constructor
    · rintro ⟨S, x, rfl, rfl, h⟩
      exact nodeLe_pair.mpr ⟨rfl, h⟩
    · rintro ⟨S, x, rfl, _, _, h', h, hs⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
      exact ⟨S, x, rfl, h, hs⟩
  refine hS.exists_level hTV hdef ?_ fun x hx ↦ ?_
  · rintro y hy z hz hyz ⟨β', hβ', w, hw, hwZ, hβy, hwv, ha⟩
    refine ⟨β', hβ', w, hw, hwZ, fun a ha ↦ ?_, hwv, fun c hc hcz ↦ ha c hc ?_⟩
    · obtain ⟨b, hb⟩ := mem_dom.mp (hβy ha)
      exact mem_dom.mpr ⟨b, hyz hb⟩
    · have hl := (hZ β' hβ' w hw hwZ).1 c hc
      obtain ⟨S, x, rfl, _, _, h', rfl, hxz⟩ := hcz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
      exact nodeLe_pair.mpr ⟨rfl, subset_of_dom_subset (tree_isFunction hS hz) hxz hyz
        ((lev_pair.mp hl).symm ▸ hβy)⟩
  · obtain ⟨γ, hγ, hβγ, -, hinf⟩ := exists_infinite_level hT hx hβ
    obtain ⟨w, hw, hwZ, hwv⟩ := (hZ β hβ v hv hvZ).2 γ hγ hβγ
    have hwf := (mem_fins.mp hw).2
    obtain ⟨y, ⟨hy, hyd, hxy⟩, hyw⟩ : ∃ y, (y ∈ T ∧ dom y = γ ∧ x ⊆ y) ∧
        ZFSet.pair T y ∉ w := by
      by_contra hn
      push Not at hn
      exact hinf ((hwf.preimage (f := fun y ↦ ZFSet.pair T y) fun _ _ _ _ h ↦
        (ZFSet.pair_inj.mp h).2).subset fun y hy ↦ hn y hy)
    refine ⟨y, hy, hxy, γ, hγ, w, hw, hwZ, fun _ h ↦ hyd.symm ▸ h, hwv, fun c hc hcy ↦ ?_⟩
    have hl := (hZ γ hγ w hw hwZ).1 c hc
    obtain ⟨S, z, rfl, _, _, h', rfl, hzy⟩ := hcy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    refine hyw ?_
    rwa [← eq_of_dom (tree_isFunction hS hy) hzy (fun _ h ↦ h) ((lev_pair.mp hl).trans hyd.symm)]

/-- Every finite set of nodes is missed by a member of the promise at one fixed height. -/
theorem exists_spread (hZV : Z ∈ V) (hZs : Z ⊆ ZFSet.prod (aleph1In V) (fins V))
    (hZ : IsPromise V Z) (hne : ∃ z, z ∈ Z) :
    ∃ α ∈ aleph1In V, ∀ E ∈ fins V, ∃ s ∈ fins V, ZFSet.pair α s ∈ Z ∧ ∀ c ∈ s, c ∉ E := by
  obtain ⟨θ, K, hK, hl⟩ := exists_model_list (V := V) [Z, aleph1In V, fins V] (by
    simp [hZV, aleph1In_mem, fins_mem])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
  obtain ⟨hZK, h1K, hFK⟩ := hl
  have ho := isOrdinal_aleph1In.mem hK.height_mem
  set δ := Model.height V K with hδ
  refine ⟨δ, hK.height_mem, fun E hE ↦ ?_⟩
  obtain ⟨hEn, hEf⟩ := mem_fins.mp hE
  have key (A : Set ZFSet.{u}) (hA : A.Finite) (hAE : A ⊆ {e | e ∈ E ∧ Lev e δ}) :
      ∃ β v, ZFSet.pair β v ∈ Z ∧ ZFSet.pair β v ∈ K ∧ ∀ e ∈ A, ∀ c ∈ v, ¬ NodeLe c e := by
    induction A, hA using Set.Finite.induction_on with
    | empty =>
      obtain ⟨z, hzK, hz⟩ := hK.pick hZK hne
      obtain ⟨β, -, v, -, rfl⟩ := ZFSet.mem_prod.mp (hZs hz)
      exact ⟨β, v, hz, hzK, fun e he ↦ he.elim⟩
    | @insert e A _ _ ih =>
      obtain ⟨β, v, hv, hvK, ha⟩ := ih fun x hx ↦ hAE (Set.mem_insert_of_mem _ hx)
      obtain ⟨heE, hel⟩ := hAE (Set.mem_insert e A)
      by_cases hno : ∀ c ∈ v, ¬ NodeLe c e
      · refine ⟨β, v, hv, hvK, fun x hx ↦ ?_⟩
        rcases Set.mem_insert_iff.mp hx with rfl | hx
        exacts [hno, ha x hx]
      push Not at hno
      obtain ⟨c, hcv, hce⟩ := hno
      obtain ⟨hβK, hvK'⟩ := hK.unpair hvK
      obtain ⟨hβ, hvF⟩ := ZFSet.pair_mem_prod.mp (hZs hv)
      have hvs : v ⊆ K := fins_subset hK hvK' hvF
      obtain ⟨T, x₀, rfl, _, x, rfl, rfl, -⟩ := hce
      have hTK := (hK.unpair (hvs hcv)).1
      obtain ⟨hT, hx⟩ := pair_mem_nodes.mp (hEn heE)
      have hTS := (mem_trees.mp hT).2
      have hxd := lev_pair.mp hel
      have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ y ∈ ρ 1, (∀ z ∈ ρ 0, z ∈ dom y) →
          ∃ β ∈ ρ 2, ∃ w ∈ ρ 3, ZFSet.pair β w ∈ ρ 4 ∧ (∀ x ∈ β, x ∈ dom y) ∧ Above w (ρ 5) ∧
            ∀ c ∈ w, ¬ ∃ S x, c = ZFSet.pair S x ∧ S = ρ 1 ∧ x ⊆ y) :=
        .ball 1 ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).imp (.bex 3 (.bex 5
          ((PureDelta0.pair_mem 1 0 7).and ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 3)).and
            ((pureDelta0_above 0 8).and (.ball 0 (PureDelta0.bex_pair 0
              ((PureDelta0.eq 1 7).and (PureDelta0.subset 0 5))).not)))))))
      have hiff (γ : ZFSet.{u}) : (∀ y ∈ T, (∀ z ∈ γ, z ∈ dom y) →
          ∃ β ∈ aleph1In V, ∃ w ∈ fins V, ZFSet.pair β w ∈ Z ∧ (∀ x ∈ β, x ∈ dom y) ∧
            Above w v ∧ ∀ c ∈ w, ¬ ∃ S x, c = ZFSet.pair S x ∧ S = T ∧ x ⊆ y) ↔
          ∀ y ∈ T, γ ⊆ dom y → Avoids V Z v T y := by
        refine forall_congr' fun y ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
          exists_congr fun β ↦ and_congr_right fun _ ↦ exists_congr fun w ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ forall_congr' fun c ↦ imp_congr_right fun _ ↦ not_congr ?_
        constructor
        · rintro ⟨S, x, rfl, rfl, h⟩
          exact nodeLe_pair.mpr ⟨rfl, h⟩
        · rintro ⟨S, x, rfl, _, _, h', h, hs⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
          exact ⟨S, x, rfl, h, hs⟩
      obtain ⟨γ, hγK, hγ, hγa⟩ := hK.witness h1K hR [T, aleph1In V, fins V, Z, v]
        (by simp [hTK, h1K, hFK, hZK, hvK']) (fun γ _ ↦ hiff γ)
        (exists_avoids hZV hZ hT hβ hvF hv)
      have hγδ : γ ∈ δ := mem_height hγK hγ
      have hγs : γ ⊆ δ := ho.isTransitive _ hγδ
      obtain ⟨y, hy, hyd, hyx⟩ := exists_restrict hTS hx hγ (hxd.symm ▸ hγs)
      have hyK := level_subset hK hT hTK hy (hyd.symm ▸ hγK)
      have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ β w, ρ 0 = ZFSet.pair β w ∧
          (∀ x ∈ β, x ∈ dom (ρ 1)) ∧ Above w (ρ 2) ∧ ∀ c ∈ w, ¬ NodeLe c (ρ 3)) :=
        .bex_pair 0 ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 4)).and
          ((pureDelta0_above 0 4).and (.ball 0 (pureDelta0_nodeLe 0 6).not)))
      obtain ⟨β', hβ', w, hw, hwZ, hβy, hwv, hwa⟩ := hγa y hy (fun _ h ↦ hyd.symm ▸ h)
      obtain ⟨_, hzK, hzZ, β₁, w₁, rfl, hβ₁, hw₁v, hw₁⟩ := hK.witness hZK hP
        [y, v, ZFSet.pair T y] (by simp [hyK, hvK', hK.pair hTK hyK]) (fun _ _ ↦ Iff.rfl)
        ⟨_, hwZ, β', w, rfl, hβy, hwv, hwa⟩
      obtain ⟨hβ₁', hw₁F⟩ := ZFSet.pair_mem_prod.mp (hZs hzZ)
      refine ⟨β₁, w₁, hzZ, hzK, fun e he c hc hce ↦ ?_⟩
      rcases Set.mem_insert_iff.mp he with rfl | he
      · have hl := (hZ β₁ hβ₁' w₁ hw₁F hzZ).1 c hc
        obtain ⟨S, z, rfl, _, _, h', rfl, hzx⟩ := hce
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
        exact hw₁ _ hc (nodeLe_pair.mpr ⟨rfl, subset_of_dom_subset (tree_isFunction hTS hx) hzx hyx
          ((lev_pair.mp hl).symm ▸ hβ₁)⟩)
      · obtain ⟨b, hb, hbc⟩ := hw₁v c hc
        exact ha e he b hb (hbc.trans hce)
  obtain ⟨β, v, hvZ, hvK, hva⟩ := key {e | e ∈ E ∧ Lev e δ}
    (hEf.subset fun _ h ↦ h.1) subset_rfl
  obtain ⟨hβ, hvF⟩ := ZFSet.pair_mem_prod.mp (hZs hvZ)
  obtain ⟨s, hs, hsZ, hsv⟩ := (hZ β hβ v hvF hvZ).2 δ hK.height_mem
    (ho.isTransitive _ (mem_height (hK.unpair hvK).1 hβ))
  refine ⟨s, hs, hsZ, fun c hc hcE ↦ ?_⟩
  obtain ⟨b, hb, hbc⟩ := hsv c hc
  exact hva c ⟨hcE, (hZ δ hK.height_mem s hs hsZ).1 c hc⟩ b hb hbc

end TopologyByExample.Forcing.TreePoset
