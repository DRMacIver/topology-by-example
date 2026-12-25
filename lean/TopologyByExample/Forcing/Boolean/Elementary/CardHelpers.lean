/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Size
public import TopologyByExample.Forcing.Layer009
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Cardinality and finite-set helpers for `H(θ)` and elementary submodels

Shared, model-independent helpers for finite sets, `ω`, and binary Souslin trees:
- `mem_list_foldr_insert`, `list_foldr_insert_mem`, `list_foldr_insert_mem_space`,
- `isCardinalIn_omega`,
- `finite_hasInjectionIn_aleph1`,
- `souslin_tree_size_aleph1`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

/-- Membership characterization for `List.foldr insert ∅`. -/
theorem mem_list_foldr_insert (l : List ZFSet.{u}) (x : ZFSet.{u}) :
    x ∈ l.foldr insert (∅ : ZFSet.{u}) ↔ x ∈ l := by
  induction l with
  | nil => simp [ZFSet.notMem_empty]
  | cons a l ih =>
    change x ∈ insert a (l.foldr insert (∅ : ZFSet.{u})) ↔ x ∈ a :: l
    rw [ZFSet.mem_insert_iff, ih, List.mem_cons]

/-- `List.foldr insert ∅` of elements of a transitive model `V` lies in `V`. -/
theorem list_foldr_insert_mem {V : Set ZFSet.{u}} [TransitiveModel V]
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ V) :
    l.foldr insert (∅ : ZFSet.{u}) ∈ V := by
  induction l with
  | nil => exact empty_mem V
  | cons a l ih =>
    change insert a (l.foldr insert (∅ : ZFSet.{u})) ∈ V
    exact insert_mem (hl a (by simp)) (ih fun x hx ↦ hl x (List.mem_cons_of_mem a hx))

/-- `List.foldr insert ∅` of elements of `HThetaSpace V θ` lies in `HThetaSpace V θ`. -/
theorem list_foldr_insert_mem_space {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ : ZFSet.{u}} (hθ : HThetaSize V θ) (l : List ZFSet.{u})
    (hl : ∀ x ∈ l, x ∈ HThetaSpace V θ) :
    l.foldr insert (∅ : ZFSet.{u}) ∈ HThetaSpace V θ := by
  induction l with
  | nil => exact hθ.empty
  | cons a l ih =>
    change insert a (l.foldr insert (∅ : ZFSet.{u})) ∈ HThetaSpace V θ
    exact hθ.insert (hl a (by simp)) (ih fun x hx ↦ hl x (List.mem_cons_of_mem a hx))

/-- `ω` is a cardinal in every transitive model `V`. -/
@[nolint unusedArguments]
theorem isCardinalIn_omega {V : Set ZFSet.{u}} [TransitiveModel V] :
    IsCardinalIn V ZFSet.omega.{u} :=
  ⟨isOrdinal_omega, fun α hα ⟨f, _, hinj⟩ ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hα
    have hmap : ∀ i : Fin (n + 1), ∃ j : Fin n, ZFSet.pair (zfNat i.val) (zfNat j.val) ∈ f :=
      fun i ↦ by
        obtain ⟨y, hy, _⟩ := hinj.1.2 (zfNat i.val) (zfNat_mem_omega i.val)
        have hy2 := (ZFSet.pair_mem_prod.mp (hinj.1.1 hy)).2
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hy2)
        exact ⟨⟨j, zfNat_mem_iff.mp hy2⟩, hy⟩
    have hfinj : Function.Injective fun i : Fin (n + 1) ↦ (hmap i).choose := fun i₁ i₂ he ↦
      Fin.ext (zfNat_injective (hinj.2 _ (zfNat_mem_omega i₁.val) _ (zfNat_mem_omega i₂.val)
        (zfNat (hmap i₁).choose.val) (zfNat_mem_iff.mpr (hmap i₁).choose.isLt)
        (hmap i₁).choose_spec
        (congrArg (fun k : Fin n ↦ zfNat k.val) he ▸ (hmap i₂).choose_spec)))
    have hle := Fintype.card_le_of_injective _ hfinj
    simp at hle⟩

/-- Every externally finite set `s ∈ V` is countable in `V`. -/
theorem finite_isCountableIn {V : Set ZFSet.{u}} [TransitiveModel V]
    {s : ZFSet.{u}} (hsV : s ∈ V) (hfin : Set.Finite {x | x ∈ s}) :
    IsCountableIn V s := by
  classical
  let l := hfin.toFinset.toList
  let f := ZFSet.range fun i : Fin l.length ↦ ZFSet.pair l[i] (zfNat i.val)
  have hfm : f ∈ V := by
    have heq : (List.ofFn fun i : Fin l.length ↦ ZFSet.pair l[i] (zfNat i.val)).foldr
        insert (∅ : ZFSet.{u}) = f := ZFSet.ext fun p ↦ by
      rw [mem_list_foldr_insert, List.mem_ofFn, ZFSet.mem_range]
    exact heq ▸ list_foldr_insert_mem _ fun _ hp ↦ by
      obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hp
      exact pair_mem (trans hsV ((Set.Finite.mem_toFinset hfin).mp
        (Finset.mem_toList.mp (List.getElem_mem i.isLt))))
        (trans omega_mem (zfNat_mem_omega i.val))
  refine ⟨f, hfm, ⟨fun _ hp ↦ let ⟨i, he⟩ := ZFSet.mem_range.mp hp
      he ▸ ZFSet.pair_mem_prod.mpr ⟨(Set.Finite.mem_toFinset hfin).mp
        (Finset.mem_toList.mp (List.getElem_mem i.isLt)), zfNat_mem_omega i.val⟩,
    fun x hx ↦ by
      have hxl : x ∈ l := Finset.mem_toList.mpr ((Set.Finite.mem_toFinset hfin).mpr hx)
      obtain ⟨i, hi, e⟩ := List.mem_iff_getElem.mp hxl
      exact ⟨zfNat i, ZFSet.mem_range.mpr ⟨⟨i, hi⟩, congrArg (fun a ↦ ZFSet.pair a _) e⟩,
        fun _ hy ↦ by
          obtain ⟨j, hj⟩ := ZFSet.mem_range.mp hy
          obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hj
          have hji : j = ⟨i, hi⟩ :=
            (List.nodup_iff_injective_getElem.mp (Finset.nodup_toList hfin.toFinset))
              (show l[j.val] = l[i] from h1.trans e.symm)
          rw [← h2, hji]⟩⟩,
    fun _ _ _ _ _ _ h1 h2 ↦ by
      obtain ⟨i, hi⟩ := ZFSet.mem_range.mp h1; obtain ⟨j, hj⟩ := ZFSet.mem_range.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi; obtain ⟨rfl, he⟩ := ZFSet.pair_inj.mp hj
      exact congrArg (fun k : Fin l.length ↦ l[k]) (Fin.ext (zfNat_injective he).symm)⟩

/-- Every externally finite set `s ∈ V` injects into `ω₁^V`. -/
theorem finite_hasInjectionIn_aleph1 {V : Set ZFSet.{u}} [TransitiveModel V]
    {s : ZFSet.{u}} (hsV : s ∈ V) (hfin : Set.Finite {x | x ∈ s}) :
    HasInjectionIn V s (aleph1In V) :=
  hasInjectionIn_trans hsV omega_mem aleph1In_mem (finite_isCountableIn hsV hfin)
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

/-- Every binary Souslin tree in `V` injects into `ω₁^V`. -/
theorem souslin_tree_size_aleph1 {V : Set ZFSet.{u}} [TransitiveModel V] {T : ZFSet.{u}}
    (hT : IsBinarySouslinTreeIn V T) (hTV : T ∈ V) :
    HasInjectionIn V T (aleph1In V) := by
  have ha₁ : aleph1In V ∈ V := aleph1In_mem
  have hdom_def : Definable2 V (fun t α ↦ dom t = α) :=
    ((by zfdef : Definable2 V (fun t α ↦ ∀ x ∈ V, x ∈ α ↔ ∃ y ∈ V, ZFSet.pair x y ∈ t))).of_iff
      fun ρ hρ ↦ ⟨fun hiff ↦ ZFSet.ext fun x ↦ by
          by_cases hx : x ∈ V
          · rw [mem_dom, hiff x hx]
            exact ⟨fun ⟨y, h⟩ ↦ ⟨y, trans (trans (trans (hρ 0) h)
              (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl)), h⟩,
              fun ⟨y, _, h⟩ ↦ ⟨y, h⟩⟩
          · exact ⟨fun h ↦ (hx (trans (dom_mem (hρ 0)) h)).elim,
              fun h ↦ (hx (trans (hρ 1) h)).elim⟩,
        fun he x _ ↦ by
          rw [← he, mem_dom]
          exact ⟨fun ⟨y, h⟩ ↦ ⟨y, trans (trans (trans (hρ 0) h)
            (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl)), h⟩,
            fun ⟨y, _, h⟩ ↦ ⟨y, h⟩⟩⟩
  let lvl (α : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun t ↦ dom t = α) T
  have hlvlM : ∀ α ∈ V, lvl α ∈ V := fun _ _ ↦ sep_mem_of_definable (by zfdef [hdom_def]) hTV
  have hldef : Definable2 V (fun α L ↦ L = lvl α) :=
    ((by zfdef [hdom_def] : Definable2 V (fun α L ↦
        ∀ t ∈ V, t ∈ L ↔ t ∈ T ∧ dom t = α))).of_iff fun ρ hρ ↦
      ⟨fun hiff ↦ ZFSet.ext fun t ↦ by
          by_cases ht : t ∈ V
          · exact (hiff t ht).trans (ZFSet.mem_sep (p := fun t ↦ dom t = ρ 0)).symm
          · exact ⟨fun h ↦ (ht (trans (hρ 1) h)).elim,
              fun h ↦ (ht (trans hTV (ZFSet.mem_sep.mp h).1)).elim⟩,
       fun he t _ ↦ he ▸ ZFSet.mem_sep⟩
  obtain ⟨R, hRm, hRiff⟩ := replacement_of_definable hldef ha₁ fun α hα ↦
    ⟨lvl α, ⟨hlvlM α (trans ha₁ hα), rfl⟩, fun _ h ↦ h.2⟩
  let G := ZFSet.pairSep (fun α L ↦ L = lvl α) (aleph1In V) R
  have hGm : G ∈ V := pairSep_mem hldef ha₁ hRm
  have hGfn : IsFunction G :=
    ⟨fun _ hz ↦ let ⟨a, _, c, _, he, _⟩ := ZFSet.mem_pairSep.mp hz; ⟨a, c, he⟩,
     fun _ _ _ h₁ h₂ ↦ by
      obtain ⟨_, _, _, _, he1, eq1⟩ := ZFSet.mem_pairSep.mp h₁
      obtain ⟨_, _, _, _, he2, eq2⟩ := ZFSet.mem_pairSep.mp h₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
      exact eq1.trans eq2.symm⟩
  have hGd : dom G = aleph1In V := ZFSet.ext fun α ↦ by
    rw [mem_dom]
    exact ⟨fun ⟨_, h⟩ ↦ let ⟨_, ha, _, _, he, _⟩ := ZFSet.mem_pairSep.mp h
        (ZFSet.pair_inj.mp he).1 ▸ ha,
      fun hα ↦ ⟨lvl α, ZFSet.mem_pairSep.mpr
        ⟨_, hα, _, (hRiff _).mpr ⟨hlvlM α (trans ha₁ hα), α, hα, rfl⟩, rfl, rfl⟩⟩⟩
  have hTeq : T = ZFSet.sUnion (ran G) := ZFSet.ext fun t ↦ by
    rw [ZFSet.mem_sUnion]
    exact ⟨fun ht ↦ let ⟨α, hα, hfn⟩ := hT.1 t ht
        ⟨lvl α, mem_ran.mpr ⟨α, ZFSet.mem_pairSep.mpr
          ⟨_, hα, _, (hRiff _).mpr ⟨hlvlM α (trans ha₁ hα), α, hα, rfl⟩, rfl, rfl⟩⟩,
          ZFSet.mem_sep.mpr ⟨ht, dom_eq_of_isFunc hfn⟩⟩,
      fun ⟨_, hL, htL⟩ ↦ by
        obtain ⟨α, hα⟩ := mem_ran.mp hL
        obtain ⟨_, _, _, _, he, eq⟩ := ZFSet.mem_pairSep.mp hα
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rw [eq] at htL; exact (ZFSet.mem_sep.mp htL).1⟩
  rw [hTeq]
  refine hasInjectionIn_sUnion_of_indexed_card ha₁ isCardinalIn_aleph1In omega_subset_aleph1In
    ha₁ (hasInjectionIn_refl ha₁) hGm hGfn hGd fun α hα ↦ ?_
  have hαV := trans ha₁ hα
  rw [apply_eq_of_mem hGfn (ZFSet.mem_pairSep.mpr
    ⟨_, hα, _, (hRiff _).mpr ⟨hlvlM α hαV, α, hα, rfl⟩, rfl, rfl⟩)]
  refine hasInjectionIn_trans (hlvlM α hαV) omega_mem ha₁
    (hT.2.2.2.2.2 (lvl α) (hlvlM α hαV) ZFSet.sep_subset fun s hs t ht hne hst ↦ ?_)
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  obtain ⟨hsT, hsd⟩ := ZFSet.mem_sep.mp hs; obtain ⟨htT, htd⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨_, _, hfs⟩ := hT.1 s hsT; obtain ⟨_, _, hft⟩ := hT.1 t htT
  exact hne (ZFSet.ext fun p ↦ ⟨fun hp ↦ hst hp, fun hp ↦ by
    obtain ⟨β, hβ, i, _, rfl⟩ := ZFSet.mem_prod.mp (hft.1 hp)
    obtain ⟨j, hj⟩ := mem_dom.mp ((hsd.trans htd.symm).symm ▸ (dom_eq_of_isFunc hft).symm ▸ hβ)
    have huniq := (hft.2 β hβ).choose_spec.2
    exact ((huniq j (hst hj)).trans (huniq i hp).symm) ▸ hj⟩)

end TopologyByExample.Forcing.Elementary
