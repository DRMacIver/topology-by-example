/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.PartitionForcing.Hereditary
public import TopologyByExample.Forcing.SymmetricSystems.Models

/-!
# The forcing with symmetric systems

The conditions are the finite symmetric systems of models, coded by sets of the ground model. Each
condition is paired with a fixed parameter, so that a submodel which contains the poset contains the
parameter.

* `Sys.conds`, `Sys.order`: the set of the codes of the conditions, and the order.
* `Sys.poset`: the forcing.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.SymmetricSystems

open Forcing TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E : Sys V} {M N A T x y z : ZFSet.{u}}

/-! ### Definability -/

theorem pair_mem_Φ {n : ℕ} {v : ZFSet.{u}} (hx : x ∈ PartitionForcing.Small V)
    (hy : y ∈ PartitionForcing.Small V) :
    ZFSet.pair (ZFSet.pair (ZFSet.pair (zfNat n) x) y) v ∈ E.Φ ↔ op E.Φ n x y = v :=
  pair_mem_iff_apply_eq E.Φ_func (ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hx⟩, hy⟩)

theorem definable_isModel : Definable1 V (IsModel E) := by
  have h₁ := definable1_isCountableIn (M := V)
  have := hered_mem (V := V)
  have := E.Φ_mem
  have h : Definable1 V fun M ↦ M ⊆ PartitionForcing.Small V ∧ IsCountableIn V M ∧
      (∀ n ∈ ZFSet.omega, n ∈ M) ∧ ∀ n ∈ ZFSet.omega, ∀ x ∈ M, ∀ y ∈ M, ∃ v ∈ M,
        ZFSet.pair (ZFSet.pair (ZFSet.pair n x) y) v ∈ E.Φ := by zfdef [h₁]
  refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨h₁, h₂, h₃, h₄⟩ ↦ ⟨hρ 0, h₁, h₂,
    fun n ↦ h₃ _ (zfNat_mem_omega n), fun n x hx y hy ↦ ?_⟩, fun h ↦ ⟨h.sub, h.countable,
    fun n hn ↦ ?_, fun n hn x hx y hy ↦ ?_⟩⟩
  · obtain ⟨v, hv, h⟩ := h₄ _ (zfNat_mem_omega n) x hx y hy
    rwa [(pair_mem_Φ (h₁ hx) (h₁ hy)).mp h]
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact h.nat n
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, h.closed n x hx y hy, (pair_mem_Φ (h.sub hx) (h.sub hy)).mpr rfl⟩

/-- The function `h` is an isomorphism, in a bounded form. -/
private def IsoRel (E : Sys V) (M N h : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc M N h ∧ (∀ y ∈ N, ∃ x ∈ M, ZFSet.pair x y ∈ h) ∧
  (∀ x ∈ M, ∀ y ∈ M, ∀ x' ∈ N, ∀ y' ∈ N, ZFSet.pair x x' ∈ h → ZFSet.pair y y' ∈ h →
    (x ∈ y ↔ x' ∈ y') ∧ ∀ n ∈ ZFSet.omega, ∀ v ∈ M, ∀ w ∈ N,
      ZFSet.pair (ZFSet.pair (ZFSet.pair n x) y) v ∈ E.Φ →
        ZFSet.pair (ZFSet.pair (ZFSet.pair n x') y') w ∈ E.Φ → ZFSet.pair v w ∈ h) ∧
  (∀ ξ ∈ aleph1In V, ξ ∈ M → ZFSet.pair ξ ξ ∈ h) ∧ ∀ ξ ∈ aleph1In V, ξ ∈ N → ξ ∈ M

private theorem definable_isoRel : Definable3 V (IsoRel E) := by
  have := E.Φ_mem
  have := aleph1In_mem (M := V)
  unfold IsoRel
  zfdef

private theorem isoRel_iff (hM : IsModel E M) (hN : IsModel E N) {h : ZFSet.{u}} :
    IsoRel E M N h ↔ ZFSet.IsFunc M N h ∧ Iso E M N (apply h) := by
  refine and_congr_right fun hf ↦ ⟨fun ⟨h₁, h₂, h₃, h₄⟩ ↦ ?_, fun hi ↦ ?_⟩
  · have hm (x) (hx : x ∈ M) : apply h x ∈ N := apply_mem_codomain hf hx
    have hp {x} (hx : x ∈ M) : ZFSet.pair x (apply h x) ∈ h := (pair_mem_iff_apply_eq hf hx).mpr rfl
    refine ⟨hm, fun y hy ↦ ?_, fun x hx y hy ↦ (h₂ x hx y hy _ (hm x hx) _ (hm y hy) (hp hx)
      (hp hy)).1, fun n x hx y hy ↦ ?_, fun ξ h1 hξ ↦ (pair_mem_iff_apply_eq hf hξ).mp (h₃ ξ h1 hξ),
      h₄⟩
    · obtain ⟨x, hx, he⟩ := h₁ y hy
      exact ⟨x, hx, (pair_mem_iff_apply_eq hf hx).mp he⟩
    · have hc := hM.closed n x hx y hy
      exact (pair_mem_iff_apply_eq hf hc).mp
        ((h₂ x hx y hy _ (hm x hx) _ (hm y hy) (hp hx) (hp hy)).2 _
        (zfNat_mem_omega n) _ hc _ (hN.closed n _ (hm x hx) _ (hm y hy))
        ((pair_mem_Φ (hM.sub hx) (hM.sub hy)).mpr rfl)
        ((pair_mem_Φ (hN.sub (hm x hx)) (hN.sub (hm y hy))).mpr rfl))
  · refine ⟨fun y hy ↦ ?_, fun x hx y hy x' hx' y' hy' h₁ h₂ ↦ ?_,
      fun ξ h1 hξ ↦ (pair_mem_iff_apply_eq hf hξ).mpr (hi.fix ξ h1 hξ), hi.back⟩
    · obtain ⟨x, hx, he⟩ := hi.surj y hy
      exact ⟨x, hx, (pair_mem_iff_apply_eq hf hx).mpr he⟩
    · obtain rfl := (pair_mem_iff_apply_eq hf hx).mp h₁
      obtain rfl := (pair_mem_iff_apply_eq hf hy).mp h₂
      refine ⟨hi.mem_iff x hx y hy, fun n hn v hv w hw h₁ h₂ ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain rfl := (pair_mem_Φ (hM.sub hx) (hM.sub hy)).mp h₁
      obtain rfl := (pair_mem_Φ (hN.sub hx') (hN.sub hy')).mp h₂
      exact (pair_mem_iff_apply_eq hf hv).mpr (hi.op_eq n x hx y hy)

/-! ### Codes of elements -/

/-- The set which codes an element. -/
noncomputable def Elt.code (a : Elt E) : ZFSet.{u} := ZFSet.pair a.carrier a.point

theorem Elt.code_injective : Function.Injective (Elt.code (E := E)) := fun _ _ h ↦
  Elt.ext (ZFSet.pair_inj.mp h).1 (ZFSet.pair_inj.mp h).2

namespace Sys

variable (E)

/-- The set of the codes of elements. -/
noncomputable def elts : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ M ∈ V, ∃ i ∈ V, z = ZFSet.pair M i ∧ IsModel E M)
    (ZFSet.prod (powersetIn V (PartitionForcing.Small V)) (aleph1In V))

theorem elts_mem : E.elts ∈ V := by
  have h := definable_isModel (E := E)
  exact sep_mem_of_definable (by zfdef [h])
    (prod_mem (powersetIn_mem hered_mem) aleph1In_mem)

variable {E}

theorem mem_elts : z ∈ E.elts ↔ ∃ a : Elt E, a.code = z := by
  rw [elts, ZFSet.mem_sep]
  constructor
  · rintro ⟨hz, M, -, i, -, rfl, hM⟩
    exact ⟨⟨M, i, hM, (ZFSet.pair_mem_prod.mp hz).2⟩, rfl⟩
  · rintro ⟨a, rfl⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn hered_mem).mpr ⟨a.isModel.mem, a.isModel.sub⟩,
      a.point_mem⟩, _, a.isModel.mem, _, trans aleph1In_mem a.point_mem, rfl, a.isModel⟩

theorem code_mem_elts (a : Elt E) : a.code ∈ E.elts := mem_elts.mpr ⟨a, rfl⟩

/-- A definable relation between elements is given by a set of the model. -/
private theorem exists_rel {R : Elt E → Elt E → Prop}
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred V P)
    (h : ∀ a b, ∀ ρ : ℕ → ZFSet.{u}, ρ 0 = b.point → ρ 1 = a.point → ρ 2 = b.carrier →
      ρ 3 = a.carrier → (P ρ ↔ R a b)) :
    ∃ r ∈ V, ∀ a b : Elt E, ZFSet.pair a.code b.code ∈ r ↔ R a b := by
  have hd : Definable1 V fun z ↦ ∃ M ∈ V, ∃ N ∈ V, ∃ i ∈ V, ∃ j ∈ V,
      z = ZFSet.pair (ZFSet.pair M i) (ZFSet.pair N j) ∧
        P (envCons j (envCons i (envCons N (envCons M fun _ ↦ z)))) := by
    refine .ex' (.ex' (.ex' (.ex' (.and (by zfdef) ?_))))
    refine (hP.reindex fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | _ => 4).of_iff fun ρ _ ↦ ?_
    refine iff_of_eq (congrArg P (funext fun n ↦ ?_))
    obtain _ | _ | _ | _ | _ := n <;> rfl
  refine ⟨_, sep_mem_of_definable hd (prod_mem E.elts_mem E.elts_mem), fun a b ↦ ?_⟩
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨-, M, -, N, -, i, -, j, -, he, hp⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
    exact (h a b _ rfl rfl rfl rfl).mp hp
  · exact fun hr ↦ ⟨⟨code_mem_elts a, code_mem_elts b⟩, _, a.isModel.mem, _, b.isModel.mem, _,
      trans aleph1In_mem a.point_mem, _, trans aleph1In_mem b.point_mem, rfl,
      (h a b _ rfl rfl rfl rfl).mpr hr⟩

theorem lev_lt_iff {a b : Elt E} : E.system.lev a < E.system.lev b ↔
    ∃ ξ ∈ aleph1In V, ξ ∈ b.carrier ∧ ξ ∉ a.carrier := by
  have ha := isOrdinal_aleph1In.mem a.isModel.height_mem
  have hb := isOrdinal_aleph1In.mem b.isModel.height_mem
  change ZFSet.rank _ < ZFSet.rank _ ↔ _
  rw [← not_le, hb.rank_le_iff_subset ha]
  constructor
  · intro h
    by_contra! hn
    exact h fun ξ hξ ↦ ZFSet.mem_inter.mpr
      ⟨hn ξ (ZFSet.mem_inter.mp hξ).2 (ZFSet.mem_inter.mp hξ).1, (ZFSet.mem_inter.mp hξ).2⟩
  · rintro ⟨ξ, h1, hb, ha⟩ h
    exact ha (ZFSet.mem_inter.mp (h (ZFSet.mem_inter.mpr ⟨hb, h1⟩))).1

private theorem exists_lt : ∃ r ∈ V, ∀ a b : Elt E,
    ZFSet.pair a.code b.code ∈ r ↔ E.system.lev a < E.system.lev b := by
  have := aleph1In_mem (M := V)
  refine exists_rel (P := fun ρ ↦ ∃ ξ ∈ aleph1In V, ξ ∈ ρ 2 ∧ ξ ∉ ρ 3) (by zfdef)
    fun a b ρ _ _ h₂ h₃ ↦ ?_
  rw [lev_lt_iff, h₂, h₃]

private theorem exists_same : ∃ r ∈ V, ∀ a b : Elt E,
    ZFSet.pair a.code b.code ∈ r ↔ E.system.same a b := by
  have hd := definable_isoRel (E := E)
  refine exists_rel (P := fun ρ ↦ (∃ h ∈ V, IsoRel E (ρ 3) (ρ 2) h) ∧ ρ 1 = ρ 0) (by zfdef [hd])
    fun a b ρ h₀ h₁ h₂ h₃ ↦ ?_
  rw [h₀, h₁, h₂, h₃]
  exact and_congr (exists_congr fun h ↦ and_congr_right fun _ ↦ isoRel_iff a.isModel b.isModel)
    Iff.rfl

private theorem exists_mem' : ∃ r ∈ V, ∀ a b : Elt E,
    ZFSet.pair a.code b.code ∈ r ↔ E.system.mem a b :=
  exists_rel (P := fun ρ ↦ ρ 3 ∈ ρ 2 ∧ ρ 1 ∈ ρ 2) (by zfdef)
    fun a b ρ h₀ h₁ h₂ h₃ ↦ by rw [h₁, h₂, h₃]; rfl

private theorem exists_inn : ∃ r ∈ V, ∀ a b : Elt E,
    ZFSet.pair a.code b.code ∈ r ↔ E.system.inn a b := by
  have := E.inn_mem
  exact exists_rel (P := fun ρ ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ E.inn) (by zfdef)
    fun a b ρ h₀ h₁ _ _ ↦ by rw [h₀, h₁]; rfl

private theorem exists_ok : ∃ r ∈ V, ∀ a : Elt E, ZFSet.pair a.code a.code ∈ r ↔ E.system.ok a := by
  have := E.ok_mem
  have := aleph1In_mem (M := V)
  obtain ⟨r, hr, h⟩ := exists_rel (E := E) (R := fun a b ↦ ∃ α ∈ V, α = a.carrier ∩ aleph1In V ∧
      ZFSet.pair α a.point ∈ E.ok)
    (P := fun ρ ↦ ∃ α ∈ V, ((∀ ξ ∈ α, ξ ∈ ρ 3 ∧ ξ ∈ aleph1In V) ∧
      ∀ ξ ∈ aleph1In V, ξ ∈ ρ 3 → ξ ∈ α) ∧ ZFSet.pair α (ρ 1) ∈ E.ok) (by zfdef)
    fun a b ρ _ h₁ _ h₃ ↦ by
      rw [h₁, h₃]
      refine exists_congr fun α ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦ ?_
      refine ⟨fun ⟨h, h'⟩ ↦ ZFSet.ext fun ξ ↦
        ⟨fun hξ ↦ ZFSet.mem_inter.mpr (h ξ hξ),
          fun hξ ↦ h' ξ (ZFSet.mem_inter.mp hξ).2 (ZFSet.mem_inter.mp hξ).1⟩,
        fun h ↦ ?_⟩
      rw [h]
      exact ⟨fun ξ h ↦ ZFSet.mem_inter.mp h, fun ξ h h' ↦ ZFSet.mem_inter.mpr ⟨h', h⟩⟩
  refine ⟨r, hr, fun a ↦ (h a a).trans ⟨?_, fun h ↦
    ⟨_, inter_mem a.isModel.mem aleph1In_mem, rfl, h⟩⟩⟩
  rintro ⟨α, -, rfl, h⟩
  exact h

private theorem exists_map' : ∃ r ∈ V, ∀ a b x y : Elt E,
    ZFSet.pair (ZFSet.pair a.code b.code) (ZFSet.pair x.code y.code) ∈ r ↔
      E.system.same a b ∧ E.system.mem x a ∧ E.system.map a b x = y := by
  have hd := definable_isoRel (E := E)
  have hW := prod_mem (prod_mem E.elts_mem E.elts_mem) (prod_mem E.elts_mem E.elts_mem)
  refine ⟨_, sep_mem_of_definable (P := fun z ↦ ∃ M ∈ V, ∃ N ∈ V, ∃ X ∈ V, ∃ Y ∈ V, ∃ i ∈ V,
    ∃ k ∈ V, z = ZFSet.pair (ZFSet.pair (ZFSet.pair M i) (ZFSet.pair N i))
      (ZFSet.pair (ZFSet.pair X k) (ZFSet.pair Y k)) ∧ X ∈ M ∧ k ∈ M ∧
        ∃ h ∈ V, IsoRel E M N h ∧ ZFSet.pair X Y ∈ h) (by zfdef [hd]) hW, fun a b x y ↦ ?_⟩
  simp only [ZFSet.mem_sep, ZFSet.pair_mem_prod, code_mem_elts, true_and]
  constructor
  · rintro ⟨M, -, N, -, X, -, Y, -, i, -, k, -, he, hX, hk, h, hh, hi, hp⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h₃, h₄⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨h₅, h₆⟩ := ZFSet.pair_inj.mp h₂
    obtain ⟨rfl, ha⟩ := ZFSet.pair_inj.mp h₃
    obtain ⟨rfl, hb⟩ := ZFSet.pair_inj.mp h₄
    obtain ⟨rfl, hx⟩ := ZFSet.pair_inj.mp h₅
    obtain ⟨rfl, hy⟩ := ZFSet.pair_inj.mp h₆
    obtain ⟨hf, hi⟩ := (isoRel_iff a.isModel b.isModel).mp hi
    have hs : Elt.Same a b := ⟨⟨h, hh, hf, hi⟩, ha.trans hb.symm⟩
    have hm : Elt.Mem x a := ⟨hX, hx ▸ hk⟩
    exact ⟨hs, hm, Elt.ext ((Elt.map_fst hs hm hi).trans ((pair_mem_iff_apply_eq hf hX).mp hp))
      ((Elt.map_snd hs hm).trans (hx.trans hy.symm))⟩
  · rintro ⟨hs, hm, rfl⟩
    obtain ⟨⟨h, hh, hf, hi⟩, he⟩ := id hs
    have h₁ := Elt.map_fst hs hm hi
    have h₂ := Elt.map_snd hs hm
    refine ⟨_, a.isModel.mem, _, b.isModel.mem, _, x.isModel.mem, _,
      (E.system.map a b x).isModel.mem, _, trans aleph1In_mem a.point_mem, _,
      trans aleph1In_mem x.point_mem, ?_, hm.1, hm.2, h, hh,
      (isoRel_iff a.isModel b.isModel).mpr ⟨hf, hi⟩, (pair_mem_iff_apply_eq hf hm.1).mpr h₁.symm⟩
    simp only [Elt.code, he]
    rw [show (E.system.map a b x).point = x.point from h₂]

/-! ### Codes of finite sets -/

/-- The set which codes a finite set of elements. -/
noncomputable def codes (p : Finset (Elt E)) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ a ∈ p, a.code = z) E.elts

theorem mem_codes {p : Finset (Elt E)} : z ∈ codes p ↔ ∃ a ∈ p, a.code = z := by
  rw [codes, ZFSet.mem_sep, and_iff_right_iff_imp]
  rintro ⟨a, -, rfl⟩
  exact code_mem_elts a

theorem code_mem_codes {p : Finset (Elt E)} {a : Elt E} : a.code ∈ codes p ↔ a ∈ p := by
  rw [mem_codes]
  exact ⟨fun ⟨b, hb, h⟩ ↦ Elt.code_injective h ▸ hb, fun h ↦ ⟨a, h, rfl⟩⟩

theorem codes_injective : Function.Injective (codes (E := E)) := fun p q h ↦ by
  ext a
  rw [← code_mem_codes, h, code_mem_codes]

theorem finite_codes (p : Finset (Elt E)) : {z | z ∈ codes p}.Finite :=
  (p.finite_toSet.image Elt.code).subset fun _ hz ↦ mem_codes.mp hz

theorem codes_mem_fin (p : Finset (Elt E)) : codes p ∈ finSubsetsIn V E.elts :=
  (mem_finSubsetsIn_iff E.elts_mem).mpr ⟨ZFSet.sep_subset, finite_codes p⟩

theorem exists_codes (h : A ∈ finSubsetsIn V E.elts) :
    ∃ p : Finset (Elt E), codes p = A := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff E.elts_mem).mp h
  refine ⟨(hf.preimage Elt.code_injective.injOn).toFinset, ZFSet.ext fun z ↦ ?_⟩
  simp only [mem_codes, Set.Finite.mem_toFinset, Set.mem_preimage, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨a, h, rfl⟩
    exact h
  · intro hz
    obtain ⟨a, rfl⟩ := mem_elts.mp (hs hz)
    exact ⟨a, hz, rfl⟩

private theorem forall_codes {p : Finset (Elt E)} {P : ZFSet.{u} → Prop} :
    (∀ z ∈ codes p, P z) ↔ ∀ a ∈ p, P a.code := by
  simp only [mem_codes]
  exact ⟨fun h a ha ↦ h _ ⟨a, ha, rfl⟩, fun h z ⟨a, ha, he⟩ ↦ he ▸ h a ha⟩

private theorem exists_codes_iff {p : Finset (Elt E)} {P : ZFSet.{u} → Prop} :
    (∃ z ∈ codes p, P z) ↔ ∃ a ∈ p, P a.code := by
  simp only [mem_codes]
  exact ⟨fun ⟨z, ⟨a, ha, he⟩, h⟩ ↦ ⟨a, ha, he ▸ h⟩, fun ⟨a, ha, h⟩ ↦ ⟨_, ⟨a, ha, rfl⟩, h⟩⟩

private theorem codes_subset {p q : Finset (Elt E)} : codes p ⊆ codes q ↔ p ⊆ q := by
  constructor
  · exact fun h a ha ↦ code_mem_codes.mp (h (code_mem_codes.mpr ha))
  · intro h z hz
    obtain ⟨a, ha, rfl⟩ := mem_codes.mp hz
    exact code_mem_codes.mpr (h ha)

/-! ### The poset -/

variable (E)

theorem exists_conds : ∃ P ∈ V, ∀ A, A ∈ P ↔
    ∃ p : Finset (Elt E), IsCondition E.system p ∧ codes p = A := by
  obtain ⟨L, hL, hL'⟩ := exists_lt (E := E)
  obtain ⟨S, hS, hS'⟩ := exists_same (E := E)
  obtain ⟨R, hR, hR'⟩ := exists_mem' (E := E)
  obtain ⟨F, hF, hF'⟩ := exists_map' (E := E)
  obtain ⟨O, hO, hO'⟩ := exists_ok (E := E)
  let C (A : ZFSet.{u}) : Prop :=
    (∀ a ∈ A, ∀ b ∈ A, ZFSet.pair a b ∉ L → ZFSet.pair b a ∉ L → ZFSet.pair a b ∈ S) ∧
    (∀ a ∈ A, ∀ b ∈ A, ZFSet.pair a b ∈ L → ∃ c ∈ A, (ZFSet.pair c b ∉ L ∧ ZFSet.pair b c ∉ L) ∧
      ZFSet.pair a c ∈ R) ∧
    (∀ a ∈ A, ∀ b ∈ A, ZFSet.pair a b ∉ L → ZFSet.pair b a ∉ L → ∀ x ∈ A, ZFSet.pair x a ∈ R →
      ∃ y ∈ A, ZFSet.pair (ZFSet.pair a b) (ZFSet.pair x y) ∈ F) ∧
    ∀ a ∈ A, ZFSet.pair a a ∈ O
  have hC : Definable1 V C := by
    simp only [C]
    zfdef
  have key (p : Finset (Elt E)) : C (codes p) ↔ IsCondition E.system p := by
    simp only [C, forall_codes, exists_codes_iff, hL', hS', hR', hF', hO', not_lt]
    constructor
    · rintro ⟨h₁, h₂, h₃, h₄⟩
      refine ⟨⟨fun a ha b hb he ↦ h₁ a ha b hb he.ge he.le, fun a ha b hb hl ↦ ?_⟩,
        fun a ha b hb he x hx hxa ↦ ?_, h₄⟩
      · obtain ⟨c, hc, ⟨h, h'⟩, hm⟩ := h₂ a ha b hb hl
        exact ⟨c, hc, le_antisymm h' h, hm⟩
      · obtain ⟨y, hy, -, -, h⟩ := h₃ a ha b hb he.ge he.le x hx hxa
        exact h ▸ hy
    · intro h
      refine ⟨fun a ha b hb h₁ h₂ ↦ h.coll a ha b hb (le_antisymm h₂ h₁), fun a ha b hb hl ↦ ?_,
        fun a ha b hb h₁ h₂ x hx hxa ↦ ?_, h.ok⟩
      · obtain ⟨c, hc, he, hm⟩ := h.up a ha b hb hl
        exact ⟨c, hc, ⟨he.ge, he.le⟩, hm⟩
      · have he := le_antisymm h₂ h₁
        exact ⟨_, h.symm a ha b hb he x hx hxa, h.coll a ha b hb he, hxa, rfl⟩
  refine ⟨_, sep_mem_of_definable hC (finSubsetsIn_mem E.elts_mem), fun A ↦ ?_⟩
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨hA, h⟩
    obtain ⟨p, rfl⟩ := exists_codes hA
    exact ⟨p, (key p).mp h, rfl⟩
  · rintro ⟨p, hp, rfl⟩
    exact ⟨codes_mem_fin p, (key p).mpr hp⟩

/-- The set of the codes of conditions. -/
noncomputable def conds : ZFSet.{u} := (exists_conds E).choose

theorem conds_mem : E.conds ∈ V := (exists_conds E).choose_spec.1

variable {E}

theorem mem_conds : A ∈ E.conds ↔ ∃ p : Finset (Elt E), IsCondition E.system p ∧ codes p = A :=
  (exists_conds E).choose_spec.2 A

theorem codes_mem_conds {p : Finset (Elt E)} : codes p ∈ E.conds ↔ IsCondition E.system p := by
  rw [mem_conds]
  exact ⟨fun ⟨q, hq, h⟩ ↦ codes_injective h ▸ hq, fun h ↦ ⟨p, h, rfl⟩⟩

variable (E)

theorem exists_order : ∃ r ∈ V, r ⊆ ZFSet.prod E.conds E.conds ∧ ∀ q p : Finset (Elt E),
    IsCondition E.system q → IsCondition E.system p →
      (ZFSet.pair (codes q) (codes p) ∈ r ↔ Below E.system q p) := by
  obtain ⟨L, hL, hL'⟩ := exists_lt (E := E)
  obtain ⟨I, hI, hI'⟩ := exists_inn (E := E)
  refine ⟨_, sep_mem_of_definable (P := fun z ↦ ∃ q ∈ V, ∃ p ∈ V, z = ZFSet.pair q p ∧ p ⊆ q ∧
    ∀ b ∈ q, (∀ a ∈ p, ZFSet.pair a b ∈ L ∨ ZFSet.pair b a ∈ L) → ∀ a ∈ p, ZFSet.pair b a ∈ L →
      (∀ a' ∈ p, ZFSet.pair b a' ∈ L → ZFSet.pair a' a ∉ L) →
        ∀ c ∈ p, ZFSet.pair c a ∉ L → ZFSet.pair a c ∈ I → ZFSet.pair b c ∈ I) (by zfdef)
    (prod_mem E.conds_mem E.conds_mem), ZFSet.sep_subset, fun q p hq hp ↦ ?_⟩
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  have hV {p : Finset (Elt E)} (hp : IsCondition E.system p) : codes p ∈ V :=
    trans E.conds_mem (codes_mem_conds.mpr hp)
  constructor
  · rintro ⟨-, q', -, p', -, he, h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    simp only [forall_codes, hL', hI', not_lt] at h'
    exact ⟨codes_subset.mp h, fun b hb hn ↦ h' b hb fun a ha ↦ lt_or_gt_of_ne (hn a ha)⟩
  · intro h
    refine ⟨⟨codes_mem_conds.mpr hq, codes_mem_conds.mpr hp⟩, _, hV hq, _, hV hp, rfl,
      codes_subset.mpr h.subset, ?_⟩
    simp only [forall_codes, hL', hI', not_lt]
    exact fun b hb hn ↦ h.inn b hb fun a ha ↦ (hn a ha).elim ne_of_lt ne_of_gt

/-- The order between the codes of conditions. -/
noncomputable def order : ZFSet.{u} := (exists_order E).choose

theorem order_mem : E.order ∈ V := (exists_order E).choose_spec.1

variable {E}

theorem mem_order {p q : Finset (Elt E)} : ZFSet.pair (codes q) (codes p) ∈ E.order ↔
    IsCondition E.system q ∧ IsCondition E.system p ∧ Below E.system q p := by
  have h := (exists_order E).choose_spec.2
  constructor
  · intro hr
    obtain ⟨hq, hp⟩ := ZFSet.pair_mem_prod.mp (h.1 hr)
    have hq := codes_mem_conds.mp hq
    have hp := codes_mem_conds.mp hp
    exact ⟨hq, hp, (h.2 q p hq hp).mp hr⟩
  · exact fun ⟨hq, hp, hb⟩ ↦ (h.2 q p hq hp).mpr hb

theorem order_subset : E.order ⊆ ZFSet.prod E.conds E.conds := (exists_order E).choose_spec.2.1

/-- The relation on conditions with a parameter. -/
noncomputable def leSet (E : Sys V) (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ q ∈ V, ∃ p ∈ V, z = ZFSet.pair (ZFSet.pair q T) (ZFSet.pair p T) ∧
    ZFSet.pair q p ∈ E.order) (ZFSet.prod (ZFSet.prod E.conds {T}) (ZFSet.prod E.conds {T}))

theorem mem_leSet : z ∈ leSet E T ↔ ∃ q p : Finset (Elt E), IsCondition E.system q ∧
    IsCondition E.system p ∧ Below E.system q p ∧
      z = ZFSet.pair (ZFSet.pair (codes q) T) (ZFSet.pair (codes p) T) := by
  rw [leSet, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, q, -, p, -, rfl, h⟩
    obtain ⟨hq, hp⟩ := ZFSet.pair_mem_prod.mp (order_subset h)
    obtain ⟨q, hqc, rfl⟩ := mem_conds.mp hq
    obtain ⟨p, hpc, rfl⟩ := mem_conds.mp hp
    exact ⟨q, p, hqc, hpc, (mem_order.mp h).2.2, rfl⟩
  · rintro ⟨q, p, hq, hp, h, rfl⟩
    have hq' := codes_mem_conds.mpr hq
    have hp' := codes_mem_conds.mpr hp
    simp only [ZFSet.pair_mem_prod, hq', hp', ZFSet.mem_singleton, true_and]
    exact ⟨_, trans E.conds_mem hq', _, trans E.conds_mem hp', rfl, mem_order.mpr ⟨hq, hp, h⟩⟩

theorem mem_condSet : z ∈ ZFSet.prod E.conds {T} ↔
    ∃ p : Finset (Elt E), IsCondition E.system p ∧ z = ZFSet.pair (codes p) T := by
  constructor
  · intro h
    obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp h
    obtain rfl := ZFSet.mem_singleton.mp ht
    obtain ⟨p, hc, rfl⟩ := mem_conds.mp hp
    exact ⟨p, hc, rfl⟩
  · rintro ⟨p, hp, rfl⟩
    exact ZFSet.pair_mem_prod.mpr ⟨codes_mem_conds.mpr hp, ZFSet.mem_singleton.mpr rfl⟩

variable (E) in
/-- The forcing with symmetric systems. The set `T` is a parameter, which is a component of every
condition. -/
noncomputable def poset (hT : T ∈ V) : ForcingPoset V where
  P := ZFSet.prod E.conds {T}
  le := leSet E T
  one := ZFSet.pair (codes ∅) T
  P_mem := prod_mem E.conds_mem (TopologyByExample.Forcing.TransitiveModel.singleton_mem hT)
  le_mem := by
    have hP := prod_mem E.conds_mem (TopologyByExample.Forcing.TransitiveModel.singleton_mem hT)
    have := E.order_mem
    exact sep_mem_of_definable (by zfdef) (prod_mem hP hP)
  one_mem := pair_mem (trans E.conds_mem (codes_mem_conds.mpr isCondition_empty)) hT
  one_mem_P := mem_condSet.mpr ⟨∅, isCondition_empty, rfl⟩
  le_subset := ZFSet.sep_subset
  le_refl z hz := by
    obtain ⟨p, hp, rfl⟩ := mem_condSet.mp hz
    exact mem_leSet.mpr ⟨p, p, hp, hp, .refl p, rfl⟩
  le_trans := by
    intro x y z h h'
    obtain ⟨r, q, hr, hq, hrq, he⟩ := mem_leSet.mp h
    obtain ⟨q', p, hq', hp, hqp, he'⟩ := mem_leSet.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain rfl := codes_injective (ZFSet.pair_inj.mp h₁).1
    exact mem_leSet.mpr ⟨r, p, hr, hp, hrq.trans hr.toIsSystem hq.toIsSystem hqp, rfl⟩
  le_one z hz := by
    obtain ⟨p, hp, rfl⟩ := mem_condSet.mp hz
    exact mem_leSet.mpr ⟨p, ∅, hp, isCondition_empty, ⟨Finset.empty_subset p, by simp⟩, rfl⟩

theorem mem_poset {hT : T ∈ V} : z ∈ (E.poset hT).P ↔
    ∃ p : Finset (Elt E), IsCondition E.system p ∧ z = ZFSet.pair (codes p) T := mem_condSet

theorem poset_P {hT : T ∈ V} : (E.poset hT).P = ZFSet.prod E.conds {T} := rfl

theorem le_iff {hT : T ∈ V} {q p : Finset (Elt E)} :
    (E.poset hT).Le (ZFSet.pair (codes q) T) (ZFSet.pair (codes p) T) ↔
      IsCondition E.system q ∧ IsCondition E.system p ∧ Below E.system q p := by
  refine mem_leSet.trans ⟨?_, fun ⟨hq, hp, h⟩ ↦ ⟨q, p, hq, hp, h, rfl⟩⟩
  rintro ⟨q', p', hq, hp, h, he⟩
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
  obtain rfl := codes_injective (ZFSet.pair_inj.mp h₁).1
  obtain rfl := codes_injective (ZFSet.pair_inj.mp h₂).1
  exact ⟨hq, hp, h⟩

/-- The condition `q` is below `r`, and the elements of `q` at new levels are above the levels of
`r` and have their points in `a`. -/
def Extends (q r : Finset (Elt E)) (a : ZFSet.{u}) : Prop :=
  IsCondition E.system q ∧ IsCondition E.system r ∧ Below E.system q r ∧
    ∀ b ∈ q, (∀ c ∈ r, E.system.lev c ≠ E.system.lev b) →
      b.point ∈ a ∧ ∀ c ∈ r, E.system.lev c < E.system.lev b

variable (E) in
theorem exists_extends : ∃ W ∈ V, W ⊆ ZFSet.prod E.conds (ZFSet.prod E.conds (fins V)) ∧
    ∀ (q r : Finset (Elt E)) (a : ZFSet.{u}), a ∈ fins V →
      (ZFSet.pair (codes q) (ZFSet.pair (codes r) a) ∈ W ↔ Extends q r a) := by
  obtain ⟨L, hL, hL'⟩ := exists_lt (E := E)
  have := E.order_mem
  have hB := prod_mem E.conds_mem (prod_mem E.conds_mem (fins_mem (V := V)))
  refine ⟨_, sep_mem_of_definable (P := fun z ↦ ∃ q ∈ V, ∃ r ∈ V, ∃ a ∈ V,
    z = ZFSet.pair q (ZFSet.pair r a) ∧ ZFSet.pair q r ∈ E.order ∧
      ∀ b ∈ q, (∀ c ∈ r, ZFSet.pair c b ∈ L ∨ ZFSet.pair b c ∈ L) →
        (∀ M ∈ V, ∀ i ∈ V, b = ZFSet.pair M i → i ∈ a) ∧ ∀ c ∈ r, ZFSet.pair c b ∈ L)
    (by zfdef) hB, ZFSet.sep_subset, fun q r a ha ↦ ?_⟩
  have key : (∀ b ∈ codes q, (∀ c ∈ codes r, ZFSet.pair c b ∈ L ∨ ZFSet.pair b c ∈ L) →
      (∀ M ∈ V, ∀ i ∈ V, b = ZFSet.pair M i → i ∈ a) ∧ ∀ c ∈ codes r, ZFSet.pair c b ∈ L) ↔
      ∀ b ∈ q, (∀ c ∈ r, E.system.lev c ≠ E.system.lev b) →
        b.point ∈ a ∧ ∀ c ∈ r, E.system.lev c < E.system.lev b := by
    simp only [forall_codes, hL', ← ne_iff_lt_or_gt]
    refine forall₃_congr fun b _ _ ↦ and_congr_left fun _ ↦ ⟨fun h ↦ ?_, fun h M _ i _ he ↦ ?_⟩
    · exact h _ b.isModel.mem _ (trans aleph1In_mem b.point_mem) rfl
    · exact (ZFSet.pair_inj.mp he).2 ▸ h
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, q', -, r', -, a', -, he, ho, h⟩
    obtain ⟨rfl, he₂⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    obtain ⟨hq, hr, hb⟩ := mem_order.mp ho
    exact ⟨hq, hr, hb, key.mp h⟩
  · rintro ⟨hq, hr, hb, h⟩
    have hq' := codes_mem_conds.mpr hq
    have hr' := codes_mem_conds.mpr hr
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hq', ZFSet.pair_mem_prod.mpr ⟨hr', ha⟩⟩, _,
      trans E.conds_mem hq', _, trans E.conds_mem hr', a, trans fins_mem ha, rfl,
      mem_order.mpr ⟨hq, hr, hb⟩, key.mpr h⟩

end Sys

end TopologyByExample.SymmetricSystems
