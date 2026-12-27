/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.PartitionForcing.Hereditary
public import TopologyByExample.Forcing.SymmetricSystems.Operations

/-!
# The function which codes the operations

`Sys` consists of data in the sense of `Data` and a function `Φ` of the model which codes the
operations used by the side conditions. `Data.exists_sys` constructs the function.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.SymmetricSystems

open Forcing TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {x y z C a s t c γ v : ZFSet.{u}}

/-- Data with a function which codes the operations. -/
structure Sys (V : Set ZFSet.{u}) [TransitiveModel V] extends Data V where
  /-- The function. -/
  Φ : ZFSet.{u}
  /-- The function belongs to the model. -/
  Φ_mem : Φ ∈ V
  /-- It is a function. -/
  Φ_func : ZFSet.IsFunc (ZFSet.prod (ZFSet.prod ZFSet.omega (PartitionForcing.Small V))
  (PartitionForcing.Small V)) (PartitionForcing.Small V) Φ
  /-- The operation `1` codes the elements of a set by countable ordinals. -/
  code_mem : ∀ x ∈ PartitionForcing.Small V, ∀ y ∈ x, op Φ 1 x y ∈ aleph1In V
  /-- The codes of the elements of a countable set are natural numbers. -/
  code_omega : ∀ x ∈ PartitionForcing.Small V, IsCountableIn V x → ∀ y ∈ x, op Φ 1 x y ∈ ZFSet.omega
  /-- The operation `0` decodes. -/
  decode : ∀ x ∈ PartitionForcing.Small V, ∀ y ∈ x, op Φ 0 x (op Φ 1 x y) = y
  /-- The operation `2` finds an element which shows that two sets are different. -/
  diff : ∀ x ∈ PartitionForcing.Small V, ∀ y ∈ PartitionForcing.Small V,
  x ≠ y → ¬ (op Φ 2 x y ∈ x ↔ op Φ 2 x y ∈ y)
  /-- The operation `3` decides whether a set is countable. -/
  countable : ∀ x ∈ PartitionForcing.Small V, op Φ 3 x ∅ = ∅ ↔ IsCountableIn V x
  /-- The operation `4` is the intersection with `ω₁`. -/
  height : ∀ x ∈ PartitionForcing.Small V, op Φ 4 x ∅ = x ∩ aleph1In V
  /-- The operation `5` inserts an element. -/
  insert_eq : ∀ x ∈ PartitionForcing.Small V, ∀ y ∈ PartitionForcing.Small V,
  op Φ 5 x y = insert x y
  /-- The operation `6` gives a level for a set of points. -/
  level : ∀ C ∈ PartitionForcing.Small V, ∀ a ∈ PartitionForcing.Small V, op Φ 6 C a ∈ aleph1In V ∧
  ∀ t ∈ S.P, ∀ x ∈ aleph1In V,
    ZFSet.pair (op Φ 6 C a) x ∈ ok → ZFSet.pair (insert x a) t ∈ C →
      ∃ t' ∈ S.P, S.Le t' t ∧ toData.Pos C a t'
  /-- The operation `7` gives the set for the shorter sequences. -/
  down_eq : ∀ C ∈ PartitionForcing.Small V, op Φ 7 C ∅ = toData.down C
  /-- The operation `8` gives witnesses. -/
  witness : ∀ C ∈ PartitionForcing.Small V, ∀ a ∈ PartitionForcing.Small V,
  ∀ t ∈ PartitionForcing.Small V, toData.Pos C a t →
    ∃ c ∈ V, ∃ γ ∈ aleph1In V, op Φ 8 C (ZFSet.pair a t) = ZFSet.pair c γ ∧ toData.PosW C a t c γ
  /-- The operation `9` gives a weaker condition. -/
  up : ∀ C ∈ PartitionForcing.Small V, ∀ a ∈ PartitionForcing.Small V,
  ∀ t ∈ PartitionForcing.Small V,
    (∃ s ∈ S.P, S.Le t s ∧ ZFSet.pair a s ∈ C) →
      op Φ 9 C (ZFSet.pair a t) ∈ S.P ∧ S.Le t (op Φ 9 C (ZFSet.pair a t)) ∧
        ZFSet.pair a (op Φ 9 C (ZFSet.pair a t)) ∈ C
  /-- The operation `10` gives a countable predense set. -/
  anti : ∀ C ∈ PartitionForcing.Small V, ∀ a ∈ PartitionForcing.Small V,
  toData.Anti C a (op Φ 10 C a)

/-- The function `e` codes the elements of `x`. -/
private def IsCode (V : Set ZFSet.{u}) [TransitiveModel V] (x e : ZFSet.{u}) : Prop :=
  (∀ y ∈ x, ∃ ξ ∈ aleph1In V, ZFSet.pair y ξ ∈ e) ∧
  (∀ y ∈ x, ∀ y' ∈ x, ∀ ξ ∈ aleph1In V, ZFSet.pair y ξ ∈ e → ZFSet.pair y' ξ ∈ e → y = y') ∧
  (IsCountableIn V x → ∀ y ∈ x, ∀ ξ ∈ aleph1In V, ZFSet.pair y ξ ∈ e → ξ ∈ ZFSet.omega)

private theorem exists_isCode (hx : x ∈ PartitionForcing.Small V) :
    ∃ e ∈ powersetIn V (ZFSet.prod (PartitionForcing.Small V) (aleph1In V)), IsCode V x e := by
  have key {κ e} (he : e ∈ V) (hi : IsInjection x κ e) (hκ : κ ⊆ aleph1In V)
      (hc : IsCountableIn V x → κ ⊆ ZFSet.omega) :
      ∃ e ∈ powersetIn V (ZFSet.prod (PartitionForcing.Small V) (aleph1In V)), IsCode V x e := by
    have hf := isFunction_of_isFunc hi.1
    refine ⟨e, (mem_powersetIn (prod_mem hered_mem aleph1In_mem)).mpr ⟨he, fun z hz ↦ ?_⟩,
      fun y hy ↦ ⟨_, hκ (apply_mem_codomain hi.1 hy),
        pair_apply_mem hf ((dom_eq_of_isFunc hi.1).symm ▸ hy)⟩,
      fun y hy y' hy' ξ _ h h' ↦ hi.2 y hy y' hy' ξ (by
        exact (ZFSet.pair_mem_prod.mp (hi.1.1 h)).2) h h',
      fun hx y _ ξ _ h ↦ hc hx (ZFSet.pair_mem_prod.mp (hi.1.1 h)).2⟩
    obtain ⟨y, hy, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hered_trans hx hy, hκ hξ⟩
  by_cases hc : IsCountableIn V x
  · obtain ⟨e, he, hi⟩ := hc
    exact key he hi omega_subset_aleph1In fun _ _ h ↦ h
  · obtain ⟨e, he, hi⟩ := card_hered hx
    exact key he hi (fun _ h ↦ h) fun h ↦ (hc h).elim

private theorem definable_isCode : Definable2 V (IsCode V) := by
  have h₁ := definable1_isCountableIn (M := V)
  have := aleph1In_mem (M := V)
  unfold IsCode
  zfdef [h₁]

namespace Data

variable (D : Data V)

/-- The relations which describe the operations. -/
private def rels (F : ZFSet.{u}) : List (ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :=
  [fun x ξ v ↦ ∀ e ∈ V, ZFSet.pair x e ∈ F → (∃ y ∈ x, ZFSet.pair y ξ ∈ e) →
      v ∈ x ∧ ZFSet.pair v ξ ∈ e,
    fun x y v ↦ y ∈ x → v ∈ aleph1In V ∧ ∀ e ∈ V, ZFSet.pair x e ∈ F → ZFSet.pair y v ∈ e,
    fun x y v ↦ x ≠ y → ¬ (v ∈ x ↔ v ∈ y),
    fun x _ v ↦ v = ∅ ↔ IsCountableIn V x,
    fun x _ v ↦ v ⊆ x ∧ v ⊆ aleph1In V ∧ ∀ ξ ∈ aleph1In V, ξ ∈ x → ξ ∈ v,
    fun x y v ↦ v = insert x y,
    fun C a v ↦ v ∈ aleph1In V ∧ ∀ t ∈ D.S.P, ∀ x ∈ aleph1In V, ZFSet.pair v x ∈ D.ok →
      ZFSet.pair (insert x a) t ∈ C → ∃ t' ∈ D.S.P, D.S.Le t' t ∧ D.Pos C a t',
    fun C _ v ↦ v ⊆ ZFSet.prod (fins V) D.S.P ∧ ∀ a ∈ fins V, ∀ t ∈ D.S.P,
      ZFSet.pair a t ∈ v ↔ D.Pos C a t,
    fun C z v ↦ ∀ a ∈ V, ∀ t ∈ V, z = ZFSet.pair a t → D.Pos C a t →
      ∃ c ∈ V, ∃ γ ∈ aleph1In V, v = ZFSet.pair c γ ∧ D.PosW C a t c γ,
    fun C z v ↦ ∀ a ∈ V, ∀ t ∈ V, z = ZFSet.pair a t →
      (∃ s ∈ D.S.P, D.S.Le t s ∧ ZFSet.pair a s ∈ C) →
        v ∈ D.S.P ∧ D.S.Le t v ∧ ZFSet.pair a v ∈ C,
    fun C a v ↦ D.Anti C a v]

private theorem definable_rels {F : ZFSet.{u}} (hF : F ∈ V) : ∀ R ∈ D.rels F, Definable3 V R := by
  have h₁ := definable1_isCountableIn (M := V)
  have h₂ := definable_le D.S
  have h₃ := definable_insert (V := V)
  have h₄ := D.definable_pos
  have h₅ : Definable2 V D.S.Compat := by
    have := D.S.P_mem
    unfold ForcingPoset.Compat
    zfdef [h₂]
  have := D.S.P_mem
  have := D.ok_mem
  have := aleph1In_mem (M := V)
  have := fins_mem (V := V)
  have := prod_mem (fins_mem (V := V)) D.S.P_mem
  have hi : ∀ a ∈ V, ∀ b ∈ V, insert a b ∈ V := fun _ h _ h' ↦ insert_mem h h'
  simp only [rels, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · zfdef
  · zfdef
  · zfdef
  · zfdef [h₁]
  · zfdef
  · zfdef [h₃]
  · zfdef [h₂, h₃, h₄]
    exact hi
  · zfdef [h₄]
  · refine .all' (.all' (.imp (by zfdef) (.imp (by zfdef [h₄])
      (.ex' (.bex' (.const aleph1In_mem) ?_)))))
    refine .and (by zfdef) ?_
    exact (D.definable_posW.reindex fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0).of_iff
      fun _ _ ↦ Iff.rfl
  · zfdef [h₂]
  · unfold Anti
    zfdef [h₁, h₂, h₅]

/-- There is a function which codes the operations. -/
theorem exists_sys : ∃ E : Sys V, E.toData = D := by
  have hB : powersetIn V (ZFSet.prod (PartitionForcing.Small V) (aleph1In V)) ∈ V :=
    powersetIn_mem (prod_mem hered_mem aleph1In_mem)
  obtain ⟨F, hF, hFf, hFc⟩ := exists_selector_of_definable hered_mem hB definable_isCode
    fun x hx ↦ exists_isCode hx
  have hFfun := isFunction_of_isFunc hFf
  have hFe {x e} (hx : x ∈ PartitionForcing.Small V) (h : ZFSet.pair x e ∈ F) : IsCode V x e :=
    apply_eq_of_mem hFfun h ▸ hFc x hx
  have hFa {x} (hx : x ∈ PartitionForcing.Small V) : ZFSet.pair x (apply F x) ∈ F :=
    pair_apply_mem hFfun ((dom_eq_of_isFunc hFf).symm ▸ hx)
  have hFV {x} (hx : x ∈ PartitionForcing.Small V) : apply F x ∈ V :=
    trans hB (apply_mem_codomain hFf hx)
  have h0 : (∅ : ZFSet.{u}) ∈ PartitionForcing.Small V := omega_sub_hered 0
  have h1 {ξ} (h : ξ ∈ aleph1In V) : ξ ∈ PartitionForcing.Small V := hered_trans aleph1_mem_hered h
  have hS {t} (h : t ∈ D.S.P) : t ∈ PartitionForcing.Small V := hered_trans D.small h
  obtain ⟨Φ, hΦ, hf, h⟩ := exists_op hered_mem ⟨_, h0⟩ (D.rels F) (D.definable_rels hF) (by
    simp only [rels, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    refine ⟨fun x hx ξ _ ↦ ?_, fun x hx y _ ↦ ?_, fun x hx y hy ↦ ?_, fun x _ _ _ ↦ ?_,
      fun x hx _ _ ↦ ?_, fun x hx y hy ↦ ⟨_, hered_insert hx hy, rfl⟩, fun C hC a ha ↦ ?_,
      fun C hC _ _ ↦ ?_, fun C _ z _ ↦ ?_, fun C _ z _ ↦ ?_, fun C hC a ha ↦
        D.exists_anti (hered_sub hC) (hered_sub ha)⟩
    · by_cases he : ∃ y ∈ x, ZFSet.pair y ξ ∈ apply F x
      · obtain ⟨y, hy, he⟩ := he
        refine ⟨y, hered_trans hx hy, fun e _ hxe _ ↦ ⟨hy, ?_⟩⟩
        rwa [← apply_eq_of_mem hFfun hxe]
      · refine ⟨∅, h0, fun e _ hxe h ↦ (he ?_).elim⟩
        rwa [apply_eq_of_mem hFfun hxe]
    · by_cases hy : y ∈ x
      · obtain ⟨ξ, hξ, h⟩ := (hFc x hx).1 y hy
        refine ⟨ξ, h1 hξ, fun _ ↦ ⟨hξ, fun e _ hxe ↦ ?_⟩⟩
        rwa [← apply_eq_of_mem hFfun hxe]
      · exact ⟨∅, h0, fun h ↦ (hy h).elim⟩
    · by_cases he : x = y
      · exact ⟨∅, h0, fun h ↦ (h he).elim⟩
      · obtain ⟨v, hv⟩ : ∃ v, ¬ (v ∈ x ↔ v ∈ y) := by
          by_contra hn
          push Not at hn
          exact he (ZFSet.ext hn)
        refine ⟨v, ?_, fun _ ↦ hv⟩
        by_cases hvx : v ∈ x
        · exact hered_trans hx hvx
        · exact hered_trans hy (by tauto)
    · by_cases hc : IsCountableIn V x
      · exact ⟨∅, h0, iff_of_true rfl hc⟩
      · exact ⟨aleph1In V, aleph1_mem_hered, iff_of_false (fun h ↦
          ZFSet.notMem_empty _ (h ▸ omega_mem_aleph1In (M := V))) hc⟩
    · exact ⟨x ∩ aleph1In V, hered_subset hx (inter_mem (hered_sub hx) aleph1In_mem)
        fun _ h ↦ (ZFSet.mem_inter.mp h).1, fun _ h ↦ (ZFSet.mem_inter.mp h).1,
        fun _ h ↦ (ZFSet.mem_inter.mp h).2, fun ξ h h' ↦ ZFSet.mem_inter.mpr ⟨h', h⟩⟩
    · have := D.S.P_mem
      have := hered_sub hC
      have := hered_sub ha
      have hY : ZFSet.sep (fun z ↦ ∃ y ∈ aleph1In V, ∃ t ∈ D.S.P, z = ZFSet.pair y t ∧
          ZFSet.pair (insert y a) t ∈ C) (ZFSet.prod (aleph1In V) D.S.P) ∈ V := by
        have h₃ := definable_insert (V := V)
        have := aleph1In_mem (M := V)
        refine sep_mem_of_definable ?_ (prod_mem aleph1In_mem D.S.P_mem)
        zfdef [h₃]
        exact fun _ h _ h' ↦ insert_mem h h'
      have hm {y t} (hy : y ∈ aleph1In V) (ht : t ∈ D.S.P) : ZFSet.pair y t ∈
          ZFSet.sep (fun z ↦ ∃ y ∈ aleph1In V, ∃ t ∈ D.S.P, z = ZFSet.pair y t ∧
            ZFSet.pair (insert y a) t ∈ C) (ZFSet.prod (aleph1In V) D.S.P) ↔
          ZFSet.pair (insert y a) t ∈ C := by
        rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
        constructor
        · rintro ⟨-, y', -, t', -, he, h⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact h
        · exact fun h ↦ ⟨⟨hy, ht⟩, y, hy, t, ht, rfl, h⟩
      obtain ⟨γ, hγ, h⟩ := D.key _ hY
      refine ⟨γ, h1 hγ, hγ, fun t ht x hx hok hC ↦ ?_⟩
      obtain ⟨t', ht', hle, c, hc, δ, hδ, hcc, hcs, hcy, hci⟩ := h t ht x hx hok ((hm hx ht).mpr hC)
      refine ⟨t', ht', hle, c, hc, δ, hδ, hcc, hcs, fun y hy ↦ ?_, hci⟩
      obtain ⟨s, hs, hts, h⟩ := hcy y hy
      exact ⟨s, hs, hts, (hm (hcs hy) hs).mp h⟩
    · refine ⟨D.down C, D.down_mem_hered (hered_sub hC), ZFSet.sep_subset, fun a ha t ht ↦ ?_⟩
      rw [mem_down]
      exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨ha, ht, h⟩⟩
    · by_cases he : ∃ a t, z = ZFSet.pair a t ∧ D.Pos C a t
      · obtain ⟨a, t, rfl, c, hc, γ, hγ, hw⟩ := he
        refine ⟨ZFSet.pair c γ, hered_pair (hered_subset aleph1_mem_hered hc hw.2.1) (h1 hγ),
          fun a' _ t' _ he _ ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨c, hc, γ, hγ, rfl, hw⟩
      · exact ⟨∅, h0, fun a _ t _ h h' ↦ (he ⟨a, t, h, h'⟩).elim⟩
    · by_cases he : ∃ a t, z = ZFSet.pair a t ∧ ∃ s ∈ D.S.P, D.S.Le t s ∧ ZFSet.pair a s ∈ C
      · obtain ⟨a, t, rfl, s, hs, hts, h⟩ := he
        refine ⟨s, hS hs, fun a' _ t' _ he _ ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨hs, hts, h⟩
      · exact ⟨∅, h0, fun a _ t _ h h' ↦ (he ⟨a, t, h, h'⟩).elim⟩)
  have hl : (D.rels F).length = 11 := rfl
  have g0 := h 0 (by omega)
  have g1 := h 1 (by omega)
  have g7 := h 7 (by omega)
  have hcode {x y} (hx : x ∈ PartitionForcing.Small V) (hy : y ∈ x) :=
    g1 x hx y (hered_trans hx hy) hy
  refine ⟨{ toData := D, Φ := Φ, Φ_mem := hΦ, Φ_func := hf
            code_mem := fun x hx y hy ↦ (hcode hx hy).1
            code_omega := fun x hx hc y hy ↦ (hFc x hx).2.2 hc y hy _ (hcode hx hy).1
              ((hcode hx hy).2 _ (hFV hx) (hFa hx))
            decode := fun x hx y hy ↦ ?_
            diff := h 2 (by omega)
            countable := fun x hx ↦ h 3 (by omega) x hx ∅ h0
            height := fun x hx ↦ ?_
            insert_eq := h 5 (by omega)
            level := h 6 (by omega)
            down_eq := fun C hC ↦ ?_
            witness := fun C hC a ha t ht ↦ h 8 (by omega) C hC _ (hered_pair ha ht) a
              (hered_sub ha) t (hered_sub ht) rfl
            up := fun C hC a ha t ht ↦ h 9 (by omega) C hC _ (hered_pair ha ht) a
              (hered_sub ha) t (hered_sub ht) rfl
            anti := h 10 (by omega) }, rfl⟩
  · have hc := (hcode hx hy).2 _ (hFV hx) (hFa hx)
    obtain ⟨h₁, h₂⟩ := g0 x hx _ (h1 (hcode hx hy).1) _ (hFV hx) (hFa hx) ⟨y, hy, hc⟩
    exact (hFc x hx).2.1 _ h₁ y hy _ (hcode hx hy).1 h₂ hc
  · obtain ⟨h₁, h₂, h₃⟩ := h 4 (by omega) x hx ∅ h0
    ext ξ
    exact ⟨fun h ↦ ZFSet.mem_inter.mpr ⟨h₁ h, h₂ h⟩,
      fun h ↦ h₃ ξ (ZFSet.mem_inter.mp h).2 (ZFSet.mem_inter.mp h).1⟩
  · obtain ⟨h₁, h₂⟩ := g7 C hC ∅ h0
    ext z
    constructor
    · intro hz
      obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp (h₁ hz)
      exact D.mem_down.mpr ⟨ha, ht, (h₂ a ha t ht).mp hz⟩
    · intro hz
      obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact (h₂ a ha t ht).mpr (D.mem_down.mp hz).2.2

end Data

end TopologyByExample.SymmetricSystems
